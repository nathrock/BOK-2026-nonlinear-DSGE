function [y, T, residual, g1] = dynamic_2(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(1, 1);
  residual(1)=(log(y(24)))-((1-params(8))*log(params(11))+params(8)*log(y(11))+x(2));
if nargout > 3
    g1_v = NaN(1, 1);
g1_v(1)=1/y(24);
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 1, 1);
end
end
