function y = euler(y0, dt, t_end, f)
% init x,y arrays
t = 0:dt:t_end;
y = zeros(1, length(t));

% first step / initial value
y(1) = y0;


for n=1:length(t)-1

    % step width
    h = t(n+1) - t(n);

    y(n+1) = y(n) + h * f(y(n));
end
end
