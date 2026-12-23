addpath('helpers')

% using newton to find root from sheet
g = @(x) x^3 - 3;
dg = @(x) 3*x^2;

y = newton(1, g, dg);
root = y(end)

% actual root -> cube root of 3; approx 1.4422...⁠
