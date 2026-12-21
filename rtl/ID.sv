module ID(In_PC, In_IR, In_Rd, In_WriteData,
          In_RegWrite, In_ControlMux,
          In_ForwardBranchA, In_ForwardBranchB,
          In_MEMResult, Clk,
          Out_BranchPC, Out_PCSrc,
          Out_DataA, Out_DataB, Out_SE,
          Out_Funct, Out_Rs, Out_Rt, Out_Rd,
          Out_EXControl, Out_MEMControl,
          Out_WBControl,
          Reg1, Reg2, Reg3, Reg4, Reg5);

// Inputs
input [31:0] In_PC, In_IR;
input [4:0] In_Rd;
input [31:0] In_WriteData;
input In_RegWrite;
input In_ControlMux;
input [1:0] In_ForwardBranchA;
input [1:0] In_ForwardBranchB;
input [31:0] In_MEMResult;
input Clk;

// Combinational outputs
output [31:0] Out_BranchPC;
output Out_PCSrc;

// Pipeline outputs
output [31:0] Out_DataA, Out_DataB, Out_SE;
output [5:0] Out_Funct;
output [4:0] Out_Rs, Out_Rt, Out_Rd;

output [3:0] Out_EXControl;
output [1:0] Out_MEMControl;
output [1:0] Out_WBControl;

// Register outputs for testing
output [31:0] Reg1, Reg2, Reg3, Reg4, Reg5;

// Pipeline registers
reg [31:0] Out_DataA, Out_DataB, Out_SE;
reg [5:0] Out_Funct;
reg [4:0] Out_Rs, Out_Rt, Out_Rd;

reg [3:0] Out_EXControl;
reg [1:0] Out_MEMControl;
reg [1:0] Out_WBControl;

// Internal wires
wire [31:0] DataA, DataB, SE;
wire [31:0] BranchA, BranchB;

wire ALUSrc, RegDst;
wire MemWrite, MemRead;
wire Branch, MemToReg, RegWrite, Jump;

wire [1:0] ALUOp;
wire [5:0] Funct;

wire [3:0] EXControl;
wire [1:0] MEMControl, WBControl;

wire [31:0] BranchPC, JumpPC;

// Register File
RegisterFile RF(
    In_IR[25:21], DataA,
    In_IR[20:16], DataB,
    In_Rd, In_WriteData,
    In_RegWrite, Clk,
    Reg1, Reg2, Reg3, Reg4, Reg5
);

// Control Unit
Control Ctrl(
    In_IR[31:26], In_IR[5:0],
    ALUSrc, ALUOp, RegDst,
    MemWrite, MemRead, Branch,
    MemToReg, RegWrite, Funct, Jump
);

// Sign Extension
SignExtension SE1(In_IR[15:0], SE);

// Group control signals
assign EXControl = {ALUSrc, ALUOp, RegDst};
assign MEMControl = {MemWrite, MemRead};
assign WBControl = {MemToReg, RegWrite};

// Branch forwarding multiplexers
assign BranchA =
    (In_ForwardBranchA == 2'b10) ? In_MEMResult :
    (In_ForwardBranchA == 2'b01) ? In_WriteData :
    DataA;

assign BranchB =
    (In_ForwardBranchB == 2'b10) ? In_MEMResult :
    (In_ForwardBranchB == 2'b01) ? In_WriteData :
    DataB;

// Branch target address
assign BranchPC = In_PC + (SE << 2);

// Jump target address
assign JumpPC = {In_PC[31:28], In_IR[25:0], 2'b00};

// Select branch or jump target
assign Out_BranchPC = Jump ? JumpPC : BranchPC;

// Redirect PC only when not stalled
assign Out_PCSrc = !In_ControlMux &&
                  (Jump || (Branch && (BranchA == BranchB)));

// Initialize pipeline registers
initial begin
    Out_DataA = 0;
    Out_DataB = 0;
    Out_SE = 0;
    Out_Funct = 0;
    Out_Rs = 0;
    Out_Rt = 0;
    Out_Rd = 0;
    Out_EXControl = 0;
    Out_MEMControl = 0;
    Out_WBControl = 0;
end

// Update ID/EX pipeline register
always @(negedge Clk) begin

    Out_DataA <= DataA;
    Out_DataB <= DataB;

    Out_SE <= SE;

    Out_Rs <= In_IR[25:21];
    Out_Rt <= In_IR[20:16];
    Out_Rd <= In_IR[15:11];

    Out_Funct <= Funct;

    // Insert bubble when hazard is detected
    if (In_ControlMux) begin

        Out_EXControl <= 4'b0000;
        Out_MEMControl <= 2'b00;
        Out_WBControl <= 2'b00;

    end
    else begin

        Out_EXControl <= EXControl;
        Out_MEMControl <= MEMControl;
        Out_WBControl <= WBControl;

    end

end

endmodule
