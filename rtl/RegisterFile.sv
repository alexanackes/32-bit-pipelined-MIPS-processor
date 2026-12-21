module RegisterFile(ReadReg1, ReadData1, ReadReg2,
                    ReadData2, WriteReg, WriteData,
                    RegWrite, Clk,
                    Reg1, Reg2, Reg3, Reg4, Reg5);

input [4:0] ReadReg1, ReadReg2;
input [4:0] WriteReg;
input [31:0] WriteData;
input RegWrite, Clk;

output [31:0] ReadData1, ReadData2;
output [31:0] Reg1, Reg2, Reg3, Reg4, Reg5;

// 32 registers, each containing 32 bits
reg [31:0] Registers [0:31];

integer i;

// Initialize all registers to zero
initial begin
    for (i = 0; i < 32; i = i + 1)
        Registers[i] = 32'b0;
end

// Read operations
assign ReadData1 = Registers[ReadReg1];
assign ReadData2 = Registers[ReadReg2];

// Write operation
  always @(posedge Clk) begin // chose posedge so values can settle before negedge
    if (RegWrite && (WriteReg != 5'd0))
        Registers[WriteReg] <= WriteData;
end

// Additional outputs for testing
assign Reg1 = Registers[1];
assign Reg2 = Registers[2];
assign Reg3 = Registers[3];
assign Reg4 = Registers[4];
assign Reg5 = Registers[5];

endmodule