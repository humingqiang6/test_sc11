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
        error('系数矩阵A的行数必须与常数向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的秩以确定解的存在性和唯一性
    rankA = rank(A);
    augmented_matrix = [A, b];
    rankAug = rank(augmented_matrix);
    
    if rankA ~= rankAug
        error('方程组无解，因为系数矩阵的秩不等于增广矩阵的秩');
    elseif rankA < n
        warning('方程组有无穷多解，返回一个特解');
    end
    
    % 使用MATLAB内置的反斜杠运算符求解线性方程组
    % 这是MATLAB推荐的求解线性方程组的方法，因为它会自动选择最优算法
    x = A \ b;
    
end

% 示例用法
function demo()
    % 示例1: 唯一解的方程组
    fprintf('示例1: 求解方程组\n');
    fprintf('2x + 3y = 7\n');
    fprintf('4x + 9y = 19\n');
    
    A1 = [2, 3; 4, 9];
    b1 = [7; 19];
    x1 = solve_linear_system(A1, b1);
    fprintf('解为: x = %.2f, y = %.2f\n\n', x1(1), x1(2));
    
    % 示例2: 三元线性方程组
    fprintf('示例2: 求解三元线性方程组\n');
    fprintf('x + 2y + 3z = 9\n');
    fprintf('2x - y + z = 8\n');
    fprintf('3x - z = 3\n');
    
    A2 = [1, 2, 3; 2, -1, 1; 3, 0, -1];
    b2 = [9; 8; 3];
    x2 = solve_linear_system(A2, b2);
    fprintf('解为: x = %.2f, y = %.2f, z = %.2f\n\n', x2(1), x2(2), x2(3));
end