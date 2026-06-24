`include "program_counter.v"
`include "instruction_memory.v"
`include "register_file.v"
`include "data_memory.v"
`include "extend.v"
`include "alu.v"
`include "control_unit.v"
`include "adder1.v"
`include "mux.v"
//`include "control_unit"
//`include "control_unit"


module riscv_single_cycle_core(clk,rst);

input clk, rst;

wire [31:0] pctoinstruction_memory, instruction_memorytoregister_file, register_filetoalu, immediate_extendtoalu,alu_outtodatamemory;
wire [31:0] pcnxttoadder1, regfilereaddata2_to_datamemorywritedata,mux1_to_alu, datamemory_to_mux2in2, mux2out_to_registerfile;
wire[2:0] alucontrol; 
wire [1:0] immsrc_to_extend; 
wire reg_write,memwrite_to_datamemoryenablewrite, alusrc_to_mux1sel, resultsrc_to_mux2sel;  

program_counter program_counter (
                                 .pc_nxt(pcnxttoadder1), 
                                 .pc(pctoinstruction_memory), 
                                 .clk(clk),
                                 .rst(rst)
                                 );


instruction_memory instruction_memory (
                                       .address(pctoinstruction_memory), 
                                       .rst(rst), 
                                       .readdata(instruction_memorytoregister_file)
                                       );


register_file register_file (
                             .address1(instruction_memorytoregister_file[19:15]), 
                             .address2(instruction_memorytoregister_file[24:20]), 
                             .address3(instruction_memorytoregister_file[11:7]), 
                             .enable_write(reg_write), 
                             .write_data(mux2out_to_registerfile), 
                             .read_data1(register_filetoalu), 
                             .read_data2(regfilereaddata2_to_datamemorywritedata),
                             .clk(clk),
                             .rst(rst)
                             );

data_memory data_memory ( 
                         .address(alu_outtodatamemory), 
                         .enable_write(memwrite_to_datamemoryenablewrite), 
                         .clk(clk), 
                         .rst(rst), 
                         .write_data(regfilereaddata2_to_datamemorywritedata), 
                         .read_data(datamemory_to_mux2in2) 
                         );


extend sign_extend (
                    .ex_in(instruction_memorytoregister_file), 
                    .immediate_extend(immediate_extendtoalu),  //
                    .immsrc(immsrc_to_extend[0])
                   );

alu alu ( 
        .in1(register_filetoalu), 
        .in2(mux1_to_alu), 
        .alucontrol(alucontrol), 
        .alu_out(alu_outtodatamemory), 
        .o(), 
        .c(), 
        .n(), 
        .z()
        );

control_unit control_unit (
                           .opcode(instruction_memorytoregister_file[6:0]), 
                           .funct7(), 
                           .funct3(instruction_memorytoregister_file[14:12]),
                           .immsrc(immsrc_to_extend), 
                           .regwrite(reg_write),
                           .alusrc(alusrc_to_mux1sel),
                           .memwrite(memwrite_to_datamemoryenablewrite),
                           .resultsrc(resultsrc_to_mux2sel),
                           .branch(),
                           .alucontrol(alucontrol)
                           );

adder1 adder1 (
               .pcplus4(pcnxttoadder1), 
               .in1(pctoinstruction_memory), 
               .in2(32'd4)
               );


mux mux1 (
        .in1(regfilereaddata2_to_datamemorywritedata), 
        .in2(immediate_extendtoalu), 
        .sel(alusrc_to_mux1sel), 
        .out(mux1_to_alu)
        );


mux mux2 (
        .in1(alu_outtodatamemory), 
        .in2(datamemory_to_mux2in2), 
        .sel(resultsrc_to_mux2sel), 
        .out(mux2out_to_registerfile)
        );

endmodule 