function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m == n
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，解可能不准确或不存在');
            x = A \ b; % 使用最小二乘解
        else
            x = A \ b; % 使用MATLAB内置的高斯消元法求解
        end
    elseif m > n
        % 超定系统（方程个数大于未知数个数），使用最小二乘解
        fprintf('系统为超定系统，计算最小二乘解\n');
        x = A \ b;
    else
        % 欠定系统（方程个数小于未知数个数），使用最小范数解
        fprintf('系统为欠定系统，计算最小范数解\n');
        x = A \ b;
    end
end