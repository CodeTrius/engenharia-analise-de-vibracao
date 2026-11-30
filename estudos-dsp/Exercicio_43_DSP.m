% Exercício 43: Equações de Diferenças Lineares a Coeficientes Constantes

disp('--- Exercício 43: Cálculo da Sequência de Saída ---');

% 1. Definir o vetor de instantes n de 0 a 8
n = 0:8;

% 2. Definir a sequência de entrada x[n]
% Temos valores em n=0, 1 e 2. Os restantes até n=8 são zero.
x = [400, 200, 100, 0, 0, 0, 0, 0, 0];

% 3. Configurar os coeficientes da Equação de Diferenças
% A equação é: y[n] = 0.5*y[n-1] + x[n]
% Reorganizando para o formato do MATLAB: y[n] - 0.5*y[n-1] = x[n]
% O vetor 'a' representa os coeficientes de y: [y[n], y[n-1]]
a = [1, -0.5]; 
% O vetor 'b' representa os coeficientes de x: [x[n]]
b = 1;

% 4. Calcular a saída com a função filter
y = filter(b, a, x);

% 5. Apresentar os resultados no terminal
fprintf('n\t x[n]\t y[n]\n');
fprintf('-----------------------\n');
for i = 1:length(n)
    fprintf('%d\t %d\t %.4f\n', n(i), x(i), y(i));
end

% 6. Visualização gráfica
figure('Name', 'Exercício 43: Equação de Diferenças', 'Position', [150, 200, 700, 400]);

% Gráfico em haste (stem)
stem(n, y, 'filled', 'b', 'LineWidth', 1.5, 'MarkerSize', 6);
hold on;
stem(n, x, 'xr', 'LineWidth', 1.5, 'MarkerSize', 8);
hold off;

title('Saída y[n] = 0.5y[n-1] + x[n]');
xlabel('Instante (n)');
ylabel('Amplitude');
legend('Saída y[n]', 'Entrada x[n]');
grid on;