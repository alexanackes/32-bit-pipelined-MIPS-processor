module MEM(In_ALUResult, In_WriteData, In_Rd,
           In_MEMControl, In_WBControl, Clk,
           Out_ReadData, Out_ALUResult,
           Out_Rd, Out_WBControl);

// Inputs
input [31:0] In_ALUResult, In_WriteData;
input [4:0] In_Rd;
input [1:0] In_MEMControl;
input [1:0] In_WBControl;
input Clk;

// Outputs
output [31:0] Out_ReadData, Out_ALUResult;
output [4:0] Out_Rd;
output [1:0] Out_WBControl;

// Pipeline registers
reg [31:0] Out_ReadData, Out_ALUResult;
reg [4:0] Out_Rd;
reg [1:0] Out_WBControl;

// Internal wires
wire MemWrite, MemRead;
wire [31:0] ReadData;

// Separate MEM control signals
assign MemWrite = In_MEMControl[1];
assign MemRead = In_MEMControl[0];

// Data Memory
DataMemory DM(
    In_ALUResult,
    In_WriteData,
    MemRead,
    MemWrite,
    Clk,
    ReadData
);

// Initialize pipeline registers
initial begin
    Out_ReadData = 0;
    Out_ALUResult = 0;
    Out_Rd = 0;
    Out_WBControl = 0;
end

// Update MEM/WB pipeline register
always @(negedge Clk) begin

    Out_ReadData <= ReadData;
    Out_ALUResult <= In_ALUResult;
    Out_Rd <= In_Rd;
    Out_WBControl <= In_WBControl;

end

endmodule
