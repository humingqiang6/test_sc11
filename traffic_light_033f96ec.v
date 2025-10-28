// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 4 states:
// - RED_NS_GREEN_EW: Red for North-South, Green for East-West
// - RED_NS_YELLOW_EW: Red for North-South, Yellow for East-West
// - GREEN_NS_RED_EW: Green for North-South, Red for East-West
// - YELLOW_NS_RED_EW: Yellow for North-South, Red for East-West

module traffic_light_fsm (
    input clk,
    input reset,
    output reg [2:0] ns_light,  // North-South light: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West light: [2]Red, [1]Yellow, [0]Green
);

    // Define states
    parameter RED_NS_GREEN_EW = 3'b000;
    parameter RED_NS_YELLOW_EW = 3'b001;
    parameter GREEN_NS_RED_EW = 3'b010;
    parameter YELLOW_NS_RED_EW = 3'b011;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling state transitions
    reg [23:0] timer;  // 24-bit timer for longer delays
    parameter GREEN_TIME = 24'd5000000;   // Time for green light (adjustable)
    parameter YELLOW_TIME = 24'd1000000;  // Time for yellow light (adjustable)
    parameter RED_TIME = 24'd1000;        // Time for red light (minimal)
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_NS_GREEN_EW;
            timer <= 24'd0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 24'd0;  // Reset timer when state changes
            end else begin
                timer <= timer + 1;  // Increment timer otherwise
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            RED_NS_GREEN_EW: 
                if (timer >= GREEN_TIME)
                    next_state = RED_NS_YELLOW_EW;
                else
                    next_state = RED_NS_GREEN_EW;
                    
            RED_NS_YELLOW_EW:
                if (timer >= YELLOW_TIME)
                    next_state = GREEN_NS_RED_EW;
                else
                    next_state = RED_NS_YELLOW_EW;
                    
            GREEN_NS_RED_EW:
                if (timer >= GREEN_TIME)
                    next_state = YELLOW_NS_RED_EW;
                else
                    next_state = GREEN_NS_RED_EW;
                    
            YELLOW_NS_RED_EW:
                if (timer >= YELLOW_TIME)
                    next_state = RED_NS_GREEN_EW;
                else
                    next_state = YELLOW_NS_RED_EW;
                    
            default: next_state = RED_NS_GREEN_EW;
        endcase
    end
    
    // Output logic - set light values based on current state
    always @(*) begin
        case (current_state)
            RED_NS_GREEN_EW: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b001;  // East-West: Green
            end
            RED_NS_YELLOW_EW: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b010;  // East-West: Yellow
            end
            GREEN_NS_RED_EW: begin
                ns_light = 3'b001;  // North-South: Green
                ew_light = 3'b100;  // East-West: Red
            end
            YELLOW_NS_RED_EW: begin
                ns_light = 3'b010;  // North-South: Yellow
                ew_light = 3'b100;  // East-West: Red
            end
            default: begin
                ns_light = 3'b100;  // Default: North-South Red
                ew_light = 3'b100;  // Default: East-West Red
            end
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk, reset;
    wire [2:0] ns_light, ew_light;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end
    
    // Test sequence
    initial begin
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for some time to see state transitions
        #50000000;
        
        $display("Simulation completed");
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time=%0t ns_light=%b ew_light=%b state=%s", 
                 $time, ns_light, ew_light, 
                 (uut.current_state == uut.RED_NS_GREEN_EW) ? "RED_NS_GREEN_EW" :
                 (uut.current_state == uut.RED_NS_YELLOW_EW) ? "RED_NS_YELLOW_EW" :
                 (uut.current_state == uut.GREEN_NS_RED_EW) ? "GREEN_NS_RED_EW" :
                 (uut.current_state == uut.YELLOW_NS_RED_EW) ? "YELLOW_NS_RED_EW" : "UNKNOWN");
    end
endmodule