function [y, T, residual, g1] = dynamic_1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(1, 1);
  residual(1)=(log(y(21)))-(params(7)*log(y(8))+x(1));
if nargout > 3
    g1_v = NaN(1, 1);
g1_v(1)=1/y(21);
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 1, 1);
end
end
