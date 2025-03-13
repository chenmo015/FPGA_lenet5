//四个最大池化
module pooling (
        clk,
        rst_n,
        en,
        rule_data_en,
        rule_data_in,
        out_data,
        valid
    );
    input wire clk;  //!系统时钟
    input wire rst_n;  //!复位
    input wire en;  //!高电平有效
    input wire rule_data_en;
    input wire [15:0] rule_data_in;
    output reg [15:0] out_data;
    output wire valid;
    reg [1:0] pool_cnt;
    reg [15:0] temp_reg;


    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pool_cnt <= 0;
        end
        else begin
            if (!en) begin
                pool_cnt <= 0;
            end
            else begin
                if (rule_data_en) begin
                    pool_cnt <= pool_cnt + 1;
                end
                else begin
                    pool_cnt <= pool_cnt;
                end
            end
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            temp_reg <= 0;
        end
        else begin
            if (!en) begin
                temp_reg <= 0;
            end
            else begin
                if (rule_data_en) begin
                    if (pool_cnt == 0) begin
                        temp_reg <= rule_data_in;
                    end
                    else begin
                        if ((pool_cnt == 1) || (pool_cnt == 2)) begin
                            if (temp_reg > rule_data_in) begin
                                temp_reg <= temp_reg;
                            end
                            else begin
                                temp_reg <= rule_data_in;
                            end
                        end
                        else begin
                            temp_reg <= temp_reg;
                        end
                    end
                end
                else begin
                    temp_reg <= temp_reg;
                end
            end
        end
    end

    assign valid = (pool_cnt == 3) && rule_data_en;
    always @(*) begin
        if (valid) begin
            if (temp_reg > rule_data_in) begin
                out_data = temp_reg;
            end
            else begin
                out_data = rule_data_in;
            end
        end
        else begin
            out_data = 0;
        end
    end
endmodule  //pooling_rulu
