function dx = dahlquist(lambda, t)
    dx = exp(lambda * t);
end

xs = [0,1,2,3,4,5];
ys = zeros(length(xs));

for i=1:length(xs)
    ys(i) = dahlquist(1, xs(i));
end

plot(xs, ys)