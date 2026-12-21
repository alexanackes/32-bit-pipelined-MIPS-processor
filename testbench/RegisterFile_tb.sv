`timescale 1ns/1ps

module RegisterFile_tb;

reg [4:0] ReadReg1, ReadReg2;
reg [4:0] WriteReg;
reg [31:0] WriteData;
reg RegWrite, Clk;

wire [31:0] ReadData1, ReadData2;
wire [31:0] Reg1, Reg2, Reg3, Reg4, Reg5;

RegisterFile DUT(ReadReg1, ReadData1, ReadReg2,
                 ReadData2, WriteReg, WriteData,
                 RegWrite, Clk,
                 Reg1, Reg2, Reg3, Reg4, Reg5);

// Generate clock
initial Clk = 0;
always #5 Clk = ~Clk;

initial begin

    ReadReg1 = 5'd1;
    ReadReg2 = 5'd2;
    WriteReg = 5'd1;
    WriteData = 32'd5;
    RegWrite = 1;
    #10;

    // Write 3 to register 2
    WriteReg = 5'd2;
    WriteData = 32'd3;
    #10;

    // Write 8 to register 3
    WriteReg = 5'd3;
    WriteData = 32'd8;
    #10;

    // Write 2 to register 4
    WriteReg = 5'd4;
    WriteData = 32'd2;
    #10;

    // Write 1 to register 5
    WriteReg = 5'd5;
    WriteData = 32'd1;
    #10;

    // Attempt to overwrite register 0
    WriteReg = 5'd0;
    WriteData = 32'd99;
    ReadReg1 = 5'd0;
    #10;

    // Attempt to write with RegWrite disabled
    RegWrite = 0;
    WriteReg = 5'd1;
    WriteData = 32'd99;
    ReadReg1 = 5'd1;
    #10;

    $finish;

end

initial begin
    $dumpfile("RegisterFile.vcd");
    $dumpvars(0, RegisterFile_tb);
end

endmodule