function y = impl_euler(y0,dt,t_end, f, df)
    % time grid and result vector init
    t = 0:dt:t_end;
    y = zeros(1, length(t));
    
    % initial value
    y(1) = y0;

    for n=1:length(t)-1
        % explicit euler initial guess
        z = y(n) + dt * f(y(n));

        % reformulate functions for newton to solve for roots
        g = @(x) x - y(n) - dt * f(x);
        dg = @(x) 1 - dt * df(x);

        % TODO: Check if solvable
        % assert(dg(z)>tol)

        roots = newton(z, g, dg);
        y(n+1) = roots(end);
    end
end