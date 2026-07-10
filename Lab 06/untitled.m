fc = 1e9;
c = physconst('LightSpeed');

array = phased.ULA( ...
    'NumElements',8,...
    'ElementSpacing',c/(2*fc));

Nsnap = 200;

% Two source signals
sig = randn(Nsnap,2);      % Each column is one source

% Collector
collector = phased.Collector( ...
    'Sensor',array,...
    'OperatingFrequency',fc);

% DOAs
ang = [-20 30];            % 1×2

% Collect signals at the array
x = collector(sig,ang);

% Add noise
x = awgn(x,10,'measured');

% MUSIC estimator
music = phased.MUSICEstimator( ...
    'SensorArray',array,...
    'OperatingFrequency',fc,...
    'NumSignalsSource','Property',...
    'NumSignals',2,...
    'DOAOutputPort',true,...
    'ScanAngles',-90:0.2:90);

[P,doa] = music(x);

disp(doa)

figure
plot(-90:0.2:90,10*log10(P/max(P)))
grid on
xlabel('Angle (deg)')
ylabel('Spectrum (dB)')
title('MUSIC Spectrum')