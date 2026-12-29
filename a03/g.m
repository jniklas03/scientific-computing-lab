addpath('helpers')

% params
y0 = [1; 1];
dt = 0.1;
t_end = 20;

% numerical solution
t = 0:dt:t_end;
y = expl_euler_vec(y0, dt, t_end, @vdp);

u = y(1,:);
v = y(2,:);

% plotting
figure

subplot(1,3,1)
plot(t,u)
xlabel('t')
ylabel('u')
grid on

subplot(1,3,2)
plot(t,v)
xlabel('t')
ylabel('v')
grid on

subplot(1,3,3)
plot(u,v)
xlabel('u')
ylabel('v')
title('Phase space')
grid on

% for dt=0.1 overflow! in contrast dt=0.01 works just fine