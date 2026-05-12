module ALB_ref(
    input [11:0] A_ALB, B_ALB,
    input [1:0] ALB_MI,
    input CI, clock, resetb,
    output reg [11:0] F_ref,
    output reg CO_ref, VO_ref, NO_ref, ZO_ref
);

    reg [11:0] rA, rB;
    reg [1:0] rMI;
    reg rCI;
    wire [11:0] tmp_F;
    wire tmp_CO;

    always @(posedge clock or negedge resetb) begin
        if (!resetb) begin
            rA <= 12'b0; rB <= 12'b0; rMI <= 2'b0; rCI <= 1'b0;
        end else begin
            rA <= A_ALB; rB <= B_ALB; rMI <= ALB_MI; rCI <= CI;
        end
    end

    assign {tmp_CO, tmp_F} = (rMI[1] & rMI[0]) ? (rA - rB - 1 + rCI) : (rA + rB + rCI);

    always @(*) begin
	    case (rMI)
	        2'b00, 2'b11: begin 
	            F_ref = tmp_F; 
	            CO_ref = tmp_CO; 
	            VO_ref = F_ref[11] ^ F_ref[10];
	        end
	        2'b01: begin F_ref = rA & rB; CO_ref = 1'b0; VO_ref = 1'b0; end
	        2'b10: begin F_ref = rA | rB; CO_ref = 1'b0; VO_ref = 1'b0; end
	        default: begin F_ref = 12'b0; CO_ref = 1'b0; VO_ref = 1'b0; end
	    endcase
	    NO_ref = F_ref[11];
	    ZO_ref = (F_ref == 12'b0);
	end

endmodule