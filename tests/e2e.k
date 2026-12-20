import std;
import math;
import stats_bootstrap from "..";

fn main() {
    let xs = [2.0, 4.0, 6.0, 8.0];
    let r = stats_bootstrap::resample(xs[..], 100, 0.1, 42);
    assert(r.ok && abs(r.estimate - 5.0) < 1.0e-12 && r.ci_low >= 2.0 && r.ci_high <= 8.0 && r.ci_low <= r.ci_high);

    let bad = stats_bootstrap::resample(xs[..], 5, 0.1, 42);
    assert(!bad.ok && bad.rc == 1);
    assert(stats_bootstrap::bootstrap_diagnostic(bad.rc) == "invalid sample count, replicate count, or alpha");

    let c = [5.0, 5.0, 5.0];
    let rc = stats_bootstrap::resample(c[..], 200, 0.05, 7);
    assert(rc.ok && abs(rc.ci_low - 5.0) < 1.0e-12 && abs(rc.ci_high - 5.0) < 1.0e-12);
    print("E2E OK");
}
