function x = solve_linear_system(A, b)
% solve_linear_system 求解线性方程组 Ax = b
%
% 输入:
%   A - 系数矩阵 (n×n)
%   b - 常数向量 (n×1)
%
% 输出:
%   x - 方程组的解向量 (n×1)

% 获取矩阵维度
[n, m] = size(A);

% 检查输入参数
if n ~= m
    error('系数矩阵A必须是方阵');
end

if length(b) ~= n
    error('常数向量b的长度必须与A的行数相等');
end

% 使用MATLAB内置的反斜杠运算符求解
x = A \ b;

% 验证结果（可选）
residual = norm(A * x - b);
fprintf('残差: %.2e\n', residual);
end
