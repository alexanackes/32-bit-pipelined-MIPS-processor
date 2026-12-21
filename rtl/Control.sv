module Control(Opcode, FunctIn, ALUSrc, ALUOp,
               RegDst, MemWrite, MemRead, Branch,
               MemToReg, RegWrite, Funct, Jump);

input [5:0] Opcode, FunctIn;

output reg ALUSrc, RegDst;
output reg MemWrite, MemRead;
output reg Branch, MemToReg, RegWrite;
output reg [1:0] ALUOp;
output reg Jump;

output [5:0] Funct;

assign Funct = FunctIn;

always @(*) begin

    // Default control signals
    ALUSrc = 0;
    ALUOp = 2'b00;
    RegDst = 0;
    MemWrite = 0;
    MemRead = 0;
    Branch = 0;
    MemToReg = 0;
    RegWrite = 0;
    Jump = 0;

    case (Opcode)

        // R-type instructions
        6'b000000: begin
            case (FunctIn)
                6'b100000, // ADD
                6'b100010, // SUB
                6'b100100, // AND
                6'b100101, // OR
                6'b101010: // SLT
                begin
                    RegDst = 1;
                    RegWrite = 1;
                    ALUOp = 2'b10;
                end
                default: begin
                    RegWrite = 0;
                end
            endcase
        end

        // ADDI
        6'b001000: begin
            ALUSrc = 1;
            RegWrite = 1;
        end

        // Load word (LW)
        6'b100011: begin
            ALUSrc = 1;
            MemRead = 1;
            MemToReg = 1;
            RegWrite = 1;
        end

        // Store word (SW)
        6'b101011: begin
            ALUSrc = 1;
            MemWrite = 1;
        end

        // Branch equal (BEQ)
        6'b000100: begin
            Branch = 1;
            ALUOp = 2'b01;
        end

        // Jump (J)
        6'b000010: begin
            Jump = 1;
        end

        default: begin
            // Keep default control signals
        end

    endcase
end

endmodule
