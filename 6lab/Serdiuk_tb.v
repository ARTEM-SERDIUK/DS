`timescale 1ns / 1ps

module test_sum;

    wire [5:0] Ain, Bin;
    wire       Ci;
    wire       cm, cr;
    wire [5:0] res_my, res_ref;

    reg [5:0] Ain_r, Bin_r;
    reg       Ci_r;

    assign Ain = Ain_r;
    assign Bin = Bin_r;
    assign Ci  = Ci_r;

    my_sum  my_block  (Ain, Bin, Ci, res_my,  cm);
    ref_sum ref_block (Ain, Bin, Ci, res_ref, cr);

    initial begin
        $display("Time\t Ain\t Bin\t Ci\t | res_my  cm | res_ref cr");
        $display("------------------------------------------------------------");
        $monitor("%4t\t %d\t %d\t %b\t |   %d      %b  |   %d      %b", 
                 $time, Ain, Bin, Ci, res_my, cm, res_ref, cr);
        
        #400 $finish;
    end

    initial begin
        Ain_r = 6'd10;
        #50  Ain_r = 6'd45;
        #50  Ain_r = 6'd10;
        #50  Ain_r = 6'd45;
        #50  Ain_r = 6'd10;
        #50  Ain_r = 6'd45;
        #50  Ain_r = 6'd10;
        #50  Ain_r = 6'd45;
    end

    initial begin
        Bin_r = 6'd20;
        #100 Bin_r = 6'd55;
        #100 Bin_r = 6'd20;
        #100 Bin_r = 6'd55;
    end

    initial begin
        Ci_r = 1'b0;
        #200 Ci_r = 1'b1;
    end

endmodule