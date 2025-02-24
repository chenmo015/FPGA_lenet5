module dense_control (
        clk,
        rst_n,
        en,
        sram_lstm2_rd,
        sram_lstm2_rdaddr,
        sram_weight_rd,
        sram_weight_rdaddr,
        pe_array_sel,
        sram_bias_rd,
        sram_bias_rdaddr,
        sram_dense1_wr,
        sram_dense1_wraddr,
        sram_dense1_rd,
        sram_dense1_rdaddr,
        mux31_dense_sel,
        sram_dense2_wr,
        sram_dense2_wraddr,
        sram_dense2_rd,
        sram_dense2_rdaddr,
        finish
    );
    input wire clk;
    input wire rst_n;
    input wire en;
    output reg sram_lstm2_rd;
    output reg [5:0] sram_lstm2_rdaddr;
    output reg sram_weight_rd;
    output reg [$clog2(20*128)-1:0] sram_weight_rdaddr;
    output reg pe_array_sel;
    output reg sram_bias_rd;
    output reg [3:0] sram_bias_rdaddr;
    output reg sram_dense1_wr;
    output reg sram_dense1_wraddr;
    output reg sram_dense1_rd;
    output reg [6:0]sram_dense1_rdaddr;
    output reg [1:0]mux31_dense_sel;
    output reg sram_dense2_wr;
    output reg sram_dense2_wraddr;
    output reg sram_dense2_rd;
    output reg [5:0]sram_dense2_rdaddr;
    output reg finish;

    reg [6:0] data_cnt;

    reg [3:0] state;
    localparam IDLE = 4'd0;
    localparam D11_PREPARE = 4'd1;
    localparam D11_CALCULATE = 4'd2;
    localparam D11_FINISH = 4'd3;
    localparam D12_PREPARE = 4'd4;
    localparam D12_CALCULATE = 4'd5;
    localparam D12_FINISH = 4'd6;

    localparam D2_PREPARE = 4'd7;
    localparam D2_CALCULATE = 4'd8;
    localparam D2_FINISH = 4'd9;

    localparam D3_PREPARE = 4'd10;
    localparam D3_CALCULATE = 4'd11;
    localparam D3_FINISH = 4'd12;

    ///MARK:状态切换 data_cnt计数器
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            state    <= IDLE;
            data_cnt <= 0;
            finish<=0;
        end
        else
        begin
            case (state)
                IDLE:
                begin
                    finish<=0;
                    data_cnt <= 0;
                    if (en)
                    begin
                        state <= D11_PREPARE;
                    end
                    else
                    begin
                        state <= IDLE;
                    end
                end
                D11_PREPARE:
                begin
                    state    <= D11_CALCULATE;
                    data_cnt <= data_cnt + 1;
                end
                D11_CALCULATE:
                begin
                    if (data_cnt < 63)
                    begin
                        data_cnt <= data_cnt + 1;
                        state    <= D11_CALCULATE;
                    end
                    else
                    begin
                        data_cnt <= 0;
                        state    <= D11_FINISH;
                    end
                end
                D11_FINISH:
                begin
                    data_cnt <= 0;
                    state    <= D12_PREPARE;
                end
                D12_PREPARE:
                begin
                    state    <= D12_CALCULATE;
                    data_cnt <= data_cnt + 1;
                end
                D12_CALCULATE:
                begin
                    if (data_cnt < 63)
                    begin
                        data_cnt <= data_cnt + 1;
                        state    <= D12_CALCULATE;
                    end
                    else
                    begin
                        data_cnt <= 0;
                        state    <= D12_FINISH;
                    end
                end
                D12_FINISH:
                begin
                    data_cnt <= 0;
                    state    <= D2_PREPARE;
                end
                D2_PREPARE:
                begin
                    state    <= D2_CALCULATE;
                    data_cnt <= data_cnt + 1;
                end
                D2_CALCULATE:
                begin
                    if (data_cnt < 127)
                    begin
                        data_cnt <= data_cnt + 1;
                        state    <= D2_CALCULATE;
                    end
                    else
                    begin
                        data_cnt <= 0;
                        state    <= D2_FINISH;
                    end
                end
                D2_FINISH:
                begin
                    data_cnt <= 0;
                    state    <= D3_PREPARE;
                end
                D3_PREPARE:
                begin
                    state    <= D3_CALCULATE;
                    data_cnt <= data_cnt + 1;
                end
                D3_CALCULATE:
                begin
                    if (data_cnt < 63)
                    begin
                        data_cnt <= data_cnt + 1;
                        state    <= D3_CALCULATE;
                    end
                    else
                    begin
                        data_cnt <= 0;
                        state    <= D3_FINISH;
                    end
                end
                D3_FINISH:
                begin
                    data_cnt <= 0;
                    state    <= IDLE;
                    finish<=1;
                end
                default:
                begin
                    state <= IDLE;
                end
            endcase
        end
    end


    ///MARK:sram_lstm2读控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                sram_lstm2_rd     = 0;
                sram_lstm2_rdaddr = 0;
            end
            D11_PREPARE:
            begin
                sram_lstm2_rd     = 1;
                sram_lstm2_rdaddr = data_cnt;
            end
            D11_CALCULATE:
            begin
                sram_lstm2_rd     = 1;
                sram_lstm2_rdaddr = data_cnt;
            end
            D11_FINISH:
            begin
                sram_lstm2_rd     = 0;
                sram_lstm2_rdaddr = 0;
            end
            D12_PREPARE:
            begin
                sram_lstm2_rd     = 1;
                sram_lstm2_rdaddr = data_cnt;
            end
            D12_CALCULATE:
            begin
                sram_lstm2_rd     = 1;
                sram_lstm2_rdaddr = data_cnt;
            end
            D12_FINISH:
            begin
                sram_lstm2_rd     = 0;
                sram_lstm2_rdaddr = 0;
            end
            default:
            begin
                sram_lstm2_rd     = 0;
                sram_lstm2_rdaddr = 0;
            end
        endcase
    end

    ///MARK:sram_weight控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            D11_PREPARE:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = data_cnt;
            end
            D11_CALCULATE:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = data_cnt;
            end
            D11_FINISH:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            D12_PREPARE:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 64 + data_cnt;
            end
            D12_CALCULATE:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 64 + data_cnt;
            end
            D12_FINISH:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            D2_PREPARE:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 128 + data_cnt;
            end
            D2_CALCULATE:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 128 + data_cnt;
            end
            D2_FINISH:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            D3_PREPARE:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 256 + data_cnt;
            end
            D3_CALCULATE:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 256 + data_cnt;
            end
            D3_FINISH:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            default:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
        endcase
    end

    ///MARK:sram_bias控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
            D11_PREPARE:
            begin
                sram_bias_rd     = 1;
                sram_bias_rdaddr = 0;
            end
            D12_PREPARE:
            begin
                sram_bias_rd     = 1;
                sram_bias_rdaddr = 1;
            end
            D2_PREPARE:
            begin
                sram_bias_rd     = 1;
                sram_bias_rdaddr = 2;
            end
            D3_PREPARE:
            begin
                sram_bias_rd     = 1;
                sram_bias_rdaddr = 3;
            end
            default:
            begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
        endcase
    end
    ///MARK:pe_array_sel控制
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            pe_array_sel <= 0;
        end
        else
        begin
            case (state)
                IDLE:
                begin
                    pe_array_sel <= 0;
                end
                D11_PREPARE:
                begin
                    pe_array_sel <= 1;
                end
                D12_PREPARE:
                begin
                    pe_array_sel <= 1;
                end
                D2_PREPARE:
                begin
                    pe_array_sel <= 1;
                end
                D3_PREPARE:
                begin
                    pe_array_sel <= 1;
                end
                default:
                begin
                    pe_array_sel <= 0;
                end
            endcase
        end
    end

    ///MARK:sram_dense1写控制
    always @(*)
    begin
        case (state)
            D11_FINISH:
            begin
                sram_dense1_wr     = 1;
                sram_dense1_wraddr = 0;
            end
            D12_FINISH:
            begin
                sram_dense1_wr     = 1;
                sram_dense1_wraddr = 1;
            end
            default:
            begin
                sram_dense1_wr     = 0;
                sram_dense1_wraddr = 0;
            end
        endcase
    end

    ///MARK:sram_dense1读控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                sram_dense1_rd     = 0;
                sram_dense1_rdaddr = 0;
            end
            D2_PREPARE:
            begin
                sram_dense1_rd     = 1;
                sram_dense1_rdaddr = data_cnt;
            end
            D2_CALCULATE:
            begin
                sram_dense1_rd     = 1;
                sram_dense1_rdaddr = data_cnt;
            end
            D2_FINISH:
            begin
                sram_dense1_rd     = 0;
                sram_dense1_rdaddr = 0;
            end
            default:
            begin
                sram_dense1_rd     = 0;
                sram_dense1_rdaddr = 0;
            end
        endcase
    end

    ///MARK:mux31_dense_sel控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                mux31_dense_sel=0;
            end
            D11_PREPARE:
            begin
                mux31_dense_sel=0;
            end
            D11_CALCULATE:
            begin
                mux31_dense_sel=0;
            end
            D11_FINISH:
            begin
                mux31_dense_sel=0;
            end
            D12_PREPARE:
            begin
                mux31_dense_sel=0;
            end
            D12_CALCULATE:
            begin
                mux31_dense_sel=0;
            end
            D12_FINISH:
            begin
                mux31_dense_sel=1;
            end
            D2_PREPARE:
            begin
                mux31_dense_sel=1;
            end
            D2_CALCULATE:
            begin
                mux31_dense_sel=1;
            end
            D2_FINISH:
            begin
                mux31_dense_sel=2;
            end
            D3_PREPARE:
            begin
                mux31_dense_sel=2;
            end
            D3_CALCULATE:
            begin
                mux31_dense_sel=2;
            end
            D3_FINISH:
            begin
                mux31_dense_sel=0;
            end
            default:
            begin
                mux31_dense_sel=0;
            end
        endcase
    end

    ///MARK:sram_dense2写控制
    always @(*)
    begin
        case (state)
            D2_FINISH:
            begin
                sram_dense2_wr     = 1;
                sram_dense2_wraddr =0;
            end
            default:
            begin
                sram_dense2_wr     = 0;
                sram_dense2_wraddr = 0;
            end
        endcase
    end

    ///MARK:sram_dense2读控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                sram_dense2_rd     = 0;
                sram_dense2_rdaddr = 0;
            end
            D3_PREPARE:
            begin
                sram_dense2_rd     = 1;
                sram_dense2_rdaddr = data_cnt;
            end
            D3_CALCULATE:
            begin
                sram_dense2_rd     = 1;
                sram_dense2_rdaddr = data_cnt;
            end
            D3_FINISH:
            begin
                sram_dense2_rd     = 0;
                sram_dense2_rdaddr = 0;
            end
            default:
            begin
                sram_dense2_rd     = 0;
                sram_dense2_rdaddr = 0;
            end
        endcase
    end
endmodule  //dense_control_test
