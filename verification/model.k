import std;
import math;
import ml_linear from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns = [0, 1, 4, 16];
    for ni in 0..4 {
        let n = ns[ni];
        for match_x in 0..2 {
            var w: f64[>..] = [];
            var x: f64[>..] = [];
            for i in 0..n { w.push(2.0); }
            let xn = if match_x == 1 { n } else { n + 1 };
            for i in 0..xn { x.push(3.0); }
            let res = ml_linear::predict_linear(w[..], x[..], 1.0);
            let expected = n >= 1 && n <= 16 && match_x == 1;
            let post = if expected {
                res.rc == 0 && abs(res.y_hat - ((6 * n + 1) * 1.0)) < 1.0e-11
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
