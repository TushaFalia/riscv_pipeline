module extend(ex_in, immediate_extend, immsrc);

input [31:0] ex_in;
input immsrc;
output [31:0] immediate_extend;

//sign extension
assign immediate_extend = (immsrc == 1'b1) ?  ({{20{ex_in[31]}}, ex_in[31:25], ex_in [11:7]}) : ({{20{ex_in[31]}}, ex_in[31:20]});  




endmodule 