module DataMemory(Address, WriteData, MemRead,
                  MemWrite, Clk, ReadData);

input [31:0] Address, WriteData;
input MemRead, MemWrite, Clk;

output [31:0] ReadData;

// 256 words, each containing 32 bits
reg [31:0] Memory [0:255];

integer i;

// Initialize memory to zero
initial begin
    for (i = 0; i < 256; i = i + 1)
        Memory[i] = 32'b0;
end

// Check for valid, word-aligned address
wire ValidAddress;

assign ValidAddress = (Address < 32'd1024) &&
                      (Address[1:0] == 2'b00);

// Read operation
assign ReadData = (MemRead && ValidAddress) ?
                  Memory[Address[9:2]] : 32'b0;

// Write operation
always @(posedge Clk) begin
    if (MemWrite && ValidAddress)
        Memory[Address[9:2]] <= WriteData;
end

endmodule
