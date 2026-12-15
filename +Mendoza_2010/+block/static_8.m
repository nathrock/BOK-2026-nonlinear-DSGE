function [y, T, residual, g1] = static_8(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(5, 1);
  residual(1)=((1+params(7)*(y(8)-1+y(8)*y(6)))*y(9))-(params(6)*y(11)/y(3));
  T(1)=params(11)*exp(y(17));
  T(2)=T(1)*y(14)^params(1);
  T(3)=y(3)^params(6);
  T(4)=y(16)^(1-params(1)-params(6));
  residual(2)=(y(11))-(T(2)*T(3)*T(4));
  residual(3)=(y(7))-(params(1)*y(11)/y(14));
  residual(4)=(y(9))-((1+params(5))*params(12)*y(3)^(params(8)-1));
  T(5)=params(10)*exp(y(18));
  residual(5)=(T(5)*(1+params(7)*(y(8)-1+y(8)*y(6))))-((1-params(1)-params(6))*y(11)/y(16));
if nargout > 3
    g1_v = NaN(13, 1);
g1_v(1)=(-((-(params(6)*y(11)))/(y(3)*y(3))));
g1_v(2)=(-(T(4)*T(2)*getPowerDeriv(y(3),params(6),1)));
g1_v(3)=(-((1+params(5))*params(12)*getPowerDeriv(y(3),params(8)-1,1)));
g1_v(4)=(-(T(4)*T(3)*T(1)*getPowerDeriv(y(14),params(1),1)));
g1_v(5)=(-((-(params(1)*y(11)))/(y(14)*y(14))));
g1_v(6)=(-(params(6)/y(3)));
g1_v(7)=1;
g1_v(8)=(-(params(1)/y(14)));
g1_v(9)=(-((1-params(1)-params(6))/y(16)));
g1_v(10)=1+params(7)*(y(8)-1+y(8)*y(6));
g1_v(11)=1;
g1_v(12)=(-(T(2)*T(3)*getPowerDeriv(y(16),1-params(1)-params(6),1)));
g1_v(13)=(-((-((1-params(1)-params(6))*y(11)))/(y(16)*y(16))));
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 5, 5);
end
end
