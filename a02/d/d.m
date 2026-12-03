addpath('d')

% PARAMS
dt = 0.1;
t_end = 20;
u0 = [1 1];

t = 0:dt:t_end;

% PLOTTING
u = heun_extended(u0, dt, t_end, @vdp);

x = u(1,:);
y = u(2,:);

figure

subplot(1,3,1)
plot(t,x)
xlabel('t')
ylabel('x')
grid on

subplot(1,3,2)
plot(t,y)
xlabel('t')
ylabel('y')
grid on

subplot(1,3,3)
plot(x,y)
xlabel('x')
ylabel('y')
title('Phase space')
grid on

sgtitle('Van der Pol Oscillator - Extended Heun Solver')