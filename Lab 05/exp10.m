clc;
clear;
close all;
% ----- BPSK -----
for sn1 = 0:2:15
    
    x = randi([0 1], 1, 10000);       % rand replaced with randi
    y = pskmod(x, 2);                 % BPSK modulation
    
    ynoiseadded = awgn(y, sn1, 'measured');
    
    z = pskdemod(ynoiseadded, 2);     % BPSK demodulation
    
    [~, ratio] = biterr(x, z);
    
    semilogy(sn1, ratio, 'bo');       % use semilogy for BER plot
    hold on;
    
end

% ----- QPSK -----
for sn1 = 0:2:15
    
    x = randi([0 3], 1, 10000);       % QPSK uses symbols 0–3
    
    y = pskmod(x, 4, pi/4);           % QPSK modulation (with offset)
    
    ynoiseadded = awgn(y, sn1, 'measured');
    
    z = pskdemod(ynoiseadded, 4, pi/4);
    
    [~, ratio] = biterr(x, z);
    
    semilogy(sn1, ratio, 'rx');       % red x markers
    hold on;
    
end

grid on;
xlabel('SNR (dB)');
ylabel('Bit Error Rate (BER)');
legend('BPSK', 'QPSK', 'Location', 'southwest');
title('BER vs SNR for BPSK and QPSK');