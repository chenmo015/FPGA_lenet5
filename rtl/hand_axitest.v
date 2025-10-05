`default_nettype none
module hand_axitest (
        clk,
        rst_n,
        net_en,
        num_out,
        finish
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire net_en;
    output wire [3:0] num_out;
    output wire finish;


    wire done;

    wire sram_din_wr;
    wire [9:0] sram_din_wraddr;
    wire [15:0] sram_din_din;
    // wire net_en;
    // wire finish;



    net net_inst (
            .clk(clk),
            .rst_n(rst_n),
            .en(net_en),
            .sram_din_wr(sram_din_wr),
            .sram_din_wraddr(sram_din_wraddr),
            .sram_din_din(sram_din_din),
            .num_out(num_out),
            .finish(finish)
        );

endmodule  //hand_top
