% Script to generate a MATLAB function for calculating mean with a random filename

% Define the function content
func_content = ['function result = calculate_mean(data)\n'
                '% CALCULATE_MEAN Calculates the mean of input data\n'
                '% Input: data - array of numbers\n'
                '% Output: result - mean value\n'
                '\n'
                '    if isempty(data)\n'
                '        error(''Input data cannot be empty'');\n'
                '    end\n'
                '    \n'
                '    result = sum(data(:)) / numel(data);\n'
                'end'];

% Generate a random filename with .m extension
random_name = ['mean_func_' num2str(randi(9999)) '.m'];

% Save the function to the file with random name
fid = fopen(random_name, 'w');
fprintf(fid, '%s', func_content);
fclose(fid);

fprintf('Function saved to file: %s\n', random_name);