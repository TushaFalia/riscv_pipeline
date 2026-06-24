`include "alu_decoder.v"
`include "main_decoder.v"


module control_unit(opcode, funct7, funct3,immsrc, regwrite,alusrc,memwrite,resultsrc,branch,alucontrol);

//this module contains alu decoder and main decoder

input [6:0] opcode, funct7;
input [2:0] funct3;


output [1:0] immsrc; 
output  regwrite, alusrc, memwrite, resultsrc,branch;
output [2:0] alucontrol;  

wire [1:0] aluop; 



main_decoder main_decoder (
                           .opcode(opcode),  
                           .resultsrc(resultsrc), 
                           .memwrite(memwrite), 
                           .alusrc(alusrc),
                           .immsrc(immsrc), 
                           .regwrite(regwrite), 
                           .aluop(aluop),
                           .branch(branch)
                           );


alu_decoder alu_decoder (
                         .aluop(aluop), 
                         .funct3(funct3), 
                         .funct7(funct7), 
                         .opcode(opcode), 
                         .alucontrol(alucontrol)
                         );

endmodule