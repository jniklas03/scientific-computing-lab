function y = heun(y0, dt, t_end, f)
% init x,y arrays
t = 0:dt:t_end;
y = zeros(1, length(t));

% first step / initial value
y(1) = y0;

for n=1:length(t)-1

    % step width
    h = t(n+1) - t(n);

    % initial slope
    k1 = f(y(n));

    % provisional euler step with initial slope
    y_bar = y(n) + h * k1;

    % endpoint slope
    k2 = f(y_bar);

    % final step
    y(n+1) = y(n) + 0.5 * h * (k1+k2);
end

end