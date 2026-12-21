`timescale 1ns/1ps

module MEM_tb;

reg [31:0] In_ALUResult, In_WriteData;
reg [4:0] In_Rd;
reg [1:0] In_MEMControl;
reg [1:0] In_WBControl;
reg Clk;

wire [31:0] Out_ReadData, Out_ALUResult;
wire [4:0] Out_Rd;
wire [1:0] Out_WBControl;

MEM DUT(
    In_ALUResult, In_WriteData, In_Rd,
    In_MEMControl, In_WBControl, Clk,
    Out_ReadData, Out_ALUResult,
    Out_Rd, Out_WBControl
);

// Generate clock
initial Clk = 0;
always #5 Clk = ~Clk;

initial begin

    // Arithmetic instruction
    In_ALUResult = 32'd15;
    In_WriteData = 0;
    In_Rd = 5'd3;
    In_MEMControl = 2'b00;
    In_WBControl = 2'b01;
    #12;

    // Store 25 at address 0
    In_ALUResult = 32'd0;
    In_WriteData = 32'd25;
    In_Rd = 0;
    In_MEMControl = 2'b10;
    In_WBControl = 2'b00;
    #10;

    // Store 50 at address 4
    In_ALUResult = 32'd4;
    In_WriteData = 32'd50;
    #10;

    // Load from address 0 into register 1
    In_ALUResult = 32'd0;
    In_MEMControl = 2'b01;
    In_WBControl = 2'b11;
    In_Rd = 5'd1;
    #10;

    // Load from address 4 into register 2
    In_ALUResult = 32'd4;
    In_Rd = 5'd2;
    #10;

    // Another arithmetic instruction
    In_ALUResult = 32'd100;
    In_MEMControl = 2'b00;
    In_WBControl = 2'b01;
    In_Rd = 5'd5;
    #10;

    // NOP
    In_ALUResult = 0;
    In_Rd = 0;
    In_WBControl = 2'b00;
    #10;

    $finish;

end

initial begin
    $dumpfile("MEM.vcd");
    $dumpvars(0, MEM_tb);
end

endmodule
