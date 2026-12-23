function y = newton(x_0, G, dG)
    % termination conditions from sheet
    MAX_ITER = 100;
    EPS = 10^-8;
    
    % result array init
    y = zeros(1, MAX_ITER+1);

    % initial guess
    y(1) = x_0;
    
    for n = 1:MAX_ITER
        % termination condition + truncation of result array
        residual = G(y(n));
        if abs(residual) < EPS
            y = y(1:n);
            return
        end

        % actual newton step
        y(n+1) = y(n) - residual/dG(y(n));
    end
end