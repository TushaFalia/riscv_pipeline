
module alu_decoder(aluop, funct3, funct7, opcode, alucontrol);

input [6:0] opcode, funct7;
input [2:0] funct3;
input [1:0] aluop; 
output [2:0] alucontrol; 

wire [1:0] concat;


assign concat = {opcode[5], funct7[5]}; 


assign alucontrol = (aluop == 2'b00) ?  3'b000 : 
                    (aluop == 2'b01) ?  3'b001 :
                    (aluop == 2'b10 & (funct3 == 3'b010)) ?  3'b101 :
                    (aluop == 2'b10 & (funct3 == 3'b010)) ?  3'b101 :
                    (aluop == 2'b10 & (funct3 == 3'b111)) ?  3'b010 :
                    (aluop == 2'b10 & (funct3 == 3'b000) & (concat == 2'b11) ) ?  3'b001 :
                    (aluop == 2'b10 & (funct3 == 3'b000) & (concat != 2'b11) ) ?  3'b000 : 3'b000; 


endmodule 














