module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    output walk_left,
    output walk_right
); 

    localparam wl = 1'b1;
    localparam wr = 1'b0;

    reg current, next;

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

        if(bump_left && ! bump_right) begin
            next = wr;
        end

        else if( bump_right && !bump_left) begin
            next = wl;
        end

        else if ( bump_left && bump_right) begin

            if(current == wl) begin
                next = wr;
            end

            else if ( current == wr) begin
                next = wl;
            end
        end
    end

    assign walk_left = (current == wl)? 1 : 0;
    assign walk_right = (current == wr)? 1 : 0;

endmodule