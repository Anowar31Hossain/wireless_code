clc;
clear all;
close all;

T = 0:1:100;
A = 5;
B = 10;
Y = (A + B*T*1i)';

% Create Rician fading channel (R2024b compatible)
Chan = comm.RicianChannel(...
    'SampleRate', 1000, ...
    'KFactor', 6, ...
    'MaximumDopplerShift', 100);

% Correct way to apply channel in R2024b
Yout = Chan(Y);

YdB = 20*log10(abs(Yout) + eps);
plot(YdB), grid on
xlabel('Sample');
ylabel('Magnitude (dB)');
title('Output of Rician Channel (Magnitude in dB)');