% ---------------------------------------------------------
% Processamento Digital de Sinais
% Exercícios 66 a 71: Projeto de Filtros com Polos e Zeros
% ---------------------------------------------------------

disp('--- Projeto de Filtros (Notch e Ressonante) ---');

%% --- Exercícios 66 e 67: Filtro Rejeita-Banda (Notch) ---
% Vamos criar um filtro que bloqueie a frequência w0 = pi/3
w0_notch = pi/3;

% Zeros complexos conjugados sobre o círculo (raio = 1)
z1 = exp(1j * w0_notch);
z2 = exp(-1j * w0_notch);
zeros_notch = [z1, z2];

% A função poly() gera o polinómio a partir das raízes
b_notch = poly(zeros_notch); % Coeficientes do numerador
a_notch = 1;                 % Sem polos (apenas na origem)

%% --- Exercícios 68 e 69: Filtro Ressonante ---
% Vamos criar um filtro que amplifique a frequência w0 = pi/4
w0_ressonante = pi/4;
raio = 0.9; % Raio próximo de 1 para dar um pico elevado

% Polos complexos conjugados
p1 = raio * exp(1j * w0_ressonante);
p2 = raio * exp(-1j * w0_ressonante);
polos_ressonante = [p1, p2];

b_resso = 1;                           % Sem zeros
a_resso = poly(polos_ressonante);      % Coeficientes do denominador

%% --- Visualização Gráfica ---
figure('Name', 'Exercícios 66 a 71: Projeto de Filtros', 'Position', [100, 100, 1000, 600]);

% --- Análise do Filtro Notch ---
subplot(2, 2, 1);
zplane(b_notch, a_notch);
title('Filtro Notch: Plano Z');

subplot(2, 2, 3);
[H_notch, w_n] = freqz(b_notch, a_notch, 512);
plot(w_n, abs(H_notch), 'LineWidth', 2, 'Color', 'b');
xline(pi/3, '--k', '\pi/3');
title('Filtro Notch: Módulo (Bloqueia \pi/3)');
xlabel('Frequência Angular \omega (rad)'); ylabel('|H|');
xlim([0 pi]); grid on;

% --- Análise do Filtro Ressonante ---
subplot(2, 2, 2);
zplane(b_resso, a_resso);
title('Filtro Ressonante: Plano Z');

subplot(2, 2, 4);
[H_resso, w_r] = freqz(b_resso, a_resso, 512);
plot(w_r, abs(H_resso), 'LineWidth', 2, 'Color', 'r');
xline(pi/4, '--k', '\pi/4');
title('Filtro Ressonante: Módulo (Amplifica \pi/4)');
xlabel('Frequência Angular \omega (rad)'); ylabel('|H|');
xlim([0 pi]); grid on;

disp('Repare nos gráficos gerados:');
disp('-> Notch (Esquerda): Os zeros na circunferência "afundam" o ganho a zero na frequência pi/3.');
disp('-> Ressonante (Direita): Os polos próximos da circunferência criam um pico elevado (ressonância) em pi/4.');
disp(' ');
disp('Parabéns! Concluíste todos os conceitos fundamentais da apostila de DSP.');