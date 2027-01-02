function y = impl_euler_vec(y0, dt, t_end, f, df)
    % time grid and result vector init
    t = 0:dt:t_end;
    y = zeros(length(y0), length(t));
    
    % initial value
    y(:, 1) = y0(:);
    
        for n=1:length(t)-1
            % % "explicit euler" initial guess
            % z = y(:, n) + dt * f(y(:, n));

            % simple initial guess
            z = y(:, n);
        
            % reformulate functions for newton to solve for roots
            g = @(x) x - y(:, n) - dt * f(x);
            dg = @(x) eye(length(y0)) - dt * df(x);
        
            roots = newton_vec(z, g, dg);
            y(:, n+1) = roots(:, end);
        end
end