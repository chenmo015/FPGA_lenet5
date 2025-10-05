import sys
import time
import serial
import numpy as np
import tensorflow as tf
from PyQt5.QtWidgets import QApplication
from PyQt5.QtCore import QTimer

# 导入你的主程序
from call_serial import Serial


class MNISTAutoTester:
    def __init__(self, com_port='COM5', baudrate=50000, test_count=100):
        self.com_port = com_port
        self.baudrate = baudrate
        self.test_count = test_count
        self.current_index = 0
        self.correct_count = 0
        self.results = []

        # 加载MNIST测试集
        mnist = tf.keras.datasets.mnist
        (_, _), (self.x_test, self.y_test) = mnist.load_data()

        # 启动GUI应用
        self.app = QApplication(sys.argv)
        self.main_window = Serial()
        self.main_window.show()

        # 设置串口参数
        self._setup_serial()

        # 设置定时器进行自动化测试
        self.timer = QTimer()
        self.timer.timeout.connect(self.run_next_test)

    def _setup_serial(self):
        """设置串口参数"""
        # 选择COM端口
        if self.com_port in [self.main_window.comboBox_port.itemText(i)
                             for i in range(self.main_window.comboBox_port.count())]:
            self.main_window.comboBox_port.setCurrentText(self.com_port)

        # 设置波特率
        self.main_window.comboBox_baud.setCurrentText(str(self.baudrate))

        # 打开串口
        self.main_window.pushButton_connect.click()

        # 等待串口打开
        time.sleep(2)

    def run_next_test(self):
        """运行下一个测试"""
        if self.current_index >= self.test_count:
            self.finish_testing()
            return

        try:
            # 获取测试样本
            sample_idx = self.current_index
            expected_label = self.y_test[sample_idx]

            # 在GUI中显示当前测试信息
            self.main_window.spinBox_push_num.setValue(sample_idx)
            self.main_window.label_info.setText(
                f"测试进度: {self.current_index + 1}/{self.test_count} | "
                f"正确率: {self.correct_count}/{self.current_index} "
                f"({self.correct_count / max(1, self.current_index) * 100:.1f}%)"
            )

            # 发送测试数据
            self.main_window.push_test()

            # 等待FPGA响应（通过重写接收处理函数）
            self.wait_for_response(expected_label, sample_idx)

        except Exception as e:
            print(f"测试 {self.current_index} 出错: {e}")
            self.current_index += 1

    def wait_for_response(self, expected_label, sample_idx):
        """等待并处理FPGA响应"""
        # 重写接收数据处理函数，专门用于自动化测试
        original_receive_data = self.main_window.receive_data

        def custom_receive_data():
            # 调用原始接收函数
            original_receive_data()

            # 检查是否收到响应
            if self.main_window.waiting_for_response:
                try:
                    # 尝试解析接收到的数据
                    received_text = self.main_window.received_data_buffer.decode('utf-8', errors='ignore')

                    # 查找数字响应
                    import re
                    numbers = re.findall(r'\d+', received_text)

                    if numbers:
                        received_number = int(numbers[0])

                        # 记录结果
                        is_correct = (received_number == expected_label)
                        if is_correct:
                            self.correct_count += 1

                        self.results.append({
                            'sample_index': sample_idx,
                            'expected': expected_label,
                            'received': received_number,
                            'correct': is_correct
                        })

                        # 在GUI中显示结果
                        color = "green" if is_correct else "red"
                        result_text = (
                            f"<span style='color:{color};'>"
                            f"测试 {sample_idx}: 预期 {expected_label}, 实际 {received_number} - "
                            f"{'正确' if is_correct else '错误'}</span>"
                        )
                        self.main_window.textBrowser_receive.append(result_text)

                        # 准备下一个测试
                        self.current_index += 1
                        self.main_window.waiting_for_response = False
                        self.main_window.received_data_buffer = bytearray()

                        # 恢复原始接收函数
                        self.main_window.receive_data = original_receive_data

                except Exception as e:
                    print(f"解析响应出错: {e}")

        # 临时替换接收函数
        self.main_window.receive_data = custom_receive_data

        # 设置超时机制
        QTimer.singleShot(5000, self.handle_timeout)

    def handle_timeout(self):
        """处理响应超时"""
        if self.main_window.waiting_for_response:
            print(f"测试 {self.current_index} 超时")
            self.results.append({
                'sample_index': self.current_index,
                'expected': self.y_test[self.current_index],
                'received': None,
                'correct': False,
                'timeout': True
            })

            # 恢复原始接收函数
            self.main_window.receive_data = self.original_receive_data
            self.current_index += 1
            self.main_window.waiting_for_response = False
            self.main_window.received_data_buffer = bytearray()

    def start_testing(self):
        """开始自动化测试"""
        print(f"开始自动化测试，共 {self.test_count} 个样本")
        print("串口参数:", self.com_port, self.baudrate)

        # 清空接收区
        self.main_window.clear_receive()

        # 显示开始信息
        self.main_window.textBrowser_receive.append(
            f"<span style='color:blue; font-weight:bold;'>"
            f"开始自动化测试 - 样本数量: {self.test_count}</span>"
        )

        # 保存原始接收函数
        self.original_receive_data = self.main_window.receive_data

        # 开始测试（稍作延迟确保串口已准备好）
        QTimer.singleShot(1000, lambda: self.timer.start(1000))

    def finish_testing(self):
        """完成测试并显示结果"""
        self.timer.stop()

        # 计算统计结果
        accuracy = self.correct_count / self.test_count * 100

        # 显示最终结果
        result_summary = (
            f"<span style='color:blue; font-weight:bold; font-size:14px;'>"
            f"测试完成!<br/>"
            f"总测试数: {self.test_count}<br/>"
            f"正确识别: {self.correct_count}<br/>"
            f"准确率: {accuracy:.2f}%<br/>"
            f"测试时间: {time.strftime('%Y-%m-%d %H:%M:%S')}</span>"
        )

        self.main_window.textBrowser_receive.append(result_summary)
        self.main_window.label_info.setText(f"测试完成! 准确率: {accuracy:.2f}%")

        # 保存详细结果到文件
        self.save_results_to_file()

        print(f"\n测试完成! 准确率: {accuracy:.2f}%")
        print(f"正确识别: {self.correct_count}/{self.test_count}")

    def save_results_to_file(self):
        """保存测试结果到文件"""
        timestamp = time.strftime("%Y%m%d_%H%M%S")
        filename = f"mnist_fpga_test_results_{timestamp}.txt"

        with open(filename, 'w', encoding='utf-8') as f:
            f.write("MNIST FPGA 测试结果\n")
            f.write("=" * 50 + "\n")
            f.write(f"测试时间: {time.strftime('%Y-%m-%d %H:%M:%S')}\n")
            f.write(f"串口参数: {self.com_port} {self.baudrate}\n")
            f.write(f"测试样本数: {self.test_count}\n")
            f.write(f"正确识别数: {self.correct_count}\n")
            f.write(f"准确率: {self.correct_count / self.test_count * 100:.2f}%\n\n")

            f.write("详细结果:\n")
            f.write("-" * 50 + "\n")
            for result in self.results:
                status = "正确" if result['correct'] else "错误"
                if result.get('timeout'):
                    status = "超时"
                f.write(f"样本 {result['sample_index']:3d}: "
                        f"预期 {result['expected']} - 实际 {result['received']} - {status}\n")

        print(f"详细结果已保存到: {filename}")


def main():
    """主函数"""
    # 配置测试参数
    com_port = 'COM5'  # 修改为你的串口号
    baudrate = 50000  # 修改为你的波特率
    test_count = 100  # 测试样本数量

    # 创建测试器
    tester = MNISTAutoTester(com_port, baudrate, test_count)

    # 开始测试（稍作延迟确保GUI已加载）
    QTimer.singleShot(6000, tester.start_testing)

    # 运行应用
    sys.exit(tester.app.exec_())


if __name__ == "__main__":
    main()