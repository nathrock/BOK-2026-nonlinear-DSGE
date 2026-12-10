function [y, T, residual, g1] = static_3(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(1, 1);
  T(2)=log(y(16));
  residual(1)=(T(2))-((1-params(21))*log(params(16))+T(2)*params(21)+y(15)*x(1));
if nargout > 3
    g1_v = NaN(1, 1);
g1_v(1)=1/y(16)-params(21)*1/y(16);
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 1, 1);
end
end
