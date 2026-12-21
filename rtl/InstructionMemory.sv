module InstructionMemory(Address, Instruction);

input [31:0] Address;
output [31:0] Instruction;

// Instruction memory: 256 words, 32 bits each
reg [31:0] Memory [0:255];

integer i;

initial begin

    // Initialize memory to NOP instructions
    for (i = 0; i < 256; i = i + 1)
        Memory[i] = 32'h00000000;

    // Test program
    Memory[0] = 32'h20010005; // addi $1, $0, 5
    Memory[1] = 32'h20020003; // addi $2, $0, 3
    Memory[2] = 32'h00221820; // add  $3, $1, $2
    Memory[3] = 32'h00222022; // sub  $4, $1, $2
    Memory[4] = 32'h00222824; // and  $5, $1, $2

end

// Convert byte address to word index
assign Instruction = (Address < 32'd1024) ?
                     Memory[Address[9:2]] : 32'h00000000;

endmodule
