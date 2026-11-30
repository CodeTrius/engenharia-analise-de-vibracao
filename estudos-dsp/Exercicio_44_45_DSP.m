% Exercícios 44 e 45: Resposta em Frequência de Sistemas LIT

disp('--- Analisando o Domínio da Frequência ---');

% A função freqz do MATLAB (e Octave) é ideal para calcular
% a resposta em frequência de sistemas discretos.

%% --- Exercício 44: Sistema Atrasador y[n] = x[n-2] ---
% Coeficientes do sistema (h[n] = [0, 0, 1])
b_44 = [0, 0, 1]; 
a_44 = 1;

% Calcular a resposta em frequência (H) e o vetor de frequências (w)
[H_44, w_44] = freqz(b_44, a_44, 512);

%% --- Exercício 45: Sistema Média Móvel y[n] = 0.5*(x[n] + x[n-1]) ---
% Coeficientes do sistema (h[n] = [0.5, 0.5])
b_45 = [0.5, 0.5];
a_45 = 1;

[H_45, w_45] = freqz(b_45, a_45, 512);

%% --- Visualização Gráfica ---
figure('Name', 'Exercícios 44 e 45: Resposta em Frequência', 'Position', [100, 100, 900, 600]);

% Módulo do Exercício 44
subplot(2, 2, 1);
plot(w_44, abs(H_44), 'LineWidth', 2, 'Color', 'b');
title('Módulo do Ex 44: Atrasador');
xlabel('Frequência Angular \omega (rad/amostra)');
ylabel('|H(e^{j\omega})|');
ylim([0 1.5]); xlim([0 pi]);
grid on;

% Fase do Exercício 44
subplot(2, 2, 3);
plot(w_44, unwrap(angle(H_44)), 'LineWidth', 2, 'Color', 'b');
title('Fase do Ex 44: Atrasador');
xlabel('Frequência Angular \omega (rad/amostra)');
ylabel('\angle H(e^{j\omega}) (rad)');
xlim([0 pi]);
grid on;

% Módulo do Exercício 45
subplot(2, 2, 2);
plot(w_45, abs(H_45), 'LineWidth', 2, 'Color', 'r');
title('Módulo do Ex 45: Média Móvel');
xlabel('Frequência Angular \omega (rad/amostra)');
ylabel('|H(e^{j\omega})|');
ylim([0 1.2]); xlim([0 pi]);
grid on;

% Fase do Exercício 45
subplot(2, 2, 4);
plot(w_45, unwrap(angle(H_45)), 'LineWidth', 2, 'Color', 'r');
title('Fase do Ex 45: Média Móvel');
xlabel('Frequência Angular \omega (rad/amostra)');
ylabel('\angle H(e^{j\omega}) (rad)');
xlim([0 pi]);
grid on;

disp('Repare nos gráficos gerados:');
disp('-> Ex 44: O Módulo é uma linha reta no 1 (ganho unitário em todas as frequências). A Fase é uma reta descrescente (-2w).');
disp('-> Ex 45: O Módulo começa em 1 (para w=0) e cai até 0 (para w=pi). Funciona como Filtro Passa-Baixo.');