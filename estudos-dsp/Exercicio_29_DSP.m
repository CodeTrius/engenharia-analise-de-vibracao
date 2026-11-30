% Exercício 29: Verificação Numérica de Linearidade
% Sistema: y[n] = (x[n])^2

% 1. Definir o vetor de tempo n
n = 0:10;

% 2. Criar dois sinais de entrada arbitrários
x1 = [1, 2, 3, 0, 0, 0, 0, 0, 0, 0, 0];
x2 = [2, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0];

% 3. Calcular a saída para cada sinal individualmente
y1 = x1.^2;
y2 = x2.^2;

% 4. Somar as saídas individuais (Princípio da Sobreposição Teórico)
y_soma = y1 + y2;

% 5. Somar as entradas e passar o sinal combinado pelo sistema
x3 = x1 + x2;
y3 = x3.^2;

% 6. Exibir os resultados na janela de comandos
disp('--- Verificação Numérica do Exercício 29 ---');
disp('Soma das saídas individuais (y1 + y2):');
disp(y_soma);

disp('Saída do sinal somado y3 = (x1 + x2)^2:');
disp(y3);

% Verificar se são iguais
if isequal(y_soma, y3)
    disp('Conclusão: As saídas são iguais. O sistema É LINEAR.');
else
    disp('Conclusão: As saídas são DIFERENTES. O sistema NÃO É LINEAR.');
end

% 7. Apresentar os resultados graficamente
figure('Name', 'Exercício 29: Teste de Linearidade', 'Position', [150, 150, 800, 400]);

subplot(1, 2, 1);
stem(n, y_soma, 'filled', 'b', 'LineWidth', 1.5);
title('Soma das Saídas: y_1[n] + y_2[n]');
xlabel('n'); ylabel('Amplitude');
axis([0 5 0 20]);
grid on;

subplot(1, 2, 2);
stem(n, y3, 'filled', 'r', 'LineWidth', 1.5);
title('Saída da Soma: y_3[n] = (x_1[n] + x_2[n])^2');
xlabel('n'); ylabel('Amplitude');
axis([0 5 0 20]);
grid on;