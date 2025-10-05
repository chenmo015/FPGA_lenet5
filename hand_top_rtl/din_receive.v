`default_nettype none
module din_receive  (
        clk,         //系统时钟
        rst_n,       //全局异步复位
        rx_in,       //接收数据串口输入
        receive_en,  //接收数据使能
        sram_wr,
        din_cnt,
        data_out,
        done
    );
    localparam  CLK_FRE     = 50;          //时钟频率，默认时钟频率为50MHz
    localparam  DATA_WIDTH  = 8;           //有效数据位，缺省为8位
    localparam  DATA_DEPTH  = 2;          //有效数据位，缺省为8位
    localparam  PARITY_ON   = 0;           //校验位，1为有校验位，0为无校验位，缺省为0
    localparam  PARITY_TYPE = 0;           //校验类型，1为奇校验，0为偶校验，缺省为偶校验
    localparam  BAUD_RATE   = 50000;     //波特率，缺省为500000
    
    input  wire                               clk;
    input  wire                               rst_n;
    input  wire                               rx_in;
    input  wire                               receive_en;
    output reg sram_wr;
    output reg [$clog2(784)-1:0]din_cnt;
    output wire [DATA_DEPTH*DATA_WIDTH-1 : 0] data_out;
    output reg done;





    reg [DATA_DEPTH*DATA_WIDTH-1 : 0] receive_data;
    reg [$clog2(DATA_DEPTH)-1:0]receive_cnt;

    assign data_out=receive_data;


    wire [DATA_WIDTH-1 : 0] rx_temp;
    wire rx_parity;
    wire rx_done;


    // 深度接收逻辑及写入控制逻辑
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            receive_cnt<=0;
            sram_wr<=0;
            receive_data<=0;
        end
        else begin
            if(receive_en) begin
                if(receive_cnt<DATA_DEPTH-1) begin
                    sram_wr<=0;
                    if(rx_done) begin
                        receive_data[DATA_DEPTH*DATA_WIDTH-1 : 0]<={rx_temp[DATA_WIDTH-1 : 0],receive_data[DATA_DEPTH*DATA_WIDTH-1: DATA_WIDTH]};
                        receive_cnt<=receive_cnt+1;
                    end
                    else begin
                        receive_data[DATA_DEPTH*DATA_WIDTH-1 : 0]<=receive_data[DATA_DEPTH*DATA_WIDTH-1 : 0];
                        receive_cnt<=receive_cnt;
                    end
                end
                else begin
                    if(rx_done) begin
                        sram_wr<=1;
                        receive_data[DATA_DEPTH*DATA_WIDTH-1 : 0]<={rx_temp[DATA_WIDTH-1 : 0],receive_data[DATA_DEPTH*DATA_WIDTH-1: DATA_WIDTH]};
                        receive_cnt<=0;
                    end
                    else begin
                        sram_wr<=0;
                        receive_data[DATA_DEPTH*DATA_WIDTH-1 : 0]<=receive_data[DATA_DEPTH*DATA_WIDTH-1 : 0];
                        receive_cnt<=receive_cnt;
                    end
                end
            end
            else begin
                receive_data<=0;
                receive_cnt<=0;
                sram_wr<=0;
            end
        end
    end


    // 写入地址递增逻辑以及done逻辑
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            din_cnt<=0;
            done<=0;
        end
        else begin
            if(receive_en) begin
                if(din_cnt<784-1) begin
                    done<=0;
                    if(sram_wr) begin
                        din_cnt<=din_cnt+1;
                    end
                    else begin
                        din_cnt<=din_cnt;
                    end
                end
                else begin
                    if(sram_wr) begin
                        din_cnt<=0;
                        done<=1;
                    end
                    else begin
                        din_cnt<=din_cnt;
                        done<=0;
                    end
                end
            end
            else begin
                done<=0;
                din_cnt<=0;
            end
        end
    end

    uart_rx #(
                .CLK_FRE(CLK_FRE),
                .DATA_WIDTH(DATA_WIDTH),
                .PARITY_ON(PARITY_ON),
                .PARITY_TYPE(PARITY_TYPE),
                .BAUD_RATE(BAUD_RATE)
            ) u_uart_rx (
                .clk  (clk),
                .rst_n(rst_n),
                .rx   (rx_in),

                .out_data (rx_temp[DATA_WIDTH-1 : 0]),
                .ld_parity(rx_parity),
                .rx_done  (rx_done)
            );


endmodule  //receive
