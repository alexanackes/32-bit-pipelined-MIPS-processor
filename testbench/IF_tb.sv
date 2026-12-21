`timescale 1ns/1ps

module IF_tb;

reg [31:0] In_BranchPC;
reg In_PCSrc;
reg In_PCWrite;
reg In_IFIDWrite;
reg In_Flush;
reg Clk;

wire [31:0] Out_PC;
wire [31:0] Out_IR;

IF DUT(In_BranchPC, In_PCSrc, In_PCWrite,
       In_IFIDWrite, In_Flush, Clk,
       Out_PC, Out_IR);

// Generate clock
initial Clk = 0;
always #5 Clk = ~Clk;

initial begin

    // Normal instruction fetching
    In_BranchPC = 0;
    In_PCSrc = 0;
    In_PCWrite = 1;
    In_IFIDWrite = 1;
    In_Flush = 0;
    #32;

    // Stall
    In_PCWrite = 0;
    In_IFIDWrite = 0;
    #20;

    // Resume fetching
    In_PCWrite = 1;
    In_IFIDWrite = 1;
    #10;

    // Taken branch
    In_BranchPC = 32'd4;
    In_PCSrc = 1;
    In_Flush = 1;
    #10;

    // Resume sequential fetching
    In_PCSrc = 0;
    In_Flush = 0;
    #30;

    $finish;

end

initial begin
    $dumpfile("IF.vcd");
    $dumpvars(0, IF_tb);
end

endmodule
