//`default_nettype none
//5*5卷积核
module cnn_counter (
        clk,
        rst_n,
        en,
        picture_height,
        target_length_width,
        weight_addr_offset,
        picture_addr_offset,
        period_finish,
        finish
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;
    input wire [4:0] picture_height;
    input wire [4:0] target_length_width;
    output reg [$clog2(5*5*16)-1:0] weight_addr_offset;
    output reg [$clog2(12*12*16)-1:0] picture_addr_offset;
    output reg period_finish;  //单个周期完成标志//准备写的信号
    output reg finish;


    reg [4:0] height_cnt;
    reg [4:0] base_cnt;  //基础计数
    reg [4:0] length_cnt;
    reg [4:0] width_cnt;
    reg [1:0] pool_cnt;

    //基础计数器
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            base_cnt <= 0;
        end
        else
        begin
            if (!en)
            begin
                base_cnt <= 0;
            end
            else
            begin
                if (base_cnt < 24)
                begin
                    base_cnt <= base_cnt + 1;
                end
                else
                begin
                    base_cnt <= 0;
                end
            end
        end
    end

    //height_cnt
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            height_cnt <= 0;
        end
        else
        begin
            if (!en)
            begin
                height_cnt <= 0;
            end
            else
            begin
                if (base_cnt == 24)
                begin
                    if (height_cnt < picture_height - 1)
                    begin
                        height_cnt <= height_cnt + 1;
                    end
                    else
                    begin
                        height_cnt <= 0;
                    end
                end
                else
                begin
                    height_cnt <= height_cnt;
                end
            end
        end
    end
    ///pool_cnt
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            pool_cnt <= 0;
        end
        else
        begin
            if (!en)
            begin
                pool_cnt <= 0;
            end
            else
            begin
                if (height_cnt == picture_height - 1 && base_cnt == 24)
                begin
                    if (pool_cnt < 3)
                    begin
                        pool_cnt <= pool_cnt + 1;
                    end
                    else
                    begin
                        pool_cnt <= 0;
                    end
                end
                else
                begin
                    pool_cnt <= pool_cnt;
                end
            end
        end
    end
    //width_cnt
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            width_cnt <= 0;
        end
        else
        begin
            if (!en)
            begin
                width_cnt <= 0;
            end
            else
            begin
                if (height_cnt == picture_height - 1 && pool_cnt == 3 && base_cnt == 24)
                begin
                    if (width_cnt < target_length_width - 1)
                    begin
                        width_cnt <= width_cnt + 1;
                    end
                    else
                    begin
                        width_cnt <= 0;
                    end
                end
                else
                begin
                    width_cnt <= width_cnt;
                end
            end
        end
    end

    //length_cnt
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            length_cnt <= 0;
        end
        else
        begin
            if (!en)
            begin
                length_cnt <= 0;
            end
            else
            begin
                if (width_cnt == target_length_width - 1 && height_cnt == picture_height - 1 && pool_cnt == 3 && base_cnt == 24)
                begin
                    if (length_cnt < target_length_width - 1)
                    begin
                        length_cnt <= length_cnt + 1;
                    end
                    else
                    begin
                        length_cnt <= 0;
                    end
                end
                else
                begin
                    length_cnt <= length_cnt;
                end
            end
        end
    end

    //这个地方用了一个dsp可以优化一下
    always @(*)
    begin
        picture_addr_offset =
            height_cnt + picture_height*
            ((length_cnt*2*(target_length_width*2+4)+
              width_cnt*2+
              (pool_cnt[0])+
              (pool_cnt[1]*(target_length_width*2+4))+
              (base_cnt/5)*(target_length_width*2+4)+(base_cnt%5)));
    end

    //权重地址偏移
    always @(*)
    begin
        weight_addr_offset = height_cnt * 25 + base_cnt;
    end

    //周期结束标志
    always @(*)
    begin
        if (height_cnt == picture_height - 1 && base_cnt == 24)
        begin
            period_finish=1;
        end
        else
        begin
            period_finish=0;
        end
    end

    //结束标志
    always @(*)
    begin
        if (length_cnt == target_length_width - 1 && width_cnt == target_length_width - 1 && height_cnt == picture_height - 1 && pool_cnt == 3 && base_cnt == 24)
        begin
            finish=1;
        end
        else
        begin
            finish=0;
        end
    end
endmodule  //counter_cnn
