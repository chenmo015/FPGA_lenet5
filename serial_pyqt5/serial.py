import sys
import time
import serial
import numpy as np
import tensorflow as tf
from PyQt5.QtWidgets import QApplication
from PyQt5.QtCore import QTimer
import re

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
        self.is_waiting_response = False  # 新增等待状态标志
        self.retry_counts = {}  # 重试计数器

        # 加载MNIST测试集
        mnist = tf.keras.datasets.mnist
        (_, _), (self.x_test, self.y_test) = mnist.load_data()

        # 启动GUI应用
        self.app = QApplication(sys.argv)
        self.main_window = Serial()
        self.main_window.show()

        # 设置串口参数
        self._setup_serial()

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
        # 检查是否正在等待响应
        if self.is_waiting_response:
            print("跳过发送：正在等待FPGA响应")
            return

        if self.current_index >= self.test_count:
            self.finish_testing()
            return

        try:
            # 设置等待状态
            self.is_waiting_response = True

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

            # 记录发送时间
            self.send_time = time.time()

            # 等待FPGA响应
            self.wait_for_response(expected_label, sample_idx)

        except Exception as e:
            print(f"测试 {self.current_index} 出错: {e}")
            self.is_waiting_response = False
            self.current_index += 1
            # 继续下一个测试
            QTimer.singleShot(100, self.run_next_test)

    def wait_for_response(self, expected_label, sample_idx):
        """等待并处理FPGA响应"""
        # 保存原始接收函数
        self.original_receive_data = self.main_window.receive_data

        # 临时替换接收函数
        def custom_receive_data():
            # 调用原始接收函数
            self.original_receive_data()

            # 检查是否收到响应
            if not self.is_waiting_response:
                return  # 不在等待状态，忽略数据

            try:
                # 尝试解析接收到的数据
                received_text = self.main_window.received_data_buffer.decode('utf-8', errors='ignore')

                # 查找数字响应 - 使用更精确的匹配
                match = re.search(r'Result:\s*(\d+)', received_text)
                if match:
                    received_number = int(match.group(1))

                    # 计算响应时间
                    response_time = time.time() - self.send_time

                    # 记录结果
                    is_correct = (received_number == expected_label)
                    if is_correct:
                        self.correct_count += 1

                    self.results.append({
                        'sample_index': sample_idx,
                        'expected': expected_label,
                        'received': received_number,
                        'correct': is_correct,
                        'response_time': response_time
                    })

                    # 在GUI中显示结果
                    color = "green" if is_correct else "red"
                    result_text = (
                        f"<span style='color:{color};'>"
                        f"测试 {sample_idx}: 预期 {expected_label}, 实际 {received_number} - "
                        f"{'正确' if is_correct else '错误'} (响应时间: {response_time:.3f}s)</span>"
                    )
                    self.main_window.textBrowser_receive.append(result_text)

                    # 取消超时定时器
                    if hasattr(self, 'timeout_timer') and self.timeout_timer.isActive():
                        self.timeout_timer.stop()

                    # 重置等待状态
                    self.is_waiting_response = False

                    # 恢复原始接收函数
                    self.main_window.receive_data = self.original_receive_data

                    # 清除缓冲区
                    self.main_window.received_data_buffer = bytearray()

                    # 更新当前索引
                    self.current_index += 1

                    # 准备下一个测试
                    QTimer.singleShot(100, self.run_next_test)

            except Exception as e:
                print(f"解析响应出错: {e}")
                # 出错时也重置状态
                self.is_waiting_response = False
                self.main_window.receive_data = self.original_receive_data
                self.current_index += 1
                QTimer.singleShot(100, self.run_next_test)

        # 设置新的接收函数
        self.main_window.receive_data = custom_receive_data

        # 设置超时机制
        self.timeout_timer = QTimer()
        self.timeout_timer.setSingleShot(True)
        self.timeout_timer.timeout.connect(lambda: self.handle_timeout(sample_idx))
        self.timeout_timer.start(1000)  # 5秒超时

    def handle_timeout(self, sample_idx):
        """处理响应超时"""
        if self.is_waiting_response:
            print(f"测试 {sample_idx} 超时")
            self.results.append({
                'sample_index': sample_idx,
                'expected': self.y_test[sample_idx],
                'received': None,
                'correct': False,
                'timeout': True
            })

            # 重置等待状态
            self.is_waiting_response = False

            # 恢复原始接收函数
            self.main_window.receive_data = self.original_receive_data

            # 清除缓冲区
            self.main_window.received_data_buffer = bytearray()

            # 更新当前索引
            self.current_index += 1

            # 准备下一个测试
            QTimer.singleShot(100, self.run_next_test)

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

        # 开始第一个测试（稍作延迟确保串口已准备好）
        QTimer.singleShot(1000, self.run_next_test)

    def finish_testing(self):
        """完成测试并显示结果"""
        # 计算统计结果
        accuracy = self.correct_count / self.test_count * 100

        # 计算平均响应时间
        valid_responses = [r['response_time'] for r in self.results if 'response_time' in r]
        avg_response_time = sum(valid_responses) / len(valid_responses) if valid_responses else 0

        # 显示最终结果
        result_summary = (
            f"<span style='color:blue; font-weight:bold; font-size:14px;'>"
            f"测试完成!<br/>"
            f"总测试数: {self.test_count}<br/>"
            f"正确识别: {self.correct_count}<br/>"
            f"准确率: {accuracy:.2f}%<br/>"
            f"平均响应时间: {avg_response_time:.3f}s<br/>"
            f"测试时间: {time.strftime('%Y-%m-%d %H:%M:%S')}</span>"
        )

        self.main_window.textBrowser_receive.append(result_summary)
        self.main_window.label_info.setText(f"测试完成! 准确率: {accuracy:.2f}%")

        # 保存详细结果到文件
        self.save_results_to_file()

        print(f"\n测试完成! 准确率: {accuracy:.2f}%")
        print(f"正确识别: {self.correct_count}/{self.test_count}")
        print(f"平均响应时间: {avg_response_time:.3f}s")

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
            f.write(f"准确率: {self.correct_count / self.test_count * 100:.2f}%\n")

            # 添加响应时间统计
            valid_responses = [r['response_time'] for r in self.results if 'response_time' in r]
            if valid_responses:
                avg_time = sum(valid_responses) / len(valid_responses)
                min_time = min(valid_responses)
                max_time = max(valid_responses)
                f.write(f"平均响应时间: {avg_time:.3f}s\n")
                f.write(f"最小响应时间: {min_time:.3f}s\n")
                f.write(f"最大响应时间: {max_time:.3f}s\n")
            f.write("\n")

            f.write("详细结果:\n")
            f.write("-" * 50 + "\n")
            for result in self.results:
                status = "正确" if result.get('correct', False) else "错误"
                if result.get('timeout'):
                    status = "超时"

                details = f"样本 {result['sample_index']:3d}: 预期 {result['expected']} - "

                if 'received' in result and result['received'] is not None:
                    details += f"实际 {result['received']} - "

                details += f"{status}"

                if 'response_time' in result:
                    details += f" (响应时间: {result['response_time']:.3f}s)"

                f.write(details + "\n")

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
    QTimer.singleShot(2000, tester.start_testing)

    # 运行应用
    sys.exit(tester.app.exec_())


if __name__ == "__main__":
    main()