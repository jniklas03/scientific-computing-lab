function dstate = vdp(state)
    u = state(1);
    v = state(2);
    
    du = v;
    dv = 4*(1-u^2)*v-u;

    dstate = [du; dv];
end