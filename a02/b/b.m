addpath('b');

% PARAMS
y0 = 1;
dt = 1;
t_end = 5;

% PLOTTING REGIME
t_bar = 0:dt:t_end;
t = linspace(0,t_end);

figure
plot(t_bar, euler(y0,dt,t_end,@example_ivp), 'red')
hold on
plot(t_bar, heun(y0,dt,t_end,@example_ivp), 'green')
plot(t_bar, rk4(y0,dt,t_end,@example_ivp), 'blue')
plot(t, y0 * exp(t), 'white')
hold off

legend('Euler', 'Heun', 'RK4', 'Solution')
xlabel('Step')
ylabel('y')
grid on