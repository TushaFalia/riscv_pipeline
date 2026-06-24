module data_memory(address, enable_write, clk, rst, write_data, read_data );


input [31:0] address, write_data ;
input clk, rst, enable_write;

output [31:0] read_data;


reg [31:0] datamem [1023:0];


//read 

//assign read_data = (enable_write == 1'b0) ? datamem[address] : 32'h00000000;
assign read_data = (~rst) ? 32'h00000000 : datamem[address];

//write

always @(posedge clk) begin

    if (enable_write) begin
      datamem[address] <= write_data;
    end

    else begin
        datamem[address] <= 32'h00000000; 
    end
    
end

initial begin

    datamem[0] = 32'h00000000;
    //datamem[8] = 32'h00000033;
    //datamem[28] = 32'h00000025;

end


endmodule