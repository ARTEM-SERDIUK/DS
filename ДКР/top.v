module top;
    wire [11:0] A, B, F, F_n, F_r;
    wire [1:0] I;
    wire CI, W, CO, VO, NO, ZO, CO_r, VO_r, NO_r, ZO_r;
    
    reg clk, rst;

    ALB DUT (
        .A_ALB(A), .B_ALB(B), .ALB_MI(I), .CI(CI), 
        .clock(clk), .resetb(rst), .W(W), 
        .F_ALB(F), .CO(CO), .VO(VO), .NO(NO), .ZO(ZO)
    );

    normalizer NORM (
        .F_in(F), 
        .VO(VO), 
        .F_out(F_n)
    );

    ALB_ref REF (
        .A_ALB(A), .B_ALB(B), .ALB_MI(I), .CI(CI), 
        .clock(clk), .resetb(rst), 
        .F_ref(F_r), .CO_ref(CO_r), .VO_ref(VO_r), .NO_ref(NO_r), .ZO_ref(ZO_r)
    );

    stimulus STIM (
        .A_ALB(A), .B_ALB(B), .ALB_MI(I), .CI(CI), 
        .W(W), .clock(clk), .resetb(rst)
    );

    checker CHK (
        .F_ALB(F), 
        .F_ref(F_r), 
        .F_NORM(F_n), 
        .VO(VO), .VO_ref(VO_r), 
        .CO(CO), .CO_ref(CO_r), 
        .NO(NO), .ZO(ZO),
        .W(W),
        .clock(clk), .resetb(rst)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst = 0;
        #15 rst = 1;
    end

    initial begin
        $display("Starting simulation...");
    end

endmodule