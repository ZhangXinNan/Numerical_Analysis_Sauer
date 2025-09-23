%Program 6.1 Euler's Method for Solving Initial Value Problems
%Use with ydot.m to evaluate rhs of differential equation
% Input: interval inter, initial value y0, number of steps n
% Output: time steps t, solution y
% Example usage: euler([0 1],1,10)
function [t,y] = euler1(inter,y0,n)
    t(1)=inter(1); y(1)=y0;
    h=(inter(2)-inter(1))/n;
    fprintf("t=%.4f, w=%.4f, y=%.4f, error=%.4f\n", t(1), y0, y_exact(0), abs(y0 - y_exact(0)));
    for i=1:n
        t(i+1)=t(i)+h;
        y(i+1)=eulerstep(t(i),y(i),h);
        y_true = y_exact(t(i + 1));
        fprintf("t=%.4f, w=%.4f, y=%.4f, error=%.4f\n", t(i+1), y(i+1), y_true, abs(y_true - y(i+1)));
    end
    plot(t,y)
end

function y=eulerstep(t,y,h)
    %one step of Euler's Method
    %Input: current time t, current value y,  stepsize h
    %Output: approximate solution value at time t+h
    y=y+h*ydot(t,y);
end

function z=ydot(t,y)
    %right-hand side of differential equation
    z = t*y + t^3;
end


function z=y_exact(t)
    z = 3 * exp(t ^ 2 / 2) - t ^ 2 - 2;
end


inter = [0, 1];
n = 5;
y0 = 1;
fprintf("\n n = %d\n", n);
euler1(inter, y0, n);
%{
t=0.000000, w=1.000000, y=1.000000, error=0.000000
t=0.200000, w=1.000000, y=1.020604, error=0.020604
t=0.400000, w=1.041600, y=1.089861, error=0.048261
t=0.600000, w=1.137728, y=1.231652, error=0.093924
t=0.800000, w=1.317455, y=1.491383, error=0.173928
t=1.000000, w=1.630648, y=1.946164, error=0.315516  
%}


inter = [0, 1];
n = 10;
y0 = 1;
fprintf("\n n = %d\n", n);
euler1(inter, y0, n);
%{
t=0.0000, w=1.0000, y=1.0000, error=0.0000
t=0.1000, w=1.0000, y=1.0050, error=0.0050
t=0.2000, w=1.0101, y=1.0206, error=0.0105
t=0.3000, w=1.0311, y=1.0481, error=0.0170
t=0.4000, w=1.0647, y=1.0899, error=0.0251
t=0.5000, w=1.1137, y=1.1494, error=0.0357
t=0.6000, w=1.1819, y=1.2317, error=0.0497
t=0.7000, w=1.2744, y=1.3429, error=0.0684
t=0.8000, w=1.3979, y=1.4914, error=0.0934
t=0.9000, w=1.5610, y=1.6879, error=0.1269
t=1.0000, w=1.7744, y=1.9462, error=0.1718
%}


inter = [0, 1];
n = 20;
y0 = 1;
fprintf("\n n = %d\n", n);
euler1(inter, y0, n);
%{
t=0.0000, w=1.0000, y=1.0000, error=0.0000
t=0.0500, w=1.0000, y=1.0013, error=0.0013
t=0.1000, w=1.0025, y=1.0050, error=0.0025
t=0.1500, w=1.0076, y=1.0114, error=0.0039
t=0.2000, w=1.0153, y=1.0206, error=0.0053
t=0.2500, w=1.0258, y=1.0327, error=0.0069
t=0.3000, w=1.0395, y=1.0481, error=0.0086
t=0.3500, w=1.0564, y=1.0670, error=0.0106
t=0.4000, w=1.0770, y=1.0899, error=0.0128
t=0.4500, w=1.1018, y=1.1172, error=0.0154
t=0.5000, w=1.1311, y=1.1494, error=0.0183
t=0.5500, w=1.1656, y=1.1874, error=0.0217
t=0.6000, w=1.2060, y=1.2317, error=0.0256
t=0.6500, w=1.2530, y=1.2832, error=0.0302
t=0.7000, w=1.3074, y=1.3429, error=0.0354
t=0.7500, w=1.3704, y=1.4119, error=0.0415
t=0.8000, w=1.4428, y=1.4914, error=0.0485
t=0.8500, w=1.5262, y=1.5829, error=0.0567
t=0.9000, w=1.6217, y=1.6879, error=0.0662
t=0.9500, w=1.7311, y=1.8083, error=0.0772
t=1.0000, w=1.8562, y=1.9462, error=0.0899
%}