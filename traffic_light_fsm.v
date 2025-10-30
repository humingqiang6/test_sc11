// 交通灯控制器 - 有限状态机实现
// 控制红灯、黄灯、绿灯的循环切换

module traffic_light_controller (
    input wire clk,           // 系统时钟
    input wire reset,         // 复位信号
    input wire enable,        // 使能信号
    output reg [2:0] lights   // 三位输出：[2]红灯 [1]黄灯 [0]绿灯
);

    // 定义状态
    parameter RED    = 3'b001;  // 红灯
    parameter YELLOW = 3'b010;  // 黄灯
    parameter GREEN  = 3'b100;  // 绿灯

    // 状态寄存器
    reg [2:0] current_state, next_state;

    // 状态寄存器更新
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= RED;
        else
            current_state <= next_state;
    end

    // 状态转移逻辑
    always @(*) begin
        case (current_state)
            RED: begin
                if (enable)
                    next_state = GREEN;
                else
                    next_state = RED;
            end
            
            GREEN: begin
                if (enable)
                    next_state = YELLOW;
                else
                    next_state = GREEN;
            end
            
            YELLOW: begin
                if (enable)
                    next_state = RED;
                else
                    next_state = YELLOW;
            end
            
            default: next_state = RED;
        endcase
    end

    // 输出逻辑 - 控制灯光
    always @(*) begin
        case (current_state)
            RED:    lights = 3'b100;  // 红灯亮
            YELLOW: lights = 3'b010;  // 黄灯亮
            GREEN:  lights = 3'b001;  // 绿灯亮
            default: lights = 3'b100;  // 默认红灯亮
        endcase
    end

endmodule

// 测试模块
module tb_traffic_light;
    reg clk;
    reg reset;
    reg enable;
    wire [2:0] lights;
    
    // 实例化被测模块
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .lights(lights)
    );
    
    // 时钟生成
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10个时间单位的周期
    end
    
    // 测试序列
    initial begin
        // 初始化
        reset = 1;
        enable = 0;
        #10;
        reset = 0;
        #10;
        
        // 启用交通灯控制
        enable = 1;
        
        // 运行几个周期
        #200;
        
        // 暂停
        enable = 0;
        #50;
        
        // 再次启用
        enable = 1;
        #200;
        
        // 结束仿真
        $finish;
    end
    
    // 监控输出
    initial begin
        $monitor("Time: %0t | Reset: %b | Enable: %b | Lights: %b (R=%b Y=%b G=%b)", 
                 $time, reset, enable, lights, lights[2], lights[1], lights[0]);
    end

endmodule