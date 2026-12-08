
`timescale 1ns/1ps

module alu_tb;

reg [3:0] A, B;
reg [2:0] sel;

wire [3:0] result;
wire carry, zero;

integer errors;

alu uut (
    .A(A),
    .B(B),
    .sel(sel),
    .result(result),
    .carry(carry),
    .zero(zero)
);

initial begin

    // Generate waveform
    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    errors = 0;

    // Test 1: Addition
    A = 4'd5; B = 4'd3; sel = 3'b000;
    #10;
    if (result !== 4'd8 || carry !== 1'b0) begin
        $display("FAIL: Addition");
        errors = errors + 1;
    end else
        $display("PASS: Addition");

    // Test 2: Subtraction
    A = 4'd9; B = 4'd4; sel = 3'b001;
    #10;
    if (result !== 4'd5) begin
        $display("FAIL: Subtraction");
        errors = errors + 1;
    end else
        $display("PASS: Subtraction");

    // Test 3: AND
    A = 4'b1100; B = 4'b1010; sel = 3'b010;
    #10;
    if (result !== 4'b1000) begin
        $display("FAIL: AND");
        errors = errors + 1;
    end else
        $display("PASS: AND");

    // Test 4: OR
    A = 4'b1100; B = 4'b1010; sel = 3'b011;
    #10;
    if (result !== 4'b1110) begin
        $display("FAIL: OR");
        errors = errors + 1;
    end else
        $display("PASS: OR");

    // Test 5: XOR
    A = 4'b1100; B = 4'b1010; sel = 3'b100;
    #10;
    if (result !== 4'b0110) begin
        $display("FAIL: XOR");
        errors = errors + 1;
    end else
        $display("PASS: XOR");

    // Test 6: Zero flag
    A = 4'd0; B = 4'd0; sel = 3'b000;
    #10;
    if (zero !== 1'b1) begin
        $display("FAIL: Zero flag");
        errors = errors + 1;
    end else
        $display("PASS: Zero flag");

    // Test 7: Addition Overflow
    A = 4'd15; B = 4'd1; sel = 3'b000;
    #10;
    if (result !== 4'd0 || carry !== 1'b1) begin
        $display("FAIL: Addition Overflow");
        errors = errors + 1;
    end else
        $display("PASS: Addition Overflow");

    // Final result
    if (errors == 0)
        $display("ALL TESTS PASSED");
    else
        $display("TOTAL FAILURES: %0d", errors);

    $finish;
end

endmodule
