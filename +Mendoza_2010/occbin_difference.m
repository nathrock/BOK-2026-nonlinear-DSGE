function [binding, relax, err] = occbin_difference(zdatalinear, params, steady_state)
binding.constraint_1 = zdatalinear(:,6)<(-1e-8);
relax.constraint_1 = zdatalinear(:,20)<(-1e-8);
err.binding_constraint_1 = abs((zdatalinear(:,6))-((-1e-8)));
err.relax_constraint_1 = abs((zdatalinear(:,20))-((-1e-8)));
end
