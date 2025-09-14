% 2.5倍波长32阵波束图
% 2020.3.5
clear;clc
N = 32;
f = 100*1e3;
c = 1500;
lamda = c/f;
d = lamda*2.5;
theta = -pi/2:0.001:pi/2;
X = sin(theta);
B = abs(sin(pi*N*(d/lamda)*X)/N./sin(pi*(d/lamda)*X)).^2;
% B = abs(sinc(N*(d/lamda)*X)./sinc((d/lamda)*X)).^2;  %
% 特别注意MATLAB中sinc的表达式
figure;
plot(theta*180/pi,20*log10(B));
ylim([-100 0])

