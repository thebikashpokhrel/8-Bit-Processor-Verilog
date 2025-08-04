module program_memory (
    input [7:0] address,
    output reg [7:0] instruction
);

    reg [7:0] memory [0:255];

    initial begin
        for (integer i = 0; i < 256; i++) 
            memory[i] = 8'hF0; //HLT instruction

        memory[0]  = 8'h13;  // MVI A, 08H
        memory[1]  = 8'h08;

        memory[2]  = 8'h10;  // MVI R0, 04H
        memory[3]  = 8'h04;

        memory[4]  = 8'h11;  // MVI R1, 05H
        memory[5]  = 8'h05;

        memory[6]  = 8'h01;  // MOV R0, R1

        memory[7]  = 8'h07;  // MOV R1, A

        memory[8]  = 8'h40;  // ADD A, R0

        memory[9]  = 8'h20;  // LDA 80H
        memory[10] = 8'h80;

        memory[11] = 8'h13;  // MVI A, 01H
        memory[12] = 8'h01;

        memory[13] = 8'h30;  // STA 82H
        memory[14] = 8'h82;

    end

    always @(*) begin
        instruction = memory[address];
    end

endmodule