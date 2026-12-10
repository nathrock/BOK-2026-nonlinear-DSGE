function [T_order, T] = static_resid_tt(y, x, params, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 14
    T = [T; NaN(14 - size(T, 1), 1)];
end
T(1) = params(23)*(y(27)*y(12))^(1-params(1));
T(2) = (y(21)*y(10))^params(1);
T(3) = y(2)^params(6);
T(4) = (1-y(12))^(1-params(6));
T(5) = params(24)*(y(1)*T(3)*T(4))^((1-params(9))/params(12))+params(2)*y(8)^(1/params(12));
T(6) = y(23)^(1-params(9));
T(7) = y(9)/y(10);
T(8) = 1-y(4)-params(8)/2*(T(7)-params(3))^2;
T(9) = y(14)^(-1);
T(10) = y(14)/params(38);
T(11) = params(7)/2*(T(10)-1)^2;
T(12) = params(8)*(T(7)-params(3));
T(13) = (y(3)+y(13))^2;
T(14) = y(13)^2;
end
