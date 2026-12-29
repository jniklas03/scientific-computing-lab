% extension of explicit euler for vector valued functions

function y = expl_euler_vec(y0, dt, t_end, f)
    % init t,y arrays
    t = 0:dt:t_end;
    y = zeros(length(y0), length(t));
    
    % initial value
    y(:, 1) = y0(:);
    
    % iterate over all time steps besides the first
    for n=1:length(t)-1
        y(:, n+1) = y(:, n) + dt * f(y(:, n));
    end
end
