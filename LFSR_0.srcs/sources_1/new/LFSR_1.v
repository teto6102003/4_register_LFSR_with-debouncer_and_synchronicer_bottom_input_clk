// will enhance the LFSR_0 , by adding 2-ff synchronizer tor isolate metastabillity 
// and adding debouncer , which just a block wait for 10ms or any time you need 
// untill be a sure all bouncing pulses in clk_buttom was delated 

module LFSR_1 #(parameter width =4)(
    input clk, reset_n ,buttom_clk,
    output result
);
    wire clk_50M ,out_clk_sync_1 , out_clk_debouncer_1;
    
    clk_wiz_0 pll_50M_clk (
        .clk_out1(clk_50M),    
        .resetn(reset_n),
        .clk_in1(clk)
        );
    
    n_ff_synchronizer #(.n(2)) sync_1(
        .clk(clk_50M),
        .in(buttom_clk),
        .reset(reset_n),
        .out(out_clk_sync_1)
        );
        
    debouncer #(.clk_work_freq(50_000_000),.wait_t(0.01)) debouncer_1 (
        .i_bottom(out_clk_sync_1) , 
        .reset_n(reset_n), 
        .clk(clk_50M) , //i_bottom comes from synchronizer 
        .deboun_clk(out_clk_debouncer_1)
        );
        
    lfsr_0 #(.width(width)) lfsr (
        .clk(out_clk_debouncer_1), 
        .reset_n(reset_n) ,
        .result(result)
        );
endmodule