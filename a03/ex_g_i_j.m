addpath('helpers')

% params
y0 = [1; 1];
t_end = 20;

% g) explicit euler
dt = 0.1;

% numerical solution
t = 0:dt:t_end;
y = expl_euler_vec(y0, dt, t_end, @vdp);

u = y(1,:);
v = y(2,:);

% plotting
figure

subplot(1,3,1)
plot(t,u)
xlabel('t')
ylabel('u')
grid on

subplot(1,3,2)
plot(t,v)
xlabel('t')
ylabel('v')
grid on

subplot(1,3,3)
plot(u,v)
xlabel('u')
ylabel('v')
title('Phase space')
grid on

% for dt=0.1 overflow! in contrast dt=0.01 works just fine

% i) and j) implicit euler
dts = [0.1, 1.0];
MU = 4;
J = @(state) [0, 1; -2 * MU * state(1) * state(2) - 1, MU*(1-state(1)^2)];

figure
for dt = dts
    % numerical solution
    t = 0:dt:t_end;
    y = impl_euler_vec(y0, dt, t_end, @vdp, J);

    u = y(1,:);
    v = y(2,:);

    % plotting
    label = sprintf('dt = %.1f', dt);
    if dt == 1.0
        style = 'r--';
    else
        style = 'b';
    end

    subplot(1,3,1)
    hold on
    plot(t,u,style,'DisplayName',label)
    xlabel('t')
    ylabel('u')
    legend('show')
    grid on

    subplot(1,3,2)
    hold on
    plot(t,v,style,'DisplayName',label)
    xlabel('t')
    ylabel('v')
    grid on

    subplot(1,3,3)
    hold on
    plot(u,v,style,'DisplayName',label)
    xlabel('u')
    ylabel('v')
    title('Phase space')
    grid on
end

% for z = y(n) dt = 0.1 converges, dt = 1.0 does not
% for z = y(n) + dt * f(y(n)), both dts converge