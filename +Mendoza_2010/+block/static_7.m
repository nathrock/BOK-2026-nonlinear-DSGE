function [y, T, residual, g1] = static_7(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(1, 1);
  residual(1)=(y(13))-(params(2)*(1+y(7)-params(3))+y(13)*y(6)*params(14));
if nargout > 3
    g1_v = NaN(1, 1);
g1_v(1)=(-params(2));
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 1, 1);
end
end
