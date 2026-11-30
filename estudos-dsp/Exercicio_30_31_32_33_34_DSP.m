% Exercícios 30 e 34: Verificação Numérica
% Testando Invariância no Tempo e Estabilidade

%% --- Exercício 30: Invariância no Tempo ---
disp('--- Exercício 30: Teste de Invariância no Tempo ---');

n = 0:15;
% Sinal 1: Um pulso simples em n=2
x1 = (n == 2); 

% Filtro de Média Móvel (coeficientes b e a)
b = [1/4, 1/4, 1/4, 1/4];
a = 1;

% Saída 1
y1 = filter(b, a, x1);

% Sinal 2: O mesmo pulso, mas atrasado em 5 amostras (agora em n=7)
atraso = 5;
x2 = (n == 2 + atraso);

% Saída 2
y2 = filter(b, a, x2);

% Criar manualmente a saída 1 atrasada para comparar
y1_atrasado = [zeros(1, atraso), y1(1:end-atraso)];

if isequal(y2, y1_atrasado)
    disp('A saída do sinal atrasado é igual à saída original atrasada.');
    disp('Conclusão: O sistema É INVARIANTE NO TEMPO.');
else
    disp('Conclusão: O sistema É VARIANTE NO TEMPO.');
end

% Visualização do Exercício 30
figure('Name', 'Exercício 30: Invariância no Tempo', 'Position', [100, 100, 900, 300]);
subplot(1, 2, 1);
stem(n, y1, 'filled', 'b', 'LineWidth', 1.5);
title('Saída 1: y_1[n]'); xlabel('n'); ylim([0 0.5]); grid on;

subplot(1, 2, 2);
stem(n, y2, 'filled', 'g', 'LineWidth', 1.5);
title(['Saída 2: y_2[n] (Atraso de ' num2str(atraso) ' amostras)']); 
xlabel('n'); ylim([0 0.5]); grid on;


%% --- Exercício 34: Teste de Estabilidade ---
disp(' ');
disp('--- Exercício 34: Teste de Estabilidade ---');

n_est = 0:20;
% Entrada limitada: Degrau Unitário (tudo a 1)
x_limitada = ones(1, length(n_est));
y_instavel = zeros(1, length(n_est));

% Simular a equação y[n] = x[n] + y[n-1]
y_instavel(1) = x_limitada(1);
for k = 2:length(n_est)
    y_instavel(k) = x_limitada(k) + y_instavel(k-1);
end

disp('A aplicar entrada limitada constante igual a 1...');
disp(['Valor final da saída na amostra 20: ' num2str(y_instavel(end))]);
disp('Conclusão: A saída cresce para o infinito. O sistema É INSTÁVEL.');

% Visualização do Exercício 34
figure('Name', 'Exercício 34: Instabilidade', 'Position', [150, 200, 500, 400]);
stem(n_est, y_instavel, 'filled', 'r', 'LineWidth', 1.5);
title('Sistema Instável: y[n] = x[n] + y[n-1]');
xlabel('Instante (n)'); ylabel('Amplitude (Cresce infinitamente)');
grid on;