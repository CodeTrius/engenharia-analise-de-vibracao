% ---------------------------------------------------------
% Processamento Digital de Sinais
% Exercícios 62 a 65: Polos, Zeros e Resposta em Frequência
% ---------------------------------------------------------

disp('--- Verificação do Ex 62 e 63 (Raízes) ---');

%% --- Exercício 62 ---
% H(z) = 1 / (1 - 0.5z^-1)
b_62 = 1;
a_62 = [1, -0.5];

% A função roots() encontra as raízes do polinómio
% Nota: no MATLAB, convém colocar as potências nulas para encontrar 
% as raízes corretamente, ou confiar no zplane para a parte visual.
disp('Polos do Ex 62:');
disp(roots(a_62)); % Deverá devolver 0.5

%% --- Exercício 63 e 65 ---
% H(z) = (1 - z^-1) / (1 + 0.8z^-1)
b_63 = [1, -1];
a_63 = [1, 0.8];

disp('Zeros do Ex 63:');
disp(roots(b_63)); % Deverá devolver 1
disp('Polos do Ex 63:');
disp(roots(a_63)); % Deverá devolver -0.8


%% --- Visualização Gráfica ---
figure('Name', 'Exercícios 62 a 65: Análise do Sistema', 'Position', [100, 100, 900, 400]);

% 1. Diagrama de Polos e Zeros do Ex 63
subplot(1, 2, 1);
zplane(b_63, a_63);
title('Ex 63: Plano Z');
grid on;

% 2. Resposta em Frequência para comprovar o Ex 65
% Calculamos o ganho para ver se realmente é um Passa-Alto
[H_65, w_65] = freqz(b_63, a_63, 512);

subplot(1, 2, 2);
plot(w_65, abs(H_65), 'LineWidth', 2, 'Color', 'm');
title('Ex 65: Módulo da Resposta em Frequência');
xlabel('Frequência Angular \omega (rad)');
ylabel('|H(e^{j\omega})|');
xlim([0 pi]);
grid on;

disp('Repare nos gráficos gerados:');
disp('-> No Plano Z (esquerda), o Zero (o) está em z=1 e o Polo (x) em z=-0.8.');
disp('-> No gráfico de Frequência (direita), o ganho em w=0 é zero (bloqueia o sinal contínuo).');
disp('-> O ganho atinge o máximo em w=pi (alta frequência).');
disp('-> Fica comprovado: o sistema atua como um FILTRO PASSA-ALTO.');