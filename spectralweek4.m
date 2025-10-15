% Spectral Processing

[x, fs] = audioread("quack.wav");
N = length(x);
X = fft(x);

% Full frequency vector (for reference, not used in plots)
f = (0:N-1)*(fs/N);

% Low-pass filter
Fc = 1000;                          % cutoff frequency
k_cut = floor(Fc*N/fs);             % cutoff bin
X_filtered = X;
X_filtered(k_cut+1:end-k_cut) = 0;  % zero out high frequencies symmetrically

% Inverse FFT to get filtered signal
y = ifft(X_filtered, 'symmetric');
y = y * (rms(x)/rms(y));

% Positive frequencies for plotting
halfN = floor(N/2)+1;
f_pos = f(1:halfN);
X_pos = X(1:halfN);
Xf_pos = X_filtered(1:halfN);

eps_val = 1e-12;
plot(f_pos, 20*log10(abs(X_pos)+eps_val))

subplot(2,1,1)
plot(f_pos, 20*log10(abs(X_pos)+eps_val))
title('Original Spectrum (Positive Frequencies)')
xlabel('Frequency (Hz)')
ylabel('Magnitude (dB)')
xlim([20, fs/2])

subplot(2,1,2)
plot(f_pos, 20*log10(abs(Xf_pos)+eps_val))
title('Filtered Spectrum (Positive Frequencies)')
xlabel('Frequency (Hz)')
ylabel('Magnitude (dB)')
xlim([20, Fc])  % show up to cutoff