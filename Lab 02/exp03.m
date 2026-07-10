clc;
clear;
close all;

% Define simulation parameters
numBits = 1e6;
EbNo_dB = 10;

% Generate QPSK symbols
txSymbols = randi([0 3],1,numBits);
modulatedSymbols = pskmod(txSymbols,4,pi/4);

% Add Complex AWGN Noise
EbNo = 10^(EbNo_dB/10);
noiseVar = 1/(2*EbNo);

noise = sqrt(noiseVar) * (randn(size(modulatedSymbols)) + 1j*randn(size(modulatedSymbols)));

rxSymbols = modulatedSymbols + noise;

% Rayleigh Channel (R2024)
fadeChannel = comm.RayleighChannel( ...
    'SampleRate',1000,...
    'MaximumDopplerShift',30);

fadedSymbols = fadeChannel(rxSymbols.');
fadedSymbols = fadedSymbols.';

% Demodulation
demodulatedSymbols = pskdemod(fadedSymbols,4,pi/4);

% Symbol Error Rate (SER)
[numErrors, ber] = biterr(txSymbols,demodulatedSymbols);

fprintf('Number of Errors = %d\n',numErrors);
fprintf('BER = %e\n',ber);