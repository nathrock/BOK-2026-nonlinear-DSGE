function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 8
    T = [T; NaN(8 - size(T, 1), 1)];
end
T(1) = params(1)*y(28)/y(15);
T(2) = params(4)/2;
T(3) = 1-params(3)-T(2)*(y(36)/y(20)-params(3))^2+y(36)*params(4)*(y(36)/y(20)-params(3))/y(20);
T(4) = params(2)*y(35)/y(20)+y(38)*T(3)+y(38)*y(31)*y(37);
T(5) = y(7)^params(2);
T(6) = y(21)*T(5);
T(7) = y(17)^(1-params(2));
T(8) = T(2)*(y(23)/y(7)-params(3))^2;
end
