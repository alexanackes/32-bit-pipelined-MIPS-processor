`timescale 1ns/1ps

module ALUControl_tb;

reg [1:0] ALUOp;
reg [5:0] Funct;

wire [2:0] op;

ALUControl DUT(ALUOp, Funct, op);

initial begin

    // LW, SW, ADDI
    ALUOp = 2'b00;
    Funct = 6'b000000;
    #10;

    // BEQ
    ALUOp = 2'b01;
    #10;

    // R-type ADD
    ALUOp = 2'b10;
    Funct = 6'b100000;
    #10;

    // SUB
    Funct = 6'b100010;
    #10;

    // AND
    Funct = 6'b100100;
    #10;

    // OR
    Funct = 6'b100101;
    #10;

    // SLT
    Funct = 6'b101010;
    #10;

    $finish;

end

initial begin
    $dumpfile("ALUControl.vcd");
    $dumpvars(0, ALUControl_tb);
end

endmodule
