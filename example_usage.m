% 示例：使用solve_linear_system函数求解线性方程组

% 示例1: 二元线性方程组
% 2x + y = 3
% x - y = 0
A1 = [2, 1; 1, -1];
b1 = [3; 0];
x1 = solve_linear_system(A1, b1);
fprintf('示例1 - 解为: x = %.2f, y = %.2f\n', x1(1), x1(2));

% 验证解
residual1 = A1 * x1 - b1;
fprintf('示例1 - 残差: [%.2e, %.2e]\n', residual1(1), residual1(2));

% 示例2: 三元线性方程组
% x + 2y + 3z = 14
% 2x - y + z = 5
% 3x + y - z = 2
A2 = [1, 2, 3; 2, -1, 1; 3, 1, -1];
b2 = [14; 5; 2];
x2 = solve_linear_system(A2, b2);
fprintf('\n示例2 - 解为: x = %.2f, y = %.2f, z = %.2f\n', x2(1), x2(2), x2(3));

% 验证解
residual2 = A2 * x2 - b2;
fprintf('示例2 - 残差: [%.2e, %.2e, %.2e]\n', residual2(1), residual2(2), residual2(3));