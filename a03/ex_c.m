% examine the ode; is it solvable for every time step?
% given the implicit euler guess z = y(t) + dt * f(z) and
% our rate function: f(z) = -7 * z, 
% we can formulate z = y(t) - 7 * dt * z and
% (1 + 7 * dt) * z = y(t). (settings rhs = 0 gives us our G for newton)
% as such, we can say: z = y(t) / (1 + 7 * dt)
% => for any dt >= 0, a solution for z exists.