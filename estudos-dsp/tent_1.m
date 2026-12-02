clc;
clear all;
close all;
%-------------------------------------------------------------------------------------------
% 1. Carrega o arquivo (ele vai jogar as variáveis direto pro seu Workspace)
% Configure os caminhos dos arquivos .mat da base CWRU antes de executar
arquivo_saudavel = fullfile('dados', 'Motor_Saudavel', '97.mat');
arquivo_defeituoso = fullfile('dados', 'Motor_defeituoso', '105.mat');
load(arquivo_saudavel)

% 2. O MATLAB vai criar uma variável com o nome do sinal, geralmente algo como X097_DE_time
sinal = X097_DE_time;

% 3. Plota os primeiros 1000 pontos da corrente/vibração
plot(sinal(1:1000))
title('Sinal do Motor no Tempo')
xlabel('Amostras')
ylabel('Amplitude')
grid on
%-------------------------------------------------------------------------------------------
% --- FASE 2: APLICANDO A FFT (Frequência) ---

% 4. Definir a Frequência de Amostragem (Fs)
% O dataset da CWRU foi gravado a 12.000 amostras por segundo
Fs = 12000; 
L = length(sinal);

% 5. Calcula a Transformada de Fourier
Y = fft(sinal);

% 6. Ajusta a escala para mostrar a amplitude real
P2 = abs(Y/L);
P1 = P2(1:floor(L/2)+1);
P1(2:end-1) = 2*P1(2:end-1);

% Cria o eixo X (Frequências em Hz)
f = Fs*(0:(floor(L/2)))/L;

% 7. Plota o novo gráfico (Espectro)
figure; % O comando 'figure' garante que ele abra uma janela NOVA
plot(f, P1, 'b') % 'b' plota a linha em azul
title('Assinatura do Motor Saudável (Espectro FFT)')
xlabel('Frequência (Hz)')
ylabel('Amplitude')
xlim([0 500]) % Dá um "zoom" inicial entre 0 e 500 Hz
grid on
%-------------------------------------------------------------------------------------------
% --- FASE 3: A ASSINATURA DO DEFEITO ---

% 1. Carrega o arquivo do motor quebrado (Ajuste para o nome do arquivo que você tem!)
load(arquivo_defeituoso) 

% 2. O MATLAB vai criar uma nova variável no Workspace (ex: X105_DE_time). 
sinal_defeituoso = X105_DE_time; 

% 3. Calcula a FFT do sinal quebrado
L_def = length(sinal_defeituoso);
Y_def = fft(sinal_defeituoso);

% 4. Ajusta a escala da amplitude
P2_def = abs(Y_def/L_def);
P1_def = P2_def(1:floor(L_def/2)+1);
P1_def(2:end-1) = 2*P1_def(2:end-1);

% Cria o eixo X (garantindo que tenha o mesmo tamanho do sinal)
f_def = Fs*(0:(floor(L_def/2)))/L_def;

% 5. Plota o Gráfico do Motor Quebrado
figure; 
plot(f_def, P1_def, 'r') % 'r' plota a linha em VERMELHO
title('Assinatura do Motor com DEFEITO (Espectro FFT)')
xlabel('Frequência (Hz)')
ylabel('Amplitude')
xlim([0 500])
grid on