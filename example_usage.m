% 示例：使用 solve_linear_system 函数求解线性方程组
% 
% 方程组示例：
% 2x + y = 3
% x - y = 0

% 定义系数矩阵 A 和常数向量 b
A = [2 1; 1 -1];
b = [3; 0];

% 求解线性方程组
x = solve_linear_system(A, b);

% 显示结果
fprintf('方程组的解为:\n');
fprintf('x = %.2f\n', x(1));
fprintf('y = %.2f\n', x(2));

% 验证解的正确性
verification = A * x;
fprintf('\n验证 A*x = b:\n');
disp(verification);
fprintf('原始 b 向量:\n');
disp(b);

% 另一个示例：三元线性方程组
% x + 2y + 3z = 9
% 2x - y + z = 8
% 3x - z = 3
fprintf('\n\n第二个示例 - 三元线性方程组:\n');
A2 = [1 2 3; 2 -1 1; 3 0 -1];
b2 = [9; 8; 3];
x2 = solve_linear_system(A2, b2);

fprintf('方程组的解为:\n');
fprintf('x = %.2f\n', x2(1));
fprintf('y = %.2f\n', x2(2));
fprintf('z = %.2f\n', x2(3));

% 验证解
verification2 = A2 * x2;
fprintf('\n验证 A*x = b:\n');
disp(verification2);
fprintf('原始 b 向量:\n');
disp(b2);