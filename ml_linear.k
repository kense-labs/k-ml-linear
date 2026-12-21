namespace ml_linear;

import std;
import math;
import .internal.ml_linear_core;

struct LinearPred {
    ok:        bool = false,
    rc:        i64  = 0,
    y_hat:     f64  = 0.0,
    l2_norm_w: f64  = 0.0,
}

inline fn linear_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "feature dimension mismatch"; }
    return "non-finite weight or feature";
}

inline fn predict_linear(w: const f64[:], x: const f64[:], bias: f64) -> LinearPred {
    let n = w.len;
    if n < 1 || n > 16 || x.len != n {
        return LinearPred { ok: false, rc: 1, .. };
    }
    if !is_finite(bias) {
        return LinearPred { ok: false, rc: 2, .. };
    }
    var fin = true;
    let d = ml_linear_core::dot_finite(w, x, n, fin);
    if !fin {
        return LinearPred { ok: false, rc: 2, .. };
    }
    var wn = 0.0;
    for i in 0..n { wn += w[i] * w[i]; }
    return LinearPred { ok: true, rc: 0, y_hat: d + bias, l2_norm_w: sqrt(wn) };
}
