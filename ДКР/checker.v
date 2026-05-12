module checker(
    input [11:0] F_ALB, F_ref, F_NORM,
    input VO, VO_ref,
    input CO, CO_ref,
    input NO, ZO, W,
    input clock, resetb
);

    reg [11:0] last_F;

    always @(negedge clock) begin
        if (resetb) begin
            if (W == 1'b0 && F_ALB !== last_F) begin
                if (F_ALB === F_ref && VO === VO_ref && CO === CO_ref) begin
                    $display("--- Time: %0t ---", $time);
                    $display("[ALB] F=%b | Flags: CO=%b VO=%b NO=%b ZO=%b", F_ALB, CO, VO, NO, ZO);
                    if (VO) $display("[NORM] FN=%b", F_NORM);
                    $display("-------------------");
                end else begin
                    $display("%0t [ERROR] ALB=%b (exp %b)", $time, F_ALB, F_ref);
                end
                last_F <= F_ALB;
            end
        end else begin
            last_F <= 12'hXXX;
        end
    end

endmodule