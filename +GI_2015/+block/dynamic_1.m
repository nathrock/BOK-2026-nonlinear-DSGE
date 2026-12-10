function [y, T, residual, g1] = dynamic_1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(1, 1);
  residual(1)=(log(y(17)))-((1-params(5))*log(params(1))+params(5)*log(y(1))+x(1));
if nargout > 3
    g1_v = NaN(1, 1);
g1_v(1)=1/y(17);
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 1, 1);
end
end
