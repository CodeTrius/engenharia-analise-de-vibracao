% Exercício 28: Sistema de Média Móvel

% 1. Definindo a sequência de entrada x[n] da Tabela 5
n = 0:25;
x = [8, 8, 8, 20, 9, 8, 9, 9, 6, 9, ...
     9, 9, 10, 10, 6, 10, 10, 10, 17, 10, ...
     10, 9, 10, 10, 11, 10];

% 2. Definindo os coeficientes do filtro de média móvel (1/4 para os 4 termos)
% O numerador (b) representa os coeficientes de x[n]
b = [1/4, 1/4, 1/4, 1/4]; 
% O denominador (a) representa os coeficientes de y[n] (apenas 1 para y[n] isolado)
a = 1;

% 3. Aplicando o filtro (calcula a equação de diferenças automaticamente)
y = filter(b, a, x);

% Exibindo os resultados no console
disp('Tabela de Saída:');
fprintf('n\t x[n]\t y[n]\n');
for i = 1:length(n)
    fprintf('%d\t %d\t %.2f\n', n(i), x(i), y(i));
end

% 4. Plotando a entrada e a saída para comparação
figure('Name', 'Exercício 28: Média Móvel', 'Position', [100, 100, 800, 500]);

% Plot do sinal original
plot(n, x, '-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'b'); hold on;

% Plot do sinal filtrado
plot(n, y, '-s', 'LineWidth', 2, 'MarkerFaceColor', 'r', 'Color', 'r'); hold off;

title('Efeito do Filtro de Média Móvel (N = 4)');
xlabel('Instante (n)');
ylabel('Amplitude');
legend('Entrada x[n] (Com ruído/picos)', 'Saída y[n] (Suavizada)', 'Location', 'best');
grid on;