//备个份，特定顺序的输出
module counter #(
        parameter WIDTH  = 5,
        parameter LENGTH = 5
    ) (
        clk,
        rst_n,
        weight_cnt,
        picture_cnt
    );

    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    output reg [3:0] weight_cnt;
    output reg [$clog2(WIDTH*LENGTH)-1:0] picture_cnt;

    reg [                     3:0] base_cnt;  //基础计数
    reg [       $clog2(WIDTH)-1:0] width_cnt;
    reg [      $clog2(LENGTH)-1:0] length_cnt;
    reg [$clog2(LENGTH*WIDTH)-1:0] total_cnt;  ///没办法避免使用乘法器只能再来一个计数器
    //总计数器记录每一次移动
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            total_cnt <= 0;
        end
        else
        begin
            if (length_cnt == 0)
            begin
                if (width_cnt == 0 || width_cnt == WIDTH - 1)
                begin
                    if (base_cnt < 4 - 1)
                    begin
                        total_cnt <= total_cnt;
                    end
                    else
                    begin
                        total_cnt <= total_cnt + 1;
                    end
                end
                else
                begin
                    if (base_cnt < 6 - 1)
                    begin
                        total_cnt <= total_cnt;
                    end
                    else
                    begin
                        total_cnt <= total_cnt + 1;
                    end
                end
            end
            else if (length_cnt == LENGTH - 1)
            begin
                if (width_cnt == 0)
                begin
                    if (base_cnt < 4 - 1)
                    begin
                        total_cnt <= total_cnt;
                    end
                    else
                    begin
                        total_cnt <= total_cnt + 1;
                    end
                end
                else if (width_cnt == WIDTH - 1)
                begin
                    if (base_cnt < 4 - 1)
                    begin
                        total_cnt <= total_cnt;
                    end
                    else
                    begin
                        total_cnt <= 0;
                    end
                end
                else
                begin
                    if (base_cnt < 6 - 1)
                    begin
                        total_cnt <= total_cnt;
                    end
                    else
                    begin
                        total_cnt <= total_cnt + 1;
                    end
                end
            end
            else
            begin
                if (width_cnt == 0 || width_cnt == WIDTH - 1)
                begin
                    if (base_cnt < 6 - 1)
                    begin
                        total_cnt <= total_cnt;
                    end
                    else
                    begin
                        total_cnt <= total_cnt + 1;
                    end
                end
                else
                begin
                    if (base_cnt < 9 - 1)
                    begin
                        total_cnt <= total_cnt;
                    end
                    else
                    begin
                        total_cnt <= total_cnt + 1;
                    end
                end
            end

        end
    end

    //长宽方向计数各自记录长宽方向的移动
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            width_cnt  <= 0;
            length_cnt <= 0;
        end
        else
        begin
            if (length_cnt == 0)
            begin
                if (width_cnt == 0)
                begin
                    length_cnt <= length_cnt;
                    if (base_cnt < 4 - 1)
                    begin
                        width_cnt <= width_cnt;
                    end
                    else
                    begin
                        width_cnt <= width_cnt + 1;
                    end
                end
                else
                begin
                    if (width_cnt == WIDTH - 1)
                    begin
                        if (base_cnt < 4 - 1)
                        begin
                            width_cnt  <= width_cnt;
                            length_cnt <= length_cnt;
                        end
                        else
                        begin
                            width_cnt  <= 0;
                            length_cnt <= length_cnt + 1;
                        end
                    end
                    else
                    begin
                        length_cnt <= length_cnt;
                        if (base_cnt < 6 - 1)
                        begin
                            width_cnt <= width_cnt;
                        end
                        else
                        begin
                            width_cnt <= width_cnt + 1;
                        end
                    end
                end
            end
            else
            begin
                if (length_cnt == LENGTH - 1)
                begin
                    if (width_cnt == 0)
                    begin
                        length_cnt <= length_cnt;
                        if (base_cnt < 4 - 1)
                        begin
                            width_cnt <= width_cnt;
                        end
                        else
                        begin
                            width_cnt <= width_cnt + 1;
                        end
                    end
                    else
                    begin
                        if (width_cnt == WIDTH - 1)
                        begin
                            if (base_cnt < 4 - 1)
                            begin
                                width_cnt  <= width_cnt;
                                length_cnt <= length_cnt;
                            end
                            else
                            begin
                                width_cnt  <= 0;
                                length_cnt <= 0;
                            end
                        end
                        else
                        begin
                            length_cnt <= length_cnt;
                            if (base_cnt < 6 - 1)
                            begin
                                width_cnt <= width_cnt;
                            end
                            else
                            begin
                                width_cnt <= width_cnt + 1;
                            end
                        end
                    end
                end
                else
                begin
                    if (width_cnt == 0)
                    begin
                        length_cnt <= length_cnt;
                        if (base_cnt < 6 - 1)
                        begin
                            width_cnt <= width_cnt;
                        end
                        else
                        begin
                            width_cnt <= width_cnt + 1;
                        end
                    end
                    else
                    begin
                        if (width_cnt == WIDTH - 1)
                        begin
                            if (base_cnt < 6 - 1)
                            begin
                                width_cnt  <= width_cnt;
                                length_cnt <= length_cnt;
                            end
                            else
                            begin
                                width_cnt  <= 0;
                                length_cnt <= length_cnt + 1;
                            end
                        end
                        else
                        begin
                            length_cnt <= length_cnt;
                            if (base_cnt < 9 - 1)
                            begin
                                width_cnt <= width_cnt;
                            end
                            else
                            begin
                                width_cnt <= width_cnt + 1;
                            end
                        end
                    end
                end
            end
        end
    end

    //基础计数器根据情况不同计数0->3,0->5,0->8
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            base_cnt <= 0;
        end
        else
        begin
            if (length_cnt == 0 || length_cnt == LENGTH - 1)
            begin
                if (width_cnt == 0 || width_cnt == WIDTH - 1)
                begin
                    if (base_cnt < 4 - 1)
                    begin
                        base_cnt <= base_cnt + 1;
                    end
                    else
                    begin
                        base_cnt <= 0;
                    end
                end
                else
                begin
                    if (base_cnt < 6 - 1)
                    begin
                        base_cnt <= base_cnt + 1;
                    end
                    else
                    begin
                        base_cnt <= 0;
                    end
                end
            end
            else
            begin
                if (width_cnt == 0 || width_cnt == WIDTH - 1)
                begin
                    if (base_cnt < 6 - 1)
                    begin
                        base_cnt <= base_cnt + 1;
                    end
                    else
                    begin
                        base_cnt <= 0;
                    end
                end
                else
                begin
                    if (base_cnt < 9 - 1)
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
    end

    //权重计数输出
    always @(base_cnt, width_cnt, length_cnt)
    begin
        if (length_cnt == 0)
        begin
            if (width_cnt == 0)
            begin
                weight_cnt = base_cnt + (base_cnt[1] ? 1 : 0) + 4;
            end
            else
            begin
                if (width_cnt == WIDTH - 1)
                begin
                    weight_cnt = base_cnt + (base_cnt[1] ? 4 : 3);
                end
                else
                begin
                    weight_cnt = base_cnt + 3;
                end
            end
        end
        else
        begin
            if (length_cnt == LENGTH - 1)
            begin
                if (width_cnt == 0)
                begin
                    weight_cnt = base_cnt + (base_cnt[1] ? 2 : 1);
                end
                else
                begin
                    if (width_cnt == WIDTH - 1)
                    begin
                        weight_cnt = base_cnt + (base_cnt[1] ? 1 : 0);
                    end
                    else
                    begin
                        weight_cnt = base_cnt;
                    end
                end
            end
            else
            begin
                if (width_cnt == 0)
                begin
                    if (base_cnt < 2)
                    begin
                        weight_cnt = base_cnt + 1;
                    end
                    else if (base_cnt < 4)
                    begin
                        weight_cnt = base_cnt + 2;
                    end
                    else
                    begin
                        weight_cnt = base_cnt + 3;
                    end
                end
                else
                begin
                    if (width_cnt == WIDTH - 1)
                    begin
                        if (base_cnt < 2)
                        begin
                            weight_cnt = base_cnt;
                        end
                        else if (base_cnt < 4)
                        begin
                            weight_cnt = base_cnt + 1;
                        end
                        else
                        begin
                            weight_cnt = base_cnt + 2;
                        end
                    end
                    else
                    begin
                        weight_cnt = base_cnt;
                    end
                end
            end
        end
    end

    //图片计数输出，由于中途避免使用乘法所以中途添加了total_cnt，
    //导致整体理解起来更困难那么理解困难不如重新写一下吧
    always @(base_cnt, width_cnt, length_cnt)
    begin
        if (length_cnt == 0)
        begin
            if (width_cnt == 0)
            begin
                picture_cnt = base_cnt + (base_cnt[1] ? WIDTH - 2 : 0);
            end
            else
            begin
                if (width_cnt == WIDTH - 1)
                begin
                    picture_cnt = base_cnt + (base_cnt[1] ? WIDTH - 2 : 0) + total_cnt - 1;
                end
                else
                begin
                    if (base_cnt < 3)
                    begin
                        picture_cnt = base_cnt + total_cnt - 1;
                    end
                    else
                    begin
                        picture_cnt = base_cnt + total_cnt - 1 + WIDTH - 3;
                    end
                end
            end
        end
        else
        begin
            if (length_cnt == LENGTH - 1)
            begin
                if (width_cnt == 0)
                begin
                    picture_cnt = base_cnt + (base_cnt[1] ? WIDTH - 2 : 0) + total_cnt - WIDTH;
                end
                else
                begin
                    if (width_cnt == WIDTH - 1)
                    begin
                        picture_cnt = base_cnt + (base_cnt[1] ? WIDTH - 2 : 0) + total_cnt - WIDTH - 1;
                    end
                    else
                    begin
                        if (base_cnt < 3)
                        begin
                            picture_cnt = base_cnt + total_cnt - WIDTH - 1;
                        end
                        else
                        begin
                            picture_cnt = base_cnt + total_cnt - 4;
                        end
                    end
                end
            end
            else
            begin
                if (width_cnt == 0)
                begin
                    if (base_cnt < 2)
                    begin
                        picture_cnt = base_cnt + total_cnt - WIDTH;
                    end
                    else if (base_cnt < 4)
                    begin
                        picture_cnt = base_cnt + total_cnt - 2;
                    end
                    else
                    begin
                        picture_cnt = base_cnt + total_cnt + WIDTH - 4;
                    end
                end
                else
                begin
                    if (width_cnt == WIDTH - 1)
                    begin
                        if (base_cnt < 2)
                        begin
                            picture_cnt = base_cnt + total_cnt - WIDTH - 1;
                        end
                        else if (base_cnt < 4)
                        begin
                            picture_cnt = base_cnt + total_cnt - 3;
                        end
                        else
                        begin
                            picture_cnt = base_cnt + total_cnt + WIDTH - 5;
                        end
                    end
                    else
                    begin

                        if (base_cnt < 3)
                        begin
                            picture_cnt = base_cnt + total_cnt - WIDTH - 1;
                        end
                        else if (base_cnt < 6)
                        begin
                            picture_cnt = base_cnt + total_cnt - 4;
                        end
                        else
                        begin
                            picture_cnt = base_cnt + total_cnt + WIDTH - 7;
                        end
                    end
                end
            end
        end
    end
endmodule
