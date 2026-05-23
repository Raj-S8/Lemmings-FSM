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

    localparam fl = 3'b000, fr = 3'b011, wl = 3'b010, wr = 3'b001, dl = 3'b100, dr = 3'b101;

    reg[2:0] current, next;

    always@(posedge clk or posedge areset) begin
        if(areset)
            current <= wl;
        else begin
            current <= next;
        end
    end

    always@(*) begin
        next = current;
        case(current)
            wl: begin
                if(!ground)
                    next = fl;
                else if(dig) begin
                    if(!ground) 
                        next = fl;
                    else
                        next = dl;
                end
                else if(bump_left)
                    next = wr;
            end

            wr: begin
                if(!ground)
                    next = fr;
                else if(dig) begin
                    if(!ground)
                        next = fr;
                    else
                        next = dr;
                end
                else if(bump_right)
                    next = wl;
            end

            fl : next = ground? wl : fl;

            fr : next = ground? wr : fr;

            dl : next = ground? dl : fl;

            dr : next = ground? dr : fr;

        endcase
    end

    assign walk_left = (current == wl);
    assign walk_right = (current == wr);
    assign aaah = (current == fl || current == fr);
    assign digging = (current == dl || current ==dr);

endmodule


