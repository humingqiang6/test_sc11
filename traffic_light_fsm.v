// Traffic Light Controller using Finite State Machine
// Designed for a simple intersection with main road and side road

module traffic_light_controller (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] main_light,   // Main road light: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] side_light    // Side road light: [2]Red, [1]Yellow, [0]Green
);

    // Define states for the traffic light FSM
    parameter IDLE = 3'b000,
              MAIN_GREEN = 3'b001,
              MAIN_YELLOW = 3'b010,
              SIDE_RED_TO_GREEN = 3'b011,
              SIDE_GREEN = 3'b100,
              SIDE_YELLOW = 3'b101,
              SIDE_TO_MAIN_RED = 3'b110;

    reg [2:0] current_state, next_state;
    
    // Timing parameters (in clock cycles - assuming 1Hz clock for demo)
    parameter MAIN_GREEN_TIME = 20;   // 20 seconds for main green
    parameter YELLOW_TIME = 5;        // 5 seconds for yellow
    parameter RED_AMBER_TIME = 3;     // 3 seconds for red-amber transition
    
    reg [5:0] counter;  // Counter for timing
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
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
    always @(*) begin
        case (current_state)
            IDLE: 
                if (counter >= 2)  // Brief initial delay
                    next_state = MAIN_GREEN;
                else
                    next_state = IDLE;
                    
            MAIN_GREEN:
                if (counter >= MAIN_GREEN_TIME - 1)
                    next_state = MAIN_YELLOW;
                else
                    next_state = MAIN_GREEN;
                    
            MAIN_YELLOW:
                if (counter >= YELLOW_TIME - 1)
                    next_state = SIDE_RED_TO_GREEN;
                else
                    next_state = MAIN_YELLOW;
                    
            SIDE_RED_TO_GREEN:
                if (counter >= RED_AMBER_TIME - 1)
                    next_state = SIDE_GREEN;
                else
                    next_state = SIDE_RED_TO_GREEN;
                    
            SIDE_GREEN:
                if (counter >= MAIN_GREEN_TIME - 1)
                    next_state = SIDE_YELLOW;
                else
                    next_state = SIDE_GREEN;
                    
            SIDE_YELLOW:
                if (counter >= YELLOW_TIME - 1)
                    next_state = SIDE_TO_MAIN_RED;
                else
                    next_state = SIDE_YELLOW;
                    
            SIDE_TO_MAIN_RED:
                if (counter >= RED_AMBER_TIME - 1)
                    next_state = MAIN_GREEN;
                else
                    next_state = SIDE_TO_MAIN_RED;
                    
            default:
                next_state = IDLE;
        endcase
    end
    
    // Output logic - set the traffic lights based on current state
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            main_light <= 3'b100;  // Red light initially
            side_light <= 3'b001;  // Green light initially
        end else begin
            case (current_state)
                IDLE: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b100;  // Red
                end
                MAIN_GREEN: begin
                    main_light <= 3'b001;  // Green
                    side_light <= 3'b100;  // Red
                end
                MAIN_YELLOW: begin
                    main_light <= 3'b010;  // Yellow
                    side_light <= 3'b100;  // Red
                end
                SIDE_RED_TO_GREEN: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b100;  // Red (both red for safety)
                end
                SIDE_GREEN: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b001;  // Green
                end
                SIDE_YELLOW: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b010;  // Yellow
                end
                SIDE_TO_MAIN_RED: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b100;  // Red (both red for safety)
                end
                default: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b100;  // Red
                end
            endcase
        end
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light;
    reg clk, reset;
    wire [2:0] main_light, side_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // 1KHz clock for faster simulation
    end
    
    // Test sequence
    initial begin
        $display("Time, Main Light (R Y G), Side Light (R Y G)");
        $monitor("%0t, %b %b %b, %b %b %b", 
                 $time, 
                 main_light[2], main_light[1], main_light[0],
                 side_light[2], side_light[1], side_light[0]);
        
        reset = 1;
        #1000;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #50000;
        $finish;
    end
endmodule