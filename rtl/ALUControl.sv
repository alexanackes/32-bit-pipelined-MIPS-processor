module ALUControl(ALUOp, Funct, op);

input [1:0] ALUOp;
input [5:0] Funct;

output reg [2:0] op;

always @(*) begin

    // Default operation
    op = 3'b010;

    case (ALUOp)

        // LW, SW, ADDI
        2'b00: op = 3'b010;

        // BEQ
        2'b01: op = 3'b110;

        // R-type instructions
        2'b10: begin

            case (Funct)

                6'b100000: op = 3'b010; // ADD
                6'b100010: op = 3'b110; // SUB
                6'b100100: op = 3'b000; // AND
                6'b100101: op = 3'b001; // OR
                6'b101010: op = 3'b111; // SLT

                default: op = 3'b010;

            endcase

        end

        default: op = 3'b010;

    endcase

end

endmodule