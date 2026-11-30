"""
Projeto DSP - Processamento de audio
Tema: reducao de ruido, equalizacao e compressao dinamica

Como usar:
1) Coloque este arquivo .py na mesma pasta do seu .wav
2) Ajuste AUDIO_PATH para o nome do seu arquivo
3) Instale dependencias:
   pip install numpy scipy matplotlib soundfile
4) Rode:
   python dsp_audio_inicio.py

Saidas geradas:
- 01_waveform_original.png
- 02_fft_original.png
- 03_comparacao_tempo.png
- 04_comparacao_fft.png
- audio_ruidoso.wav
- audio_filtrado.wav
- audio_processado_final.wav
"""

from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt
import soundfile as sf
from scipy.signal import butter, sosfiltfilt

# =========================
# 1. CONFIGURACOES
# =========================

AUDIO_PATH = "853369__mcmontajes__042526_203927_trlr(1).wav"

# Para reducao de ruido controlada, adicionamos ruido artificial.
SNR_DB = 10  # quanto menor, mais ruido
PROCESS_SECONDS = 15  # use None para processar o arquivo inteiro

# Filtro passa-faixa geral para audio/voz.
# Para voz, 80 Hz a 8000 Hz funciona bem.
LOWCUT = 80
HIGHCUT = 8000
FILTER_ORDER = 4

# Equalizador simples em 3 bandas
GAIN_LOW_DB = 2      # graves
GAIN_MID_DB = 1      # medios
GAIN_HIGH_DB = -3    # agudos

# Compressor dinamico
THRESHOLD_DB = -18
RATIO = 4


# =========================
# 2. FUNCOES AUXILIARES
# =========================

def normalize_audio(x: np.ndarray) -> np.ndarray:
    """Normaliza audio para ficar entre -1 e 1."""
    max_val = np.max(np.abs(x))
    if max_val == 0:
        return x
    return x / max_val


def to_mono(audio: np.ndarray) -> np.ndarray:
    """Converte audio estereo para mono."""
    if audio.ndim == 2:
        return np.mean(audio, axis=1)
    return audio


def add_white_noise(x: np.ndarray, snr_db: float) -> np.ndarray:
    """Adiciona ruido branco com SNR controlada."""
    signal_power = np.mean(x**2)
    noise_power = signal_power / (10**(snr_db / 10))
    noise = np.sqrt(noise_power) * np.random.randn(len(x))
    return x + noise


def butter_bandpass_filter(x: np.ndarray, fs: int, lowcut: float, highcut: float, order: int = 4) -> np.ndarray:
    """Aplica filtro Butterworth passa-faixa."""
    nyq = fs / 2
    low = lowcut / nyq
    high = highcut / nyq

    if high >= 1:
        high = 0.99

    sos = butter(order, [low, high], btype="bandpass", output="sos")
    return sosfiltfilt(sos, x)


def band_filter(x: np.ndarray, fs: int, low: float | None, high: float | None, order: int = 4) -> np.ndarray:
    """Filtro para criar bandas do equalizador."""
    nyq = fs / 2

    if low is None:
        wn = high / nyq
        sos = butter(order, wn, btype="lowpass", output="sos")
    elif high is None:
        wn = low / nyq
        sos = butter(order, wn, btype="highpass", output="sos")
    else:
        wn = [low / nyq, high / nyq]
        sos = butter(order, wn, btype="bandpass", output="sos")

    return sosfiltfilt(sos, x)


def db_to_gain(db: float) -> float:
    """Converte ganho em dB para ganho linear."""
    return 10 ** (db / 20)


def equalizer_3_bands(x: np.ndarray, fs: int,
                      gain_low_db: float,
                      gain_mid_db: float,
                      gain_high_db: float) -> np.ndarray:
    """Equalizador simples: graves, medios e agudos."""
    low = band_filter(x, fs, low=None, high=250)
    mid = band_filter(x, fs, low=250, high=4000)
    high = band_filter(x, fs, low=4000, high=None)

    y = (
        db_to_gain(gain_low_db) * low
        + db_to_gain(gain_mid_db) * mid
        + db_to_gain(gain_high_db) * high
    )

    return normalize_audio(y)


def dynamic_compressor(x: np.ndarray, threshold_db: float = -18, ratio: float = 4) -> np.ndarray:
    """
    Compressor dinamico simples.
    Reduz amplitudes acima do limiar.
    """
    eps = 1e-12
    sign = np.sign(x)
    mag = np.abs(x)

    mag_db = 20 * np.log10(mag + eps)

    compressed_db = np.where(
        mag_db > threshold_db,
        threshold_db + (mag_db - threshold_db) / ratio,
        mag_db
    )

    compressed_mag = 10 ** (compressed_db / 20)
    y = sign * compressed_mag

    return normalize_audio(y)


def plot_waveform(x: np.ndarray, fs: int, title: str, filename: str, seconds: float = 5):
    """Plota forma de onda dos primeiros segundos."""
    n = min(len(x), int(seconds * fs))
    t = np.arange(n) / fs

    plt.figure(figsize=(12, 4))
    plt.plot(t, x[:n])
    plt.xlabel("Tempo [s]")
    plt.ylabel("Amplitude")
    plt.title(title)
    plt.grid(True)
    plt.tight_layout()
    plt.savefig(filename, dpi=200)
    plt.close()


