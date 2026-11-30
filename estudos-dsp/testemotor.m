%% PIPELINE DE PROCESSAMENTO - MCSA COM PU DATASET
clear; clc; close all;

% 1. Configurações Iniciais
% Substitua pelo caminho real no seu sistema
diretorio_base = 'D:\DESKTOP\DSP_Pos_Controle_e_Automacao\Padderborn\Motor'; 

% Pastas que vamos usar para o modelo base (Saudável, Falha Externa, Falha Interna)
pastas_classes = {'K001', 'KA04', 'KI01'}; 
labels_classes = {'Saudavel', 'Falha_Externa', 'Falha_Interna'};

fs = 64000;          % Taxa de amostragem padrão (64 kHz)
tamanho_janela = fs; % Janela de 1 segundo (64.000 pontos) por amostra

% Variáveis para armazenar os dados extraídos
todas_features = [];
todos_labels = {};

disp('Iniciando extração de características...');

%% 2. Loop de Processamento em Lote (Batch Processing)
for c = 1:length(pastas_classes)
    pasta_atual = pastas_classes{c};
    label_atual = labels_classes{c};
    
    % Caminho completo da pasta
    caminho_pasta = [diretorio_base, filesep, pasta_atual];
    
    % Listar todos os arquivos .mat dentro da pasta
    arquivos = dir(fullfile(caminho_pasta, '*.mat'));
    
    fprintf('Processando classe %s (Pasta: %s) - Encontrados %d arquivos\n', ...
            label_atual, pasta_atual, length(arquivos));
        
    for a = 1:length(arquivos)
        nome_arquivo = arquivos(a).name;
        caminho_arquivo = fullfile(caminho_pasta, nome_arquivo);
        
        % Carregar o arquivo .mat
        dados = load(caminho_arquivo);
        campos = fieldnames(dados);
        struct_principal = dados.(campos{1});
        
        % Encontrar o canal da corrente dinamicamente
        idx_corrente = 0;
        for i = 1:length(struct_principal.Y)
            if contains(lower(struct_principal.Y(i).Name), 'current')
                idx_corrente = i;
                break;
            end
        end
        
        if idx_corrente == 0
            warning(['Corrente não encontrada no arquivo: ', nome_arquivo]);
            continue;
        end
        
        % Extrair vetor de corrente bruto
        corrente_bruta = struct_principal.Y(idx_corrente).Data;
        
        %% 3. Janelamento e Extração de Features
        % Cortar o sinal longo em pequenos pedaços (janelas) para gerar muitas amostras
        num_janelas = floor(length(corrente_bruta) / tamanho_janela);
        
        for j = 1:num_janelas
            inicio = (j-1)*tamanho_janela + 1;
            fim = j*tamanho_janela;
            sinal_janela = corrente_bruta(inicio:fim);
            
            % --- FEATURES NO DOMÍNIO DO TEMPO ---
            f_rms = rms(sinal_janela);
            f_kurtosis = kurtosis(sinal_janela);
            f_skewness = skewness(sinal_janela);
            f_pico_a_pico = peak2peak(sinal_janela);
            f_fator_crista = max(abs(sinal_janela)) / f_rms;
            
            % --- FEATURES NO DOMÍNIO DA FREQUÊNCIA (Simplificado) ---
            % Calcula a densidade espectral
            [pxx, f] = pwelch(sinal_janela, [], [], [], fs);
            
            % Energia em bandas de frequência específicas
            % A modulação da falha do rolamento gera harmônicos em altas frequências
            energia_baixa = sum(pxx(f > 0 & f <= 200));   % Influência da rede (50/60Hz)
            energia_media = sum(pxx(f > 200 & f <= 1000)); 
            energia_alta  = sum(pxx(f > 1000));
            
            % Compilar características da janela em uma linha
            linha_features = [f_rms, f_kurtosis, f_skewness, f_pico_a_pico, ...
                              f_fator_crista, energia_baixa, energia_media, energia_alta];
                          
            % Salvar nas matrizes principais
            todas_features = [todas_features; linha_features];
            todos_labels{end+1, 1} = label_atual; 
        end
    end
end

%% 4. Criação do Dataset Final
% Converter as matrizes em uma Tabela do MATLAB (ideal para Machine Learning)
nomes_colunas = {'RMS', 'Kurtosis', 'Skewness', 'Pico_a_Pico', 'Fator_Crista', ...
                 'Energia_0_200Hz', 'Energia_200_1000Hz', 'Energia_Acima_1000Hz'};
             
Tabela_IA = array2table(todas_features, 'VariableNames', nomes_colunas);
Tabela_IA.Label = categorical(todos_labels);

disp('Processamento concluído!');
disp('Resumo do Dataset gerado:');
summary(Tabela_IA.Label)

%% 5. Próximo Passo: Chamar a interface de Machine Learning
% Descomente a linha abaixo para abrir a tabela direto no app de IA do MATLAB
classificationLearner(Tabela_IA,"Label")