`timescale 1ns / 1ps

module decoder_tb;
    reg [2:0] tb_ABC;
    reg tb_EN;
    wire [7:0] tb_F;

    decoder uut (
        .ABC(tb_ABC),
        .EN(tb_EN),
        .F(tb_F)
    );

    initial begin
        $monitor("Time: %0t | EN: %b | In: %b | Out: %b", $time, tb_EN, tb_ABC, tb_F);
        tb_EN = 0;
        tb_ABC = 3'b000; #10;
        tb_ABC = 3'b001; #10;
        tb_ABC = 3'b010; #10;
        tb_ABC = 3'b011; #10;
        tb_ABC = 3'b100; #10;
        tb_ABC = 3'b101; #10;
        tb_ABC = 3'b110; #10;
        tb_ABC = 3'b111; #10;

        tb_EN = 1;
        tb_ABC = 3'b011; #10;
        tb_ABC = 3'b111; #10;

        $stop; 
    end

endmodule