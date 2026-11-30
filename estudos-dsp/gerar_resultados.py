import os
import glob
import numpy as np
import scipy.io as sio
from scipy.signal import welch
from scipy.stats import kurtosis, skew
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier
from sklearn.metrics import confusion_matrix, accuracy_score, classification_report
import matplotlib.pyplot as plt
import seaborn as sns

# Configurações
base_dir = r"D:\DESKTOP\DSP_Pos_Controle_e_Automacao\Padderborn"
classes = ['Motor_Saudavel', 'Motor_defeituoso']
labels = [0, 1]  # 0: Saudável, 1: Defeituoso
label_names = ['Saudável', 'Com Defeito']

fs = 12000  # CWRU fs is typically 12kHz or 48kHz
window_size = fs  # 1 segundo de janela

features = []
y = []

print("Extraindo características...")

for c, label in zip(classes, labels):
    class_dir = os.path.join(base_dir, c)
    mat_files = glob.glob(os.path.join(class_dir, '*.mat'))
    
    for mat_file in mat_files:
        try:
            mat_data = sio.loadmat(mat_file)
            # Find the time series key (usually contains '_DE_time' in CWRU)
            signal_key = [k for k in mat_data.keys() if 'time' in k.lower()]
            if not signal_key:
                continue
            
            signal = mat_data[signal_key[0]].flatten()
            
            num_windows = len(signal) // window_size
            for i in range(num_windows):
                window = signal[i*window_size : (i+1)*window_size]
                
                # Time domain features
                rms = np.sqrt(np.mean(window**2))
                kurt = kurtosis(window)
                skewness = skew(window)
                peak2peak = np.max(window) - np.min(window)
                crest_factor = np.max(np.abs(window)) / (rms + 1e-6)
                
                # Freq domain features
                f, pxx = welch(window, fs, nperseg=1024)
                energy_low = np.sum(pxx[(f > 0) & (f <= 200)])
                energy_mid = np.sum(pxx[(f > 200) & (f <= 1000)])
                energy_high = np.sum(pxx[f > 1000])
                
                feature_vector = [rms, kurt, skewness, peak2peak, crest_factor, energy_low, energy_mid, energy_high]
                features.append(feature_vector)
                y.append(label)
        except Exception as e:
            print(f"Erro no arquivo {mat_file}: {e}")

X = np.array(features)
y = np.array(y)

print(f"Dataset gerado: {X.shape[0]} amostras, {X.shape[1]} características.")

# Treinamento do Modelo (Árvore de Decisão)
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=42, stratify=y)
clf = DecisionTreeClassifier(random_state=42, max_depth=5)
clf.fit(X_train, y_train)

y_pred = clf.predict(X_test)
acc = accuracy_score(y_test, y_pred)
print(f"Acurácia: {acc*100:.2f}%")

# Salvar Acurácia num text file
with open(r"D:\DESKTOP\DSP_Pos_Controle_e_Automacao\resultados_ml.txt", "w", encoding="utf-8") as f:
    f.write(f"Accuracy: {acc*100:.2f}%\n")
    f.write(classification_report(y_test, y_pred, target_names=label_names))

# Matriz de Confusão
cm = confusion_matrix(y_test, y_pred)
plt.figure(figsize=(6,5))
sns.heatmap(cm, annot=True, fmt='d', cmap='Blues', xticklabels=label_names, yticklabels=label_names)
plt.title('Matriz de Confusão - MCSA')
plt.ylabel('Verdadeiro')
plt.xlabel('Predito')
plt.tight_layout()
plt.savefig(r"D:\DESKTOP\DSP_Pos_Controle_e_Automacao\matriz_confusao.png", dpi=300)
plt.close()

# Gráfico de Dispersão (RMS vs Kurtosis)
plt.figure(figsize=(7,5))
scatter = plt.scatter(X[:, 0], X[:, 1], c=y, cmap='coolwarm', alpha=0.7, edgecolors='k')
plt.xlabel('RMS (Corrente)')
plt.ylabel('Kurtosis')
plt.title('Dispersão de Características: Saudável vs Falha')
plt.legend(handles=scatter.legend_elements()[0], labels=label_names)
plt.grid(True)
plt.tight_layout()
plt.savefig(r"D:\DESKTOP\DSP_Pos_Controle_e_Automacao\dispersao_features.png", dpi=300)
plt.close()

print("Arquivos de imagem gerados com sucesso na pasta!")
