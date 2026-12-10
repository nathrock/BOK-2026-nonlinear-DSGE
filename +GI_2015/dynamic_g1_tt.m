function [T_order, T] = dynamic_g1_tt(y, x, params, steady_state, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = GI_2015.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
T_order = 1;
if size(T, 1) < 16
    T = [T; NaN(16 - size(T, 1), 1)];
end
T(9) = getPowerDeriv(y(34),(-1),1);
T(10) = 1/(steady_state(3));
T(11) = T(10)*getPowerDeriv(T(6),params(3),1);
T(12) = params(10)*getPowerDeriv(y(20),params(9),1);
T(13) = (steady_state(7))*1/params(8)*getPowerDeriv(y(25)/params(8),params(4),1);
T(14) = params(2)*getPowerDeriv(y(25),params(6),1);
T(15) = getPowerDeriv(y(41),params(6),1);
T(16) = getPowerDeriv(y(41),params(6)-1,1);
end
