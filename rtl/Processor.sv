module Processor(Clk, Reg1, Reg2, Reg3, Reg4, Reg5);

input Clk;

output [31:0] Reg1, Reg2, Reg3, Reg4, Reg5;

// IF/ID wires
wire [31:0] IF_PC, IF_IR;

// ID/EX wires
wire [31:0] ID_DataA, ID_DataB, ID_SE;
wire [5:0] ID_Funct;
wire [4:0] ID_Rs, ID_Rt, ID_Rd;

wire [3:0] ID_EXControl;
wire [1:0] ID_MEMControl;
wire [1:0] ID_WBControl;

// EX/MEM wires
wire [31:0] EX_ALUResult, EX_WriteData;
wire [4:0] EX_Rd;
wire [1:0] EX_MEMControl;
wire [1:0] EX_WBControl;

wire [4:0] EX_Dest;

// MEM/WB wires
wire [31:0] MEM_ReadData, MEM_ALUResult;
wire [4:0] MEM_Rd;
wire [1:0] MEM_WBControl;

// Writeback wires
wire [31:0] WB_WriteData;
wire [4:0] WB_Rd;
wire WB_RegWrite;

// Branch and jump wires
wire [31:0] BranchPC;
wire PCSrc;

// Hazard detection wires
wire PCWrite, IFIDWrite, ControlMux;

// Forwarding wires
wire [1:0] ForwardA, ForwardB;
wire [1:0] ForwardBranchA, ForwardBranchB;


// INSTRUCTION FETCH
IF IF_STAGE(
    .In_BranchPC(BranchPC),
    .In_PCSrc(PCSrc),
    .In_PCWrite(PCWrite),
    .In_IFIDWrite(IFIDWrite),
    .In_Flush(PCSrc),
    .Clk(Clk),

    .Out_PC(IF_PC),
    .Out_IR(IF_IR)
);


// INSTRUCTION DECODE
ID ID_STAGE(
    .In_PC(IF_PC),
    .In_IR(IF_IR),

    .In_Rd(WB_Rd),
    .In_WriteData(WB_WriteData),
    .In_RegWrite(WB_RegWrite),

    .In_ControlMux(ControlMux),
    .In_ForwardBranchA(ForwardBranchA),
    .In_ForwardBranchB(ForwardBranchB),
    .In_MEMResult(EX_ALUResult),

    .Clk(Clk),

    .Out_BranchPC(BranchPC),
    .Out_PCSrc(PCSrc),

    .Out_DataA(ID_DataA),
    .Out_DataB(ID_DataB),
    .Out_SE(ID_SE),

    .Out_Funct(ID_Funct),
    .Out_Rs(ID_Rs),
    .Out_Rt(ID_Rt),
    .Out_Rd(ID_Rd),

    .Out_EXControl(ID_EXControl),
    .Out_MEMControl(ID_MEMControl),
    .Out_WBControl(ID_WBControl),

    .Reg1(Reg1),
    .Reg2(Reg2),
    .Reg3(Reg3),
    .Reg4(Reg4),
    .Reg5(Reg5)
);


// EXECUTE
EX EX_STAGE(
    .In_DataA(ID_DataA),
    .In_DataB(ID_DataB),
    .In_SE(ID_SE),

    .In_Funct(ID_Funct),
    .In_Rt(ID_Rt),
    .In_Rd(ID_Rd),

    .In_EXControl(ID_EXControl),
    .In_MEMControl(ID_MEMControl),
    .In_WBControl(ID_WBControl),

    .In_ForwardA(ForwardA),
    .In_ForwardB(ForwardB),

    .In_MEMResult(EX_ALUResult),
    .In_WBResult(WB_WriteData),

    .Clk(Clk),

    .Out_ALUResult(EX_ALUResult),
    .Out_WriteData(EX_WriteData),
    .Out_Rd(EX_Rd),

    .Out_MEMControl(EX_MEMControl),
    .Out_WBControl(EX_WBControl),

    .Out_EXDest(EX_Dest)
);


// MEMORY
MEM MEM_STAGE(
    .In_ALUResult(EX_ALUResult),
    .In_WriteData(EX_WriteData),
    .In_Rd(EX_Rd),

    .In_MEMControl(EX_MEMControl),
    .In_WBControl(EX_WBControl),

    .Clk(Clk),

    .Out_ReadData(MEM_ReadData),
    .Out_ALUResult(MEM_ALUResult),
    .Out_Rd(MEM_Rd),
    .Out_WBControl(MEM_WBControl)
);


// WRITEBACK
WB WB_STAGE(
    .In_ALUResult(MEM_ALUResult),
    .In_ReadData(MEM_ReadData),
    .In_Rd(MEM_Rd),
    .In_WBControl(MEM_WBControl),

    .Out_WriteData(WB_WriteData),
    .Out_Rd(WB_Rd),
    .Out_RegWrite(WB_RegWrite)
);


// FORWARDING UNIT
ForwardingUnit FU(
    .ID_Rs(IF_IR[25:21]),
    .ID_Rt(IF_IR[20:16]),

    .EX_Rs(ID_Rs),
    .EX_Rt(ID_Rt),

    .MEM_Rd(EX_Rd),
    .WB_Rd(WB_Rd),

    .MEM_RegWrite(EX_WBControl[0]),
    .WB_RegWrite(WB_RegWrite),

    .MEM_MemRead(EX_MEMControl[0]),

    .ForwardA(ForwardA),
    .ForwardB(ForwardB),

    .ForwardBranchA(ForwardBranchA),
    .ForwardBranchB(ForwardBranchB)
);


// HAZARD DETECTION UNIT
HazardDetection HD(
    .ID_Rs(IF_IR[25:21]),
    .ID_Rt(IF_IR[20:16]),
    .ID_Opcode(IF_IR[31:26]),

    .EX_Rd(EX_Dest),
    .EX_MemRead(ID_MEMControl[0]),
    .EX_RegWrite(ID_WBControl[0]),

    .MEM_Rd(EX_Rd),
    .MEM_MemRead(EX_MEMControl[0]),
    .MEM_RegWrite(EX_WBControl[0]),

    .PCWrite(PCWrite),
    .IFIDWrite(IFIDWrite),
    .ControlMux(ControlMux)
);

endmodule
