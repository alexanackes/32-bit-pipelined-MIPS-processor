module WB(In_ReadData, In_ALUResult, In_Rd,
          In_WBControl, Out_WriteData,
          Out_Rd, Out_RegWrite);

// Inputs
input [31:0] In_ReadData, In_ALUResult;
input [4:0] In_Rd;
input [1:0] In_WBControl;

// Outputs
output [31:0] Out_WriteData;
output [4:0] Out_Rd;
output Out_RegWrite;

// Internal wire
wire MemToReg;

// Separate WB control signals
assign MemToReg = In_WBControl[1];
assign Out_RegWrite = In_WBControl[0];

// Writeback multiplexer
assign Out_WriteData = MemToReg ?
                       In_ReadData : In_ALUResult;

// Pass destination register
assign Out_Rd = In_Rd;

endmodule
