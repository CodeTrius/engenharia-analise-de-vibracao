% Exercícios 2, 3 e 4: Impulso de Tempo Discreto

% Definindo um vetor de tempo n que englobe todos os deslocamentos
n = -5:15;

% --- Exercício 2: delta[n - 10] ---
% O impulso ocorre quando n - 10 == 0 (ou seja, n == 10)
y2 = (n == 10);

% --- Exercício 3: 7*delta[n - 8] ---
% Impulso de amplitude 7 deslocado para n = 8
y3 = 7 .* (n == 8);

% --- Exercício 4: 5*delta[n + 1] - 3*delta[n - 4] ---
% Soma de dois impulsos com amplitudes e deslocamentos diferentes
y4 = 5 .* (n == -1) - 3 .* (n == 4);


% Plotando os resultados com subplot
figure('Name', 'Exercícios de Impulso Discreto', 'Position', [100, 100, 800, 600]);

% Gráfico Ex 2
subplot(3, 1, 1);
stem(n, y2, 'filled', 'LineWidth', 1.5, 'Color', 'b');
title('Exercício 2: \delta[n - 10]');
axis([-5 15 -1 2]);
grid on;

% Gráfico Ex 3
subplot(3, 1, 2);
stem(n, y3, 'filled', 'LineWidth', 1.5, 'Color', 'g');
title('Exercício 3: 7\delta[n - 8]');
axis([-5 15 -1 8]);
grid on;

% Gráfico Ex 4
subplot(3, 1, 3);
stem(n, y4, 'filled', 'LineWidth', 1.5, 'Color', 'r');
title('Exercício 4: 5\delta[n + 1] - 3\delta[n - 4]');
axis([-5 15 -4 6]);
xlabel('n');
grid on;