module IF(In_BranchPC, In_PCSrc, In_PCWrite,
          In_IFIDWrite, In_Flush, Clk,
          Out_PC, Out_IR);

// Inputs
input [31:0] In_BranchPC;
input In_PCSrc;
input In_PCWrite;
input In_IFIDWrite;
input In_Flush;
input Clk;

// Outputs
output [31:0] Out_PC;
output [31:0] Out_IR;

// Output registers
reg [31:0] Out_PC;
reg [31:0] Out_IR;

// Program counter
reg [31:0] PC;

// Internal wires
wire [31:0] PCPlus4;
wire [31:0] NextPC;
wire [31:0] Instruction;

// Initialize registers
initial begin
    PC = 32'b0;
    Out_PC = 32'b0;
    Out_IR = 32'b0;
end

// Calculate PC + 4
assign PCPlus4 = PC + 32'd4;

// Select the next program counter
assign NextPC = In_PCSrc ? In_BranchPC : PCPlus4;

// Instruction memory
InstructionMemory IM(PC, Instruction);

// Assign outputs at negative clock edge
always @(negedge Clk) begin

    if (In_PCWrite)
        PC <= NextPC;

    if (In_IFIDWrite) begin

        Out_PC <= PCPlus4;

        if (In_Flush)
            Out_IR <= 32'b0;
        else
            Out_IR <= Instruction;

    end

end

endmodule
