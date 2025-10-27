// Traffic Light Controller using Finite State Machine
module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] lights   // Output: [2] Red, [1] Yellow, [0] Green
);

    // Define states for the traffic light FSM
    typedef enum logic [2:0] {
        GREEN   = 3'b001,  // Green light only
        YELLOW  = 3'b010,  // Yellow light only
        RED     = 3'b100   // Red light only
    } state_t;

    state_t current_state, next_state;

    // Timer parameters (assuming 50MHz clock, so 1 second = 50,000,000 cycles)
    parameter GREEN_TIME = 25000000;  // 0.5 seconds for demo, would be 50000000 for 1 second
    parameter YELLOW_TIME = 10000000; // 0.2 seconds for demo, would be 20000000 for 0.4 second
    parameter RED_TIME = 30000000;    // 0.6 seconds for demo, would be 60000000 for 1.2 seconds

    reg [$clog2(GREEN_TIME+YELLOW_TIME+RED_TIME):0] counter;

    // State register
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED;
            counter <= 0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 0;
            end else begin
                counter <= counter + 1;
            end
        end
    end

    // Next state logic
    always_comb begin
        case (current_state)
            GREEN: begin
                if (counter >= GREEN_TIME)
                    next_state = YELLOW;
                else
                    next_state = GREEN;
            end
            YELLOW: begin
                if (counter >= YELLOW_TIME)
                    next_state = RED;
                else
                    next_state = YELLOW;
            end
            RED: begin
                if (counter >= RED_TIME)
                    next_state = GREEN;
                else
                    next_state = RED;
            end
            default: next_state = RED;
        endcase
    end

    // Output logic - set the lights based on current state
    always_comb begin
        case (current_state)
            GREEN:  lights = 3'b001;  // Green only
            YELLOW: lights = 3'b010;  // Yellow only
            RED:    lights = 3'b100;  // Red only
            default: lights = 3'b100;  // Default to red
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] lights;

    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period = 100MHz if time unit is 1ns
    end

    // Test sequence
    initial begin
        $display("Time\tLights(RYG)\tState");
        $monitor("%0t\t%b\t\t%s", $time, lights, 
                 (lights == 3'b100) ? "RED" :
                 (lights == 3'b010) ? "YELLOW" : 
                 (lights == 3'b001) ? "GREEN" : "UNKNOWN");

        reset = 1;
        #20;
        reset = 0;

        // Run for a few cycles to see state transitions
        #200;

        $finish;
    end

endmodule