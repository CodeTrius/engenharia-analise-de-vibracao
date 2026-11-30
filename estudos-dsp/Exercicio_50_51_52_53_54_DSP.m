% ---------------------------------------------------------
% Processamento Digital de Sinais
% Exercícios 50 a 54: Transformada Discreta de Fourier (FFT)
% ---------------------------------------------------------

disp('--- A executar Simulação dos Exercícios 53 e 54 ---');

% Configuração base do problema (Ex 51 e 52)
fa = 500;       % Frequência de amostragem em Hz
N = 100;        % Número de amostras
n = 0:(N-1);    % Vetor de instantes
k_eixo = 0:(N-1); % Eixo dos índices k (bins da FFT)

%% --- Exercício 53: FFT de um Cosseno Simples ---
% Frequência do sinal: 60 Hz. Pelos cálculos teóricos, equivale a k = 12.
f_sinal = 60;
w0 = 2 * pi * f_sinal / fa; % Conversão para frequência angular normalizada

x_53 = cos(w0 * n);

% Calcular a Transformada (FFT)
X_53 = fft(x_53);

%% --- Exercício 54: FFT de um Sinal Misto (Soma de Cossenos) ---
% Vamos misturar dois sinais com amplitudes diferentes
% Sinal A: amplitude 5, frequência 60 Hz (k=12)
% Sinal B: amplitude 3, frequência 125 Hz (k = 125/5 = 25)

f_A = 60;   wA = 2 * pi * f_A / fa;
f_B = 125;  wB = 2 * pi * f_B / fa;

x_54 = 5*cos(wA * n) + 3*cos(wB * n);

% Calcular a Transformada (FFT)
X_54 = fft(x_54);

%% --- Visualização Gráfica ---
figure('Name', 'Exercícios 53 e 54: Análise FFT', 'Position', [100, 100, 900, 500]);

% Gráfico do Exercício 53
subplot(2, 1, 1);
% Usamos abs() para obter a magnitude do número complexo devolvido pela FFT
stem(k_eixo, abs(X_53), 'filled', 'b', 'LineWidth', 1.5);
title('Exercício 53: FFT de cos(2\pi \cdot 60 t)');
xlabel('Índice da Frequência (k)'); ylabel('Magnitude');
% Destacar os picos esperados no Ex 52
xline(12, '--r', 'k = 12', 'LabelVerticalAlignment', 'middle');
xline(88, '--r', 'k = 88', 'LabelVerticalAlignment', 'middle');
grid on;

% Gráfico do Exercício 54
subplot(2, 1, 2);
stem(k_eixo, abs(X_54), 'filled', 'm', 'LineWidth', 1.5);
title('Exercício 54: FFT de sinal misto (5\cos + 3\cos)');
xlabel('Índice da Frequência (k)'); ylabel('Magnitude');
grid on;

disp('Repare nos gráficos gerados:');
disp('-> No Ex 53 (cima), os picos aparecem exatamente em k=12 e k=88, como calculado.');
disp('-> No Ex 54 (baixo), a FFT revela facilmente que o sinal é composto por duas frequências distintas, exibindo pares de picos em k=12 e k=25 (e os seus reflexos), mantendo as proporções das amplitudes (5 e 3).');