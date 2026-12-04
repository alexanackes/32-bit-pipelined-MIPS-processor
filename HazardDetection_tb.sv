`timescale 1ns/1ps

module HazardDetection_tb;

reg [4:0] ID_Rs, ID_Rt;
reg [5:0] ID_Opcode;

reg [4:0] EX_Rd, MEM_Rd;

reg EX_MemRead, EX_RegWrite;
reg MEM_MemRead, MEM_RegWrite;

wire PCWrite, IFIDWrite, ControlMux;

HazardDetection DUT(
    ID_Rs, ID_Rt, ID_Opcode,
    EX_Rd, EX_MemRead, EX_RegWrite,
    MEM_Rd, MEM_MemRead, MEM_RegWrite,
    PCWrite, IFIDWrite, ControlMux
);

initial begin

    ID_Rs = 5'd1;
    ID_Rt = 5'd2;
    ID_Opcode = 6'b000000;

    EX_Rd = 5'd1;
    MEM_Rd = 5'd1;

    EX_MemRead = 0;
    EX_RegWrite = 0;
    MEM_MemRead = 0;
    MEM_RegWrite = 0;

    // No hazard
    #10;

    // Load-use hazard involving Rs
    EX_MemRead = 1;
    EX_RegWrite = 1;
    #10;

    // Load-use hazard involving Rt
    EX_Rd = 5'd2;
    #10;

    // No matching register
    EX_Rd = 5'd3;
    #10;

    // ADDI: Rt is a destination, not a source
    ID_Opcode = 6'b001000;
    EX_Rd = 5'd2;
    #10;

    // Branch depends on instruction in EX
    ID_Opcode = 6'b000100;
    EX_MemRead = 0;
    EX_Rd = 5'd1;
    #10;

    // Branch depends on load in MEM
    EX_RegWrite = 0;
    MEM_MemRead = 1;
    MEM_RegWrite = 1;
    #10;

    // Branch depends on ALU result in MEM
    // Forwarding can resolve this
    MEM_MemRead = 0;
    #10;

    // Ignore register zero
    ID_Rs = 5'd0;
    EX_Rd = 5'd0;
    EX_MemRead = 1;
    EX_RegWrite = 1;
    #10;

    // Jump does not use source registers
    ID_Opcode = 6'b000010;
    EX_Rd = 5'd2;
    #10;

    $finish;

end

initial begin
    $dumpfile("HazardDetection.vcd");
    $dumpvars(0, HazardDetection_tb);
end

endmodule
