module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    output walk_left,
    output walk_right,
    output aaah 
    );

    localparam fl = 2'b00, fr = 2'b11, wl = 2'b10, wr = 2'b01;

    reg[1:0] current, next;

    always@(posedge clk or posedge areset) begin
        if(areset) begin
            current <= wl;
        end

        else begin
            current <= next;
        end
    end

    always@(*) begin

        next = current;

        case(current)
            wl: begin
                if(ground) begin
                    if(bump_left)
                        next = wr;
                end

                else
                    next = fl;
            end

            wr: begin
                if(ground) begin
                    if(bump_right)
                        next = wl;
                end

                else
                    next = fr;
            end

            fl: begin
                if(ground)
                    next = wl;
                else
                    next = fl;
            end

            fr: begin
                if(ground)
                    next = wr;
                else
                    next = fr;
            end
        
        endcase    
    end

    assign walk_left = (current == wl);
    assign walk_right = (current == wr);
    assign aaah = (current == fl || current == fr);

endmodule




