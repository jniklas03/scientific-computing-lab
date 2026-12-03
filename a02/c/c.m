addpath('c')
addpath('b')

% PARAMS
lambda = -1;
x0 = 1;
t_end = 5;

dts = [1,0.5,0.25,0.125];

% DAHLQUIST ODE FORM FUNC
dx = @(x) lambda * x;

% EULER
t = linspace(0,t_end);

figure
plot(0:dts(1):t_end, euler(x0,dts(1),t_end,dx), 'red')
hold on
plot(0:dts(2):t_end, euler(x0,dts(2),t_end,dx), 'blue')
plot(0:dts(3):t_end, euler(x0,dts(3),t_end,dx), 'green')
plot(0:dts(4):t_end, euler(x0,dts(4),t_end,dx), 'yellow')
plot(t, x0 * exp(lambda * t), 'white')
hold off

title('Dahlquist Equation - Euler Solver')
legend('dt=1', 'dt=0.5', 'dt=0.25', 'dt=0.125', 'Solution')
xlabel('Step')
ylabel('y')
grid on

% HEUN
t = linspace(0,t_end);

figure
plot(0:dts(1):t_end, heun(x0,dts(1),t_end,dx), 'red')
hold on
plot(0:dts(2):t_end, heun(x0,dts(2),t_end,dx), 'blue')
plot(0:dts(3):t_end, heun(x0,dts(3),t_end,dx), 'green')
plot(0:dts(4):t_end, heun(x0,dts(4),t_end,dx), 'yellow')
plot(t, x0 * exp(lambda * t), 'white')
hold off

title('Dahlquist Equation - Heun Solver')
legend('dt=1', 'dt=0.5', 'dt=0.25', 'dt=0.125', 'Solution')
xlabel('Step')
ylabel('y')
grid on


    
% RK4
t = linspace(0,t_end);

figure
plot(0:dts(1):t_end, rk4(x0,dts(1),t_end,dx), 'red')
hold on
plot(0:dts(2):t_end, rk4(x0,dts(2),t_end,dx), 'blue')
plot(0:dts(3):t_end, rk4(x0,dts(3),t_end,dx), 'green')
plot(0:dts(4):t_end, rk4(x0,dts(4),t_end,dx), 'yellow')
plot(t, x0 * exp(lambda * t), 'white')
hold off

title('Dahlquist Equation - RK4 Solver')
legend('dt=1', 'dt=0.5', 'dt=0.25', 'dt=0.125', 'Solution')
xlabel('Step')
ylabel('y')
grid on

% ERRORS

euler_errors = zeros(size(dts));
heun_errors = zeros(size(dts));
rk4_errors = zeros(size(dts));


for i=1:length(dts)
    euler_errors(i) = approx_error(dts(i), t_end, euler(x0,dts(i),t_end,dx), x0 * exp(lambda * (0:dts(i):t_end)));
    heun_errors(i) = approx_error(dts(i), t_end, heun(x0,dts(i),t_end,dx), x0 * exp(lambda * (0:dts(i):t_end)));
    rk4_errors(i) = approx_error(dts(i), t_end, rk4(x0,dts(i),t_end,dx), x0 * exp(lambda * (0:dts(i):t_end)));
end

euler_errors
heun_errors
rk4_errors

euler_factors = euler_errors(1:end-1) ./ euler_errors(2:end)
heun_factors  = heun_errors(1:end-1)  ./ heun_errors(2:end)
rk4_factors   = rk4_errors(1:end-1)   ./ rk4_errors(2:end)