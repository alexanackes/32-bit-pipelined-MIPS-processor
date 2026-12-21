module ForwardingUnit(ID_Rs, ID_Rt, EX_Rs, EX_Rt,
                      MEM_Rd, WB_Rd,
                      MEM_RegWrite, WB_RegWrite,
                      MEM_MemRead,
                      ForwardA, ForwardB,
                      ForwardBranchA, ForwardBranchB);

input [4:0] ID_Rs, ID_Rt;
input [4:0] EX_Rs, EX_Rt;
input [4:0] MEM_Rd, WB_Rd;

input MEM_RegWrite, WB_RegWrite;
input MEM_MemRead;

output reg [1:0] ForwardA, ForwardB;
output reg [1:0] ForwardBranchA, ForwardBranchB;

always @(*) begin

    // Default: no forwarding
    ForwardA = 2'b00;
    ForwardB = 2'b00;
    ForwardBranchA = 2'b00;
    ForwardBranchB = 2'b00;

    // EX stage: first operand
    if (MEM_RegWrite && (MEM_Rd != 5'd0) &&
        (MEM_Rd == EX_Rs)) begin

        if (!MEM_MemRead)
            ForwardA = 2'b10;

    end
    else if (WB_RegWrite && (WB_Rd != 5'd0) &&
             (WB_Rd == EX_Rs))
        ForwardA = 2'b01;

    // EX stage: second operand
    if (MEM_RegWrite && (MEM_Rd != 5'd0) &&
        (MEM_Rd == EX_Rt)) begin

        if (!MEM_MemRead)
            ForwardB = 2'b10;

    end
    else if (WB_RegWrite && (WB_Rd != 5'd0) &&
             (WB_Rd == EX_Rt))
        ForwardB = 2'b01;

    // ID stage: first branch operand
    if (MEM_RegWrite && (MEM_Rd != 5'd0) &&
        (MEM_Rd == ID_Rs)) begin

        if (!MEM_MemRead)
            ForwardBranchA = 2'b10;

    end
    else if (WB_RegWrite && (WB_Rd != 5'd0) &&
             (WB_Rd == ID_Rs))
        ForwardBranchA = 2'b01;

    // ID stage: second branch operand
    if (MEM_RegWrite && (MEM_Rd != 5'd0) &&
        (MEM_Rd == ID_Rt)) begin

        if (!MEM_MemRead)
            ForwardBranchB = 2'b10;

    end
    else if (WB_RegWrite && (WB_Rd != 5'd0) &&
             (WB_Rd == ID_Rt))
        ForwardBranchB = 2'b01;

end

endmodule