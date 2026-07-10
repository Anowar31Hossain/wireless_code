clc;
clear;
close;
a6 = 1000;              % define the length
a = rand(a6,1);         % random numbers
b = round(a);           % convert to binary 0 or 1
m = 2;                  % modulation order (BPSK)
sx = pskmod(b,m);       % BPSK modulation
snr = -15:2:0;          % SNR range (in dB)
berSim = zeros(size(snr));   % initialize BER array
for i = 1:length(snr)
    rxx = awgn(sx, snr(i), 'measured');   % add AWGN noise
    demodSig = pskdemod(rxx, m);          % demodulate
    [~, berSim(i)] = biterr(b, demodSig); % compute BER
end
% Theoretical BER for BPSK
berTh = berawgn(snr, 'psk', m, 'nondiff');
% Plot results
figure;
semilogy(snr, berSim, 'o-', 'LineWidth', 1.5);
hold on;
semilogy(snr, berTh, 'r--', 'LineWidth', 1.5);
grid on;
xlabel('SNR (dB)');
ylabel('Bit Error Rate (BER)');
legend('Simulated BER', 'Theoretical BER', 'Location', 'southwest');
title('BER vs SNR for BPSK (AWGN Channel)');