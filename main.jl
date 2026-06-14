
function eval_expansion(left_funcs, right_funcs, coeffs, angles, x, y)
    f = 0.0

    for (i, c) in enumerate(coeffs)
        sn, cs = sincos(angles[i])

        u = cs * x + sn * y
        v = cs * y - sn * x

        f += c * left_funcs[i](u) * right_funcs[i](v)
    end

    f
end
