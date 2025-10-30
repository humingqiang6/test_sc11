% Bucle en MATLAB para calcular la suma de una serie
% y guardar el resultado en un archivo con nombre aleatorio

% Definir la serie (por ejemplo, suma de 1/n^2 para n=1 a 1000)
N = 1000;
suma = 0;

for n = 1:N
    suma = suma + 1/(n^2);
end

% Generar un nombre de archivo aleatorio
nombre_archivo = ['resultado_', num2str(randi(10000)), '.txt'];

% Guardar el resultado en el archivo
fid = fopen(nombre_archivo, 'w');
fprintf(fid, 'La suma de la serie es: %.10f\n', suma);
fclose(fid);

fprintf('Resultado guardado en: %s\n', nombre_archivo);