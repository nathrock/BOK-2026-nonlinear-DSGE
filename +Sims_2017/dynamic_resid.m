function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(8, 1);
end
[T_order, T] = Sims_2017.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(13, 1);
    residual(1) = (y(15)) - (1/y(14));
    residual(2) = (params(5)*y(17)^params(6)) - (y(15)*y(16));
    residual(3) = (y(15)) - (params(1)*y(28)*(1+y(19)));
    residual(4) = (y(16)*(1+y(18))) - ((1-params(2))*y(22)/y(17));
    residual(5) = (1) - (y(25)*(1-params(4)*(y(23)/y(7)-params(3))));
    residual(6) = (y(25)) - (T(1)*T(4));
    residual(7) = (y(22)) - (T(6)*T(7));
    residual(8) = (y(22)) - (y(14)+y(23));
    residual(9) = (y(20)) - (y(23)-y(7)*T(8)+y(7)*(1-params(3)));
    residual(10) = (y(26)) - (y(7)*y(25)*y(24)-y(17)*y(16));
residual(11) = y(26)*(1-params(12))+y(18)*params(12);
    residual(12) = (log(y(21))) - (params(7)*log(y(8))+x(1));
    residual(13) = (log(y(24))) - ((1-params(8))*log(params(11))+params(8)*log(y(11))+x(2));
end
