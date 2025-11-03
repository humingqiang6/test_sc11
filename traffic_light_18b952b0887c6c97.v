// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 4 states:
// 1. NS_Green (North-South Green, East-West Red)
// 2. NS_Yellow (North-South Yellow, East-West Red)
// 3. EW_Green (East-West Green, North-South Red)
// 4. EW_Yellow (East-West Yellow, North-South Red)

module traffic_light_fsm (
    input clk,           // System clock
    input reset,         // System reset
    output reg [2:0] ns_light,  // North-South light (2: Red, 1: Yellow, 0: Green)
    output reg [2:0] ew_light   // East-West light (2: Red, 1: Yellow, 0: Green)
);

    // Define states
    parameter NS_GREEN = 3'b000;
    parameter NS_YELLOW = 3'b001;
    parameter EW_GREEN = 3'b010;
    parameter EW_YELLOW = 3'b011;
    parameter MAX_STATES = 3'b100;
    
    // Internal state register
    reg [2:0] current_state;
    reg [2:0] next_state;
    
    // Timer for state duration
    reg [23:0] counter;  // 24-bit counter for longer timing
    parameter NS_GREEN_TIME = 24'd5000000;   // 5 seconds at 1MHz clock
    parameter NS_YELLOW_TIME = 24'd1000000;  // 1 second at 1MHz clock
    parameter EW_GREEN_TIME = 24'd5000000;   // 5 seconds at 1MHz clock
    parameter EW_YELLOW_TIME = 24'd1000000;  // 1 second at 1MHz clock
    
    // State register - updates current state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= NS_GREEN;
        else
            current_state <= next_state;
    end
    
    // Counter - resets when state changes
    always @(posedge clk or posedge reset) begin
        if (reset)
            counter <= 24'd0;
        else if (current_state != next_state)  // State changed
            counter <= 24'd0;
        else
            counter <= counter + 1;
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            NS_GREEN: 
                if (counter >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
                    
            NS_YELLOW:
                if (counter >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
                    
            EW_GREEN:
                if (counter >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
                    
            EW_YELLOW:
                if (counter >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
                    
            default:
                next_state = NS_GREEN;
        endcase
    end
    
    // Output logic - set light values based on current state
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // NS Green ON
                ew_light = 3'b100;  // EW Red ON
            end
            
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS Yellow ON
                ew_light = 3'b100;  // EW Red ON
            end
            
            EW_GREEN: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b001;  // EW Green ON
            end
            
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b010;  // EW Yellow ON
            end
            
            default: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b100;  // EW Red ON (safe state)
            end
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 100MHz clock (5ns period = 100MHz)
    end
    
    // Initialize and run test
    initial begin
        $display("Time, NS_Light, EW_Light, State");
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for 20 seconds worth of time
        repeat(200000000) begin
            case (uut.current_state)
                3'b000: $display("%0t, %b, %b, NS_GREEN", $time, ns_light, ew_light);
                3'b001: $display("%0t, %b, %b, NS_YELLOW", $time, ns_light, ew_light);
                3'b010: $display("%0t, %b, %b, EW_GREEN", $time, ns_light, ew_light);
                3'b011: $display("%0t, %b, %b, EW_YELLOW", $time, ns_light, ew_light);
                default: $display("%0t, %b, %b, UNKNOWN", $time, ns_light, ew_light);
            endcase
            #10;  // Advance simulation
        end
        
        $finish;
    end
endmodule