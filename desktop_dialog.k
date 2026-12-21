namespace desktop_dialog;

import std;
import .internal.desktop_dialog_core;

struct DialogHost {
    parent_alive: bool = true,
    modal_busy:   bool = false,
    opened:       i64  = 0,
}

struct DialogResult {
    ok:        bool = false,
    rc:        i64  = 0,
    dialog_id: i64  = 0,
}

inline fn dialog_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "parent_window_closed"; }
    if rc == 2 { return "modal_dialog_already_open"; }
    if rc == 3 { return "invalid_dialog_kind"; }
    return "unknown_error";
}

inline fn open_dialog(host: DialogHost&, kind: i64, buttons: i64) -> DialogResult {
    if !host.parent_alive {
        return DialogResult { ok: false, rc: 1, .. };
    }
    if host.modal_busy {
        return DialogResult { ok: false, rc: 2, .. };
    }
    if !desktop_dialog_core::valid_kind(kind) || buttons < 1 || buttons > 3 {
        return DialogResult { ok: false, rc: 3, .. };
    }
    host.modal_busy = true;
    host.opened += 1;
    return DialogResult { ok: true, rc: 0, dialog_id: host.opened };
}
