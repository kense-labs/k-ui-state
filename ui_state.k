namespace ui_state;

import std;
import .internal.ui_state_core;

struct ComponentState {
    rev:       i64  = 0,
    value:     i64  = 0,
    max_value: i64  = 100,
    dirty:     bool = false,
}

struct StateResult {
    ok:      bool = false,
    rc:      i64  = 0,
    rev:     i64  = 0,
    value:   i64  = 0,
    changed: bool = false,
}

inline fn state_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_state_bounds"; }
    if rc == 2 { return "stale_revision_conflict"; }
    return "unknown_error";
}

inline fn update_state(state: ComponentState&, expected_rev: i64, delta: i64) -> StateResult {
    if state.max_value <= 0 || state.rev < 0 {
        return StateResult { ok: false, rc: 1, .. };
    }
    if expected_rev != state.rev {
        return StateResult { ok: false, rc: 2, rev: state.rev, value: state.value, changed: false };
    }
    let next = ui_state_core::apply_delta(state.value, delta, state.max_value);
    let changed = next != state.value;
    if changed {
        state.value = next;
        state.rev = state.rev + 1;
        state.dirty = true;
    }
    return StateResult { ok: true, rc: 0, rev: state.rev, value: state.value, changed: changed };
}
