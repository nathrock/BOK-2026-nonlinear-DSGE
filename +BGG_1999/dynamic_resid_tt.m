function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 10
    T = [T; NaN(10 - size(T, 1), 1)];
end
T(1) = y(18)^(1-params(4));
T(2) = (log(y(27))+params(8)^2/2)/params(8);
T(3) = normpdf(T(2),0,1);
T(4) = T(3)/y(27)/params(8);
T(5) = (1-y(30))/(1-y(30)-params(7)*y(27)*T(4));
T(6) = y(7)*y(5)-y(15);
T(7) = y(10)+y(5)*y(7)*params(7)*y(29)*y(6)/T(6);
T(8) = y(7)*y(6)*y(5)-T(6)*T(7);
T(9) = y(5)^params(4);
T(10) = y(22)*(y(27)*(1-y(30))+y(29)*(1-params(7)))/y(26);
end
