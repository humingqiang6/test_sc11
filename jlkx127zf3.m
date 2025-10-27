% MATLAB script to plot a sine wave
clear all;
close all;

% Define x values
x = linspace(0, 4*pi, 1000);

% Calculate sine values
y = sin(x);

% Plot the sine wave
figure;
plot(x, y, 'b-', 'LineWidth', 2);
title('Sine Wave');
xlabel('x');
ylabel('sin(x)');
grid on;