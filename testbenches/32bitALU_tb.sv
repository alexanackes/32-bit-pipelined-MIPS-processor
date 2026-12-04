`timescale 1ns/1ps

module ALU32Bit_tb;

reg [31:0] a, b;
reg [2:0] op;

wire [31:0] result;
wire set, zero, overflow;

ALU32Bit DUT(a, b, op, result, set, zero, overflow);

initial begin
    a = 32'd12;
    b = 32'd10;

    op = 3'b000; #10; // AND
    op = 3'b001; #10; // OR
    op = 3'b010; #10; // ADD
    op = 3'b110; #10; // SUB
    op = 3'b111; #10; // SLT

    a = 32'd5;
    b = 32'd10;
    #10; // SLT

    a = 32'd65535;
    b = 32'd1;
    op = 3'b010;
    #10; // Carry between 16-bit ALUs

    a = 32'd10;
    b = 32'd10;
    op = 3'b110;
    #10; // Zero detection

    a = 32'h7FFFFFFF;
    b = 32'd1;
    op = 3'b010;
    #10; // Overflow detection

    a = 32'h80000000;
    b = 32'd1;
    op = 3'b111;
    #10; // Signed SLT

    $finish;
end

initial begin
    $dumpfile("ALU32Bit.vcd");
    $dumpvars(0, ALU32Bit_tb);
end

endmodule

