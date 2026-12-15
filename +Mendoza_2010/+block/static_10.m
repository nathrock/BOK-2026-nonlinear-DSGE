function [y, T, residual, g1] = static_10(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(1, 1);
  residual(1)=(y(20))-((y(15)+y(8)*(y(12)*(-y(8))+y(14)*y(13)*params(14)))/y(10));
if nargout > 3
    g1_v = NaN(1, 1);
g1_v(1)=(-(1/y(10)));
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 1, 1);
end
end
