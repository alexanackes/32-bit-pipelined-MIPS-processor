`timescale 1ns/1ps

module ID_tb;

reg [31:0] In_PC, In_IR;
reg [4:0] In_Rd;
reg [31:0] In_WriteData;

reg In_RegWrite, In_ControlMux;
reg [1:0] In_ForwardBranchA;
reg [1:0] In_ForwardBranchB;
reg [31:0] In_MEMResult;
reg Clk;

wire [31:0] Out_BranchPC;
wire Out_PCSrc;

wire [31:0] Out_DataA, Out_DataB, Out_SE;
wire [5:0] Out_Funct;
wire [4:0] Out_Rs, Out_Rt, Out_Rd;

wire [3:0] Out_EXControl;
wire [1:0] Out_MEMControl;
wire [1:0] Out_WBControl;

wire [31:0] Reg1, Reg2, Reg3, Reg4, Reg5;

ID DUT(
    In_PC, In_IR, In_Rd, In_WriteData,
    In_RegWrite, In_ControlMux,
    In_ForwardBranchA, In_ForwardBranchB,
    In_MEMResult, Clk,
    Out_BranchPC, Out_PCSrc,
    Out_DataA, Out_DataB, Out_SE,
    Out_Funct, Out_Rs, Out_Rt, Out_Rd,
    Out_EXControl, Out_MEMControl,
    Out_WBControl,
    Reg1, Reg2, Reg3, Reg4, Reg5
);

// Generate clock
initial Clk = 0;
always #5 Clk = ~Clk;

initial begin

    In_PC = 32'd4;
    In_IR = 32'b0;

    In_ControlMux = 0;
    In_ForwardBranchA = 0;
    In_ForwardBranchB = 0;
    In_MEMResult = 0;

    // Initialize register 1 to 5
    In_Rd = 5'd1;
    In_WriteData = 32'd5;
    In_RegWrite = 1;
    #12;

    // Initialize register 2 to 3
    In_Rd = 5'd2;
    In_WriteData = 32'd3;
    #10;

    In_RegWrite = 0;

    // ADD $3, $1, $2
    In_IR = 32'h00221820;
    #10;

    // ADDI $3, $1, -4
    In_IR = 32'h2023FFFC;
    #10;

    // LW $3, 4($1)
    In_IR = 32'h8C230004;
    #10;

    // SW $3, 4($1)
    In_IR = 32'hAC230004;
    #10;

    // BEQ $1, $1, 2 (taken)
    In_PC = 32'd20;
    In_IR = 32'h10210002;
    #10;

    // BEQ $1, $2, 2 (not taken)
    In_IR = 32'h10220002;
    #10;

    // Jump to address 32
    In_IR = 32'h08000008;
    #10;

    // Hazard: zero all control signals
    In_IR = 32'h00221820;
    In_ControlMux = 1;
    #10;

    // Resume normal operation
    In_ControlMux = 0;
    #10;

    // Branch forwarding from MEM
    // Forward 3 for register 1
    In_IR = 32'h10220002;
    In_ForwardBranchA = 2'b10;
    In_MEMResult = 32'd3;
    #10;

    // Stall must prevent branch redirection
    In_ControlMux = 1;
    #10;

    $finish;

end

initial begin
    $dumpfile("ID.vcd");
    $dumpvars(0, ID_tb);
end

endmodule
