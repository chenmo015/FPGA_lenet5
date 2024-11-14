//四个最大池化加rulu实现
module pooling_rulu (
        clk,
        rst_n,
        en,
        pool_data_en,
        pool_cnt_in,
        pool_data_in,
        out_data,
        valid
    );
    input wire clk;  //!系统时钟
    input wire rst_n;  //!复位
    input wire en;  //!高电平有效
    input wire pool_data_en;
    input wire [1:0]pool_cnt_in;
    input wire [15:0]pool_data_in;
    output reg [15:0]out_data;
    output wire valid;

    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n)
        begin
            out_data<=0;
        end
        else
        begin
            if(!en)
            begin
                out_data<=0;
            end
            else
            begin
                if(pool_data_en)
                begin
                    if(pool_cnt_in==0)
                    begin
                        if(pool_data_in[15]==1)
                        begin
                            out_data<=0;
                        end
                        else
                        begin
                            out_data<=pool_data_in;
                        end
                    end
                    else
                    begin
                        if(pool_data_in[15]==1)
                        begin
                            out_data<=out_data;
                        end
                        else
                        begin
                            if(pool_data_in>out_data)
                            begin
                                out_data<=pool_data_in;
                            end
                            else
                            begin
                                out_data<=out_data;
                            end
                        end
                    end
                end
                else
                begin
                    out_data<=out_data;
                end
            end
        end
    end

endmodule //pooling_rulu
