module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output walk_left,
    output walk_right,
    output aaah,
    output digging
);

    localparam fl = 3'b000, fr = 3'b011, wl = 3'b010, wr = 3'b001, dl = 3'b100, dr = 3'b101, go = 3'b111;

    reg[2:0] current, next;

    reg [5:0] count;

    always @(posedge clk or posedge areset) begin
        if (areset) begin
            current <= wl;
            count   <= 0;
        end
        else begin
            current <= next;

            if ((next == fl || next == fr)) begin
                if (count < 21)
                    count <= count + 1;
            end
            else
                count <= 0;
        end
    end
    always@(*) begin

        next = current;

        case (current)
            wl: begin
                if(!ground)
                    next = fl;
                else begin
                    if(dig)
                        next = dl;
                    else begin
                        if(bump_left)
                        next = wr;
                    end
                end
            end

            wr: begin
                if(!ground)
                    next = fr;
                else begin
                    if(dig)
                        next = dr;
                    else begin
                        if(bump_right)
                        next = wl;
                    end
                end
            end

            dl: next = ground ? dl : fl;

            dr: next = ground ? dr : fr;

            fl: begin
                if(count > 20 && ground)
                    next = go;
                else if(ground) begin
                    next = wl;
                    //count = 0;
                end
            end


            fr: begin
                if(count > 20 && ground)
                    next = go;
                else if(ground) begin
                    next = wr;
                    //count = 0;
                end
            end


            go: begin
                //count = 0;
                if(!areset)
                    next = go;
            end

        endcase
    end

    // always@(posedge clk) begin
    //     if(current == fl || current == fr) begin
    //         if(count < 21)
    //             count <= count + 1;
    //         else
    //             count <= 21;
    //     end
    //     else
    //         count = 0;
    // end

    assign walk_left = current == go? 0 : current == wl ? 1 : 0;
    assign walk_right = current == go? 0 : current == wr ? 1 : 0; 
    assign aaah = current == go? 0: (current == fl || current == fr) ? 1 : 0; 
    assign digging = current == go? 0: (current == dl || current == dr) ? 1 : 0;

endmodule
