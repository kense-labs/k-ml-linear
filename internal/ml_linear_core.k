namespace ml_linear_core;

import std;
import math;

inline fn dot_finite(w: const f64[:], x: const f64[:], n: i64, ok: bool&) -> f64 {
    var s = 0.0;
    ok = true;
    for i in 0..n {
        if !is_finite(w[i]) || !is_finite(x[i]) { ok = false; return 0.0; }
        s += w[i] * x[i];
    }
    return s;
}
