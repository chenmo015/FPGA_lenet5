//四个最大池化
module pooling_array (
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
    input wire [16*16-1:0]rule_data_in;
    output wire [16*16-1:0]out_data;
    output wire valid;

    wire [15:0]temp_valid;
    assign valid=temp_valid[0];
    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1)
        begin : inst
            pooling  u_pooling (
                         .clk(clk),
                         .rst_n(rst_n),
                         .en(en),
                         .rule_data_en(rule_data_en),
                         .rule_data_in(rule_data_in[16*i+15:16*i]),
                         .out_data(out_data[16*i+15:16*i]),
                         .valid(temp_valid[i])
                     );
        end
    endgenerate
endmodule //pooling_rulu
