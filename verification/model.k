import std;
import math;
import stats_bootstrap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let reps_list = [5, 10, 50, 200];
    let alphas = [0.0, 0.05, 0.2];
    let xs = [1.0, 3.0, 5.0, 7.0];
    for ri in 0..4 {
        let reps = reps_list[ri];
        for ai in 0..3 {
            let alpha = alphas[ai];
            let res = stats_bootstrap::resample(xs[..], reps, alpha, 13);
            let exp = reps >= 10 && reps <= 200 && alpha > 0.0 && alpha < 1.0;
            let post = if exp {
                res.rc == 0 && abs(res.estimate - 4.0) < 1.0e-12 && res.ci_low >= 1.0 && res.ci_high <= 7.0 && res.ci_low <= res.ci_high
            } else {
                res.rc == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
