function y = rk4(y0, dt, t_end, f)
% init x,y arrays
t = 0:dt:t_end;
y = zeros(1, length(t));

% first step / initial value
y(1) = y0;

for n=1:length(t)-1
    % step width
    h = t(n+1) - t(n);

    % initial slope eval
    k1 = f(y(n));

    % midpoint steps
    y1 = y(n) + h/2 * k1;

    k2 = f(y1);
    y2 = y(n) + h/2 * k2;

    % full final step
    k3 = f(y2);
    y3 = y(n) + h * k3;

    k4 = f(y3);
    % y4 = y(n) + h * k4; % not necessary

    % combining slopes in accepted step
    y(n+1) = y(n) + h/6 * (k1+2*k2+2*k3+k4);
end
end