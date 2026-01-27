% Script MATLAB para plotar múltiplas linhas e salvar com nome aleatório

% Gerar dados de exemplo
x = linspace(0, 2*pi, 100);
y1 = sin(x);
y2 = cos(x);
y3 = sin(2*x);
y4 = cos(2*x);

% Criar gráfico com múltiplas linhas
figure;
plot(x, y1, 'LineWidth', 2);
hold on;
plot(x, y2, 'LineWidth', 2);
plot(x, y3, 'LineWidth', 2);
plot(x, y4, 'LineWidth', 2);
hold off;

% Adicionar legendas e título
legend('sin(x)', 'cos(x)', 'sin(2x)', 'cos(2x)');
title('Gráfico com Múltiplas Linhas');
xlabel('x');
ylabel('y');
grid on;

% Gerar nome aleatório para o arquivo (usando timestamp)
timestamp = datestr(now, 'yyyymmdd_HHMMSS');
filename = sprintf('grafico_%s.png', timestamp);

% Salvar gráfico como imagem
saveas(gcf, filename);

fprintf('Gráfico salvo com sucesso: %s\n', filename);
