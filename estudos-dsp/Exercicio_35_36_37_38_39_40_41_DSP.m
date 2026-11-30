% Exercícios 35 a 41: Resposta Impulsiva, Convolução e Estabilidade

%% --- Exercício 37: Cálculo de y[n] por Convolução ---
disp('--- Exercício 37: Convolução de x[n] com h[n] ---');

% Valores extraídos das Tabelas 6 e 14
h = [3, 5, 2, 1];            % Resposta impulsiva
x = [3, -1, 20, 5, 3];       % Entrada do sistema

% O MATLAB tem a função nativa conv() que faz o cálculo exato da equação (23)
y = conv(h, x);

disp('A resposta y[n] resultante da convolução é:');
disp(y);

%% --- Visualização Gráfica das Respostas Impulsivas (Ex 40 e 41) ---
% Para encontrar a resposta impulsiva de qualquer sistema no MATLAB,
% criamos um impulso e aplicamo-lo à função "filter".

n = 0:15;
impulso = (n == 0); % Cria [1, 0, 0, 0, ...]

% Sistema do Ex 40: y[n] = x[n] + y[n-1] -> (a = [1, -1], b = [1])
b_40 = 1;
a_40 = [1, -1];
h_40 = filter(b_40, a_40, impulso);

% Sistema do Ex 41: y[n] = x[n] + 0.5*y[n-1] -> (a = [1, -0.5], b = [1])
b_41 = 1;
a_41 = [1, -0.5];
h_41 = filter(b_41, a_41, impulso);

figure('Name', 'Exercícios 40 e 41: Respostas Impulsivas', 'Position', [150, 150, 900, 400]);

% Gráfico Ex 40
subplot(1, 2, 1);
stem(n, h_40, 'filled', 'r', 'LineWidth', 1.5);
title('Ex 40: h[n] de y[n] = x[n] + y[n-1]');
xlabel('n'); ylabel('h[n]');
grid on;
legend('\Sigma|h[n]| \rightarrow \infty (INSTÁVEL)', 'Location', 'northwest');

% Gráfico Ex 41
subplot(1, 2, 2);
stem(n, h_41, 'filled', 'g', 'LineWidth', 1.5);
title('Ex 41: h[n] de y[n] = x[n] + 0.5y[n-1]');
xlabel('n'); ylabel('h[n]');
grid on;
legend('\Sigma|h[n]| converge para 2 (ESTÁVEL)', 'Location', 'northeast');

disp('Repare nos gráficos gerados:');
disp('O sistema 40 não decai para zero, resultando numa soma infinita.');
disp('O sistema 41 decai para zero rapidamente, somando o valor de 2.');