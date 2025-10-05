`default_nettype none
module net_control (
        clk,
        rst_n,
        en,
        pooling_data_valid,
        sram_din_rd,
        sram_din_rdaddr,
        sram_weight_rd,
        sram_weight_rdaddr,
        sram_bias_rd,
        sram_bias_rdaddr,
        pooling_array_en,
        rule_data_en,
        sram_cnn1_wr,
        sram_cnn1_wraddr,
        sram_cnn1_rd,
        sram_cnn1_rdaddr,
        mux21_cnn_sel,
        sram_cnn2_wr,
        sram_cnn2_wraddr,
        sram_cnn2_rd,
        sram_cnn2_rdaddr,
        sram_dense1_wr,
        sram_dense1_wraddr,
        sram_dense1_rd,
        sram_dense1_rdaddr,
        mux21_dense_sel,
        pe_array_sel,
        mux21_top_sel,
        finish
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;
    input wire pooling_data_valid;
    output wire sram_din_rd;
    output wire [9:0] sram_din_rdaddr;
    output reg sram_weight_rd;
    output reg [9:0] sram_weight_rdaddr;
    output reg sram_bias_rd;
    output reg [1:0] sram_bias_rdaddr;
    output wire pooling_array_en;
    output wire rule_data_en;
    output wire sram_cnn1_wr;
    output wire [$clog2(12*12)-1 : 0] sram_cnn1_wraddr;
    output wire sram_cnn1_rd;
    output wire [$clog2(12*12*16):0] sram_cnn1_rdaddr;
    output wire mux21_cnn_sel;
    output wire sram_cnn2_wr;
    output wire [3:0] sram_cnn2_wraddr;
    output wire sram_cnn2_rd;
    output wire [7:0] sram_cnn2_rdaddr;
    output wire sram_dense1_wr;
    output wire sram_dense1_wraddr;
    output wire sram_dense1_rd;
    output wire [3:0] sram_dense1_rdaddr;
    output wire mux21_dense_sel;
    output reg  pe_array_sel;
    output reg mux21_top_sel;
    output wire finish;



    reg [3:0] state;
    localparam IDLE = 4'b0000;              //空闲状态
    localparam CNN = 4'b0001;               //卷积层
    localparam LSTM = 4'b0010;              
    localparam DENSE = 4'b0011;             //全连接层


    // cnn_control信号
    reg cnn_en;
    wire cnn_sram_weight_rd;
    wire [9:0] cnn_sram_weight_rdaddr;
    wire cnn_pe_array_sel;
    wire cnn_sram_bias_rd;
    wire [1:0] cnn_sram_bias_rdaddr;
    wire cnn_finish;



    // dense_control信号
    reg dense_en;
    wire dense_sram_weight_rd;
    wire [9:0] dense_sram_weight_rdaddr;
    wire dense_pe_array_sel;
    wire dense_sram_bias_rd;
    wire [1:0] dense_sram_bias_rdaddr;
    wire dense_finish;


    assign finish = dense_finish;

    ///MARK:状态切换 各个层使能
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;                      //cnn_en和dense_en都是脉冲信号
            cnn_en <= 0;
            dense_en <= 0;
        end
        else begin
            case (state)
                IDLE: begin
                    if (en) begin
                        state  <= CNN;
                        cnn_en <= 1;
                    end
                    else begin
                        state <= IDLE;
                        cnn_en <= 0;
                    end
                end
                CNN: begin
                    cnn_en <= 0;
                    if (cnn_finish) begin
                        state <= DENSE;
                        dense_en <= 1;
                    end
                    else begin
                        state <= CNN;
                    end
                end
                DENSE: begin
                    dense_en <= 0;
                    if (dense_finish) begin
                        state <= IDLE;
                    end
                    else begin
                        state <= DENSE;
                    end
                end
                default: begin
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
            DENSE:
            begin
                sram_weight_rd     = dense_sram_weight_rd;
                sram_weight_rdaddr = dense_sram_weight_rdaddr + 425;        //全连接层的权重地址在偏移量的基础上加上425，因为425*16=6400，卷积层共需要6400个权重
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
                mux21_top_sel = 0;
            end
            CNN:
            begin
                mux21_top_sel = 0;
            end
            DENSE:
            begin
                mux21_top_sel = 1;
            end
            default:
            begin
                mux21_top_sel = 0;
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
            DENSE:
            begin
                sram_bias_rd     = dense_sram_bias_rd;
                sram_bias_rdaddr = dense_sram_bias_rdaddr + 2;              //全连接层的偏置地址要加上2，因为2*16=32，卷积层共需要32个偏置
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

    cnn_control u_cnn_control (
                    .clk               (clk),
                    .rst_n             (rst_n),
                    .en                (cnn_en),
                    .pooling_data_valid(pooling_data_valid),

                    .sram_din_rd       (sram_din_rd),
                    .sram_din_rdaddr   (sram_din_rdaddr),
                    .sram_weight_rd    (cnn_sram_weight_rd),
                    .sram_weight_rdaddr(cnn_sram_weight_rdaddr),
                    .pe_array_sel      (cnn_pe_array_sel),
                    .sram_bias_rd      (cnn_sram_bias_rd),
                    .sram_bias_rdaddr  (cnn_sram_bias_rdaddr),
                    .pooling_array_en  (pooling_array_en),
                    .rule_data_en      (rule_data_en),
                    .sram_cnn1_wr      (sram_cnn1_wr),
                    .sram_cnn1_wraddr  (sram_cnn1_wraddr),
                    .sram_cnn1_rd      (sram_cnn1_rd),
                    .sram_cnn1_rdaddr  (sram_cnn1_rdaddr),
                    .mux21_cnn_sel     (mux21_cnn_sel),
                    .sram_cnn2_wr      (sram_cnn2_wr),
                    .sram_cnn2_wraddr  (sram_cnn2_wraddr),
                    .finish            (cnn_finish)
                );

    dense_control u_dense_control (
                      .clk  (clk),
                      .rst_n(rst_n),
                      .en   (dense_en),

                      .sram_cnn2_rd      (sram_cnn2_rd),
                      .sram_cnn2_rdaddr  (sram_cnn2_rdaddr),
                      .sram_weight_rd    (dense_sram_weight_rd),
                      .sram_weight_rdaddr(dense_sram_weight_rdaddr),
                      .pe_array_sel      (dense_pe_array_sel),
                      .sram_bias_rd      (dense_sram_bias_rd),
                      .sram_bias_rdaddr  (dense_sram_bias_rdaddr),
                      .sram_dense1_wr    (sram_dense1_wr),
                      .sram_dense1_wraddr(sram_dense1_wraddr),
                      .sram_dense1_rd    (sram_dense1_rd),
                      .sram_dense1_rdaddr(sram_dense1_rdaddr),
                      .mux21_dense_sel   (mux21_dense_sel),
                      .finish            (dense_finish)
                  );


endmodule  //top_control
