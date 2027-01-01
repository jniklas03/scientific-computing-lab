addpath('helpers')

% params
dts = [1/2, 1/4, 1/8, 1/16, 1/32];
t_end = 5;
y0 = 1;
lambda = -7;

% dahlquist equations
f = @(y) lambda * y;
df = @(y) lambda;
exact = @(t) y0 * exp(lambda * t);

% numerical solutions
figure
hold on;
for dt = dts
    t = 0:dt:t_end;
    y = impl_euler(y0, dt, t_end, f, df);
    plot(t, y, 'DisplayName', sprintf('Euler, dt = %g', dt));
end

% exact solution
t = linspace(0, t_end, 500);
plot(t, exact(t), 'r--', 'DisplayName', 'Exact solution');
hold off;

% legend and limits for plotting
legend('show');
ylim([-1 1]);
