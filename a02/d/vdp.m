function du = vdp(u)
    MU = 1;

    du = zeros(2, 1);

    du(1) = u(2);
    du(2) = MU*(1-u(1)^2)*u(2)-u(1);
end