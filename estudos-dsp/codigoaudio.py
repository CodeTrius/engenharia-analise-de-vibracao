import numpy as np
import soundfile as sf
import matplotlib.pyplot as plt
def normalizar(sinal):
    if sinal.size == 0 or not np.isfinite(sinal).all():
        raise ValueError('O sinal deve conter amostras finitas.')
    maximo = np.max(np.abs(sinal))
    return sinal / maximo if maximo > 0 else sinal.copy()

# Carregar o arquivo de áudio
audio, fs = sf.read("853369__mcmontajes__042526_203927_trlr.wav")
# Exibir informações do áudio
print("Taxa de amostragem:", fs)
print("Formato:", audio.shape)
# Exibir a forma de onda do áudio
# Converter estéreo para mono
if audio.ndim == 2:
    audio_mono = np.mean(audio, axis=1)
else:
    audio_mono = audio

# Normalizar
audio_mono = normalizar(audio_mono)
# Salvar o áudio mono normalizado
sf.write("audio_mono.wav", audio_mono, fs)
# Vetor de tempo
t = np.arange(len(audio_mono)) / fs
# Plotar a forma de onda do áudio original
plt.figure(figsize=(10, 4))
plt.plot(t, audio_mono)
plt.xlabel("Tempo [s]")
plt.ylabel("Amplitude")
plt.title("Forma de onda do áudio original")
plt.grid()
plt.show()

# FFT
N = len(audio_mono)
freq = np.fft.rfftfreq(N, d=1/fs)
fft_mag = np.abs(np.fft.rfft(audio_mono))
# Normalizar a magnitude da FFT
fft_mag = normalizar(fft_mag)

plt.figure(figsize=(10, 4))
plt.plot(freq, fft_mag)
plt.xlim(0, 20000)
plt.xlabel("Frequência [Hz]")
plt.ylabel("Magnitude normalizada")
plt.title("FFT do áudio original")
plt.grid()
plt.show()

# Aplicar filtro passa-baixa
cutoff_freq = 5000  # Frequência de corte em Hz
# Adicionar ruído branco
ruido = 0.05 * np.random.randn(len(audio_mono))
audio_ruidoso = audio_mono + ruido
audio_ruidoso = normalizar(audio_ruidoso)

sf.write("audio_ruidoso.wav", audio_ruidoso, fs)

from scipy.signal import butter, sosfiltfilt

# Função para filtro passa-baixa
def filtro_passa_baixa(sinal, fs, cutoff, ordem=4):
    nyquist = fs / 2
    freq_normalizada = cutoff / nyquist
    sos = butter(ordem, freq_normalizada, btype="lowpass", output="sos")
    sinal_filtrado = sosfiltfilt(sos, sinal)
    return sinal_filtrado

# Aplicar filtro passa-baixa no áudio ruidoso
audio_filtrado = filtro_passa_baixa(audio_ruidoso, fs, cutoff_freq)

# Normalizar áudio filtrado
audio_filtrado = normalizar(audio_filtrado)

# Salvar áudio filtrado
sf.write("audio_filtrado.wav", audio_filtrado, fs)

# Plotar áudio ruidoso e filtrado no tempo
plt.figure(figsize=(10, 4))
plt.plot(t, audio_ruidoso, label="Áudio com ruído", alpha=0.7)
plt.plot(t, audio_filtrado, label="Áudio filtrado", alpha=0.8)
plt.xlabel("Tempo [s]")
plt.ylabel("Amplitude")
plt.title("Comparação: áudio ruidoso x áudio filtrado")
plt.legend()
plt.grid()
plt.show()

# FFT do áudio ruidoso
fft_ruidoso = np.abs(np.fft.rfft(audio_ruidoso))
fft_ruidoso = normalizar(fft_ruidoso)

# FFT do áudio filtrado
fft_filtrado = np.abs(np.fft.rfft(audio_filtrado))
fft_filtrado = normalizar(fft_filtrado)

plt.figure(figsize=(10, 4))
plt.plot(freq, fft_ruidoso, label="Com ruído", alpha=0.7)
plt.plot(freq, fft_filtrado, label="Filtrado", alpha=0.8)
plt.axvline(cutoff_freq, linestyle="--", label=f"Corte = {cutoff_freq} Hz")
plt.xlim(0, 20000)
plt.xlabel("Frequência [Hz]")
plt.ylabel("Magnitude normalizada")
plt.title("FFT antes e depois do filtro passa-baixa")
plt.legend()
plt.grid()
plt.show()

# Cálculo de RMS
rms_original = np.sqrt(np.mean(audio_mono**2))
rms_ruidoso = np.sqrt(np.mean(audio_ruidoso**2))
rms_filtrado = np.sqrt(np.mean(audio_filtrado**2))

print("RMS original:", rms_original)
print("RMS com ruído:", rms_ruidoso)
print("RMS filtrado:", rms_filtrado)

from scipy.signal import butter, sosfiltfilt

def filtro_passa_faixa(sinal, fs, f_low, f_high, ordem=4):
    nyquist = fs / 2
    low = f_low / nyquist
    high = f_high / nyquist
    sos = butter(ordem, [low, high], btype="bandpass", output="sos")
    return sosfiltfilt(sos, sinal)

# Filtro para reduzir ruído fora da faixa principal do áudio
audio_filtrado = filtro_passa_faixa(audio_ruidoso, fs, 80, 8000)
audio_filtrado = normalizar(audio_filtrado)

sf.write("audio_filtrado.wav", audio_filtrado, fs)

