import std;
import desktop_dialog from "..";

fn main() {
    var h = desktop_dialog::DialogHost { parent_alive: true, modal_busy: false, opened: 0 };
    let r = desktop_dialog::open_dialog(h, 1, 2);
    assert(r.ok && r.dialog_id == 1 && h.modal_busy);

    let re = desktop_dialog::open_dialog(h, 1, 2);
    assert(!re.ok && re.rc == 2 && h.opened == 1);
    assert(desktop_dialog::dialog_diagnostic(re.rc) == "modal_dialog_already_open");

    h.modal_busy = false;
    h.parent_alive = false;
    let cl = desktop_dialog::open_dialog(h, 1, 2);
    assert(!cl.ok && cl.rc == 1);
    assert(desktop_dialog::dialog_diagnostic(0) == "ok");
    assert(desktop_dialog::dialog_diagnostic(1) == "parent_window_closed");
    assert(desktop_dialog::dialog_diagnostic(2) == "modal_dialog_already_open");
    assert(desktop_dialog::dialog_diagnostic(3) == "invalid_dialog_kind");
    assert(desktop_dialog::dialog_diagnostic(99) == "unknown_error");
    var cov_sp_1 = desktop_dialog::DialogHost { parent_alive: true, modal_busy: false, opened: 0 };
    let cov_r_1 = desktop_dialog::open_dialog(cov_sp_1, 1, 0);
    assert(!cov_r_1.ok && cov_r_1.rc == 3);
    print("E2E OK");
}
