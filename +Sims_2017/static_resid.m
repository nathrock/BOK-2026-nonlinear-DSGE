function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(5, 1);
end
[T_order, T] = Sims_2017.static_resid_tt(y, x, params, T_order, T);
residual = NaN(13, 1);
    residual(1) = (y(2)) - (1/y(1));
    residual(2) = (params(5)*y(4)^params(6)) - (y(2)*y(3));
    residual(3) = (y(2)) - (y(2)*params(1)*(1+y(6)));
    residual(4) = (y(3)*(1+y(5))) - ((1-params(2))*y(9)/y(4));
    residual(5) = (1) - (y(12)*(1-params(4)*(y(10)/y(7)-params(3))));
    residual(6) = (y(12)) - (params(1)*(params(2)*y(9)/y(7)+y(12)*T(2)+y(12)*y(5)*y(11)));
    residual(7) = (y(9)) - (T(4)*T(5));
    residual(8) = (y(9)) - (y(1)+y(10));
    residual(9) = (y(7)) - (y(10)-y(7)*T(1)+y(7)*(1-params(3)));
    residual(10) = (y(13)) - (y(7)*y(12)*y(11)-y(4)*y(3));
residual(11) = y(13);
    residual(12) = (log(y(8))) - (log(y(8))*params(7)+x(1));
    residual(13) = (log(y(11))) - ((1-params(8))*log(params(11))+log(y(11))*params(8)+x(2));
end
