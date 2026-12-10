function [y, T] = dynamic_3(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(36)=T(6)-T(3)-T(7);
  y(41)=y(15);
  y(38)=y(6)-y(27);
  y(42)=y(11);
  T(22)=exp(y(21));
  T(23)=T(6)+exp(y(11))+T(22);
  y(40)=(y(36)+y(15)+y(20))/T(23);
  y(39)=y(38)/T(6);
  y(37)=y(36)/T(6);
end
