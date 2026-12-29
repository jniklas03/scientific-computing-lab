function stable = check_stability(x)
    for i = 1:length(x)-1
        prev_x = x(i);
        curr_x = x(i+1);

        % a) check for diverging error
        % use absolute value of x as a proxy for error
        if abs(curr_x) > abs(prev_x)
            stable = "Not stable - x error grows with t.";
            return
        end

        % b) check for nonphysical oscillations of x (sign change)
        % checks for sign change via: -a * +b = -c
        % no sign change if: +a * +b = +c or -a * -b = +c
        if prev_x * curr_x < 0
            stable = "Not stable - x contains unphysical oscillations.";
            return
        end
    end

    stable = "Stable.";
    return
end