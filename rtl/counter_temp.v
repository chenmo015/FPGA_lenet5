//应用于项目的特殊卷积计数器
//我感觉世界就是一个巨大的计数器
//为3*3卷积核 relu 2*2最大池 特殊化的计数器
module counter_temp (
        clk,
        rst_n,
        en,
        target_length,
        target_width,
        weight_addr_offset,
        picture_addr_offset,
        base_cnt,
        pooling_cnt,
        valid
    );
    //位宽未做特殊化处理，该模块不具备通用性
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;
    input wire [3:0] target_length;
    input wire [3:0] target_width;
    output reg [3:0] weight_addr_offset;
    output reg [$clog2(28*28)-1:0] picture_addr_offset; 
    output reg [              3:0] base_cnt;  //基础计数
    output reg [              1:0] pooling_cnt;
    output reg valid;



    wire [              4:0] picture_length;
    wire [              4:0] picture_width;
    assign picture_length = {target_length, 1'b0};
    assign picture_width  = {target_width, 1'b0};


    reg                      base_cnt_flag;

    reg  [   $clog2(14)-1:0] target_width_cnt;
    reg  [   $clog2(14)-1:0] target_length_cnt;
    reg  [$clog2(14*14)-1:0] target_total_cnt;
    wire                     pooling_cnt_flag;


    wire [$clog2(28)-1:0]picture_width_cnt;
    wire [$clog2(28)-1:0]picture_length_cnt;
    wire [$clog2(28*28)-1:0] picture_total_cnt;

    //基础计数器
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            base_cnt      <= 0;
            base_cnt_flag <= 0;
        end
        else
        begin
            if(!en)
            begin
                base_cnt      <= 0;
                base_cnt_flag <= 0;
            end
            else
            begin
                if (picture_length_cnt == 0 || picture_length_cnt == picture_length[4:0] - 1)
                begin
                    if (picture_width_cnt == 0 || picture_width_cnt == picture_width[4:0] - 1)
                    begin
                        if (base_cnt < 4 - 1)
                        begin
                            base_cnt <= base_cnt + 1;
                            if (base_cnt == 4 - 1 - 1)
                            begin
                                base_cnt_flag <= 1;
                            end
                            else
                            begin
                                base_cnt_flag <= 0;
                            end
                        end
                        else
                        begin
                            base_cnt      <= 0;
                            base_cnt_flag <= 0;
                        end
                    end
                    else
                    begin
                        if (base_cnt < 6 - 1)
                        begin
                            base_cnt <= base_cnt + 1;
                            if (base_cnt == 6 - 1 - 1)
                            begin
                                base_cnt_flag <= 1;
                            end
                            else
                            begin
                                base_cnt_flag <= 0;
                            end
                        end
                        else
                        begin
                            base_cnt      <= 0;
                            base_cnt_flag <= 0;
                        end
                    end
                end
                else
                begin
                    if (picture_width_cnt == 0 || picture_width_cnt == picture_width[4:0] - 1)
                    begin
                        if (base_cnt < 6 - 1)
                        begin
                            base_cnt <= base_cnt + 1;
                            if (base_cnt == 6 - 1 - 1)
                            begin
                                base_cnt_flag <= 1;
                            end
                            else
                            begin
                                base_cnt_flag <= 0;
                            end
                        end
                        else
                        begin
                            base_cnt      <= 0;
                            base_cnt_flag <= 0;
                        end
                    end
                    else
                    begin
                        if (base_cnt < 9 - 1)
                        begin
                            base_cnt <= base_cnt + 1;
                            if (base_cnt == 9 - 1 - 1)
                            begin
                                base_cnt_flag <= 1;
                            end
                            else
                            begin
                                base_cnt_flag <= 0;
                            end
                        end
                        else
                        begin
                            base_cnt      <= 0;
                            base_cnt_flag <= 0;
                        end
                    end
                end
            end
        end
    end

    ///池化4计数器
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            pooling_cnt <= 0;
        end
        else
        begin
            if(!en)
            begin
                pooling_cnt <= 0;
            end
            else
            begin
                if (pooling_cnt < 3)
                begin
                    if (base_cnt_flag)
                    begin
                        pooling_cnt <= pooling_cnt + 1;
                    end
                    else
                    begin
                        pooling_cnt <= pooling_cnt;
                    end
                end
                else
                begin
                    if (base_cnt_flag)
                    begin
                        pooling_cnt <= 0;
                    end
                    else
                    begin
                        pooling_cnt <= pooling_cnt;
                    end
                end
            end
        end
    end

    assign pooling_cnt_flag = base_cnt_flag && (pooling_cnt == 3);

    //目标计数更新
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            target_total_cnt  <= 0;
            target_length_cnt <= 0;
            target_width_cnt  <= 0;
        end
        else
        begin
            if(!en)
            begin
                target_total_cnt  <= 0;
                target_length_cnt <= 0;
                target_width_cnt  <= 0;
            end
            else
            begin
                if (pooling_cnt_flag)
                begin
                    if (target_length_cnt < target_length - 1)
                    begin
                        if (target_width_cnt < target_width - 1)
                        begin
                            target_total_cnt  <= target_total_cnt + 1;
                            target_length_cnt <= target_length_cnt;
                            target_width_cnt  <= target_width_cnt + 1;
                        end
                        else
                        begin
                            target_total_cnt  <= target_total_cnt + 1;
                            target_length_cnt <= target_length_cnt + 1;
                            target_width_cnt  <= 0;
                        end
                    end
                    else
                    begin
                        if (target_width_cnt < target_width - 1)
                        begin
                            target_total_cnt  <= target_total_cnt + 1;
                            target_length_cnt <= target_length_cnt;
                            target_width_cnt  <= target_width_cnt + 1;
                        end
                        else
                        begin
                            target_total_cnt  <= 0;
                            target_length_cnt <= 0;
                            target_width_cnt  <= 0;
                        end
                    end
                end
                else
                begin
                    target_total_cnt  <= target_total_cnt;
                    target_length_cnt <= target_length_cnt;
                    target_width_cnt  <= target_width_cnt;
                end
            end
        end
    end

    assign picture_width_cnt={target_width_cnt,1'b0}+pooling_cnt[0];
    assign picture_length_cnt={target_length_cnt,1'b0}+pooling_cnt[1];
    assign picture_total_cnt={(target_total_cnt-target_width_cnt),2'b00}+{target_width_cnt,1'b0}+(pooling_cnt[1]?{target_width,1'b0}:0)+pooling_cnt[0];
    //assign picture_total_cnt=target_length_cnt*4*target_width+{target_width_cnt,1'b0}+(pooling_cnt[1]?{target_width,1'b0}:0)+pooling_cnt[0];

    //权重计数输出
    //组合逻辑
    always @(base_cnt, picture_width_cnt, picture_length_cnt)
    begin
        if (picture_length_cnt == 0)
        begin
            if (picture_width_cnt == 0)
            begin
                weight_addr_offset = base_cnt + (base_cnt[1] ? 1 : 0) + 4;
            end
            else
            begin
                if (picture_width_cnt == picture_width - 1)
                begin
                    weight_addr_offset = base_cnt + (base_cnt[1] ? 4 : 3);
                end
                else
                begin
                    weight_addr_offset = base_cnt + 3;
                end
            end
        end
        else
        begin
            if (picture_length_cnt == picture_length - 1)
            begin
                if (picture_width_cnt == 0)
                begin
                    weight_addr_offset = base_cnt + (base_cnt[1] ? 2 : 1);
                end
                else
                begin
                    if (picture_width_cnt == picture_width - 1)
                    begin
                        weight_addr_offset = base_cnt + (base_cnt[1] ? 1 : 0);
                    end
                    else
                    begin
                        weight_addr_offset = base_cnt;
                    end
                end
            end
            else
            begin
                if (picture_width_cnt == 0)
                begin
                    if (base_cnt < 2)
                    begin
                        weight_addr_offset = base_cnt + 1;
                    end
                    else if (base_cnt < 4)
                    begin
                        weight_addr_offset = base_cnt + 2;
                    end
                    else
                    begin
                        weight_addr_offset = base_cnt + 3;
                    end
                end
                else
                begin
                    if (picture_width_cnt == picture_width - 1)
                    begin
                        if (base_cnt < 2)
                        begin
                            weight_addr_offset = base_cnt;
                        end
                        else if (base_cnt < 4)
                        begin
                            weight_addr_offset = base_cnt + 1;
                        end
                        else
                        begin
                            weight_addr_offset = base_cnt + 2;
                        end
                    end
                    else
                    begin
                        weight_addr_offset = base_cnt;
                    end
                end
            end
        end
    end

    //组合逻辑
    always @(base_cnt, picture_width_cnt, picture_length_cnt)
    begin
        if (picture_length_cnt == 0)
        begin
            if (picture_width_cnt == 0)
            begin
                picture_addr_offset = base_cnt + (base_cnt[1] ? picture_width - 2 : 0);
            end
            else
            begin
                if (picture_width_cnt == picture_width - 1)
                begin
                    picture_addr_offset = base_cnt + (base_cnt[1] ? picture_width - 2 : 0) + picture_total_cnt - 1;
                end
                else
                begin
                    if (base_cnt < 3)
                    begin
                        picture_addr_offset = base_cnt + picture_total_cnt - 1;
                    end
                    else
                    begin
                        picture_addr_offset = base_cnt + picture_total_cnt - 1 + picture_width - 3;
                    end
                end
            end
        end
        else
        begin
            if (picture_length_cnt == picture_length - 1)
            begin
                if (picture_width_cnt == 0)
                begin
                    picture_addr_offset = base_cnt + (base_cnt[1] ? picture_width - 2 : 0) + picture_total_cnt - picture_width;
                end
                else
                begin
                    if (picture_width_cnt == picture_width - 1)
                    begin
                        picture_addr_offset = base_cnt + (base_cnt[1] ? picture_width - 2 : 0) + picture_total_cnt - picture_width - 1;
                    end
                    else
                    begin
                        if (base_cnt < 3)
                        begin
                            picture_addr_offset = base_cnt + picture_total_cnt - picture_width - 1;
                        end
                        else
                        begin
                            picture_addr_offset = base_cnt + picture_total_cnt - 4;
                        end
                    end
                end
            end
            else
            begin
                if (picture_width_cnt == 0)
                begin
                    if (base_cnt < 2)
                    begin
                        picture_addr_offset = base_cnt + picture_total_cnt - picture_width;
                    end
                    else if (base_cnt < 4)
                    begin
                        picture_addr_offset = base_cnt + picture_total_cnt - 2;
                    end
                    else
                    begin
                        picture_addr_offset = base_cnt + picture_total_cnt + picture_width - 4;
                    end
                end
                else
                begin
                    if (picture_width_cnt == picture_width - 1)
                    begin
                        if (base_cnt < 2)
                        begin
                            picture_addr_offset = base_cnt + picture_total_cnt - picture_width - 1;
                        end
                        else if (base_cnt < 4)
                        begin
                            picture_addr_offset = base_cnt + picture_total_cnt - 3;
                        end
                        else
                        begin
                            picture_addr_offset = base_cnt + picture_total_cnt + picture_width - 5;
                        end
                    end
                    else
                    begin
                        if (base_cnt < 3)
                        begin
                            picture_addr_offset = base_cnt + picture_total_cnt - picture_width - 1;
                        end
                        else if (base_cnt < 6)
                        begin
                            picture_addr_offset = base_cnt + picture_total_cnt - 4;
                        end
                        else
                        begin
                            picture_addr_offset = base_cnt + picture_total_cnt + picture_width - 7;
                        end
                    end
                end
            end
        end
    end
endmodule
