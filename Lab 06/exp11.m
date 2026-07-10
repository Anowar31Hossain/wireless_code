clc;
c = 1i * ones(200, 1);

% Updated for R2024b
chan = comm.RayleighChannel(...
    'SampleRate', 1000, ...
    'MaximumDopplerShift', 100);

y = chan(c);
x = 20 * (log(abs(y)));
p = plot(x);