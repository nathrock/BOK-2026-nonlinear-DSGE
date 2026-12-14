function T = static_g1_tt(T, y, x, params)
% function T = static_g1_tt(T, y, x, params)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T         [#temp variables by 1]  double   vector of temporary terms to be filled by function
%   y         [M_.endo_nbr by 1]      double   vector of endogenous variables in declaration order
%   x         [M_.exo_nbr by 1]       double   vector of exogenous variables in declaration order
%   params    [M_.param_nbr by 1]     double   vector of parameter values in declaration order
%
% Output:
%   T         [#temp variables by 1]  double   vector of temporary terms
%

assert(length(T) >= 14);

T = BGG_1999_flexprice.static_resid_tt(T, y, x, params);

T(9) = 1/y(12)/y(23);
T(10) = exp((-(T(2)*T(2)))/2)/2.506628274631;
T(11) = exp((-((T(2)-y(23))*(T(2)-y(23))))/2)/2.506628274631;
T(12) = (y(23)*y(23)-T(1))/(y(23)*y(23));
T(13) = 1/params(10)/(y(23)/params(10));
T(14) = 1/params(18)/(y(24)/params(18));

end
