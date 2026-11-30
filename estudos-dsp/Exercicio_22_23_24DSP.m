% Exercícios 22, 23 e 24: Prova Numérica e Interpretação Geométrica

% --- Ex 22 e 23: Prova Numérica das Identidades ---
% Vamos criar um vetor de ângulos x de 0 a 2*pi
x = linspace(0, 2*pi, 100);

% cos(x) = (e^(jx) + e^(-jx)) / 2
cos_euler = (exp(1j * x) + exp(-1j * x)) / 2;
% O erro deve ser zero (ou na casa de 10^-16 devido ao limite da máquina)
erro_cos = max(abs(cos(x) - cos_euler)); 

% sin(x) = (e^(jx) - e^(-jx)) / (2j)
sin_euler = (exp(1j * x) - exp(-1j * x)) / (2j);
erro_sin = max(abs(sin(x) - sin_euler)); 

disp('--- Verificação Numérica (Exercícios 22 e 23) ---');
fprintf('Erro máximo na equação do cosseno: %e\n', erro_cos);
fprintf('Erro máximo na equação do seno: %e\n\n', erro_sin);


% --- Ex 24: Interpretação Geométrica no Plano Complexo ---
% Vamos pegar um ângulo fixo para desenhar a relação geométrica
angulo = pi/4; % 45 graus

% Nossos dois vetores girantes (e^+jx e e^-jx)
v1 = exp(1j * angulo);
v2 = exp(-1j * angulo);

% O cosseno é a média dos dois vetores
vetor_cosseno = (v1 + v2) / 2;       

% O seno é a diferença dividida por 2j
vetor_seno = (v1 - v2) / (2j);  

figure('Name', 'Ex 24: Interpretação Geométrica', 'Position', [150, 150, 800, 400]);

% Subplot 1: Cosseno (Soma/Média)
subplot(1, 2, 1);
% O comando compass desenha vetores com setas no plano polar/complexo
h1 = compass([v1, v2, vetor_cosseno]); 
set(h1(1), 'Color', 'b', 'LineWidth', 1.5); % e^+jx
set(h1(2), 'Color', 'c', 'LineWidth', 1.5); % e^-jx
set(h1(3), 'Color', 'r', 'LineWidth', 2.5); % Resultante (Cosseno)
title('Cosseno: Média das posições no eixo Real');

% Subplot 2: Seno (Diferença)
subplot(1, 2, 2);
h2 = compass([v1, -v2, vetor_seno]); 
set(h2(1), 'Color', 'b', 'LineWidth', 1.5); % e^+jx
set(h2(2), 'Color', 'm', 'LineWidth', 1.5); % -e^-jx (Vetor invertido para subtrair)
set(h2(3), 'Color', 'g', 'LineWidth', 2.5); % Resultante (Seno)
title('Seno: Diferença projetada no eixo Imag');