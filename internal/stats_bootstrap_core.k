namespace stats_bootstrap_core;

import std;

fn lcg_idx(state: i64&, n: i64) -> i64 {
    state = (state * 1103515245 + 12345) & 2147483647;
    return state % n;
}

fn sort_f(a: f64[:], n: i64) {
    for i in 0..n {
        for j in (i + 1)..n {
            if a[j] < a[i] { let t = a[i]; a[i] = a[j]; a[j] = t; }
        }
    }
}
