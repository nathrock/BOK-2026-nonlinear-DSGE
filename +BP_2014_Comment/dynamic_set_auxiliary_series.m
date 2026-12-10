function ds = dynamic_set_auxiliary_series(ds, params)
%
% Computes auxiliary variables of the dynamic model
%
ds.AUX_ENDO_LAG_14_1=ds.NX(-1);
ds.AUX_ENDO_LAG_10_1=ds.Y(-1);
end
