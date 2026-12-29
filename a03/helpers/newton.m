function y = newton(x_0, G, dG)
    % termination conditions from sheet
    MAX_ITER = 100;
    EPS = 10^-8;
    
    % result array init
    y = zeros(1, MAX_ITER+1);

    % initial guess
    y(1) = x_0;
    
    for n = 1:MAX_ITER
        % define guess, residual and derivative
        z = y(n);
        r = G(z);
        d = dG(z);

        % termination condition + truncation of result array
        if abs(r) < EPS
            y = y(1:n);
            return
        end

        % check if solution exists (not necessary for dahlquist)
        if abs(d) < EPS
            error('newton:ZeroDerivative', ...
                'Zero derivative at guess z = %g.', z);
        end

        % newton step
        y(n+1) = y(n) - r/d;
    end

    % report non-convergence
    r = G(y(end));
    if abs(r) >= EPS
        error('newton:NoConvergence', ...
            'Newton did not converge after %d steps.', MAX_ITER);
    end
end