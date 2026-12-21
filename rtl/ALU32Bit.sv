module ALU32Bit(a, b, op, result, set, zero, overflow);

input [31:0] a, b;
input [2:0] op;

output [31:0] result;
output set, zero, overflow;

wire carry16;
wire set_low, set_high;
wire zero_low, zero_high;

wire slt_result;

assign slt_result = (a[31] != b[31]) ? a[31] : set_high;

// Lower 16-bit ALU
ALU16Bit ALU_LOW(
    .a(a[15:0]),
    .b(b[15:0]),
    .cin(op[2]),
    .less(slt_result),
    .op(op),
    .result(result[15:0]),
    .cout(carry16),
    .set(set_low),
    .zero(zero_low),
    .g(),
    .p(),
    .overflow()
);

// Upper 16-bit ALU
ALU16Bit ALU_HIGH(
    .a(a[31:16]),
    .b(b[31:16]),
    .cin(carry16),
    .less(1'b0),
    .op(op),
    .result(result[31:16]),
    .cout(),
    .set(set_high),
    .zero(zero_high),
    .g(),
    .p(),
    .overflow()
);

// Set output from most significant ALU
assign set = set_high;

// Zero when all 32 result bits are zero
assign zero = zero_low & zero_high;

// 32-bit overflow detection
OverflowDetection32 OD32(
    .a(a),
    .b(b),
    .result(result),
    .op(op),
    .overflow(overflow)
);

endmodule