`default_nettype none
module top_sim (
        clk,
        rst_n,
        en,
        din_bias,
        out,
        finish
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;
    input wire [3:0]din_bias;
    output wire [15:0] out;
    output wire finish;

    // sram_din信号
    wire sram_din_wr;
    wire [7 : 0] sram_din_wraddr;
    wire [31 : 0] sram_din_din;
    wire sram_din_rd;
    wire [8:0] sram_din_rdaddr;
    wire [15 : 0] sram_din_dout;

    // sram_weight信号
    wire sram_weight_wr;
    wire [15:0] sram_weight_wraddr;
    wire [31:0] sram_weight_din;
    wire sram_weight_rd;
    wire [10:0] sram_weight_rdaddr;
    wire [64*16-1 : 0] sram_weight_dout;

    // sram_bias信号
    wire sram_bias_wr;
    wire [8:0] sram_bias_wraddr;
    wire [32-1:0] sram_bias_din;
    wire sram_bias_rd;
    wire [3:0] sram_bias_rdaddr;
    wire [64*16-1:0] sram_bias_dout;

    // sram_cnn1信号
    wire sram_cnn1_wr;
    wire [4 : 0] sram_cnn1_wraddr;
    wire sram_cnn1_rd;
    wire [$clog2(20*64)-1:0] sram_cnn1_rdaddr;
    wire [15 : 0] sram_cnn1_dout;

    // sram_cnn2信号
    wire sram_cnn2_wr;
    wire [5 : 0] sram_cnn2_wraddr;
    wire sram_cnn2_rd;
    wire [$clog2(20*128)-1:0] sram_cnn2_rdaddr;
    wire [15 : 0] sram_cnn2_dout;

    // lsmt fifo信号

    wire [15:0] it_fifo_data;
    wire [15:0] gt_fifo_data;
    wire [15:0] ft_fifo_data;
    wire [15:0] ot_fifo_data;

    wire it_fifo_wr;
    wire [15:0] it_fifo_din;
    wire it_fifo_rd;
    wire [15:0] it_fifo_dout;
    wire it_fifo_full;
    wire it_fifo_empty;

    wire ft_fifo_wr;
    wire [15:0] ft_fifo_din;
    wire ft_fifo_rd;
    wire [15:0] ft_fifo_dout;
    wire ft_fifo_full;
    wire ft_fifo_empty;

    wire ot_fifo_wr;
    wire [15:0] ot_fifo_din;
    wire ot_fifo_rd;
    wire [15:0] ot_fifo_dout;
    wire ot_fifo_full;
    wire ot_fifo_empty;

    wire gt_fifo_wr;
    wire [15:0] gt_fifo_din;
    wire gt_fifo_rd;
    wire [15:0] gt_fifo_dout;
    wire gt_fifo_full;
    wire gt_fifo_empty;

    // lstm ht_sram信号
    wire ht_sram_wr;
    wire ht_sram_rd;
    wire [15:0] ht_sram_dout;
    wire [5:0] ht_sram_wraddr;
    wire [5:0] ht_sram_rdaddr;

    // sram_lstm1信号
    wire sram_lstm1_wr;
    wire [10 : 0] sram_lstm1_wraddr;
    wire sram_lstm1_rd;
    wire [10:0] sram_lstm1_rdaddr;
    wire [16-1 : 0] sram_lstm1_dout;

    // sram_lstm2信号
    wire sram_lstm2_wr;
    wire [5 : 0] sram_lstm2_wraddr;
    wire             sram_lstm2_rd;
    wire [      5:0] sram_lstm2_rdaddr;
    wire [   15 : 0] sram_lstm2_dout;

    // sram_dense1信号
    wire sram_dense1_wr;
    wire sram_dense1_wraddr;
    wire sram_dense1_rd;
    wire [6:0] sram_dense1_rdaddr;
    wire [15:0] sram_dense1_dout;

    // sram_dense2信号
    wire sram_dense2_wr;
    wire sram_dense2_wraddr;
    wire sram_dense2_rd;
    wire [5:0] sram_dense2_rdaddr;
    wire [15:0] sram_dense2_dout;

    // lstm_control信号
    wire [5:0] period_cnt;
    wire [7:0] data_cnt;
    wire [1:0] cell_cnt;
    wire process_write;

    wire [15:0] element_wise_dout;
    wire [5:0] element_wr;
    wire [5:0] element_wr_addr;

    // cnn_mux31信号
    wire cnn_mux21_sel;
    wire [15:0] cnn_mux21_dout;
    // lstm_mux31信号
    wire [1:0] lstm_mux31_sel;
    wire [15:0] lstm_mux31_dout;
    // dense_mux31信号
    wire [1:0] mux31_dense_sel;
    wire [15:0] mux31_dense_dout;
    // mux31_top信号
    wire [1:0] mux31_top_sel;
    wire [15:0] mux31_top_dout;
    // pe_array信号
    wire pe_array_sel;
    wire [64*16-1:0] pe_array_dout;

    // relu_array信号
    wire [64*16-1:0] relu_array_dout;

    assign out = relu_array_dout[15:0];

    ///MARK:top_control
    //整体调度
    //真正的大脑
    top_control u_top_control (
                    .clk              (clk),
                    .rst_n            (rst_n),
                    .en               (en),
                    .ht_sram_wraddr   (ht_sram_wraddr),
                    .sram_lstm2_wr    (sram_lstm2_wr),
                    .sram_lstm2_wraddr(sram_lstm2_wraddr),

                    .mux31_top_sel     (mux31_top_sel),
                    .sram_din_rd       (sram_din_rd),
                    .sram_din_rdaddr   (sram_din_rdaddr),
                    .sram_weight_rd    (sram_weight_rd),
                    .sram_weight_rdaddr(sram_weight_rdaddr),
                    .sram_bias_rd      (sram_bias_rd),
                    .sram_bias_rdaddr  (sram_bias_rdaddr),
                    .pe_array_sel      (pe_array_sel),
                    .sram_cnn1_wr      (sram_cnn1_wr),
                    .sram_cnn1_wraddr  (sram_cnn1_wraddr),
                    .sram_cnn1_rd      (sram_cnn1_rd),
                    .sram_cnn1_rdaddr  (sram_cnn1_rdaddr),
                    .cnn_mux21_sel     (cnn_mux21_sel),
                    .sram_cnn2_wr      (sram_cnn2_wr),
                    .sram_cnn2_wraddr  (sram_cnn2_wraddr),
                    .period_cnt        (period_cnt),
                    .data_cnt          (data_cnt),
                    .cell_cnt          (cell_cnt),
                    .ht_sram_rd        (ht_sram_rd),
                    .ht_sram_rdaddr    (ht_sram_rdaddr),
                    .sram_cnn2_rd      (sram_cnn2_rd),
                    .sram_cnn2_rdaddr  (sram_cnn2_rdaddr),
                    .sram_lstm1_rd     (sram_lstm1_rd),
                    .sram_lstm1_rdaddr (sram_lstm1_rdaddr),
                    .lstm_mux31_sel    (lstm_mux31_sel),
                    .process_write     (process_write),
                    .sram_lstm2_rd     (sram_lstm2_rd),
                    .sram_lstm2_rdaddr (sram_lstm2_rdaddr),
                    .sram_dense1_wr    (sram_dense1_wr),
                    .sram_dense1_wraddr(sram_dense1_wraddr),
                    .sram_dense1_rd    (sram_dense1_rd),
                    .sram_dense1_rdaddr(sram_dense1_rdaddr),
                    .mux31_dense_sel   (mux31_dense_sel),
                    .sram_dense2_wr    (sram_dense2_wr),
                    .sram_dense2_wraddr(sram_dense2_wraddr),
                    .sram_dense2_rd    (sram_dense2_rd),
                    .sram_dense2_rdaddr(sram_dense2_rdaddr),
                    .finish(finish)
                );
    lstm_element_wise lstm_element_wise_inst (
                          .clk              (clk),
                          .rst_n            (rst_n),
                          .it_fifo_full     (it_fifo_full),
                          .ft_fifo_full     (ft_fifo_full),
                          .ot_fifo_full     (ot_fifo_full),
                          .gt_fifo_full     (gt_fifo_full),
                          .it_fifo_empty    (it_fifo_empty),
                          .ft_fifo_empty    (ft_fifo_empty),
                          .ot_fifo_empty    (ot_fifo_empty),
                          .gt_fifo_empty    (gt_fifo_empty),
                          .it_fifo_dout     (it_fifo_dout),
                          .ft_fifo_dout     (ft_fifo_dout),
                          .ot_fifo_dout     (ot_fifo_dout),
                          .gt_fifo_dout     (gt_fifo_dout),
                          .special_flag     (period_cnt == 0 || period_cnt == 20),
                          .it_fifo_rd       (it_fifo_rd),
                          .ft_fifo_rd       (ft_fifo_rd),
                          .ot_fifo_rd       (ot_fifo_rd),
                          .gt_fifo_rd       (gt_fifo_rd),
                          .element_wise_dout(element_wise_dout),
                          .sram_wr          (element_wr),
                          .sram_wraddr      (element_wr_addr)
                      );
    ///MARK:sram_din
    //输入数据存储
    //只因为存储的是输入数据而占用了高贵的bram资源是否值得
    sram_din_sim sram_din_sim_inst (
                 .clk    (clk),
                 .rst_n  (rst_n),
                 .wr_en  (sram_din_wr),
                 .wr_addr(sram_din_wraddr),
                 .din    (sram_din_rd),
                 .rd_en  (sram_din_rd),
                 .rd_addr(sram_din_rdaddr+din_bias*20*13),
                 .dout   (sram_din_dout)
             );
    ///MARK:sram_weight
    //权重数据存储
    //面对巨量的权重数据同时1：32的输入输出位宽比确实是一种无奈的妥协
    sram_weight sram_weight_inst (
                    .clk    (clk),
                    .rst_n  (rst_n),
                    .wr_en  (sram_weight_wr),
                    .wr_addr(sram_weight_wraddr),
                    .din    (sram_weight_din),
                    .rd_en  (sram_weight_rd),
                    .rd_addr(sram_weight_rdaddr),
                    .dout   (sram_weight_dout)
                );
    ///MARK:sram_bias
    //偏置数据存储
    //虽然读写远不如权重sram频繁，其作用远不能小看
    sram_bias sram_bias_inst (
                  .clk    (clk),
                  .rst_n  (rst_n),
                  .wr_en  (sram_bias_wr),
                  .wr_addr(sram_bias_wraddr),
                  .din    (sram_bias_din),
                  .rd_en  (sram_bias_rd),
                  .rd_addr(sram_bias_rdaddr),
                  .dout   (sram_bias_dout)
              );
    ///MARK:sram_cnn1
    //卷积层第一层暂存
    //使用分布式ram暂存数据
    sram_cnn1 sram_cnn1_inst (
                  .clk    (clk),
                  .rst_n  (rst_n),
                  .wr_en  (sram_cnn1_wr),
                  .wr_addr(sram_cnn1_wraddr),
                  .din    (relu_array_dout),
                  .rd_en  (sram_cnn1_rd),
                  .rd_addr(sram_cnn1_rdaddr),
                  .dout   (sram_cnn1_dout)
              );
    ///MARK:sram_cnn2
    //卷积层第二层暂存
    //使用分布式ram暂存数据
    sram_cnn2 sram_cnn2_inst (
                  .clk    (clk),
                  .rst_n  (rst_n),
                  .wr_en  (sram_cnn2_wr),
                  .wr_addr(sram_cnn2_wraddr),
                  .din    (relu_array_dout),
                  .rd_en  (sram_cnn2_rd),
                  .rd_addr(sram_cnn2_rdaddr),
                  .dout   (sram_cnn2_dout)
              );



    ///MARK:lstm的fifo
    //存储it gt ft ot
    //凌乱的逻辑，以至于失去了选择fifo的便利性
    fifo_data_process it_data_process_inst (
                          .clk          (clk),
                          .rst_n        (rst_n),
                          .en           (1),
                          .write        (process_write && cell_cnt == 0 + 1),
                          .array_data_in(pe_array_dout),
                          .fifo_wr      (it_fifo_wr),
                          .fifo_data    (it_fifo_data)
                      );
    sigmoid sigmoid_it (
                .in         (it_fifo_data),
                .sigmoid_out(it_fifo_din)
            );

    fifo_data_process gt_data_process_inst (
                          .clk          (clk),
                          .rst_n        (rst_n),
                          .en           (1),
                          .write        (process_write && cell_cnt == 1 + 1),
                          .array_data_in(pe_array_dout),
                          .fifo_wr      (gt_fifo_wr),
                          .fifo_data    (gt_fifo_data)
                      );
    tanh tanh_gt (
             .in      (gt_fifo_data),
             .tanh_out(gt_fifo_din)
         );

    fifo_data_process ft_data_process_inst (
                          .clk          (clk),
                          .rst_n        (rst_n),
                          .en           (1),
                          .write        (process_write && cell_cnt == 2 + 1),
                          .array_data_in(pe_array_dout),
                          .fifo_wr      (ft_fifo_wr),
                          .fifo_data    (ft_fifo_data)
                      );
    sigmoid sigmoid_ft (
                .in         (ft_fifo_data),
                .sigmoid_out(ft_fifo_din)
            );

    fifo_data_process ot_data_process_inst (
                          .clk          (clk),
                          .rst_n        (rst_n),
                          .en           (1),
                          .write        (process_write && cell_cnt == 0),  //3+1=0
                          .array_data_in(pe_array_dout),
                          .fifo_wr      (ot_fifo_wr),
                          .fifo_data    (ot_fifo_data)
                      );
    sigmoid sigmoid_ot (
                .in         (ot_fifo_data),
                .sigmoid_out(ot_fifo_din)
            );
    fifo_base it_fifo (
                  .clk  (clk),
                  .rst_n(rst_n),
                  .wr_en(it_fifo_wr),
                  .din  (it_fifo_din),
                  .rd_en(it_fifo_rd),

                  .dout (it_fifo_dout),
                  .full (it_fifo_full),
                  .empty(it_fifo_empty)
              );

    fifo_base ft_fifo (
                  .clk  (clk),
                  .rst_n(rst_n),
                  .wr_en(ft_fifo_wr),
                  .din  (ft_fifo_din),
                  .rd_en(ft_fifo_rd),

                  .dout (ft_fifo_dout),
                  .full (ft_fifo_full),
                  .empty(ft_fifo_empty)
              );

    fifo_base ot_fifo (
                  .clk  (clk),
                  .rst_n(rst_n),
                  .wr_en(ot_fifo_wr),
                  .din  (ot_fifo_din),
                  .rd_en(ot_fifo_rd),
                  .dout (ot_fifo_dout),
                  .full (ot_fifo_full),
                  .empty(ot_fifo_empty)
              );

    fifo_base gt_fifo (
                  .clk  (clk),
                  .rst_n(rst_n),
                  .wr_en(gt_fifo_wr),
                  .din  (gt_fifo_din),
                  .rd_en(gt_fifo_rd),
                  .dout (gt_fifo_dout),
                  .full (gt_fifo_full),
                  .empty(gt_fifo_empty)
              );

    ///MARK:lstm用到的暂存ht的sram
    //存储ht数据
    //为了64个周期放弃方便的fifo使用了sram还得重新写逻辑
    assign ht_sram_wr     = element_wr;
    assign ht_sram_wraddr = element_wr_addr;
    sram_ht ht_sram (
                .clk    (clk),
                .rst_n  (rst_n),
                .wr_en  (ht_sram_wr),
                .wr_addr(ht_sram_wraddr),
                .din    (element_wise_dout),
                .rd_en  (ht_sram_rd),
                .rd_addr(ht_sram_rdaddr),

                .dout(ht_sram_dout)
            );

    ///MARK:sram_lstm1
    //lstm第一层数据
    //使用分布式ram暂存数据
    assign sram_lstm1_wr = period_cnt <= 20 ? element_wr : 0;
    sram_lstm1 sram_lstm1_inst (
                   .clk    (clk),
                   .rst_n  (rst_n),
                   .wr_en  (sram_lstm1_wr),
                   .wr_addr((period_cnt - 1) * 64 + element_wr_addr),
                   .din    (element_wise_dout),
                   .rd_en  (sram_lstm1_rd),
                   .rd_addr(sram_lstm1_rdaddr),

                   .dout(sram_lstm1_dout)
               );

    ///MARK:sram_lstm2
    //lstm第二层数据
    //使用分布式ram暂存数据
    assign sram_lstm2_wr = (period_cnt == 0) ? element_wr : 0;
    assign sram_lstm2_wraddr=element_wr_addr;
    sram_lstm2 sram_lstm2_inst (
                   .clk    (clk),
                   .rst_n  (rst_n),
                   .wr_en  (sram_lstm2_wr),
                   .wr_addr(sram_lstm2_wraddr),
                   .din    (element_wise_dout),
                   .rd_en  (sram_lstm2_rd),
                   .rd_addr(sram_lstm2_rdaddr),
                   .dout   (sram_lstm2_dout)
               );

    sram_desnse1 sram_desnse1_inst (
                     .clk    (clk),
                     .rst_n  (rst_n),
                     .wr_en  (sram_dense1_wr),
                     .wr_addr(sram_dense1_wraddr),
                     .din    (relu_array_dout),
                     .rd_en  (sram_dense1_rd),
                     .rd_addr(sram_dense1_rdaddr),
                     .dout   (sram_dense1_dout)
                 );
    sram_desnse2 sram_desnse2_inst (
                     .clk    (clk),
                     .rst_n  (rst_n),
                     .wr_en  (sram_dense2_wr),
                     .wr_addr(sram_dense2_wraddr),
                     .din    (relu_array_dout),
                     .rd_en  (sram_dense2_rd),
                     .rd_addr(sram_dense2_rdaddr),
                     .dout   (sram_dense2_dout)
                 );

    ///MARK:cnn_mux21
    //卷积层数据选择器
    //控制数据流向用选择器真的合理吗？我不知道
    mux21 cnn_mux21_inst (
              .a  (sram_din_dout),
              .b  (sram_cnn1_dout),
              .sel(cnn_mux21_sel),
              .o  (cnn_mux21_dout)
          );
    ///MARK:lstm_mux31
    //LSTM层数据选择器
    //控制数据流向用选择器真的合理吗？我不知道
    mux31 lstm_mux31_inst (
              .a  (sram_cnn2_dout),
              .b  (ht_sram_dout),
              .c  (sram_lstm1_dout),
              .sel(lstm_mux31_sel),

              .o(lstm_mux31_dout)
          );
    ///MARK:mux31_dense
    //DENSE层数据选择器
    //控制数据流向用选择器真的合理吗？我不知道
    mux31 mux31_dense_inst (
              .a  (sram_lstm2_dout),
              .b  (sram_dense1_dout),
              .c  (sram_dense2_dout),
              .sel(mux31_dense_sel),
              .o  (mux31_dense_dout)
          );
    ///MARK:mux31_top
    //整体数据选择器
    //选择器级联真的好吗？
    mux31 mux31_top_inst (
              .a  (cnn_mux21_dout),
              .b  (lstm_mux31_dout),
              .c  (mux31_dense_dout),
              .sel(mux31_top_sel),
              .o  (mux31_top_dout)
          );

    ///MARK:pe_array
    //64个并行计算
    //繁忙的模块，做了底层的封装方便更改
    pe_array pe_array_inst (
                 .clk   (clk),
                 .rst_n (rst_n),
                 .clear (0),
                 .mult_a(mux31_top_dout),
                 .mult_b(sram_weight_dout),
                 .add_c (sram_bias_dout[64*16-1:0]),
                 .sel   (pe_array_sel),
                 .out_p (pe_array_dout)
             );
    ///MARK:relu_array
    //relu实现
    //不要纠结与完美主义，资源浪费一点就浪费一点吧
    relu_array relu_array_inst (
                   .in      (pe_array_dout),
                   .relu_out(relu_array_dout)
               );

endmodule  //top
