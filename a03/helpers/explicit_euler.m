function y = explicit_euler(y0, dt, t_end, f)
    % init t,y arrays
    t = 0:dt:t_end;
    y = zeros(1, length(t));
    
    % first step / initial value
    y(1) = y0;
    
    % iterate over all time steps besides the first
    for n=1:length(t)-1
        y(n+1) = y(n) + dt * f(y(n));
    end
end
