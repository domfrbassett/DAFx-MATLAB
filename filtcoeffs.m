fs = 10000;
f0 = 200;
q = 0.7071;
w0 = 2*pi*f0/fs;
alpha = sin(w0)/(2*q);

b_0 = (1 - cos(w0))/2;
b_1 = 1 - cos(w0);
b_2 = (1 - cos(w0))/2;
a_0 = 1 + alpha;
a_1 = -2*cos(w0);
a_2 = 1 - alpha;

b = [b_0 b_1 b_2] / a_0;
a = [1 a_1/a_0 a_2/a_0];

% s1 = 0;
% s2 = 0;
% s3 = 0;
% s4 = 0;

x = randn(1, 10000);
y = zeros(1, length(x));

s1 = 0; s2 = 0;

% -- TDF-II --

% for n = 1:length(x)
%     y(n) = b(1)*x(n) + b(2)*s1 + b(3)*s3 - a(2)*s2 - a(3)*s4;
% 
%     s4 = s2;
%     s3 = s1;
%     s2 = y(n);
%     s1 = x(n);
% end
% sound(y, fs)

% -- DF-I --

% for n = 1:length(x)
%     y(n) = b(1)*x(n) + s1;
%     s1 = b(2)*x(n) - a(2)*y(n) + s2;
%     s2 = b(3)*x(n) - a(3)*y(n);
% end
% 
% sound(y, fs)

% -- DF-II --

% for n = 1:length(x)
%     v = x(n) - a(2)*s1 - a(3)*s2;
%     y(n) = b(1)*v + b(2)*s1 + b(3)*s2;
%     s2 = s1;
%     s1 = v;
% end
% 
% sound(y,fs)

% -- TDF-I --

for n = 1:length(x)
    v = x(n) + s1;
    y(n) = b(1)*v + s2;
    s1 = s3 - a(2)*v;
    s2 = s4 + b(2)*v;
    s3 = -a(3)*v;
    s4 = b(3)*v;
end
sound(y, fs)