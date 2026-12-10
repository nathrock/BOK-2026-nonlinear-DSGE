function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 14
    T = [T; NaN(14 - size(T, 1), 1)];
end
T(1) = params(16)/2;
T(2) = exp(y(33));
T(3) = (T(2)-exp(y(12)))/exp(y(12));
T(4) = params(16)*T(2)/exp(y(12));
T(5) = exp(y(34))*(1-T(1)*T(3)^2-T(3)*T(4));
T(6) = exp(y(54))/T(2);
T(7) = params(16)*params(14)*exp(y(55))*T(6)^2;
T(8) = (exp(y(54))-T(2))/T(2);
T(9) = exp(y(31))*exp(y(26));
T(10) = T(9)^(1-params(11));
T(11) = T(2)/exp(y(12));
T(12) = T(2)*(1-T(1)*(T(11)-1)^2);
T(13) = exp(y(7))^params(11);
T(14) = exp(y(32))+exp(y(11))+exp(y(21));
end
