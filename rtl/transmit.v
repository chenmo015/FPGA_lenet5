//`default_nettype none

module transmit #(
        parameter CLK_FRE     = 50,   //时钟频率，默认时钟频率为50MHz
        parameter DATA_WIDTH  = 8,    //有效数据位，缺省为8位
        parameter DATA_DEPTH  = 16,   //有效数据位，缺省为8位
        parameter PARITY_ON   = 0,    //校验位，1为有校验位，0为无校验位，缺省为0
        parameter PARITY_TYPE = 0,    //校验类型，1为奇校验，0为偶校验，缺省为偶校验
        parameter BAUD_RATE   = 500000  //波特率，缺省为500000
    ) (
        input  wire                         clk,          //系统时钟
        input  wire                         rst_n,        //全局异步复位
        input  wire [DATA_DEPTH*DATA_WIDTH-1 : 0] data_in,      //传输数据输入
        input  wire                         transmit_en,  //传输数据使能
        output wire                        out_tx,        //UART输出
        output reg                           done
    );


    reg [DATA_DEPTH*DATA_WIDTH-1 : 0] temp_date;
    reg [     $clog2(DATA_DEPTH):0] byte_tx_cnt;
    reg [                        1:0] state;  //状态机
    localparam STATE_IDLE = 2'b00;  //空闲状态
    localparam STATE_START = 2'b01;  //开始状态

    reg  [DATA_WIDTH-1 : 0] tx_data;
    reg                     tx_data_valid;
    wire                    tx_done;

    //状态机切换逻辑
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            state         <= STATE_IDLE;
        end
        else
        begin
            case (state)
                STATE_IDLE:
                begin
                    if (transmit_en)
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
                    if(byte_tx_cnt<DATA_DEPTH)
                    begin
                        state <= STATE_START;
                    end
                    else
                    begin
                        state <= STATE_IDLE;
                    end
                end
            endcase
        end
    end

    //输出状态控制
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            tx_data[DATA_WIDTH-1 : 0] <= 0;
            tx_data_valid<=0;
            byte_tx_cnt<=0;
            temp_date[DATA_DEPTH*DATA_WIDTH-1 : 0]<=0;
        end
        else
        begin
            case (state)
                STATE_IDLE:
                begin
                    tx_data <= 0;
                    tx_data_valid<=0;
                    byte_tx_cnt<=0;
                    if (transmit_en)
                    begin
                        temp_date[DATA_DEPTH*DATA_WIDTH-1 : 0]<=data_in[DATA_DEPTH*DATA_WIDTH-1 : 0];
                    end
                    else
                    begin
                        temp_date[DATA_DEPTH*DATA_WIDTH-1 : 0]<=0;
                    end
                end
                STATE_START:
                begin
                    if(byte_tx_cnt<DATA_DEPTH)
                    begin
                        tx_data[DATA_WIDTH-1 : 0]<=temp_date[DATA_DEPTH*DATA_WIDTH-1 : DATA_DEPTH*DATA_WIDTH-DATA_WIDTH];
                        if(tx_done)
                        begin
                            temp_date[DATA_DEPTH*DATA_WIDTH-1 : 0]<={temp_date[DATA_DEPTH*DATA_WIDTH-1-DATA_WIDTH : 0],{DATA_DEPTH{1'b0}}};
                            byte_tx_cnt<=byte_tx_cnt+1;
                        end
                        if(byte_tx_cnt<DATA_DEPTH-1)
                        begin
                            tx_data_valid<=1;
                        end
                        else
                        begin
                            tx_data_valid<=0;
                        end
                    end
                    else
                    begin
                        tx_data_valid<=0;
                        tx_data[DATA_WIDTH-1 : 0]<=0;
                    end
                end
            endcase
        end
    end

    //发送完成标志逻辑
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            done <= 0;
        end
        else
        begin
            case (state)
                STATE_IDLE:
                begin
                    done <= 0;
                end
                STATE_START:
                begin
                    if(byte_tx_cnt<DATA_DEPTH)
                    begin
                        done <= 0;
                    end
                    else
                    begin
                        done <= 1;
                    end
                end
            endcase
        end
    end

    uart_tx #(
                .CLK_FRE(CLK_FRE),
                .DATA_WIDTH(DATA_WIDTH),
                .PARITY_ON(PARITY_ON),
                .PARITY_TYPE(PARITY_TYPE),
                .BAUD_RATE(BAUD_RATE)
            ) uart_tx_inst (
                .clk       (clk),
                .rst_n     (rst_n),
                .data_in   (tx_data),
                .data_valid(tx_data_valid),
                .o_tx      (out_tx),
                .done      (tx_done)
            );










endmodule  //transmit
