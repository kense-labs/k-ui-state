namespace ui_state_core;

inline fn apply_delta(val: i64, delta: i64, max_val: i64) -> i64 {
    let n = val + delta;
    if n < 0 { return 0; }
    if n > max_val { return max_val; }
    return n;
}
