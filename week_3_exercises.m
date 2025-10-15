% Week 3 Exercises - Digital Filters
% Task 3 - Biquad EQ design

clear; clc; close all;

% Read input audio
[x, fs] = audioread("quack.wav");

% ----- Low-Pass Filter (LPF) -----
f0 = 1000;
q = 0.7071;
w0 = 2*pi*f0/fs;
alpha = sin(w0)/(2*q);

b0_1 = (1 - cos(w0))/2;
b1_1 = 1 - cos(w0);
b2_1 = (1 - cos(w0))/2;
a0_1 = 1 + alpha;
a1_1 = -2*cos(w0);
a2_1 = 1 - alpha;

b1 = [b0_1 b1_1 b2_1] / a0_1;
a1 = [1 a1_1/a0_1 a2_1/a0_1];

% ----- High-Pass Filter (HPF) -----
f1 = 500;
w01 = 2*pi*f1/fs;
alpha_hp = sin(w01)/(2*q);

b0_2 = (1 + cos(w01))/2;
b1_2 = -(1 + cos(w01));
b2_2 = (1 + cos(w01))/2;
a0_2 = 1 + alpha_hp;
a1_2 = -2*cos(w01);
a2_2 = 1 - alpha_hp;

b2 = [b0_2 b1_2 b2_2] / a0_2;
a2 = [1 a1_2/a0_2 a2_2/a0_2];

% ----- Apply filters in series -----
y = filter(b1, a1, x);   % LPF
y = filter(b2, a2, y);   % HPF

% ----- Frequency responses -----
[H1, f] = freqz(b1, a1, 2048, fs);
[H2, ~] = freqz(b2, a2, 2048, fs);
H_combined = H1 .* H2;

figure;
plot(f, 20*log10(abs(H1)), 'b', 'DisplayName','LPF');
hold on;
plot(f, 20*log10(abs(H2)), 'r', 'DisplayName','HPF');
plot(f, 20*log10(abs(H_combined)), 'k', 'LineWidth',1.5, 'DisplayName','Combined');
grid on;
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Low-pass, High-pass, and Combined EQ Response');
legend;

% ----- Listen or save -----
sound(y, fs);
% audiowrite("quack_filtered.wav", y, fs);

% Different biquad forms
% 1. DF-I - implements the equation literally as written, keeping separate
% delay lines for the input x of n and output y of n

% Coefficients
b = [b0 b1 b2];
a = [1 a1 a2];

% Initialize delay buffers
x1 = 0; x2 = 0;
y1 = 0; y2 = 0;

for n = 1:length(x)
    y(n) = b(0)*x(n) + b(1)*x1 + b(2)*x2 - a(1)*y1 - a(2)*y2;
    % Update delays
    x2 = x1; x1 = x(n);
    y2 = y1; y1 = y(n);
end

% 2. DF-II - combines the input and output delay lines to reduce memory, storing the internal 'state' 
% (sometimes called the delay node or w[n]) in a single 2-element buffer.

b = [b0 b1 b2];
a = [1 a1 a2];

w1 = 0; w2 = 0;

for n = 1:length(x)
    w0 = x(n) - a(2)*w1 - a(3)*w2;
    y(n) = b(1)*w0 + b(2)*w1 + b(3)*w2;
    w2 = w1; w1 = w0;
end

% DF-II-T - transposed signal flow of DF-II - most numerically stable at
% floating point

b = [b0 b1 b2];
a = [1 a1 a2];

s1 = 0; s2 = 0;

for n = 1:length(x)
    y(n) = b(1)*x(n) + s1;
    s1 = b(2)*y(n) - a(2)*y(n) + s2;
    s2 = b(3)*y(n) - a(3)*y(n);
end

s1 = 0;
s2 = 0;
s3 = 0;
s4 = 0;

for n = 1:length(x)
    y(n) = b(1)*x(n) + b(2)*s1 + b(3)*s3 - a(2)*s2 - a(3)*s4;

    s4 = s2;
    s3 = s1;
    s2 = y(n);
    s1 = x(n);
end