import std;
import ui_state from "..";

fn main() {
    var st = ui_state::ComponentState { rev: 1, value: 10, max_value: 50, dirty: false };
    let r = ui_state::update_state(st, 1, 15);
    assert(r.ok && r.rev == 2 && r.value == 25 && r.changed && st.dirty);

    let stale = ui_state::update_state(st, 1, 5);
    assert(!stale.ok && stale.rc == 2 && st.value == 25);
    assert(ui_state::state_diagnostic(stale.rc) == "stale_revision_conflict");

    let noop = ui_state::update_state(st, 2, 0);
    assert(noop.ok && !noop.changed && noop.rev == 2);
    assert(ui_state::state_diagnostic(0) == "ok");
    assert(ui_state::state_diagnostic(1) == "invalid_state_bounds");
    assert(ui_state::state_diagnostic(2) == "stale_revision_conflict");
    assert(ui_state::state_diagnostic(99) == "unknown_error");
    var cov_s_1 = ui_state::ComponentState { rev: 1, value: 10, max_value: 0, dirty: false };
    let cov_r_1 = ui_state::update_state(cov_s_1, 1, 15);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
