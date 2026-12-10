function [y, T, residual, g1] = dynamic_3(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(1, 1);
  residual(1)=(log(y(59)/(steady_state(24))))-(params(13)*log(y(24)/(steady_state(24)))+x(3));
if nargout > 3
    g1_v = NaN(1, 1);
g1_v(1)=1/(steady_state(24))/(y(59)/(steady_state(24)));
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 1, 1);
end
end
