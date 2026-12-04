`timescale 1ns/1ps

module EX_tb;

reg [31:0] In_DataA, In_DataB, In_SE;
reg [5:0] In_Funct;
reg [4:0] In_Rt, In_Rd;

reg [3:0] In_EXControl;
reg [1:0] In_MEMControl;
reg [1:0] In_WBControl;

reg [1:0] In_ForwardA, In_ForwardB;
reg [31:0] In_MEMResult, In_WBResult;
reg Clk;

wire [31:0] Out_ALUResult, Out_WriteData;
wire [4:0] Out_Rd, Out_EXDest;
wire [1:0] Out_MEMControl;
wire [1:0] Out_WBControl;

EX DUT(
    In_DataA, In_DataB, In_SE,
    In_Funct, In_Rt, In_Rd,
    In_EXControl, In_MEMControl, In_WBControl,
    In_ForwardA, In_ForwardB,
    In_MEMResult, In_WBResult, Clk,
    Out_ALUResult, Out_WriteData, Out_Rd,
    Out_MEMControl, Out_WBControl,
    Out_EXDest
);

// Generate clock
initial Clk = 0;
always #5 Clk = ~Clk;

initial begin

    In_DataA = 32'd5;
    In_DataB = 32'd3;
    In_SE = 32'd4;

    In_Rt = 5'd2;
    In_Rd = 5'd3;

    In_ForwardA = 0;
    In_ForwardB = 0;

    In_MEMResult = 0;
    In_WBResult = 0;

    In_EXControl = 4'b0101;
    In_MEMControl = 2'b00;
    In_WBControl = 2'b01;

    // ADD: 5 + 3 = 8
    In_Funct = 6'b100000;
    #12;

    // SUB: 5 - 3 = 2
    In_Funct = 6'b100010;
    #10;

    // AND: 5 & 3 = 1
    In_Funct = 6'b100100;
    #10;

    // OR: 5 | 3 = 7
    In_Funct = 6'b100101;
    #10;

    // SLT: 5 < 3 = 0
    In_Funct = 6'b101010;
    #10;

    // ADDI: 5 + 4 = 9
    In_EXControl = 4'b1000;
    #10;

    // LW: address = 5 + 3 = 8
    In_SE = 32'd3;
    In_MEMControl = 2'b01;
    In_WBControl = 2'b11;
    #10;

    // SW: address = 8, store value = 3
    In_MEMControl = 2'b10;
    In_WBControl = 2'b00;
    #10;

    // ADD with MEM forwarding on A
    // 10 + 3 = 13
    In_EXControl = 4'b0101;
    In_MEMControl = 2'b00;
    In_WBControl = 2'b01;
    In_Funct = 6'b100000;
    In_ForwardA = 2'b10;
    In_MEMResult = 32'd10;
    #10;

    // ADD with WB forwarding on B
    // 10 + 20 = 30
    In_ForwardB = 2'b01;
    In_WBResult = 32'd20;
    #10;

    // SW with forwarded store data
    // Address = 5 + 3 = 8
    // Store value = 20
    In_EXControl = 4'b1000;
    In_MEMControl = 2'b10;
    In_WBControl = 2'b00;
    In_ForwardA = 0;
    #10;

    $finish;

end

initial begin
    $dumpfile("EX.vcd");
    $dumpvars(0, EX_tb);
end

endmodule
