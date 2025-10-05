//`default_nettype none
//5*5卷积核
//更改计数器名称以统一
module cnn_counter (
        clk,
        rst_n,
        en,
        in_channels,
        target_height_width,
        weight_addr_offset,
        picture_addr_offset,
        period_finish,
        finish
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;
    input wire [4:0] in_channels;
    input wire [4:0] target_height_width;
    output reg [$clog2(5*5*16)-1:0] weight_addr_offset;
    output reg [$clog2(12*12*16)-1:0] picture_addr_offset;
    output reg period_finish;  //单个周期完成标志//准备写的信号
    output reg finish;


    reg [4:0] channels_cnt;  //通道计数
    reg [4:0] base_cnt;  //基础计数
    reg [2:0] base_cnt_divisor;  //基础计数整除5
    reg [2:0] base_cnt_remainder;  //基础计数5的余数
    reg [4:0] height_cnt;  //高方向计数
    reg [4:0] width_cnt;  //宽方向计数
    reg [1:0] pool_cnt;  //为了池化做的计数,但是没有输出，因为该计数要比实际池化时要早所有没有输出

    //基础计数器
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            base_cnt <= 0;
            base_cnt_divisor <= 0;
            base_cnt_remainder <= 0;
        end
        else
        begin
            if (!en)
            begin
                base_cnt <= 0;
                base_cnt_divisor <= 0;
                base_cnt_remainder <= 0;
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

                if (base_cnt_divisor < 4)
                begin
                    if (base_cnt_remainder < 4)
                    begin
                        base_cnt_divisor   <= base_cnt_divisor;
                        base_cnt_remainder <= base_cnt_remainder + 1;
                    end
                    else
                    begin
                        base_cnt_divisor   <= base_cnt_divisor + 1;
                        base_cnt_remainder <= 0;
                    end
                end
                else
                begin
                    if (base_cnt_remainder < 4)
                    begin
                        base_cnt_divisor   <= base_cnt_divisor;
                        base_cnt_remainder <= base_cnt_remainder + 1;
                    end
                    else
                    begin
                        base_cnt_divisor   <= 0;
                        base_cnt_remainder <= 0;
                    end
                end

            end
        end
    end

    //channels_cnt
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            channels_cnt <= 0;
        end
        else
        begin
            if (!en)
            begin
                channels_cnt <= 0;
            end
            else
            begin
                if (base_cnt == 24)
                begin
                    if (channels_cnt < in_channels - 1)
                    begin
                        channels_cnt <= channels_cnt + 1;
                    end
                    else
                    begin
                        channels_cnt <= 0;
                    end
                end
                else
                begin
                    channels_cnt <= channels_cnt;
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
                if (channels_cnt == in_channels - 1 && base_cnt == 24)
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
                if (channels_cnt == in_channels - 1 && pool_cnt == 3 && base_cnt == 24)
                begin
                    if (width_cnt < target_height_width - 1)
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
                if (width_cnt == target_height_width - 1 && channels_cnt == in_channels - 1 && pool_cnt == 3 && base_cnt == 24)
                begin
                    if (height_cnt < target_height_width - 1)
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

    // //这个地方用了一个dsp可以优化一下//后记这个地方严重影响了速度必须出重拳
    // reg [$clog2(12*12*16)-1:0] temp_picture_addr_offset;//测试用
    // always @(*)
    // begin
    //     temp_picture_addr_offset = channels_cnt + in_channels * ((height_cnt * 2 * (target_height_width * 2 + 4) + width_cnt * 2 + (pool_cnt[0]) + (pool_cnt[1] * (target_height_width * 2 + 4)) + (base_cnt / 5) * (target_height_width * 2 + 4) + (base_cnt % 5)));
    // end

    //新的逻辑看看能否快一些
    always @(*)
    begin
        if(target_height_width==12 && in_channels==1)
        begin
            picture_addr_offset =  ((height_cnt * 2 * (12 * 2 + 4) + width_cnt * 2 + (pool_cnt[0]) + (pool_cnt[1] * (12 * 2 + 4)) + (base_cnt_divisor) * (12 * 2 + 4) + (base_cnt_remainder)));
        end
        else
        begin
            if(target_height_width==4 && in_channels==16)
            begin
                picture_addr_offset = channels_cnt + 16 * ((height_cnt * 2 * (4 * 2 + 4) + width_cnt * 2 + (pool_cnt[0]) + (pool_cnt[1] * (4 * 2 + 4)) + (base_cnt_divisor) * (4 * 2 + 4) + (base_cnt_remainder)));
            end
            else
            begin
                picture_addr_offset=0;
            end
        end
    end
    //权重地址偏移
    always @(*)
    begin
        weight_addr_offset = channels_cnt * 25 + base_cnt;
    end

    //周期结束标志
    always @(*)
    begin
        if (channels_cnt == in_channels - 1 && base_cnt == 24)
        begin
            period_finish = 1;
        end
        else
        begin
            period_finish = 0;
        end
    end

    //结束标志
    always @(*)
    begin
        if (height_cnt == target_height_width - 1 && width_cnt == target_height_width - 1 && channels_cnt == in_channels - 1 && pool_cnt == 3 && base_cnt == 24)
        begin
            finish = 1;
        end
        else
        begin
            finish = 0;
        end
    end
endmodule  //counter_cnn
