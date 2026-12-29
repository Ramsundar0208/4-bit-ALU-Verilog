module alu_4bit (
    input  [3:0] A,
    input  [3:0] B,
    input  [3:0] opcode,

    output reg [3:0] result,
    output reg carry,
    output reg zero,
    output reg overflow,
    output reg negative
);

reg [4:0] temp;

always @(*) begin

    result = 4'b0000;
    carry = 1'b0;
    overflow = 1'b0;

    case (opcode)

        4'b0000: begin
            temp = {1'b0, A} + {1'b0, B};
            result = temp[3:0];
            carry = temp[4];
            overflow = (~(A[3] ^ B[3])) & (A[3] ^ result[3]);
        end

        4'b0001: begin
            temp = {1'b0, A} - {1'b0, B};
            result = temp[3:0];
            carry = (A >= B);
            overflow = (A[3] ^ B[3]) & (A[3] ^ result[3]);
        end

        4'b0010: result = A & B;

        4'b0011: result = A | B;

        4'b0100: result = A ^ B;

        4'b0101: result = ~(A & B);

        4'b0110: result = ~(A | B);

        4'b0111: result = ~A;

        4'b1000: begin
            temp = {1'b0, A} + 5'b00001;
            result = temp[3:0];
            carry = temp[4];
        end

        4'b1001: begin
            temp = {1'b0, A} - 5'b00001;
            result = temp[3:0];
            carry = (A != 0);
        end

        default: result = 4'b0000;

    endcase

    zero = (result == 4'b0000);
    negative = result[3];

end

endmodule