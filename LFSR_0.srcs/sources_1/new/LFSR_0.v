//LFSR_0
module lfsr_0 #(parameter width = 4)(
    input clk, reset_n,
    output reg [width-1:0] result
);
    wire feedback ;
    assign feedback = result[width-1] ~^result[width-2];
    always@(posedge clk or negedge reset_n)
    begin 
        if(~reset_n)
            result <=0 ;
        else 
            result <= {result[width-2:0],feedback} ;
    end 
endmodule
