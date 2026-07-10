% Zero-Forcing Equalizer (ZFE) MATLAB code
% Define the channel impulse response
clc;
clear;
close;
h = [0.1 0.3 0.4 0.2];
% Generate random transmitted symbols
N = 100; % Number of symbols
symbols = randi([0, 1], 1, N);
% Convolve transmitted symbols with the channel impulse response
received_signal = conv(symbols, h);
% Add AWGN (Additive White Gaussian Noise) to the received signal
snr_dB = 20; % Signal-to-Noise Ratio (SNR) in dB
received_signal = awgn(received_signal, snr_dB, 'measured');
% Zero-Forcing Equalizer
% Define the length of the equalizer tap
L = length(h);
% Initialize the equalizer taps
equalizer_taps = zeros(1, L);
% Loop through each received symbol and perform equalization
equalized_symbols = zeros(1, N);
for n = 1:N
    % Extract the received symbols for equalization
    received_symbols = received_signal(n:n+L-1);
    % Perform zero-forcing equalization
    equalized_symbols(n) = equalizer_taps * received_symbols';
    % Update the equalizer taps using the least squares algorithm
    error = symbols(n) - equalized_symbols(n);
    equalizer_taps = equalizer_taps + error * received_symbols / (received_symbols * received_symbols');
end
% Print the original symbols and equalized symbols
disp('Original Symbols:');
disp(symbols);
disp('Equalized Symbols:');
disp(equalized_symbols);