def filtro_passa_baixa(sinal, fs, cutoff, ordem=4):
    nyquist = fs / 2
    cutoff_norm = cutoff / nyquist
    sos = butter(ordem, cutoff_norm, btype="lowpass", output="sos")
    return sosfiltfilt(sos, sinal)

def filtro_passa_alta(sinal, fs, cutoff, ordem=4):
    nyquist = fs / 2
    cutoff_norm = cutoff / nyquist
    sos = butter(ordem, cutoff_norm, btype="highpass", output="sos")
    return sosfiltfilt(sos, sinal)

def db_para_ganho(db):
    return 10 ** (db / 20)

# Separar bandas
graves = filtro_passa_baixa(audio_filtrado, fs, 250)
medios = filtro_passa_faixa(audio_filtrado, fs, 250, 4000)
agudos = filtro_passa_alta(audio_filtrado, fs, 4000)

# Ajustes do equalizador
ganho_graves_db = 3
ganho_medios_db = 1
ganho_agudos_db = -2

audio_equalizado = (
    db_para_ganho(ganho_graves_db) * graves +
    db_para_ganho(ganho_medios_db) * medios +
    db_para_ganho(ganho_agudos_db) * agudos
)

audio_equalizado = normalizar(audio_equalizado)

sf.write("audio_equalizado.wav", audio_equalizado, fs)

def compressor_dinamico(sinal, threshold_db=-18, ratio=4):
    eps = 1e-9

    amplitude = np.abs(sinal) + eps
    nivel_db = 20 * np.log10(amplitude)

    ganho_db = np.zeros_like(sinal)

    acima = nivel_db > threshold_db
    ganho_db[acima] = threshold_db + (nivel_db[acima] - threshold_db) / ratio - nivel_db[acima]

    ganho_linear = 10 ** (ganho_db / 20)

    sinal_comprimido = sinal * ganho_linear
    return sinal_comprimido

audio_comprimido = compressor_dinamico(audio_equalizado, threshold_db=-18, ratio=4)
audio_comprimido = normalizar(audio_comprimido)

sf.write("audio_final_processado.wav", audio_comprimido, fs)


plt.figure(figsize=(12, 5))
plt.plot(t, audio_mono, label="Original", alpha=0.7)
plt.plot(t, audio_ruidoso, label="Com ruído", alpha=0.6)
plt.plot(t, audio_comprimido, label="Processado final", alpha=0.8)
plt.xlabel("Tempo [s]")
plt.ylabel("Amplitude")
plt.title("Comparação no domínio do tempo")
plt.legend()
plt.grid()
plt.show()

def calcular_fft(sinal, fs):
    N = len(sinal)
    freq = np.fft.rfftfreq(N, d=1/fs)
    mag = np.abs(np.fft.rfft(sinal))
    mag = normalizar(mag)
    return freq, mag

freq_original, fft_original = calcular_fft(audio_mono, fs)
freq_ruidoso, fft_ruidoso = calcular_fft(audio_ruidoso, fs)
freq_final, fft_final = calcular_fft(audio_comprimido, fs)

plt.figure(figsize=(12, 5))
plt.plot(freq_original, fft_original, label="Original", alpha=0.7)
plt.plot(freq_ruidoso, fft_ruidoso, label="Com ruído", alpha=0.6)
plt.plot(freq_final, fft_final, label="Processado final", alpha=0.8)
plt.xlim(0, 20000)
plt.xlabel("Frequência [Hz]")
plt.ylabel("Magnitude normalizada")
plt.title("Comparação no domínio da frequência")
plt.legend()
plt.grid()
plt.show()

def calcular_rms(sinal):
    return np.sqrt(np.mean(sinal ** 2))

def calcular_pico(sinal):
    return np.max(np.abs(sinal))

def calcular_fator_crista(sinal):
    rms = calcular_rms(sinal)
    pico = calcular_pico(sinal)
    if rms == 0:
        return 0
    return pico / rms

rms_original = calcular_rms(audio_mono)
rms_ruidoso = calcular_rms(audio_ruidoso)
rms_final = calcular_rms(audio_comprimido)

pico_original = calcular_pico(audio_mono)
pico_ruidoso = calcular_pico(audio_ruidoso)
pico_final = calcular_pico(audio_comprimido)

fc_original = calcular_fator_crista(audio_mono)
fc_ruidoso = calcular_fator_crista(audio_ruidoso)
fc_final = calcular_fator_crista(audio_comprimido)

print("\n===== MÉTRICAS =====")
print(f"RMS original: {rms_original:.4f}")
print(f"RMS com ruído: {rms_ruidoso:.4f}")
print(f"RMS final: {rms_final:.4f}")

print(f"Pico original: {pico_original:.4f}")
print(f"Pico com ruído: {pico_ruidoso:.4f}")
print(f"Pico final: {pico_final:.4f}")

print(f"Fator de crista original: {fc_original:.4f}")
print(f"Fator de crista com ruído: {fc_ruidoso:.4f}")
print(f"Fator de crista final: {fc_final:.4f}")

from scipy.signal import spectrogram

f, tempo_spec, Sxx = spectrogram(audio_comprimido, fs, nperseg=2048)

plt.figure(figsize=(12, 5))
plt.pcolormesh(tempo_spec, f, 10 * np.log10(Sxx + 1e-12), shading="gouraud")
plt.ylim(0, 12000)
plt.xlabel("Tempo [s]")
plt.ylabel("Frequência [Hz]")
plt.title("Espectrograma do áudio processado")
plt.colorbar(label="Intensidade [dB]")
plt.show()