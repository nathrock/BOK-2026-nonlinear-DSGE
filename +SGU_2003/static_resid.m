function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(8, 1);
end
[T_order, T] = SGU_2003.static_resid_tt(y, x, params, T_order, T);
residual = NaN(13, 1);
    residual(1) = (y(9)) - (y(9)*(1+y(12))-y(3)+y(1)+y(4));
    residual(2) = (y(3)) - (T(2)*T(3));
    residual(3) = (y(5)) - (y(4)+y(5)*(1-params(5)));
    residual(4) = (y(7)) - (y(7)*(1+y(12))*params(12));
    residual(5) = (y(7)) - (T(5));
    residual(6) = (T(5)*T(6)) - (y(3)*(1-params(7))*y(7)/y(2));
    residual(7) = (y(7)) - (y(7)*params(12)*(1+y(3)*params(7)/y(5)-params(5)));
    residual(8) = (log(y(6))) - (log(y(6))*params(3)+params(4)*x(1));
    residual(9) = (y(12)) - (params(9)+y(13));
    residual(10) = (y(13)) - (params(6)*(exp(params(11)*(y(9)-params(10)))-1)/params(11));
    residual(11) = (y(10)) - (1-(y(1)+y(4))/y(3));
residual(12) = y(11);
    residual(13) = (y(8)) - ((T(8)^(1-params(1))-1)/(1-params(1)));
end
