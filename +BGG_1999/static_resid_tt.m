function [T_order, T] = static_resid_tt(y, x, params, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 8
    T = [T; NaN(8 - size(T, 1), 1)];
end
T(1) = y(10)+y(5)*y(7)*y(6)*params(7)*y(13)/(y(7)*y(5)-y(15));
T(2) = y(7)*y(6)*y(5)-(y(7)*y(5)-y(15))*T(1);
T(3) = y(2)^(1-params(4));
T(4) = y(5)^params(4);
T(5) = y(6)*(y(11)*(1-y(14))+y(13)*(1-params(7)))/y(10);
T(6) = (log(y(11))+params(8)^2/2)/params(8);
T(7) = normpdf(T(6),0,1)/y(11)/params(8);
T(8) = (1-y(14))/(1-y(14)-params(7)*y(11)*T(7));
end
