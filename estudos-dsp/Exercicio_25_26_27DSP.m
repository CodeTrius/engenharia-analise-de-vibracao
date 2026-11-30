% Exercícios 25, 26 e 27: Amostragem e Teorema de Nyquist

disp('--- Exercício 25 ---');
% Se fa = 10 kHz, qual fmax e qual f equivale a w = pi/4?
fa_25 = 10000; 
fmax_25 = fa_25 / 2; % Nyquist
% Regra de três: fmax equivale a pi. Logo, f equivale a pi/4.
w_25 = pi/4;
f_25 = fmax_25 * (w_25 / pi);

fprintf('Frequência de amostragem: %d Hz\n', fa_25);
fprintf('Máxima frequência permitida (fmax): %d Hz\n', fmax_25);
fprintf('Frequência analógica para w = pi/4: %d Hz\n\n', f_25);


disp('--- Exercício 26 ---');
% Se fa = 500 kHz, qual fmax e qual f equivale a w = pi/2?
fa_26 = 500000;
fmax_26 = fa_26 / 2;
w_26 = pi/2;
f_26 = fmax_26 * (w_26 / pi);

fprintf('Frequência de amostragem: %d Hz\n', fa_26);
fprintf('Máxima frequência permitida (fmax): %d Hz\n', fmax_26);
fprintf('Frequência analógica para w = pi/2: %d Hz\n\n', f_26);


disp('--- Exercício 27 ---');
% Deseja-se que f = 60 Hz corresponda a w = pi/2. 
% Qual a frequência de amostragem e limite do sinal?
f_27 = 60;
w_27 = pi/2;

% Se 60 Hz é pi/2, então pi (que é o dobro) será fmax
fmax_27 = f_27 * (pi / w_27);
% Nyquist diz que fa é o dobro de fmax
fa_27 = 2 * fmax_27;

fprintf('Frequência desejada: %d Hz para w = pi/2\n', f_27);
fprintf('Máxima frequência do sinal (Limite): %d Hz\n', fmax_27);
fprintf('Frequência de amostragem necessária (fa): %d Hz\n', fa_27);