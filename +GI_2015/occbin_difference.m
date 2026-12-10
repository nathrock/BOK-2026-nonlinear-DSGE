function [binding, relax, err] = occbin_difference(zdatalinear, params, steady_state)
binding.constraint_1 = zdatalinear(:,7)<=params(11);
relax.constraint_1 = zdatalinear(:,7)>params(11);
err.binding_constraint_1 = abs((zdatalinear(:,7))-(params(11)));
err.relax_constraint_1 = abs((zdatalinear(:,7))-(params(11)));
end
