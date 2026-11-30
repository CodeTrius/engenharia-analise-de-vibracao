% ---------------------------------------------------------
% Processamento Digital de Sinais
% Exercício 46 (Média Móvel) e Exercícios 50 a 54 (FFT)
% ---------------------------------------------------------

%% --- Exercício 46: Sistema Média Móvel (N = 4) ---
disp('--- Exercício 46: Resposta em Frequência (N=4) ---');

% Coeficientes de y[n] = 0.25*(x[n] + x[n-1] + x[n-2] + x[n-3])
b_46 = [0.25, 0.25, 0.25, 0.25];
a_46 = 1;

[H_46, w_46] = freqz(b_46, a_46, 512);

figure('Name', 'Exercício 46: Média Móvel 4 pontos', 'Position', [100, 100, 800, 300]);
subplot(1, 2, 1);
plot(w_46, abs(H_46), 'LineWidth', 2, 'Color', 'r');
title('Módulo Ex 46 (Filtro Passa-Baixo)');
xlabel('Frequência Angular \omega (rad)'); ylabel('|H(e^{j\omega})|');
xlim([0 pi]); grid on;

subplot(1, 2, 2);
plot(w_46, unwrap(angle(H_46)), 'LineWidth', 2, 'Color', 'r');
title('Fase Ex 46');
xlabel('Frequência Angular \omega (rad)'); ylabel('Fase (rad)');
xlim([0 pi]); grid on;

disp('Pausa para visualizar o Exercício 46. Prima qualquer tecla para continuar para a FFT...');
pause;

%% --- Exercícios 50 a 54: Transformada Rápida de Fourier (FFT) ---
disp(' ');
disp('--- Exercícios 50 a 54: Calculando Espetros com FFT ---');

% A função FFT converte o sinal do domínio do tempo para o domínio da frequência.

% Vamos criar um cenário geral cobrindo os exercícios 50 a 54
n = 0:99; % 100 instantes de amostragem (conforme Ex 53)

% Vamos misturar duas frequências diferentes (Exercício 54)
% Sinal 1: Amplitude 5, Frequência w = pi/4
% Sinal 2: Amplitude 3, Frequência w = pi/8
w1 = pi/4;
w2 = pi/8;

x = 5*cos(w1 * n) + 3*cos(w2 * n);

% Calcular a FFT
X = fft(x);

% Criar o eixo de frequências (Exercício 51 e 53)
% O espetro de uma FFT de N pontos vai de 0 a 2*pi
eixo_w = (2*pi/100) * (0:99);

figure('Name', 'Exercícios 50 a 54: Espetro FFT', 'Position', [150, 150, 800, 400]);

% Visualizar o Módulo da FFT
stem(eixo_w, abs(X), 'filled', 'b', 'LineWidth', 1.5);
title('Espetro do Sinal (Exercício 54 - Soma de duas senóides)');
xlabel('Frequência Angular \omega (rad/amostra)');
ylabel('Módulo da FFT |X|');
xlim([0 pi]); % Focamos apenas na primeira metade (0 a pi) devido ao aliasing
grid on;

% Adicionar marcadores verticais onde esperamos os picos
xline(pi/8, '--g', 'Pico em \pi/8', 'LabelVerticalAlignment', 'middle');
xline(pi/4, '--r', 'Pico em \pi/4', 'LabelVerticalAlignment', 'middle');

disp('Repare no gráfico gerado pela FFT:');
disp('-> Existem dois picos distintos no espetro.');
disp('-> O pico maior ocorre exatamente na frequência w = pi/4 (amplitude maior no sinal).');
disp('-> O pico menor ocorre na frequência w = pi/8.');
disp('-> Isto comprova a capacidade da FFT de "separar" frequências presentes num sinal complexo.');