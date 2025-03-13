///FPGA板子上的按键默认高电平，按下低电平，该模块对输入的按键信号进行滤波
///每一次按下如果低电平时间满足KEY_DELAY个系统时钟周期输出一共系统周期的高电平
module key_filter #(
    parameter KEY_DELAY = 999999  //计数器计数最大值
) (
    input wire clk,    //!系统时钟默认50MHz
    input wire rst_n,  //!全局复位
    input wire key_in, //!按键输入信号

    output reg key_flag  //!滤波信号输出key_flag为1时表示消抖后检测到按键被按下  key_flag为0时表示没有检测到按键被按下
);

reg [$clog2(KEY_DELAY)-1:0] cnt_20ms;  //计数器

//cnt_20ms:如果时钟的上升沿检测到外部按键输入的值为低电平时，计数器开始计数
always @(posedge clk or negedge rst_n)
    if (!rst_n)
    begin
        cnt_20ms <= 0;
    end
    else
    begin
        if (key_in == 1'b1)
        begin
            cnt_20ms <= 0;
        end
        else
        begin
            if (cnt_20ms == KEY_DELAY && key_in == 1'b0)
            begin
                cnt_20ms <= cnt_20ms;
            end
            else
            begin
                cnt_20ms <= cnt_20ms + 1'b1;
            end
        end
    end

//key_flag:当计数满20ms后产生按键有效标志位
//且key_flag在999_999时拉高,维持一个时钟的高电平
always @(posedge clk or negedge rst_n)
    if (!rst_n)
    begin
        key_flag <= 1'b0;
    end
    else
    begin
        if (cnt_20ms == KEY_DELAY - 1'b1)
        begin
            key_flag <= 1'b1;
        end
        else
        begin
            key_flag <= 1'b0;
        end
    end
endmodule
