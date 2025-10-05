module ASCLL_transmit(
    data_in,
    data_out
);
    input [4:0]data_in;
    output reg [7:0]data_out;

    always @(*) begin
        case (data_in)
            5'd0: data_out = 8'h30; // '0'
            5'd1: data_out = 8'h31; // '1'
            5'd2: data_out = 8'h32; // '2'
            5'd3: data_out = 8'h33; // '3'
            5'd4: data_out = 8'h34; // '4'
            5'd5: data_out = 8'h35; // '5'
            5'd6: data_out = 8'h36; // '6'
            5'd7: data_out = 8'h37; // '7'
            5'd8: data_out = 8'h38; // '8'
            5'd9: data_out = 8'h39; // '9'
            default: data_out = 8'h20; // Space for invalid input
        endcase
    end

endmodule