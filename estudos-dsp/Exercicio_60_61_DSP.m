% ---------------------------------------------------------
% Processamento Digital de Sinais
% Visualização dos Polos e Zeros (Exercícios 60 e 61)
% ---------------------------------------------------------

disp('--- Analisando H(z): Polos e Zeros ---');

% A representação de H(z) no MATLAB faz-se através dos vetores
% de coeficientes 'b' (numerador) e 'a' (denominador), sempre
% ordenados em potências decrescentes de z^-1 (z^0, z^-1, z^-2...).

%% --- Exercício 60: Sistema com Feedback (IIR) ---
% H(z) = (1 - (1/3)z^-1 + (1/2)z^-3) / (1 + (1/10)z^-2)

% Numerador: 1*z^0 - 1/3*z^-1 + 0*z^-2 + 1/2*z^-3
b_60 = [1, -1/3, 0, 1/2];
% Denominador: 1*z^0 + 0*z^-1 + 1/10*z^-2
a_60 = [1, 0, 1/10];

%% --- Exercício 61: Sistema sem Feedback (FIR) ---
% H(z) = 1 - (1/3)z^-1 + (1/2)z^-3

% Numerador: 1*z^0 - 1/3*z^-1 + 0*z^-2 + 1/2*z^-3
b_61 = [1, -1/3, 0, 1/2];
% Denominador: 1*z^0
a_61 = 1;

%% --- Visualização no Plano Complexo Z ---
figure('Name', 'Exercícios 60 e 61: Plano Z', 'Position', [150, 150, 800, 400]);

% A função zplane desenha a circunferência unitária e coloca
% 'o' nos zeros e 'x' nos polos do sistema.

subplot(1, 2, 1);
zplane(b_60, a_60);
title('Exercício 60: H(z) (IIR)');
grid on;

subplot(1, 2, 2);
zplane(b_61, a_61);
title('Exercício 61: H(z) (FIR)');
grid on;

disp('Repare nos gráficos gerados (Plano Z):');
disp('-> Os círculos (o) são os zeros, onde H(z) se anula.');
disp('-> As cruzes (x) são os polos, onde H(z) tende para o infinito.');
disp('-> No Ex 61, como não há denominador, todos os polos ficam amontoados na origem z=0.');