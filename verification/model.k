import std;
import desktop_dialog from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for al in 0..2 {
        for busy in 0..2 {
            for k in 0..4 {
                for btn in 0..3 {
                    var h = desktop_dialog::DialogHost { parent_alive: al == 1, modal_busy: busy == 1, opened: 0 };
                    let exp = al == 1 && busy == 0 && k >= 1 && k <= 3 && btn >= 1 && btn <= 3;
                    let r = desktop_dialog::open_dialog(h, k, btn);
                    let post = if exp {
                        r.rc == 0 && r.dialog_id == 1 && h.modal_busy && h.opened == 1
                    } else {
                        r.rc > 0 && h.opened == 0 && h.modal_busy == (busy == 1)
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
