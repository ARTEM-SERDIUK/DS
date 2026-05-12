module stimulus(
    output reg [11:0] A_ALB, B_ALB,
    output reg [1:0] ALB_MI,
    output reg CI, W,
    input clock, resetb
);

    initial begin
        A_ALB = 12'b0; B_ALB = 12'b0; ALB_MI = 2'b0; CI = 0; W = 0;
        wait (resetb == 1'b1);
        
        @(posedge clock);
        W = 1; ALB_MI = 2'b00; CI = 0;
        A_ALB = 12'b00_1100000000; B_ALB = 12'b00_1000000000; 
        @(posedge clock); W = 0;

        @(posedge clock);
        W = 1; ALB_MI = 2'b00; CI = 0;
        A_ALB = 12'b11_1111111111; B_ALB = 12'b00_0000000001;
        @(posedge clock); W = 0;

        @(posedge clock);
        W = 1; ALB_MI = 2'b00; CI = 0;
        A_ALB = 12'b11_0101010101; B_ALB = 12'b00_0000000000;
        @(posedge clock); W = 0;

        @(posedge clock);
        W = 1; ALB_MI = 2'b01; CI = 0;
        A_ALB = 12'b11_1111111111; B_ALB = 12'b00_0000000000;
        @(posedge clock); W = 0;

        @(posedge clock);
        W = 1; ALB_MI = 2'b00; CI = 0;
        A_ALB = 12'b00_0110001110; B_ALB = 12'b00_1010010111;
        @(posedge clock); W = 0;

        @(posedge clock);
        W = 1; ALB_MI = 2'b10; CI = 0;
        A_ALB = 12'b00_1010101010; B_ALB = 12'b11_0101010101;
        @(posedge clock); W = 0;

        @(posedge clock);
        W = 1; ALB_MI = 2'b00; CI = 0;
        A_ALB = 12'b11_0110001110; B_ALB = 12'b11_1010010111;
        @(posedge clock); W = 0;

        @(posedge clock);
        W = 1; ALB_MI = 2'b11; CI = 1;
        A_ALB = 12'b00_0110001110; B_ALB = 12'b00_1010010111;
        @(posedge clock); W = 0;

        repeat (2) @(posedge clock);
        $finish;
    end

endmodule