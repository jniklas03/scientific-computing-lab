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
expl_stability = strings(size(dts));

for idx = 1:length(dts)
    t = 0:dts(idx):t_end;
    y = expl_euler(y0, dts(idx), t_end, f);
    y_exact = f_exact(t);
    expl_errors(idx) = approx_error(dts(idx), t_end, y, y_exact);
    expl_stability(idx) = check_stability(y);
end

expl_factors = NaN(size(dts));
expl_factors(2:end) = expl_errors(1:end-1) ./ expl_errors(2:end);

% implicit solutions
impl_errors = zeros(size(dts));
impl_stability = strings(size(dts));

for idx = 1:length(dts)
    t = 0:dts(idx):t_end;
    y = impl_euler(y0, dts(idx), t_end, f, df);
    y_exact = f_exact(t);
    impl_errors(idx) = approx_error(dts(idx), t_end, y, y_exact);
    impl_stability(idx) = check_stability(y);
end

impl_factors = NaN(size(dts));
impl_factors(2:end) = impl_errors(1:end-1) ./ impl_errors(2:end);

% display table with error, error reduction factors and stability
n = numel(dts);

results = table( ...
    [repmat("Explicit Euler", n, 1); repmat("Implicit Euler", n, 1)], ...
    [dts(:); dts(:)], ...
    [expl_errors(:); impl_errors(:)], ...
    [expl_factors(:); impl_factors(:)], ...
    [expl_stability(:); impl_stability(:)], ...
    'VariableNames', {'Method', 'dt', 'Error', 'Error Reduction Factor', 'Stability'});

disp(results)

