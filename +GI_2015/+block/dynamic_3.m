function [y, T] = dynamic_3(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(32)=100*(y(19)/(steady_state(3))-1);
  y(30)=400*(y(25)-(steady_state(9)));
  y(31)=(y(23)-params(11))*400;
end
