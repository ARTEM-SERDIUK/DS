module normalizer(
    input [11:0] F_in,
    input VO,
    output reg [11:0] F_out
);
    always @(*) begin
        if (VO) 
            F_out = {F_in[11], F_in[11:1]};
        else 
            F_out = F_in;
    end
endmodule