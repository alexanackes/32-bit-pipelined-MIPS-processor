`timescale 1ns/1ps

module Control_tb;

reg [5:0] Opcode, FunctIn;

wire ALUSrc, RegDst;
wire MemWrite, MemRead;
wire Branch, MemToReg, RegWrite;
wire [1:0] ALUOp;
wire [5:0] Funct;
wire Jump;

Control DUT(Opcode, FunctIn, ALUSrc, ALUOp,
            RegDst, MemWrite, MemRead, Branch,
            MemToReg, RegWrite, Funct, Jump);

initial begin

    // R-type ADD
    Opcode = 6'b000000;
    FunctIn = 6'b100000;
    #10;

    // ADDI
    Opcode = 6'b001000;
    FunctIn = 0;
    #10;

    // LW
    Opcode = 6'b100011;
    #10;

    // SW
    Opcode = 6'b101011;
    #10;

    // BEQ
    Opcode = 6'b000100;
    #10;

    // Jump
    Opcode = 6'b000010;
    #10;

    // NOP
    Opcode = 6'b000000;
    FunctIn = 6'b000000;
    #10;

    $finish;

end

initial begin
    $dumpfile("Control.vcd");
    $dumpvars(0, Control_tb);
end

endmodule
