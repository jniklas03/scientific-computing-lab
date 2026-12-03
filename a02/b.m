% EXAMPLE IVP
function dy = example_ivp(y)
    dy = y;
end

% SOLVERS
function y = euler(y0, dt, t_end, f)
    % init x,y arrays
    t = 0:dt:t_end;
    y = zeros(1, length(t));

    % first step / initial value
    y(1) = y0;
    
    
    for n=1:length(t)-1

        % step width
        h = t(n+1) - t(n);

        y(n+1) = y(n) + h * f(y(n));
    end
end

function y = heun(y0, dt, t_end, f)
    % init x,y arrays
    t = 0:dt:t_end;
    y = zeros(1, length(t));

    % first step / initial value
    y(1) = y0;

    for n=1:length(t)-1

        % step width
        h = t(n+1) - t(n);

        % initial slope
        k1 = f(y(n));
        
        % provisional euler step with initial slope
        y_bar = y(n) + h * k1;

        % endpoint slope
        k2 = f(y_bar);

        % final step
        y(n+1) = y(n) + 0.5 * h * (k1+k2);
    end

end

function y = rk4(y0, dt, t_end, f)
    % init x,y arrays
    t = 0:dt:t_end;
    y = zeros(1, length(t));
    
    % first step / initial value
    y(1) = y0;

    for n=1:length(t)-1
        % step width
        h = t(n+1) - t(n);

        % initial slope eval
        k1 = f(y(n));

        % midpoint steps
        y1 = y(n) + h/2 * k1;

        k2 = f(y1);
        y2 = y(n) + h/2 * k2;

        % full final step
        k3 = f(y2);
        y3 = y(n) + h * k3;

        k4 = f(y3);
        % y4 = y(n) + h * k4; % not necessary

        % combining slopes in accepted step
        y(n+1) = y(n) + h/6 * (k1+2*k2+2*k3+k4);
    end
end

% PARAMS
y0 = 1;
dt = 1;
t_end = 5;

% PLOTTING REGIME
t_bar = 0:dt:t_end;
t = linspace(0,t_end);

figure
plot(t_bar, euler(y0,dt,t_end,@example_ivp), 'red')
hold on
plot(t_bar, heun(y0,dt,t_end,@example_ivp), 'green')
plot(t_bar, rk4(y0,dt,t_end,@example_ivp), 'blue')
plot(t, y0 * exp(t), 'white')
hold off

legend('Euler', 'Heun', 'RK4', 'Solution')
xlabel('Step')
ylabel('y')
grid on