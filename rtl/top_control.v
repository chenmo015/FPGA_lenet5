`default_nettype none
module top_control (
        clk,
        rst_n,
        en,
        ht_sram_wraddr,
        sram_lstm2_wr,
        sram_lstm2_wraddr,

        mux31_top_sel,
        sram_din_rd,
        sram_din_rdaddr,
        sram_weight_rd,
        sram_weight_rdaddr,
        sram_bias_rd,
        sram_bias_rdaddr,
        pe_array_sel,

        sram_cnn1_wr,
        sram_cnn1_wraddr,
        sram_cnn1_rd,
        sram_cnn1_rdaddr,
        cnn_mux21_sel,
        sram_cnn2_wr,
        sram_cnn2_wraddr,

        period_cnt,
        data_cnt,
        cell_cnt,
        ht_sram_rd,
        ht_sram_rdaddr,
        sram_cnn2_rd,
        sram_cnn2_rdaddr,
        sram_lstm1_rd,
        sram_lstm1_rdaddr,
        lstm_mux31_sel,
        process_write,

        sram_lstm2_rd,
        sram_lstm2_rdaddr,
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
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;
    input wire [5:0] ht_sram_wraddr;
    input wire sram_lstm2_wr;
    input wire [5:0] sram_lstm2_wraddr;
    output reg [1:0] mux31_top_sel;
    output wire sram_din_rd;
    output wire [8:0] sram_din_rdaddr;
    output reg sram_weight_rd;
    output reg [15:0] sram_weight_rdaddr;
    output reg sram_bias_rd;
    output reg [3:0] sram_bias_rdaddr;
    output reg pe_array_sel;
    output wire sram_cnn1_wr;
    output wire [4 : 0] sram_cnn1_wraddr;
    output wire sram_cnn1_rd;
    output wire [$clog2(20*64)-1:0] sram_cnn1_rdaddr;
    output wire cnn_mux21_sel;
    output wire sram_cnn2_wr;
    output wire [5:0] sram_cnn2_wraddr;
    output wire [5:0] period_cnt;
    output wire [7:0] data_cnt;
    output wire [1:0] cell_cnt;
    output wire ht_sram_rd;
    output wire [5:0] ht_sram_rdaddr;
    output wire sram_cnn2_rd;
    output wire [$clog2(20*128)-1:0] sram_cnn2_rdaddr;
    output wire sram_lstm1_rd;
    output wire [$clog2(20*64)-1:0] sram_lstm1_rdaddr;
    output wire [1:0] lstm_mux31_sel;
    output wire process_write;
    output wire sram_lstm2_rd;
    output wire [5:0] sram_lstm2_rdaddr;
    output wire sram_dense1_wr;
    output wire sram_dense1_wraddr;
    output wire sram_dense1_rd;
    output wire [6:0] sram_dense1_rdaddr;
    output wire [1:0] mux31_dense_sel;
    output wire sram_dense2_wr;
    output wire sram_dense2_wraddr;
    output wire sram_dense2_rd;
    output wire [5:0] sram_dense2_rdaddr;
    output wire finish;

    reg [3:0] state;
    localparam IDLE = 4'b0000;
    localparam CNN = 4'b0001;
    localparam LSTM = 4'b0010;
    localparam DENSE = 4'b0011;


    // cnn_control信号
    reg cnn_en;
    wire cnn_sram_weight_rd;
    wire [8:0] cnn_sram_weight_rdaddr;
    wire cnn_pe_array_sel;
    wire cnn_sram_bias_rd;
    wire [3:0] cnn_sram_bias_rdaddr;
    wire cnn_finish;
    wire [3:0] cnn_state;

    // lstm_control信号
    reg lstm_en;
    wire lstm_sram_weight_rd;
    wire [$clog2(20*128)-1:0] lstm_sram_weight_rdaddr;
    wire lstm_pe_array_sel;
    wire lstm_sram_bias_rd;
    wire [3:0] lstm_sram_bias_rdaddr;
    wire lstm_finish;

    reg dense_en;
    wire dense_sram_weight_rd;
    wire [$clog2(20*128)-1:0] dense_sram_weight_rdaddr;
    wire dense_pe_array_sel;
    wire dense_sram_bias_rd;
    wire [3:0] dense_sram_bias_rdaddr;
    wire dense_finish;

    assign lstm_finish = sram_lstm2_wr && (sram_lstm2_wraddr == 63);

    assign finish=dense_finish;

    ///MARK:状态切换 各个层使能
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            state <= IDLE;
            cnn_en <= 0;
            lstm_en <= 0;
            dense_en <= 0;
        end
        else
        begin
            case (state)
                IDLE:
                begin
                    if (en)
                    begin
                        state  <= CNN;
                        cnn_en <= 1;
                    end
                    else
                    begin
                        state <= IDLE;
                    end
                end
                CNN:
                begin
                    cnn_en <= 0;
                    if (cnn_finish)
                    begin
                        state   <= LSTM;
                        lstm_en <= 1;
                    end
                    else
                    begin
                        state <= CNN;
                    end
                end
                LSTM:
                begin
                    lstm_en <= 0;
                    if (lstm_finish)
                    begin
                        state <= DENSE;
                        dense_en <= 1;
                    end
                    else
                    begin
                        state <= LSTM;
                    end
                end
                DENSE:
                begin
                    dense_en <= 0;
                    if (dense_finish)
                    begin
                        state <= IDLE;
                    end
                    else
                    begin
                        state <= DENSE;
                    end
                end
                default:
                begin
                    state <= IDLE;
                end
            endcase
        end
    end

    ///MARK:sram_weight读控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            CNN:
            begin
                sram_weight_rd     = cnn_sram_weight_rd;
                sram_weight_rdaddr = cnn_sram_weight_rdaddr;
            end
            LSTM:
            begin
                sram_weight_rd     = lstm_sram_weight_rd;
                sram_weight_rdaddr = lstm_sram_weight_rdaddr + 423;
            end
            DENSE:
            begin
                sram_weight_rd     = dense_sram_weight_rd;
                sram_weight_rdaddr = dense_sram_weight_rdaddr + 423 + 1280;
            end
            default:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
        endcase
    end
    ///MARK:mux31_top_sel控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                mux31_top_sel = 0;
            end
            CNN:
            begin
                mux31_top_sel = 0;
            end
            LSTM:
            begin
                mux31_top_sel = 1;
            end
            DENSE:
            begin
                mux31_top_sel = 2;
            end
            default:
            begin
                mux31_top_sel = 0;
            end
        endcase
    end
    ///MARK:sram_bias读控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
            CNN:
            begin
                sram_bias_rd     = cnn_sram_bias_rd;
                sram_bias_rdaddr = cnn_sram_bias_rdaddr;
            end
            LSTM:
            begin
                sram_bias_rd     = lstm_sram_bias_rd;
                sram_bias_rdaddr = lstm_sram_bias_rdaddr + 3;
            end
            DENSE:
            begin
                sram_bias_rd     = lstm_sram_bias_rd;
                sram_bias_rdaddr = lstm_sram_bias_rdaddr + 3 + 8;
            end
            default:
            begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
        endcase
    end

    ///MARK:pe_array_sel控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                pe_array_sel = 0;
            end
            CNN:
            begin
                pe_array_sel = cnn_pe_array_sel;
            end
            LSTM:
            begin
                pe_array_sel = lstm_pe_array_sel;
            end
            DENSE:
            begin
                pe_array_sel = dense_pe_array_sel;
            end
            default:
            begin
                pe_array_sel = 0;
            end
        endcase
    end
    cnn_control cnn_control_inst (
                    .clk  (clk),
                    .rst_n(rst_n),
                    .en   (cnn_en),

                    .sram_din_rd       (sram_din_rd),
                    .sram_din_rdaddr   (sram_din_rdaddr),
                    .sram_weight_rd    (cnn_sram_weight_rd),
                    .sram_weight_rdaddr(cnn_sram_weight_rdaddr),
                    .pe_array_sel      (cnn_pe_array_sel),
                    .sram_bias_rd      (cnn_sram_bias_rd),
                    .sram_bias_rdaddr  (cnn_sram_bias_rdaddr),
                    .sram_cnn1_wr      (sram_cnn1_wr),
                    .sram_cnn1_wraddr  (sram_cnn1_wraddr),
                    .sram_cnn1_rd      (sram_cnn1_rd),
                    .sram_cnn1_rdaddr  (sram_cnn1_rdaddr),
                    .cnn_mux21_sel     (cnn_mux21_sel),
                    .sram_cnn2_wr      (sram_cnn2_wr),
                    .sram_cnn2_wraddr  (sram_cnn2_wraddr),
                    .finish            (cnn_finish),
                    .state             (cnn_state)
                );

    lstm_control u_lstm_control (
                     .clk           (clk),
                     .rst_n         (rst_n),
                     .en            (lstm_en),
                     .ht_sram_wraddr(ht_sram_wraddr),

                     .period_cnt        (period_cnt),
                     .data_cnt          (data_cnt),
                     .cell_cnt          (cell_cnt),
                     .ht_sram_rd        (ht_sram_rd),
                     .ht_sram_rdaddr    (ht_sram_rdaddr),
                     .sram_weight_rd    (lstm_sram_weight_rd),
                     .sram_weight_rdaddr(lstm_sram_weight_rdaddr),
                     .pe_array_sel      (lstm_pe_array_sel),
                     .sram_bias_rd      (lstm_sram_bias_rd),
                     .sram_bias_rdaddr  (lstm_sram_bias_rdaddr),
                     .sram_cnn2_rd      (sram_cnn2_rd),
                     .sram_cnn2_rdaddr  (sram_cnn2_rdaddr),
                     .sram_lstm1_rd     (sram_lstm1_rd),
                     .sram_lstm1_rdaddr (sram_lstm1_rdaddr),
                     .lstm_mux31_sel    (lstm_mux31_sel),
                     .process_write     (process_write)
                 );

    dense_control u_dense_control (
                      .clk  (clk),
                      .rst_n(rst_n),
                      .en   (dense_en),

                      .sram_lstm2_rd     (sram_lstm2_rd),
                      .sram_lstm2_rdaddr (sram_lstm2_rdaddr),
                      .sram_weight_rd    (dense_sram_weight_rd),
                      .sram_weight_rdaddr(dense_sram_weight_rdaddr),
                      .pe_array_sel      (dense_pe_array_sel),
                      .sram_bias_rd      (dense_sram_bias_rd),
                      .sram_bias_rdaddr  (dense_sram_bias_rdaddr),
                      .sram_dense1_wr    (sram_dense1_wr),
                      .sram_dense1_wraddr(sram_dense1_wraddr),
                      .sram_dense1_rd    (sram_dense1_rd),
                      .sram_dense1_rdaddr(sram_dense1_rdaddr),
                      .mux31_dense_sel   (mux31_dense_sel),
                      .sram_dense2_wr    (sram_dense2_wr),
                      .sram_dense2_wraddr(sram_dense2_wraddr),
                      .sram_dense2_rd    (sram_dense2_rd),
                      .sram_dense2_rdaddr(sram_dense2_rdaddr),
                      .finish            (dense_finish)
                  );
endmodule  //top_control
