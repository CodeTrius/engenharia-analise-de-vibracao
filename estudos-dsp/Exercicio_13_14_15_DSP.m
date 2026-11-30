% Exercícios 13, 14 e 15: Sequências Senoidais e Equivalência de Frequências

figure('Name', 'Exercícios 13 a 15: Senoides e Aliasing', 'Position', [100, 50, 1000, 800]);

% --- Exercício 13: Variando parâmetros de uma senoide ---
n_ex13 = 1:20;
A = 5;          % Amplitude
w0 = pi/6;      % Frequência angular
phi0 = pi/2;    % Fase inicial
x13 = A * cos(w0 * n_ex13 + phi0);

subplot(3, 2, 1);
stem(n_ex13, x13, 'filled', 'b', 'LineWidth', 1.5);
title('Ex 13: Amplitude 5, \omega_0 = \pi/6, \phi_0 = \pi/2');
xlabel('n'); grid on;

% --- Exercício 14: Comparando equivalências básicas ---
n_ex14 = 1:15;

% Comparação 1: w0 = 0 vs w0 = 2*pi
x14_a = cos(0 * n_ex14);
x14_b = cos(2*pi * n_ex14);

subplot(3, 2, 3);
stem(n_ex14, x14_a, 'filled', 'k', 'LineWidth', 2); hold on;
stem(n_ex14, x14_b, 'xr', 'LineWidth', 2, 'MarkerSize', 8); hold off;
title('Ex 14: \omega_0 = 0 vs \omega_0 = 2\pi');
legend('0', '2\pi', 'Location', 'best'); grid on;

% Comparação 2: w0 = pi/4 vs w0 = 9*pi/4
x14_c = cos((pi/4) * n_ex14);
x14_d = cos((9*pi/4) * n_ex14);

subplot(3, 2, 4);
stem(n_ex14, x14_c, 'filled', 'k', 'LineWidth', 2); hold on;
stem(n_ex14, x14_d, 'xr', 'LineWidth', 2, 'MarkerSize', 8); hold off;
title('Ex 14: \omega_0 = \pi/4 vs \omega_0 = 9\pi/4');
legend('\pi/4', '9\pi/4', 'Location', 'best'); grid on;

% --- Exercício 15: As 3 próximas equivalências de pi/4 ---
n_ex15 = 1:12;
w_orig = pi/4;
w_eq1 = 2*pi - w_orig; % 7pi/4
w_eq2 = 2*pi + w_orig; % 9pi/4
w_eq3 = 4*pi - w_orig; % 15pi/4

x15_orig = cos(w_orig * n_ex15);
x15_eq1  = cos(w_eq1 * n_ex15);
x15_eq2  = cos(w_eq2 * n_ex15);
x15_eq3  = cos(w_eq3 * n_ex15);

% Plotando todas sobrepostas para provar que são as mesmas amostras
subplot(3, 2, [5 6]);
stem(n_ex15, x15_orig, 'filled', 'k', 'LineWidth', 2); hold on;
stem(n_ex15, x15_eq1, 'or', 'LineWidth', 1.5, 'MarkerSize', 8);
stem(n_ex15, x15_eq2, 'xg', 'LineWidth', 1.5, 'MarkerSize', 10);
stem(n_ex15, x15_eq3, '*b', 'LineWidth', 1.5, 'MarkerSize', 10); hold off;
title('Ex 15: Equivalências de \pi/4 (Mesmas amostras resultantes)');
legend('\pi/4', '7\pi/4', '9\pi/4', '15\pi/4', 'Location', 'best'); 
xlabel('n'); grid on;