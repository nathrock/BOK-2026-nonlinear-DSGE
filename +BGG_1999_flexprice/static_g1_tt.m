function [T_order, T] = static_g1_tt(y, x, params, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = BGG_1999_flexprice.static_resid_tt(y, x, params, T_order, T);
T_order = 1;
if size(T, 1) < 14
    T = [T; NaN(14 - size(T, 1), 1)];
end
T(9) = 1/y(12)/y(23);
T(10) = exp((-(T(2)*T(2)))/2)/2.506628274631;
T(11) = exp((-((T(2)-y(23))*(T(2)-y(23))))/2)/2.506628274631;
T(12) = (y(23)*y(23)-T(1))/(y(23)*y(23));
T(13) = 1/params(10)/(y(23)/params(10));
T(14) = ((y(24))-y(24))/((y(24))*(y(24)))/(y(24)/(y(24)));
end
