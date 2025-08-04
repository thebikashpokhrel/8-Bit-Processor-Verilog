module alu (
    input [7:0] a,
    input [7:0] b,
    input [3:0] op,
    output reg [7:0] result,
    output reg zero_flag,
    output reg carry_flag
);

    parameter AND = 4'b0000;
    parameter OR  = 4'b0001;
    parameter NOT = 4'b0010;
    parameter XOR = 4'b0011;
    parameter ADD = 4'b0100;
    parameter SUB = 4'b0101;
    parameter SHL = 4'b0110;
    parameter SHR = 4'b0111;
    parameter CMP = 4'b1000;

    always @(*) begin
        carry_flag = 0;
        case (op)
            AND: result = a & b;
            OR:  result = a | b;
            NOT: result = ~a;
            XOR: result = a ^ b;
            ADD: {carry_flag, result} = a + b;
            SUB: {carry_flag, result} = a - b;
            SHL: {carry_flag, result} = {a, 1'b0};
            SHR: {result, carry_flag} = {1'b0, a};
            CMP: begin
                result = a - b;
                carry_flag = (a < b);
            end
            default: result = 8'h00;
        endcase
        zero_flag = (result == 8'h00);
    end
endmodule