% extension of newton solver for vector valued functions
function y = newton_vec(x_0, G, dG)
    % termination conditions from sheet
    MAX_ITER = 100;
    EPS = 10^-8;
    
    % result array init
    y = zeros(length(x_0), MAX_ITER+1);
    
    % initial guess
    y(:, 1) = x_0(:);

    for n = 1:MAX_ITER
        % define guess, residual and jacobian
        z = y(:, n);
        r = G(z);
        J = dG(z);

        % termination condition + truncation of result array
        % necessary to check all entries of r -> all()
        if all(abs(r) < EPS)
            y = y(:, 1:n);
            return
        end

        % check if solution exists / singular matrix
        if rcond(J) < EPS
            error('newton_vec:JacobianSingular', ...
                'Jacobian numerically singular at guess z = %s.', mat2str(z));
        end

        % solve linear system Jc = r to obtain correction term
        c = J\r;

        % newton step
        y(:, n+1) = z - c;
    end

    % report non-convergence
    % here any(), as one entry >= EPS suffices
    r = G(y(:, end));
    if any(abs(r) >= eps)
        error('newton_vec:NoConvergence', ...
            'Newton did not converge after %d steps.', MAX_ITER);
    end
end