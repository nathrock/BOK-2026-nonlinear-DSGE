function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(11, 1);
end
[T_order, T] = SGU_2003.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(13, 1);
    residual(1) = (y(22)) - ((1+y(12))*y(9)-y(16)+y(14)+y(17)+T(2));
    residual(2) = (y(16)) - (T(4)*T(5));
    residual(3) = (y(18)) - (y(17)+y(5)*(1-params(5)));
    residual(4) = (y(20)) - (params(12)*(1+y(25))*y(33));
    residual(5) = (y(20)) - (T(7));
    residual(6) = (T(7)*T(8)) - (y(16)*(1-params(7))*y(20)/y(15));
    residual(7) = (y(20)*(1+params(8)*(y(18)-y(5)))) - (params(12)*y(33)*(1+params(7)*y(29)/y(18)-params(5)+params(8)*(y(31)-y(18))));
    residual(8) = (log(y(19))) - (params(3)*log(y(6))+params(4)*x(1));
    residual(9) = (y(25)) - (params(9)+y(26));
    residual(10) = (y(26)) - (params(6)*(exp(params(11)*(y(22)-params(10)))-1)/params(11));
    residual(11) = (y(23)) - (1-(T(2)+y(14)+y(17))/y(16));
    residual(12) = (y(24)) - (T(9)*(y(9)-y(22)));
    residual(13) = (y(21)) - ((T(11)^(1-params(1))-1)/(1-params(1)));
end
