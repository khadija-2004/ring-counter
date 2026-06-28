`timescale 1ns/1ps
module ring_counter_tb;
reg clk;
reg reset;
wire [3:0] Q;
  
ring_counter uut(
    .clk(clk),
    .reset(reset),
    .Q(Q)
);
  
always #5 clk = ~clk;

initial begin
    $dumpfile("ring_counter.vcd");
    $dumpvars(0, ring_counter_tb);
    clk = 0;
    reset = 1;
    #10 reset = 0;
    #80 $finish;
end
endmodule