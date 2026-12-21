namespace stats_bootstrap_core;

import std;

inline fn lcg_idx(state: i64&, n: i64) -> i64 {
    state = (state * 1103515245 + 12345) & 2147483647;
    return state % n;
}

inline fn sort_f(a: f64[256]&, n: i64) {
    for i in 1..n {
        let key = a[i & 255];
        var j = i - 1;
        while j >= 0 && a[j & 255] > key { a[(j + 1) & 255] = a[j & 255]; j -= 1; }
        a[(j + 1) & 255] = key;
    }
}
