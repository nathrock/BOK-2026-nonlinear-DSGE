function [T_order, T] = static_resid_tt(y, x, params, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 8
    T = [T; NaN(8 - size(T, 1), 1)];
end
T(1) = log(y(12))+y(23)^2/2;
T(2) = T(1)/y(23);
T(3) = y(7)^params(3);
T(4) = y(22)*T(3);
T(5) = y(3)^params(5);
T(6) = params(7)/2;
T(7) = T(6)*(y(10)/y(7)-params(2))^2;
T(8) = normpdf(T(2),0,1);
end
