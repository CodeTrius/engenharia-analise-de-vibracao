% Exercícios 7 a 12: Degrau Unitário u[n]

% 1. Definindo o vetor de tempo n (um pouco mais largo para vermos as inversões)
n = -8:8;

% 2. Definindo a função degrau unitário
u = @(arg) (arg >= 0);

% 3. Calculando as equações
y7  = 3 * u(n);
y8  = -2 * u(n - 3);
y9  = 3 * u(n) - 2 * u(n - 3);
y10 = u(-n);
y11 = 5 * u(3 - n);
y12 = 7 * u(n + 2) - 5 * u(3 - n);

% 4. Plotando os resultados
figure('Name', 'Exercícios 7 a 12: Degrau Unitário', 'Position', [100, 100, 1000, 700]);

% Ex 7
subplot(3, 2, 1);
stem(n, y7, 'filled', 'LineWidth', 1.5, 'Color', 'b');
title('Exercício 7: 3u[n]');
axis([-8 8 -1 4]); grid on;

% Ex 8
subplot(3, 2, 2);
stem(n, y8, 'filled', 'LineWidth', 1.5, 'Color', 'r');
title('Exercício 8: -2u[n - 3]');
axis([-8 8 -3 1]); grid on;

% Ex 9
subplot(3, 2, 3);
stem(n, y9, 'filled', 'LineWidth', 1.5, 'Color', 'g');
title('Exercício 9: 3u[n] - 2u[n - 3]');
axis([-8 8 -1 4]); grid on;

% Ex 10
subplot(3, 2, 4);
stem(n, y10, 'filled', 'LineWidth', 1.5, 'Color', 'm');
title('Exercício 10: u[-n]');
axis([-8 8 -1 2]); grid on;

% Ex 11
subplot(3, 2, 5);
stem(n, y11, 'filled', 'LineWidth', 1.5, 'Color', 'c');
title('Exercício 11: 5u[3 - n]');
xlabel('n'); axis([-8 8 -1 6]); grid on;

% Ex 12
subplot(3, 2, 6);
stem(n, y12, 'filled', 'LineWidth', 1.5, 'Color', 'y');
title('Exercício 12: 7u[n + 2] - 5u[3 - n]');
xlabel('n'); axis([-8 8 -6 8]); grid on;