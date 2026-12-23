addpath('helpers')

% params
dts = [1/2, 1/4, 1/8, 1/16, 1/32];
t_end = 5;
y0 = 1;
lambda = -7;

% dahlquist equations
f = @(y) lambda * y;
df = @(y) lambda;

f_exact = @(t) y0 * exp(lambda * t);

% explicit solutions
expl_errors = zeros(size(dts));

for idx = 1:length(dts)
    t = 0:dts(idx):t_end;
    y = expl_euler(y0, dts(idx), t_end, f);
    y_exact = f_exact(t);
    expl_errors(idx) = approx_error(dts(idx), t_end, y, y_exact);
end

expl_factors = NaN(size(dts));
expl_factors(2:end) = expl_errors(1:end-1) ./ expl_errors(2:end);

% explicit solutions
impl_errors = zeros(size(dts));

for idx = 1:length(dts)
    t = 0:dts(idx):t_end;
    y = impl_euler(y0, dts(idx), t_end, f, df);
    y_exact = f_exact(t);
    impl_errors(idx) = approx_error(dts(idx), t_end, y, y_exact);
end

impl_factors = NaN(size(dts));
impl_factors(2:end) = impl_errors(1:end-1) ./ impl_errors(2:end);

% display table with error & error reduction factors
errors = table( ...
                dts(:), ...
                expl_errors(:), ...
                expl_factors(:), ...
                impl_errors(:), ...
                impl_factors(:), ...
                'VariableNames', ...
                {'dt', ...
                'expl. Euler error', ...
                'expl. Euler error reduction', ...
                'impl. Euler error', ...
                'impl. Euler error reduction'} ...
);


disp(errors)