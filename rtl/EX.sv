module EX(In_DataA, In_DataB, In_SE,
          In_Funct, In_Rt, In_Rd,
          In_EXControl, In_MEMControl, In_WBControl,
          In_ForwardA, In_ForwardB,
          In_MEMResult, In_WBResult, Clk,
          Out_ALUResult, Out_WriteData, Out_Rd,
          Out_MEMControl, Out_WBControl,
          Out_EXDest);

// Inputs
input [31:0] In_DataA, In_DataB, In_SE;
input [5:0] In_Funct;
input [4:0] In_Rt, In_Rd;

input [3:0] In_EXControl;
input [1:0] In_MEMControl;
input [1:0] In_WBControl;

input [1:0] In_ForwardA, In_ForwardB;
input [31:0] In_MEMResult, In_WBResult;
input Clk;

// Outputs
output [31:0] Out_ALUResult, Out_WriteData;
output [4:0] Out_Rd;
output [1:0] Out_MEMControl;
output [1:0] Out_WBControl;

// Combinational destination for hazard detection
output [4:0] Out_EXDest;

// Pipeline registers
reg [31:0] Out_ALUResult, Out_WriteData;
reg [4:0] Out_Rd;
reg [1:0] Out_MEMControl;
reg [1:0] Out_WBControl;

// Internal wires
wire ALUSrc, RegDst;
wire [1:0] ALUOp;
wire [2:0] op;

wire [31:0] ForwardedA, ForwardedB;
wire [31:0] ALUInputB;
wire [31:0] ALUResult;

wire Set, Zero, Overflow;

// Separate EX control signals
assign ALUSrc = In_EXControl[3];
assign ALUOp = In_EXControl[2:1];
assign RegDst = In_EXControl[0];

// Forwarding multiplexer A
assign ForwardedA =
    (In_ForwardA == 2'b10) ? In_MEMResult :
    (In_ForwardA == 2'b01) ? In_WBResult :
    In_DataA;

// Forwarding multiplexer B
assign ForwardedB =
    (In_ForwardB == 2'b10) ? In_MEMResult :
    (In_ForwardB == 2'b01) ? In_WBResult :
    In_DataB;

// ALUSrc multiplexer
assign ALUInputB = ALUSrc ? In_SE : ForwardedB;

// Destination register multiplexer
assign Out_EXDest = RegDst ? In_Rd : In_Rt;

// ALU Control Unit
ALUControl AC(ALUOp, In_Funct, op);

// 32-bit ALU
ALU32Bit ALU(
    ForwardedA, ALUInputB, op,
    ALUResult, Set, Zero, Overflow
);

// Initialize pipeline registers
initial begin
    Out_ALUResult = 0;
    Out_WriteData = 0;
    Out_Rd = 0;
    Out_MEMControl = 0;
    Out_WBControl = 0;
end

// Update EX/MEM pipeline register
always @(negedge Clk) begin

    Out_ALUResult <= ALUResult;
    Out_WriteData <= ForwardedB;
    Out_Rd <= Out_EXDest;

    Out_MEMControl <= In_MEMControl;
    Out_WBControl <= In_WBControl;

end

endmodule
