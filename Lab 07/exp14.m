
clc; clear all;

freq = [900e6; 1800e6; 2700e6];  % Carrier frequencies in Hz
vel = 120;                         % Velocity in km/h
c = 3e8;                           % Speed of light in m/s
r = 1;                             % Normalized threshold level

for x = 1:3
    % Doppler frequency (convert velocity from km/h to m/s)
    fm(x) = (vel * freq(x)) / (3600 * c);

    % Level Crossing Rate
    Nr(x) = sqrt(2*pi) * fm(x) * r * exp(-r^2);

    % Average Fade Duration
    FD(x) = exp(-1) / (r * fm(x) * sqrt(2*pi));
end

display(fm);
display(Nr);
display(FD);