function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(12, 1);
end
[T_order, T] = BPRT_2024.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(21, 1);
    residual(1) = (y(30)) - (y(38)^2);
residual(2) = y(39);
    residual(3) = (y(22)) - ((1-params(8))*y(1)+y(25));
    residual(4) = (y(31)) - (1-y(22));
    residual(5) = (y(32)) - (y(10)+y(1)*params(8)*params(9));
    residual(6) = (y(23)) - (y(30)/y(32));
    residual(7) = (y(24)) - (T(1)*T(2));
    residual(8) = (y(25)) - (y(24));
    residual(9) = (y(27)) - (y(25)/y(30));
    residual(10) = (y(26)) - (y(25)/y(32));
    residual(11) = (y(33)) - (params(12)*(y(34)+params(14)*(1-params(8)*params(9))*y(56)*y(44))+(1-params(12))*params(13));
    residual(12) = (params(14)/y(27)) - (y(34)-y(33)+params(14)*(1-params(8))*y(56)/y(48));
    residual(13) = (y(29)) - (T(4)*T(5));
    residual(14) = (y(28)+y(40)+y(30)*params(14)) - (y(29));
    residual(15) = (y(35)) - (params(1)*T(6)^params(2));
    residual(16) = (T(7)^T(8)/params(7)) - (y(56)*T(10));
    residual(17) = (y(41)) - (y(20)*(1-params(4))+y(20)*T(12));
    residual(18) = (y(42)) - (y(29)*params(3)/y(20));
    residual(19) = (y(34)) - (y(29)*(1-params(3))/y(22));
    residual(20) = (log(y(37))) - ((1-params(21))*log(params(16))+params(21)*log(y(16))+y(15)*x(1));
    residual(21) = (log(y(36))) - ((1-params(22))*log(params(20))+params(22)*log(y(15))+params(23)*x(2));
end
