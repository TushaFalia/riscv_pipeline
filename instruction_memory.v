
module instruction_memory (address, rst, readdata);


input [31:0] address;
input rst;

output [31:0] readdata;


reg [31:0] memory [1023:0];


assign readdata = (rst == 1'b0) ? 32'b0000_0000_0000_0000_0000_0000_0000_0000 : memory[address[31:2]];


initial begin
    
    $readmemh("mem_file.hex", memory);
    //memory[0] = 32'hFFC4A303;
    //memory[1] = 32'h00832383; 
    //memory[0] = 32'h0064A423;  //  I type load
    //memory[1] = 32'h00B62423; // I type Load
    //memory[2] = 32'hFFC4A303; // S Type store
    //memory[3] = 32'h0072E233; // R type Register or operation
    //memory[4] = 32'h0082F233; // R type Register and operation 
end


endmodule 


















