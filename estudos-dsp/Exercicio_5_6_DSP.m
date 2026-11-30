% Exercícios 5 e 6: Sequências como soma de impulsos

% 1. Definindo o vetor de tempo n
n = -1:5; % Coloquei de -1 a 5 para vermos as bordas zeradas

% 2. Definindo a função impulso (retorna 1 quando o argumento for 0)
% Usamos uma função anônima (função inline) no MATLAB para facilitar
delta = @(k) (n == k);

% 3. Construindo a[n] (Exercício 5) como soma de impulsos
a_n = 2*delta(0) - 1*delta(1) + 10*delta(2) - 3*delta(3) + 2.5*delta(4);

% 4. Construindo b[n] (Exercício 6) como soma de impulsos
b_n = 1*delta(0) + 6*delta(1) - 3*delta(2) - 9*delta(3) + 7*delta(4);

% Exibindo os vetores resultantes no Command Window
disp('Vetor de tempo n:');
disp(n);
disp('Sequência a[n] construída por impulsos:');
disp(a_n);
disp('Sequência b[n] construída por impulsos:');
disp(b_n);

% Plotando para visualização
figure('Name', 'Ex 5 e 6: Soma de Impulsos', 'Position', [150, 150, 800, 400]);

subplot(1, 2, 1);
stem(n, a_n, 'filled', 'LineWidth', 1.5, 'Color', 'b');
title('Exercício 5: a[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

subplot(1, 2, 2);
stem(n, b_n, 'filled', 'LineWidth', 1.5, 'Color', 'g');
title('Exercício 6: b[n]');
xlabel('n'); ylabel('Amplitude');
grid on;