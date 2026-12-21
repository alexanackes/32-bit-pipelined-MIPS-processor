module HazardDetection(ID_Rs, ID_Rt, ID_Opcode,
                       EX_Rd, EX_MemRead, EX_RegWrite,
                       MEM_Rd, MEM_MemRead, MEM_RegWrite,
                       PCWrite, IFIDWrite, ControlMux);

input [4:0] ID_Rs, ID_Rt;
input [5:0] ID_Opcode;

input [4:0] EX_Rd, MEM_Rd;

input EX_MemRead, EX_RegWrite;
input MEM_MemRead, MEM_RegWrite;

output reg PCWrite;
output reg IFIDWrite;
output reg ControlMux;

reg UsesRs, UsesRt, IsBranch;
reg Stall;

always @(*) begin

    // Determine which source registers are used
    UsesRs = 0;
    UsesRt = 0;
    IsBranch = 0;

    case (ID_Opcode)

        // R-type
        6'b000000: begin
            UsesRs = 1;
            UsesRt = 1;
        end

        // ADDI and LW
        6'b001000, 6'b100011: begin
            UsesRs = 1;
        end

        // SW
        6'b101011: begin
            UsesRs = 1;
            UsesRt = 1;
        end

        // BEQ
        6'b000100: begin
            UsesRs = 1;
            UsesRt = 1;
            IsBranch = 1;
        end

        default: begin
            UsesRs = 0;
            UsesRt = 0;
        end

    endcase

    // Default: no stall
    Stall = 0;

    // Load-use hazard
    if (EX_MemRead && (EX_Rd != 5'd0) &&
        ((UsesRs && (EX_Rd == ID_Rs)) ||
         (UsesRt && (EX_Rd == ID_Rt))))
        Stall = 1;

    // Branch depends on an instruction in EX
    if (IsBranch && EX_RegWrite &&
        (EX_Rd != 5'd0) &&
        ((EX_Rd == ID_Rs) ||
         (EX_Rd == ID_Rt)))
        Stall = 1;

    // Branch depends on a load in MEM
    if (IsBranch && MEM_MemRead && MEM_RegWrite &&
        (MEM_Rd != 5'd0) &&
        ((MEM_Rd == ID_Rs) ||
         (MEM_Rd == ID_Rt)))
        Stall = 1;

    // Generate control signals
    PCWrite = ~Stall;
    IFIDWrite = ~Stall;
    ControlMux = Stall;

end

endmodule
