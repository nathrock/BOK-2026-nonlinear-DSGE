function [T_order, T] = static_resid_tt(y, x, params, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 5
    T = [T; NaN(5 - size(T, 1), 1)];
end
T(1) = params(4)/2*(y(10)/y(7)-params(3))^2;
T(2) = 1-params(3)-T(1)+y(10)*params(4)*(y(10)/y(7)-params(3))/y(7);
T(3) = y(7)^params(2);
T(4) = y(8)*T(3);
T(5) = y(4)^(1-params(2));
end
