clc;
clear all;
close all;

%01/04/2026


frequency = 900e6;
transmitterHeight = 50;
receiverHeight = 10;
distance = 100:100:1000;

Pt = 1; 
Gt = 1;
Gr = 1;
L = 1;

Pr_two_ray = Pt * (Gt * Gr * (transmitterHeight * receiverHeight)^2) ./ (distance.^4 * L);

A = 69.55;
B = 26.16;
C = 13.82;
D = 44.9;
X = 6.55;
hb = 30;

PL_okumura_hata = A + B*log10(distance) + C*log10(frequency/1e6) + D-X*log10(hb);

figure;
plot(distance, Pr_two_ray, 'b-','LineWidth',2);
hold on;
plot(distance, PL_okumura_hata,'r--','LineWidth',2);
xlabel('Distance(m)');
ylabel('Received Power/path Loss(dB)');
legend('Two-ray channel Model','Okumura-Hata Model');
title('Wireless Communication System Modeling');
grid on;