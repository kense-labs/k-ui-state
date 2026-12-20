import std;
import ui_state from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for max_i in 0..2 {
        for rev in 0..3 {
            for exp_rev in 0..3 {
                for del_i in 0..3 {
                    let mv = if max_i == 0 { 0 } else { 20 };
                    let delta = if del_i == 0 { -10 } else if del_i == 1 { 0 } else { 15 };
                    var st = ui_state::ComponentState { rev: rev, value: 10, max_value: mv, dirty: false };
                    let exp = mv > 0 && exp_rev == rev;
                    let r = ui_state::update_state(st, exp_rev, delta);
                    let raw = 10 + delta;
                    let cl = if raw < 0 { 0 } else if raw > mv { mv } else { raw };
                    let chg = cl != 10;
                    let post = if exp {
                        r.rc == 0 && r.value == cl && r.changed == chg && r.rev == (if chg { rev + 1 } else { rev })
                    } else {
                        r.rc > 0 && st.rev == rev && st.value == 10
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
