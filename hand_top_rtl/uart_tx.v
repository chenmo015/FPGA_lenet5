//`default_nettype none
module uart_tx #(
        parameter CLK_FRE     = 50,   //时钟频率，默认时钟频率为50MHz
        parameter DATA_WIDTH  = 8,    //有效数据位，缺省为8位
        parameter PARITY_ON   = 0,    //校验位，1为有校验位，0为无校验位，缺省为0
        parameter PARITY_TYPE = 0,    //校验类型，1为奇校验，0为偶校验，缺省为偶校验
        parameter BAUD_RATE   = 9600  //波特率，缺省为9600
    ) (
        clk,         //系统时钟
        rst_n,       //全局异步复位
        data_in,     //传输数据输入
        data_valid,  //传输数据准备完毕开始传输
        o_tx,        //UART输出
        done         //输出完成标志
    );



    input  wire                    clk;         //系统时钟
    input  wire                    rst_n;       //全局异步复位
    input  wire [DATA_WIDTH-1 : 0] data_in;     //传输数据输入
    input  wire                    data_valid;  //传输数据准备完毕开始传输
    output reg                     o_tx;        //UART输出
    output reg                     done;        //输出完成标志
    reg [2:0] state;  //状态机

    localparam STATE_IDLE = 3'b000;  //空闲状态
    localparam STATE_START = 3'b001;  //开始状态
    localparam STATE_DATA = 3'b011;  //数据发送状态
    localparam STATE_PARITY = 3'b100;  //数据校验计算和发送
    localparam STATE_END = 3'b101;  //结束状态

    localparam CYCLE = CLK_FRE * 1000000 / BAUD_RATE;  //波特计数周期

    reg        baud_cnt_en;  //波特计数有效位
    reg [15:0] baud_cnt;  //波特率计数器
    reg        baud_pulse;  //波特率采样脉冲

    reg [ 3:0] r_tx_cnt;  //接收数据位计数

    //波特率计数器
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            baud_cnt <= 16'h0000;
        end
        else
        begin
            if (!baud_cnt_en)
            begin
                baud_cnt <= 16'h0000;
            end
            else
            begin
                if (baud_cnt == CYCLE - 1)
                begin
                    baud_cnt <= 16'h0000;
                end
                else
                begin
                    baud_cnt <= baud_cnt + 1'b1;
                end
            end
        end

    end

    //波特采样脉冲
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            baud_pulse <= 1'b0;
        end
        else
        begin
            if (baud_cnt == CYCLE - 1)
            begin
                baud_pulse <= 1'b1;
            end
            else
            begin
                baud_pulse <= 1'b0;
            end
        end
    end


    reg [DATA_WIDTH-1 : 0] temp_data_tx;
    reg                    parity_check;


    //状态机切换逻辑
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            state <= STATE_IDLE;
        end
        else
        begin
            case (state)
                STATE_IDLE:
                begin
                    if (data_valid)
                    begin
                        state <= STATE_START;
                    end
                    else
                    begin
                        state <= STATE_IDLE;
                    end
                end
                STATE_START:
                begin
                    if (baud_pulse)
                    begin
                        state <= STATE_DATA;
                    end
                    else
                    begin
                        state <= STATE_START;
                    end
                end
                STATE_DATA:
                begin
                    if (r_tx_cnt == DATA_WIDTH - 1)
                    begin
                        if (baud_pulse)
                        begin
                            if (PARITY_ON == 0)
                            begin
                                state <= STATE_END;
                            end
                            else
                            begin
                                state <= STATE_PARITY;  //校验位开启时进入校验状态
                            end
                        end
                        else
                        begin
                            state <= STATE_DATA;
                        end
                    end
                    else
                    begin
                        state <= STATE_DATA;
                    end
                end
                STATE_PARITY:
                begin
                    if (baud_pulse)
                    begin
                        state <= STATE_END;
                    end
                    else
                    begin
                        state <= STATE_PARITY;
                    end
                end
                STATE_END:
                begin
                    if(baud_cnt== CYCLE - 1)////特殊状态切换
                    begin
                        state <= STATE_IDLE;
                    end
                    else
                    begin
                        state <= STATE_END;
                    end
                end
            endcase
        end
    end

    //状态机输出逻辑
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            baud_cnt_en                    <= 1'b0;
            temp_data_tx[DATA_WIDTH-1 : 0] <= 'd0;
            o_tx                           <= 1'b1;
            r_tx_cnt                       <= 4'd0;
            parity_check                   <= 1'b0;
        end
        else
        begin
            case (state)
                STATE_IDLE:
                begin
                    o_tx                           <= 1'b1;
                    r_tx_cnt                       <= 4'd0;
                    parity_check                   <= 4'd0;
                    temp_data_tx[DATA_WIDTH-1 : 0] <= 'd0;
                    if (data_valid)
                    begin
                        baud_cnt_en <= 1'b1;
                    end
                    else
                    begin
                        baud_cnt_en <= 1'b0;
                    end
                end
                STATE_START:
                begin
                    temp_data_tx[DATA_WIDTH-1 : 0] <= data_in[DATA_WIDTH-1 : 0];
                    o_tx                           <= 1'b0;
                end
                STATE_DATA:///循环
                begin
                    if (baud_pulse)
                    begin
                        r_tx_cnt     <= r_tx_cnt + 1'b1;
                        o_tx         <= temp_data_tx[0];
                        parity_check <= parity_check + temp_data_tx[0];
                        temp_data_tx <= {1'b0, temp_data_tx[DATA_WIDTH-1:1]};
                    end
                    else
                    begin
                        o_tx <= temp_data_tx[0];
                    end
                end
                STATE_PARITY:
                begin
                    if (PARITY_TYPE == 1)
                        o_tx <= parity_check;
                    else
                        o_tx <= parity_check + 1'b1;
                end
                STATE_END:
                begin
                    o_tx <= 1'b1;
                end
            endcase
        end
    end

    //输出完成标志逻辑

    //状态机切换逻辑
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            done <= 1'b0;
        end
        else
        begin
            if (state == STATE_END)
            begin
                if (baud_cnt == CYCLE - 1 - 1)
                begin
                    done <= 1'b1;
                end
                else
                begin
                    done <= 1'b0;
                end
            end
            else
            begin
                done <= 1'b0;
            end
        end
    end

endmodule
