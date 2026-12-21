namespace stats_bootstrap;

import std;
import .internal.stats_bootstrap_core;

struct BootstrapCI {
    ok:       bool = false,
    rc:       i64  = 0,
    estimate: f64  = 0.0,
    ci_low:   f64  = 0.0,
    ci_high:  f64  = 0.0,
}

inline fn bootstrap_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid sample count, replicate count, or alpha";
}

inline fn resample(xs: const f64[:], reps: i64, alpha: f64, seed: i64) -> BootstrapCI {
    let n = xs.len;
    if n < 2 || reps < 10 || reps > 200 || alpha <= 0.0 || alpha >= 1.0 {
        return BootstrapCI { ok: false, rc: 1, .. };
    }
    var mean0 = 0.0;
    for i in 0..n { mean0 += xs[i]; }
    mean0 /= (n * 1.0);

    var st = if seed <= 0 { 1 } else { seed & 2147483647 };
    var means: f64[256] = [0.0; 256];
    let inv_n = 1.0 / (n * 1.0);
    for r in 0..reps {
        var s = 0.0;
        for i in 0..n { s += xs[stats_bootstrap_core::lcg_idx(st, n)]; }
        means[r & 255] = s * inv_n;
    }
    stats_bootstrap_core::sort_f(means, reps);
    var lo_i: i64 = 0;
    let lo_target = 0.5 * alpha * ((reps - 1) * 1.0);
    while lo_i + 1 < reps && ((lo_i + 1) * 1.0) <= lo_target { lo_i += 1; }
    var hi_i: i64 = reps - 1;
    let hi_target = (1.0 - 0.5 * alpha) * ((reps - 1) * 1.0);
    while hi_i > 0 && ((hi_i - 1) * 1.0) >= hi_target { hi_i -= 1; }
    return BootstrapCI { ok: true, rc: 0, estimate: mean0, ci_low: means[lo_i & 255], ci_high: means[hi_i & 255] };
}
