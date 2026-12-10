function [T_order, T] = static_resid_tt(y, x, params, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 17
    T = [T; NaN(17 - size(T, 1), 1)];
end
T(1) = params(23)*(y(27)*y(12))^(1-params(1));
T(2) = (y(21)*y(10))^params(1);
T(3) = y(2)^params(6);
T(4) = (1-y(12))^(1-params(6));
T(5) = T(3)*T(4);
T(6) = T(5)^((1-params(9))/params(12));
T(7) = y(8)^(1/params(12));
T(8) = y(23)^(1-params(9));
T(9) = y(9)/y(10);
T(10) = 1-y(4)-params(8)/2*(T(9)-params(3))^2;
T(11) = (T(8)/y(8))^(1-1/params(12));
T(12) = y(14)^(-1);
T(13) = y(14)/params(38);
T(14) = params(7)/2*(T(13)-1)^2;
T(15) = params(8)*(T(9)-params(3));
T(16) = (y(3)+y(13))^2;
T(17) = y(13)^2;
end
