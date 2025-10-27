import random
import string
import os

# Define the MATLAB function content
matlab_function = """function result = calculate_mean(data)
% CALCULATE_MEAN Calculates the mean of input data
% Input: data - array of numbers
% Output: result - mean value

    if isempty(data)
        error('Input data cannot be empty');
    end
    
    result = sum(data(:)) / numel(data);
end
"""

# Generate a random filename with .m extension
random_name = 'mean_func_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.m'

# Save the function to the file with random name
with open(random_name, 'w') as f:
    f.write(matlab_function)

print(f"MATLAB function saved to file: {random_name}")