def compute_fft(x: np.ndarray, fs: int):
    """Calcula FFT unilateral."""
    n = len(x)
    window = np.hanning(n)
    xw = x * window

    freq = np.fft.rfftfreq(n, d=1/fs)
    mag = np.abs(np.fft.rfft(xw))
    mag = mag / np.max(mag)

    return freq, mag


def plot_fft(x: np.ndarray, fs: int, title: str, filename: str, fmax: float = 20000):
    """Plota espectro de frequencia."""
    freq, mag = compute_fft(x, fs)
    mask = freq <= fmax

    plt.figure(figsize=(12, 4))
    plt.plot(freq[mask], mag[mask])
    plt.xlabel("Frequencia [Hz]")
    plt.ylabel("Magnitude normalizada")
    plt.title(title)
    plt.grid(True)
    plt.tight_layout()
    plt.savefig(filename, dpi=200)
    plt.close()


def plot_compare_time(original, noisy, processed, fs, filename, seconds=5):
    """Compara sinais no dominio do tempo."""
    n = min(len(original), int(seconds * fs))
    t = np.arange(n) / fs

    plt.figure(figsize=(12, 5))
    plt.plot(t, original[:n], label="Original", alpha=0.8)
    plt.plot(t, noisy[:n], label="Com ruido", alpha=0.6)
    plt.plot(t, processed[:n], label="Processado", alpha=0.8)
    plt.xlabel("Tempo [s]")
    plt.ylabel("Amplitude")
    plt.title("Comparacao no dominio do tempo")
    plt.legend()
    plt.grid(True)
    plt.tight_layout()
    plt.savefig(filename, dpi=200)
    plt.close()


def plot_compare_fft(original, noisy, processed, fs, filename, fmax=20000):
    """Compara FFT dos sinais."""
    f1, m1 = compute_fft(original, fs)
    f2, m2 = compute_fft(noisy, fs)
    f3, m3 = compute_fft(processed, fs)

    mask = f1 <= fmax

    plt.figure(figsize=(12, 5))
    plt.plot(f1[mask], m1[mask], label="Original", alpha=0.8)
    plt.plot(f2[mask], m2[mask], label="Com ruido", alpha=0.6)
    plt.plot(f3[mask], m3[mask], label="Processado", alpha=0.8)
    plt.xlabel("Frequencia [Hz]")
    plt.ylabel("Magnitude normalizada")
    plt.title("Comparacao no dominio da frequencia")
    plt.legend()
    plt.grid(True)
    plt.tight_layout()
    plt.savefig(filename, dpi=200)
    plt.close()


def rms(x: np.ndarray) -> float:
    return float(np.sqrt(np.mean(x**2)))


def peak(x: np.ndarray) -> float:
    return float(np.max(np.abs(x)))


# =========================
# 3. PROGRAMA PRINCIPAL
# =========================

def main():
    audio_path = Path(AUDIO_PATH)

    if not audio_path.exists():
        raise FileNotFoundError(f"Arquivo nao encontrado: {audio_path}")

    audio, fs = sf.read(audio_path)

    print("Arquivo:", audio_path.name)
    print("Taxa de amostragem:", fs, "Hz")
    print("Formato:", audio.shape)
    print("Duracao:", len(audio) / fs, "s")

    # Mono + normalizacao
    original = to_mono(audio)

    # Para comecar rapido, processa apenas os primeiros segundos.
    # Depois, mude PROCESS_SECONDS para None se quiser o arquivo inteiro.
    if PROCESS_SECONDS is not None:
        original = original[:int(PROCESS_SECONDS * fs)]

    original = normalize_audio(original)

    # Criar audio com ruido artificial
    np.random.seed(42)
    noisy = add_white_noise(original, SNR_DB)
    noisy = normalize_audio(noisy)

    # Reducao de ruido por filtro passa-faixa
    filtered = butter_bandpass_filter(noisy, fs, LOWCUT, HIGHCUT, FILTER_ORDER)
    filtered = normalize_audio(filtered)

    # Equalizacao
    equalized = equalizer_3_bands(filtered, fs, GAIN_LOW_DB, GAIN_MID_DB, GAIN_HIGH_DB)

    # Compressao dinamica
    processed = dynamic_compressor(equalized, THRESHOLD_DB, RATIO)

    # Salvar audios
    sf.write("audio_ruidoso.wav", noisy, fs)
    sf.write("audio_filtrado.wav", filtered, fs)
    sf.write("audio_processado_final.wav", processed, fs)

    # Graficos
    plot_waveform(original, fs, "Forma de onda - audio original", "01_waveform_original.png")
    plot_fft(original, fs, "FFT - audio original", "02_fft_original.png")

    plot_compare_time(original, noisy, processed, fs, "03_comparacao_tempo.png")
    plot_compare_fft(original, noisy, processed, fs, "04_comparacao_fft.png")

    # Medidas
    print("\n=== Medidas ===")
    print(f"RMS original: {rms(original):.4f}")
    print(f"RMS com ruido: {rms(noisy):.4f}")
    print(f"RMS processado: {rms(processed):.4f}")
    print(f"Pico original: {peak(original):.4f}")
    print(f"Pico com ruido: {peak(noisy):.4f}")
    print(f"Pico processado: {peak(processed):.4f}")

    print("\nArquivos gerados:")
    print("- audio_ruidoso.wav")
    print("- audio_filtrado.wav")
    print("- audio_processado_final.wav")
    print("- 01_waveform_original.png")
    print("- 02_fft_original.png")
    print("- 03_comparacao_tempo.png")
    print("- 04_comparacao_fft.png")


if __name__ == "__main__":
    main()
