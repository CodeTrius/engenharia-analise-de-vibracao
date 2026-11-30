% Exercícios 16 a 21: Sequência Exponencial no Plano Complexo

% No MATLAB, o 'j' ou 'i' representam a raiz de -1
% 1. Definindo os números complexos conforme os enunciados
z16 = 1 * exp(1j * pi/3);         % Ex 16
z17 = 1 * exp(-1j * pi/4);        % Ex 17
z18 = 1 * exp(1j * pi);           % Ex 18
z19 = 5 * exp(1j * pi/6);         % Ex 19
z20 = 7 * exp(1j * 7*pi/6);       % Ex 20
z21 = -4 * exp(1j * 11*pi/6);     % Ex 21

% 2. Agrupando em vetores para automatizar a exibição e o gráfico
Z = [z16, z17, z18, z19, z20, z21];
titulos = {'Ex 16: e^{j\pi/3}', 'Ex 17: e^{-j\pi/4}', 'Ex 18: e^{j\pi}', ...
           'Ex 19: 5e^{j\pi/6}', 'Ex 20: 7e^{j7\pi/6}', 'Ex 21: -4e^{j11\pi/6}'};

% 3. Imprimindo os resultados (Coordenadas) no Command Window
disp('--- Coordenadas Retangulares (Real, Imag) ---');
for k = 1:6
    fprintf('%s -> Coordenadas: (%.3f,  %.3f j)\n', titulos{k}, real(Z(k)), imag(Z(k)));
end

% 4. Plotando os vetores no Plano Complexo
figure('Name', 'Plano Complexo - Ex 16 a 21', 'Position', [100, 100, 1000, 600]);

for k = 1:6
    subplot(2, 3, k);
    
    % Plotando uma linha da origem (0,0) até a coordenada do número complexo
    plot([0, real(Z(k))], [0, imag(Z(k))], '-o', 'LineWidth', 2, 'MarkerFaceColor', 'r');
    grid on;
    
    % Ajustando o visual para os eixos cruzarem na origem (0,0)
    ax = gca;
    ax.XAxisLocation = 'origin';
    ax.YAxisLocation = 'origin';
    
    % Fixando os limites do gráfico para termos noção de proporção 
    % (o maior vetor tem raio 7, então limite de 8 está ótimo)
    axis([-8 8 -8 8]); 
    
    title(titulos{k});
end