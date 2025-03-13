///该模块可以很方便的控制实验用fpga上面的8个数码管显示0-F
///时钟默认使用50M时钟使用更高频率时钟可能会无法驱动
///seg_sel 8位从低位到高位对应板子上从右到左的8个数码管,1启用该数码管显示，0不启用
///seg_data 32位按照从低到高每四位对应从右到左的8个数码管显示内容，按照16进制显示0-F
///seg_sel  seg_data 没必要变化频率非常快（非常快可能导致某次被跳过不显示，其次这个数码管是观察用的变化快了也看不出来）
///该模块具体原理参考实验用fpga数码管部分，了解74HC595原理（数电学过），学习利用视觉暂留原理显示多个数码管
///该模块数码管的小数点默认不显示
///该模块编写未对于运行效率和面积进行考虑，如果同学有写的的更好的，功能更完善的可以联系老师
module seg_driver (
        clk,
        rst_n,
        en,
        seg_sel,
        seg_data,
        out_to_SCLK,
        out_to_RCLK,
        out_to_DIO
    );
    input wire clk;  //!系统时钟默认50Mhz
    input wire rst_n;  //!系统复位
    input wire en;  //!使能高有效
    input wire [7:0] seg_sel;  //!选择数码管显示
    input wire [31:0] seg_data;  //!数码管显示数据
    output reg out_to_SCLK;  //!74HC595数码管接口
    output reg out_to_RCLK;  //!74HC595数码管接口
    output reg out_to_DIO;  //!74HC595数码管接口

    reg [15:0] r_data;

    reg [ 3:0] seg8_cnt;

    reg [63:0] reg_seg_sel;
    reg [31:0] reg_seg_data;
    reg [ 7:0] seg_hex_temp;



    ///一个分频计数器
    localparam PRESCALER = 1;  //分频系数
    localparam VALUE = 33;  //重装载值
    reg [  $clog2(VALUE)-1:0] byte2_send_cnt;

    reg [$clog2(PRESCALER):0] prescaler_cnt;

    //!该always负责主要计数值更新
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin  ////复位初始值
            prescaler_cnt  <= 0;
            byte2_send_cnt <= 0;
        end
        else
        begin
            if (en)
            begin
                if (VALUE == 0)
                begin
                    byte2_send_cnt <= 0;
                end
                else
                begin
                    if (byte2_send_cnt < VALUE)
                    begin
                        if (prescaler_cnt >= PRESCALER)
                        begin
                            prescaler_cnt  <= 0;
                            byte2_send_cnt <= byte2_send_cnt + 1;
                        end
                        else
                        begin
                            prescaler_cnt  <= prescaler_cnt + 1;
                            byte2_send_cnt <= byte2_send_cnt;
                        end
                    end
                    else
                    begin
                        if (prescaler_cnt >= PRESCALER)
                        begin
                            prescaler_cnt  <= 0;
                            byte2_send_cnt <= 0;
                        end
                        else
                        begin
                            prescaler_cnt  <= prescaler_cnt + 1;
                            byte2_send_cnt <= byte2_send_cnt;
                        end
                    end
                end
            end
            else
            begin
                prescaler_cnt  <= 0;
                byte2_send_cnt <= 0;
            end
        end
    end

    //!该always负责8个数码管显示的计数更新
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            seg8_cnt <= 0;
        end
        else
        begin
            if (en)
            begin
                if (seg8_cnt < 7)
                begin
                    if ((byte2_send_cnt == VALUE) && (prescaler_cnt == PRESCALER))
                    begin
                        seg8_cnt <= seg8_cnt + 1;
                    end
                    else
                    begin
                        seg8_cnt <= seg8_cnt;
                    end
                end
                else
                begin
                    if ((byte2_send_cnt == VALUE) && (prescaler_cnt == PRESCALER))
                    begin
                        seg8_cnt <= 0;
                    end
                    else
                    begin
                        seg8_cnt <= seg8_cnt;
                    end
                end
            end
            else
            begin
                seg8_cnt <= 0;
            end
        end
    end

    //数据发送
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            r_data             <= 16'h0000;
            reg_seg_sel        <= 64'h0000_0000_0000_0000;
            reg_seg_data[31:0] <= 32'h0000_0000;
        end
        else
        begin
            if (en)
            begin
                if (seg8_cnt == 0)
                begin
                    if ((byte2_send_cnt == 0) && (prescaler_cnt == 0))
                    begin
                        //锁存数据
                        reg_seg_sel[7:0]   <= {7'b0000_000, seg_sel[0]};
                        reg_seg_sel[15:8]  <= {6'b0000_00, seg_sel[1], 1'b0};
                        reg_seg_sel[23:16] <= {5'b0000_0, seg_sel[2], 2'b00};
                        reg_seg_sel[31:24] <= {4'b0000, seg_sel[3], 3'b000};
                        reg_seg_sel[39:32] <= {3'b000, seg_sel[4], 4'b0000};
                        reg_seg_sel[47:40] <= {2'b00, seg_sel[5], 5'b0_0000};
                        reg_seg_sel[55:48] <= {1'b0, seg_sel[6], 6'b00_0000};
                        reg_seg_sel[63:56] <= {seg_sel[7], 7'b000_0000};

                        reg_seg_data[31:0] <= seg_data[31:0];
                    end
                    begin
                        if (((byte2_send_cnt == 0) && (prescaler_cnt == 1)))
                        begin
                            r_data[7:0]  <= reg_seg_sel[7:0];
                            r_data[15:8] <= seg_hex_temp[7:0];
                        end
                        else
                        begin
                            r_data[15:0] <= r_data[15:0];
                        end
                    end
                end
                else
                begin
                    if ((byte2_send_cnt == 0) && (prescaler_cnt == 0))
                    begin
                        //更新数据
                        reg_seg_sel[63:0]  <= {{8{1'b0}}, reg_seg_sel[63:8]};
                        reg_seg_data[31:0] <= {{4{1'b0}}, reg_seg_data[31:4]};
                    end
                    begin
                        if (((byte2_send_cnt == 0) && (prescaler_cnt == 1)))
                        begin
                            r_data[7:0]  <= reg_seg_sel[7:0];
                            r_data[15:8] <= seg_hex_temp[7:0];
                        end
                        else
                        begin
                            r_data[15:0] <= r_data[15:0];
                        end
                    end
                end
            end
            else
            begin
                r_data             <= 16'h0000;
                reg_seg_sel        <= 64'h0000_0000_0000_0000;
                reg_seg_data[31:0] <= 32'h0000_0000;
            end
        end
    end

    ///组合逻辑电路
    /// 没有小数点
    always @(reg_seg_data[3:0])
    case (reg_seg_data[3:0])
        4'h0:
            seg_hex_temp[7:0] = 8'b11000000;
        4'h1:
            seg_hex_temp[7:0] = 8'b11111001;
        4'h2:
            seg_hex_temp[7:0] = 8'b10100100;
        4'h3:
            seg_hex_temp[7:0] = 8'b10110000;
        4'h4:
            seg_hex_temp[7:0] = 8'b10011001;
        4'h5:
            seg_hex_temp[7:0] = 8'b10010010;
        4'h6:
            seg_hex_temp[7:0] = 8'b10000010;
        4'h7:
            seg_hex_temp[7:0] = 8'b11111000;
        4'h8:
            seg_hex_temp[7:0] = 8'b10000000;
        4'h9:
            seg_hex_temp[7:0] = 8'b10010000;
        4'ha:
            seg_hex_temp[7:0] = 8'b10001000;
        4'hb:
            seg_hex_temp[7:0] = 8'b10000011;
        4'hc:
            seg_hex_temp[7:0] = 8'b11000110;
        4'hd:
            seg_hex_temp[7:0] = 8'b10100001;
        4'he:
            seg_hex_temp[7:0] = 8'b10000110;
        4'hf:
            seg_hex_temp[7:0] = 8'b10001110;
    endcase


    ///增加了一个初始周期用来更新数据
    always @(posedge clk or negedge rst_n)
        if (!rst_n)
        begin
            out_to_RCLK <= 0;
            out_to_DIO  <= 0;
            out_to_SCLK <= 0;
        end
        else
        begin
            if (en)
            begin

                case (byte2_send_cnt)
                    0:
                    begin
                        out_to_SCLK <= 0;
                        out_to_RCLK <= 0;
                    end
                    1:
                    begin
                        out_to_SCLK <= 0;
                        out_to_RCLK <= 0;
                        out_to_DIO  <= r_data[15];
                    end
                    2:
                    begin
                        out_to_SCLK <= 1;
                        out_to_RCLK <= 0;
                    end
                    3:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[14];
                    end
                    4:
                    begin
                        out_to_SCLK <= 1;
                    end
                    5:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[13];
                    end
                    6:
                    begin
                        out_to_SCLK <= 1;
                    end
                    7:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[12];
                    end
                    8:
                    begin
                        out_to_SCLK <= 1;
                    end
                    9:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[11];
                    end
                    10:
                    begin
                        out_to_SCLK <= 1;
                    end
                    11:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[10];
                    end
                    12:
                    begin
                        out_to_SCLK <= 1;
                    end
                    13:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[9];
                    end
                    14:
                    begin
                        out_to_SCLK <= 1;
                    end
                    15:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[8];
                    end
                    16:
                    begin
                        out_to_SCLK <= 1;
                    end
                    17:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[7];
                    end
                    18:
                    begin
                        out_to_SCLK <= 1;
                    end
                    19:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[6];
                    end
                    20:
                    begin
                        out_to_SCLK <= 1;
                    end
                    21:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[5];
                    end
                    22:
                    begin
                        out_to_SCLK <= 1;
                    end
                    23:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[4];
                    end
                    24:
                    begin
                        out_to_SCLK <= 1;
                    end
                    25:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[3];
                    end
                    26:
                    begin
                        out_to_SCLK <= 1;
                    end
                    27:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[2];
                    end
                    28:
                    begin
                        out_to_SCLK <= 1;
                    end
                    29:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[1];
                    end
                    30:
                    begin
                        out_to_SCLK <= 1;
                    end
                    31:
                    begin
                        out_to_SCLK <= 0;
                        out_to_DIO  <= r_data[0];
                    end
                    32:
                    begin
                        out_to_SCLK <= 1;
                    end
                    33:
                        out_to_RCLK <= 1;
                    default:
                    begin
                        out_to_RCLK <= 0;
                        out_to_DIO  <= 0;
                        out_to_SCLK <= 0;
                    end
                endcase
            end
            else
            begin
                out_to_RCLK <= 0;
                out_to_DIO  <= 0;
                out_to_SCLK <= 0;
            end
        end

endmodule  //seg_driver
