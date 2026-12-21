`timescale 1ns/1ps

module Processor_tb;

reg Clk;

wire [31:0] Reg1, Reg2, Reg3, Reg4, Reg5;

Processor DUT(
    .Clk(Clk),
    .Reg1(Reg1),
    .Reg2(Reg2),
    .Reg3(Reg3),
    .Reg4(Reg4),
    .Reg5(Reg5)
);

// Generate clock
initial Clk = 0;
always #5 Clk = ~Clk;

// Run processor
initial begin

    #150;
    $finish;

end

initial begin
    $dumpfile("Processor.vcd");
    $dumpvars(0, Processor_tb);
end

endmodule
