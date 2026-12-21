`timescale 1ns/1ps

module ForwardingUnit_tb;

reg [4:0] ID_Rs, ID_Rt;
reg [4:0] EX_Rs, EX_Rt;
reg [4:0] MEM_Rd, WB_Rd;

reg MEM_RegWrite, WB_RegWrite;
reg MEM_MemRead;

wire [1:0] ForwardA, ForwardB;
wire [1:0] ForwardBranchA, ForwardBranchB;

ForwardingUnit DUT(
    ID_Rs, ID_Rt, EX_Rs, EX_Rt,
    MEM_Rd, WB_Rd,
    MEM_RegWrite, WB_RegWrite,
    MEM_MemRead,
    ForwardA, ForwardB,
    ForwardBranchA, ForwardBranchB
);

initial begin

    ID_Rs = 5'd1;
    ID_Rt = 5'd2;
    EX_Rs = 5'd1;
    EX_Rt = 5'd2;

    MEM_Rd = 5'd1;
    WB_Rd = 5'd2;

    // No forwarding
    MEM_RegWrite = 0;
    WB_RegWrite = 0;
    MEM_MemRead = 0;
    #10;

    // Forward A from MEM
    MEM_RegWrite = 1;
    #10;

    // Forward B from WB
    WB_RegWrite = 1;
    #10;

    // MEM takes priority over WB
    WB_Rd = 5'd1;
    #10;

    // Forward A from WB only
    MEM_RegWrite = 0;
    #10;

    // Forward B from MEM
    MEM_RegWrite = 1;
    MEM_Rd = 5'd2;
    WB_RegWrite = 0;
    #10;

    // Ignore register zero
    MEM_Rd = 5'd0;
    EX_Rs = 5'd0;
    ID_Rs = 5'd0;
    #10;

    // Do not forward load address or stale WB value
    MEM_Rd = 5'd2;
    WB_Rd = 5'd2;
    WB_RegWrite = 1;
    MEM_MemRead = 1;
    #10;

    // Different registers in ID and EX
    MEM_MemRead = 0;
    MEM_Rd = 5'd3;
    WB_Rd = 5'd4;

    EX_Rs = 5'd3;
    EX_Rt = 5'd4;

    ID_Rs = 5'd4;
    ID_Rt = 5'd3;
    #10;

    $finish;

end

initial begin
    $dumpfile("ForwardingUnit.vcd");
    $dumpvars(0, ForwardingUnit_tb);
end

endmodule
