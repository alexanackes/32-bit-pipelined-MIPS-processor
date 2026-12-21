`timescale 1ns/1ps

module InstructionMemory_tb;

reg [31:0] Address;
wire [31:0] Instruction;

InstructionMemory DUT(Address, Instruction);

initial begin

    Address = 32'd0;  #10;
    Address = 32'd4;  #10;
    Address = 32'd8;  #10;
    Address = 32'd12; #10;
    Address = 32'd16; #10;
    Address = 32'd20; #10;

    $finish;

end

initial begin
    $dumpfile("InstructionMemory.vcd");
    $dumpvars(0, InstructionMemory_tb);
end

endmodule