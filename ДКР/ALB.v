module ALB(
    input [11:0] A_ALB, B_ALB,
    input [1:0] ALB_MI,
    input CI, clock, resetb, W,
    output reg [11:0] F_ALB,
    output reg CO, VO, NO, ZO
);
    reg [11:0] RgA, RgB;
    reg [1:0] MI_reg;
    wire [11:0] res_add_sub, res_and, res_or;
    wire co_as, vo_as;
    wire ctrl_add_sub;

    assign ctrl_add_sub = ALB_MI[1] & ALB_MI[0];

    always @(posedge clock or negedge resetb) begin
        if (!resetb) begin
            RgA <= 12'b0;
            RgB <= 12'b0;
            MI_reg <= 2'b00;
        end else if (W) begin
            RgA <= A_ALB;
            RgB <= B_ALB;
            MI_reg <= ALB_MI;
        end
    end

    assign {co_as, res_add_sub} = (ctrl_add_sub) ? (RgA - RgB - 1 + CI) : (RgA + RgB + CI);
    assign vo_as = res_add_sub[11] ^ res_add_sub[10];

    assign res_and = RgA & RgB;
    assign res_or  = RgA | RgB;

    always @(*) begin
        case (MI_reg)
            2'b00, 2'b11: begin F_ALB = res_add_sub; CO = co_as; VO = vo_as; end
            2'b01: begin F_ALB = res_and;     CO = 1'b0;  VO = 1'b0;  end
            2'b10: begin F_ALB = res_or;      CO = 1'b0;  VO = 1'b0;  end
            default: begin F_ALB = 12'b0;     CO = 1'b0;  VO = 1'b0;  end
        endcase
        NO = F_ALB[11];
        ZO = (F_ALB == 12'b0);
    end

endmodule