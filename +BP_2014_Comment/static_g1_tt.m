function [T_order, T] = static_g1_tt(y, x, params, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = BP_2014_Comment.static_resid_tt(y, x, params, T_order, T);
T_order = 1;
if size(T, 1) < 4
    T = [T; NaN(4 - size(T, 1), 1)];
end
T(3) = (-(T(2)*exp(y(10))*exp(y(5))*getPowerDeriv(exp(y(10))*exp(y(5)),1-params(11),1)));
T(4) = (-(exp(y(8))*exp(y(11))*(1-params(11))/exp(y(10))));
end
