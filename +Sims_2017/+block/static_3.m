function [y, T, residual, g1] = static_3(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(1, 1);
  T(2)=log(y(11));
  residual(1)=(T(2))-((1-params(8))*log(params(11))+T(2)*params(8)+x(2));
if nargout > 3
    g1_v = NaN(1, 1);
g1_v(1)=1/y(11)-params(8)*1/y(11);
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 1, 1);
end
end
