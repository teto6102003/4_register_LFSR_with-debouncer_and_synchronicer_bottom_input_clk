//is a Block for waiting 10 ms or any time 
//by using counter to count n-bits , n = freq_working_clk * (10ms/or waitaing time )

module debouncer #(parameter integer clk_work_freq = 50_000_000,parameter real wait_t = 0.01) (
    input i_bottom , reset_n, clk , //i_bottom comes from synchronizer 
    output reg deboun_clk
);
    localparam integer n = wait_t*clk_work_freq;
    localparam counter_width = $clog2(n) ;
    reg [counter_width-1:0] counter ;
    reg bottom_state ;
    always @(posedge clk or negedge reset_n)
    begin
        if(~reset_n)
        begin
            deboun_clk <= 0;
            bottom_state <=0;
            counter <= 0;
        end
        else 
        begin 
            if(bottom_state != i_bottom)
            begin
                counter <= counter +1 ;
                if(counter == n)
                begin
                    deboun_clk <= i_bottom;
                    bottom_state <= i_bottom;
                    counter <= 0;
                end
            end
            else 
                counter <= 0 ;
        end
    end
endmodule