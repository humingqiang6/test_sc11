function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数: A (系数矩阵) 和 b (常数向量)');
    end
    
    % 检查矩阵维度是否匹配
    if size(A, 1) ~= length(b)
        error('矩阵A的行数必须与向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵
    if size(A, 1) ~= size(A, 2)
        warning('系数矩阵不是方阵，使用最小二乘解');
        solution = A \ b;  % 使用最小二乘法
    else
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，使用伪逆求解');
            solution = pinv(A) * b;
        else
            % 使用高斯消元法求解
            solution = A \ b;
        end
    end
    
    % 验证解的正确性
    residual = norm(A * solution - b);
    if residual > 1e-10
        warning(['解的残差较大: ', num2str(residual)]);
    end
    
    fprintf('线性方程组求解完成\n');
    fprintf('解向量 x = \n');
    disp(solution');
    fprintf('残差 ||Ax-b|| = %e\n', residual);
end