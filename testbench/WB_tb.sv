`timescale 1ns/1ps

module WB_tb;

reg [31:0] In_ReadData, In_ALUResult;
reg [4:0] In_Rd;
reg [1:0] In_WBControl;

wire [31:0] Out_WriteData;
wire [4:0] Out_Rd;
wire Out_RegWrite;

WB DUT(
    In_ReadData, In_ALUResult, In_Rd,
    In_WBControl, Out_WriteData,
    Out_Rd, Out_RegWrite
);

initial begin

    // Arithmetic instruction
    In_ReadData = 32'd25;
    In_ALUResult = 32'd8;
    In_Rd = 5'd3;
    In_WBControl = 2'b01;
    #10;

    // Load word
    In_ReadData = 32'd50;
    In_ALUResult = 32'd4;
    In_Rd = 5'd2;
    In_WBControl = 2'b11;
    #10;

    // Store word (no register write)
    In_ALUResult = 32'd12;
    In_Rd = 5'd1;
    In_WBControl = 2'b00;
    #10;

    // ADDI
    In_ALUResult = 32'd100;
    In_Rd = 5'd5;
    In_WBControl = 2'b01;
    #10;

    // NOP
    In_ReadData = 0;
    In_ALUResult = 0;
    In_Rd = 0;
    In_WBControl = 2'b00;
    #10;

    $finish;

end

initial begin
    $dumpfile("WB.vcd");
    $dumpvars(0, WB_tb);
end

endmodule
