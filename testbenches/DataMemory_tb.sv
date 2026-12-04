`timescale 1ns/1ps

module DataMemory_tb;

reg [31:0] Address, WriteData;
reg MemRead, MemWrite, Clk;

wire [31:0] ReadData;

DataMemory DUT(Address, WriteData, MemRead,
               MemWrite, Clk, ReadData);

// Generate clock
initial Clk = 0;
always #5 Clk = ~Clk;

initial begin

    // Store 25 at address 0
    Address = 32'd0;
    WriteData = 32'd25;
    MemWrite = 1;
    MemRead = 0;
    #10;

    // Store 50 at address 4
    Address = 32'd4;
    WriteData = 32'd50;
    #10;

    // Store 75 at address 8
    Address = 32'd8;
    WriteData = 32'd75;
    #10;

    // Read address 0
    MemWrite = 0;
    MemRead = 1;
    Address = 32'd0;
    #10;

    // Read address 4
    Address = 32'd4;
    #10;

    // Read address 8
    Address = 32'd8;
    #10;

    // Attempt write with MemWrite disabled
    Address = 32'd0;
    WriteData = 32'd99;
    #10;

    // Disable reading
    MemRead = 0;
    #10;

    $finish;

end

initial begin
    $dumpfile("DataMemory.vcd");
    $dumpvars(0, DataMemory_tb);
end

endmodule
