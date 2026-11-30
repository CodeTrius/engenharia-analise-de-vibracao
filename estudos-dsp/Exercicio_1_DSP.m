% Exercício 1: Operações Básicas sobre Sequências

% 1. Definindo o vetor de índices n (de 0 a 4)
n = 0:4;

% 2. Inserindo as sequências a[n] e b[n] da Tabela 1
a = [2, -1, 10, -3, 2.5];
b = [1, 6, -3, -9, 7];

% 3. Calculando a sequência resultante y[n]
y = 2*a + 3*b;

% 4. Exibindo os resultados no Command Window
disp('Valores de n:');
disp(n);
disp('A sequência resultante y[n] é:');
disp(y);

% 5. Plotando o gráfico (stem) para visualizar o sinal discreto
figure;
stem(n, y, 'filled', 'LineWidth', 1.5, 'Color', 'b');
title('Exercício 1: y[n] = 2a[n] + 3b[n]');
xlabel('n');
ylabel('y[n]');
grid on;