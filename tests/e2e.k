import std;
import math;
import ml_linear from "..";

fn main() {
    let w = [3.0, 4.0];
    let x = [2.0, -1.0];
    let r = ml_linear::predict_linear(w[..], x[..], 1.5);
    assert(r.ok && abs(r.y_hat - 3.5) < 1.0e-12 && abs(r.l2_norm_w - 5.0) < 1.0e-12);

    let x_bad = [1.0];
    let bad = ml_linear::predict_linear(w[..], x_bad[..], 0.0);
    assert(!bad.ok && bad.rc == 1);
    assert(ml_linear::linear_diagnostic(bad.rc) == "feature dimension mismatch");
    print("E2E OK");
}
