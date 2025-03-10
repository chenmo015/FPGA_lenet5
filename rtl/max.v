module max (
        clk,
        rst_n,
        en,
        din,
        valid,
        dout
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;
    input wire [10*16-1:0] din;  // 10个16位有符号数
    output reg valid;
    output reg [3:0] dout;


    // 状态定义
    localparam IDLE = 2'b00;
    localparam COMPARE = 2'b01;

    reg [1:0] state;
    reg [15:0] data_reg[9:0];  // 数据锁存寄存器
    reg [3:0] index;  // 当前处理索引
    reg [3:0] max_index;  // 最大值索引
    reg [15:0] current_max;  // 当前最大值
    reg start;  // 启动比较标志
    integer i;
    // 状态机控制
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;
            valid <= 0;
            start <= 0;
            index <= 0;
            max_index <= 0;
            current_max <= 0;
            dout <= 0;
            for (i = 0; i < 10; i = i + 1) begin
                data_reg[i] <= 0;
            end

        end
        else begin
            case (state)
                IDLE: begin
                    valid <= 0;
                    dout <= 0;
                    if (en) begin  // 锁存数据
                        {data_reg[9], data_reg[8], data_reg[7], data_reg[6], data_reg[5], data_reg[4], data_reg[3], data_reg[2], data_reg[1], data_reg[0]} <= din;
                        state <= COMPARE;
                    end
                    else begin
                        state <= IDLE;
                    end
                end

                COMPARE: begin
                    if (index == 4'd9) begin  // 比较完成
                        valid <= 1;
                        state <= IDLE;
                        if ($signed(data_reg[index]) > $signed(current_max)) begin
                            dout <= index;
                        end
                        else begin
                            dout <= max_index;
                        end

                    end
                    else begin
                        // 有符号数比较逻辑
                        if (index == 4'd0) begin
                            current_max <= data_reg[0];
                            max_index <= 0;
                            index <= index + 1;
                        end
                        else begin
                            index <= index + 1;
                            if ($signed(data_reg[index]) > $signed(current_max)) begin
                                current_max <= data_reg[index];
                                max_index   <= index;
                            end
                            else begin
                                current_max <= current_max;
                                max_index   <= max_index;
                            end
                        end
                    end
                end
            endcase

        end
    end

endmodule  //max
