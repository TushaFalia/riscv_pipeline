`include "mux.v"


module write_cycle(clk, rst, resultsrc_w,read_data_w, alu_result_w, pcplus4_w, result_w );

input  clk, rst, resultsrc_w; 
input [31:0] read_data_w, alu_result_w, pcplus4_w;
//input [4:0] rd_w, ; regwrite_w,

output [31:0] result_w;



mux mux (
            .in1(alu_result_w), 
            .in2(read_data_w), 
            .sel(resultsrc_w), 
            .out(result_w)
            );


endmodule 