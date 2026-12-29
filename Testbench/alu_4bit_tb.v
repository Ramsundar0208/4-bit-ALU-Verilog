`timescale 1ns/1ps

module alu_4bit_tb;

reg [3:0] A, B, opcode;
reg [3:0] expected;

wire [3:0] result;
wire carry, zero, overflow, negative;

integer passed, failed;

alu_4bit uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry),
    .zero(zero),
    .overflow(overflow),
    .negative(negative)
);

task check_result;
    input [3:0] op;
    input [3:0] exp;

    begin
        opcode = op;
        expected = exp;
        #10;

        if (result === expected) begin
            $display("Opcode=%b Expected=%b Actual=%b PASS",
                     opcode, expected, result);
            passed = passed + 1;
        end
        else begin
            $display("Opcode=%b Expected=%b Actual=%b FAIL",
                     opcode, expected, result);
            failed = failed + 1;
        end
    end
endtask

initial begin
    passed = 0;
    failed = 0;

    A = 4'b1010;
    B = 4'b0011;

    $display("---- 4-BIT ALU VERIFICATION ----");

    check_result(4'b0000, 4'b1101);
    check_result(4'b0001, 4'b0111);
    check_result(4'b0010, 4'b0010);
    check_result(4'b0011, 4'b1011);
    check_result(4'b0100, 4'b1001);
    check_result(4'b0101, 4'b1101);
    check_result(4'b0110, 4'b0100);
    check_result(4'b0111, 4'b0101);
    check_result(4'b1000, 4'b1011);
    check_result(4'b1001, 4'b1001);

    $display("-------------------------------");
    $display("TOTAL PASSED = %0d", passed);
    $display("TOTAL FAILED = %0d", failed);

    $finish;
end

endmodule