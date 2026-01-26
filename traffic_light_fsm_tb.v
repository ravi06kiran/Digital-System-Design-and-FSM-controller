`timescale 1ns/1ps

module traffic_light_fsm_tb;

    reg clk;
    reg rst;
    wire red;
    wire yellow;
    wire green;

    traffic_light_fsm DUT (
        .clk(clk),
        .rst(rst),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;

        // Apply reset
        #15 rst = 0;

        // Run simulation
        #100;

        // Corner-case: reset during operation
        rst = 1;
        #10 rst = 0;

        #100;

        $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t | R=%b Y=%b G=%b",
                 $time, red, yellow, green);
    end
  	initial begin
  	$dumpfile("traffic.vcd");
	$dumpvars(0, traffic_light_fsm_tb);
    end

endmodule
