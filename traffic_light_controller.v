// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South lights: [2] Red, [1] Yellow, [0] Green
    output reg [2:0] ew_light   // East-West lights: [2] Red, [1] Yellow, [0] Green
);

// Define states
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,    // North-South Green, East-West Red
          NS_YELLOW = 3'b010,   // North-South Yellow, East-West Red
          EW_GREEN = 3'b011,    // North-South Red, East-West Green
          EW_YELLOW = 3'b100;   // North-South Red, East-West Yellow

// Internal signals
reg [2:0] current_state, next_state;
reg [23:0] counter;  // 24-bit counter for timing
parameter NS_GREEN_TIME = 24'd5000000,  // 5 seconds at 10MHz clock
          NS_YELLOW_TIME = 24'd1000000, // 1 second at 10MHz clock
          EW_GREEN_TIME = 24'd5000000,  // 5 seconds at 10MHz clock
          EW_YELLOW_TIME = 24'd1000000; // 1 second at 10MHz clock

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        counter <= 24'd0;
    end else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            counter <= 24'd0;  // Reset counter when state changes
        end else begin
            counter <= counter + 1;
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: 
            if (!reset) next_state = NS_GREEN;
            else next_state = IDLE;
            
        NS_GREEN:
            if (counter >= NS_GREEN_TIME) next_state = NS_YELLOW;
            else next_state = NS_GREEN;
            
        NS_YELLOW:
            if (counter >= NS_YELLOW_TIME) next_state = EW_GREEN;
            else next_state = NS_YELLOW;
            
        EW_GREEN:
            if (counter >= EW_GREEN_TIME) next_state = EW_YELLOW;
            else next_state = EW_GREEN;
            
        EW_YELLOW:
            if (counter >= EW_YELLOW_TIME) next_state = NS_GREEN;
            else next_state = EW_YELLOW;
            
        default: next_state = IDLE;
    endcase
end

// Output logic
always @(*) begin
    case (current_state)
        IDLE: begin
            ns_light = 3'b100;  // Red
            ew_light = 3'b100;  // Red
        end
        NS_GREEN: begin
            ns_light = 3'b001;  // Green
            ew_light = 3'b100;  // Red
        end
        NS_YELLOW: begin
            ns_light = 3'b010;  // Yellow
            ew_light = 3'b100;  // Red
        end
        EW_GREEN: begin
            ns_light = 3'b100;  // Red
            ew_light = 3'b001;  // Green
        end
        EW_YELLOW: begin
            ns_light = 3'b100;  // Red
            ew_light = 3'b010;  // Yellow
        end
        default: begin
            ns_light = 3'b100;  // Red
            ew_light = 3'b100;  // Red
        end
    endcase
end

endmodule

// Testbench for Traffic Light Controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period = 100MHz, but will count to lower effective frequency
    end
    
    // Stimulus
    initial begin
        reset = 1;
        #50;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #50000000;  // Run for 50 million time units
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time=%0t, State=%b, NS_Light=%b (%s), EW_Light=%b (%s)", 
                 $time, uut.current_state, 
                 ns_light, ns_light[2] ? "Red" : ns_light[1] ? "Yellow" : "Green",
                 ew_light, ew_light[2] ? "Red" : ew_light[1] ? "Yellow" : "Green");
    end
    
endmodule