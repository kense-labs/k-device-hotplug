namespace device_hotplug;

import std;
import .internal.device_hotplug_core;

struct HotplugQueue {
    cap:      i64    = 4,
    head:     i64    = 0,
    tail:     i64    = 0,
    len:      i64    = 0,
    ev_kind:  i64[8] = [0; 8], // 1=attach, 2=detach
    ev_dev:   i64[8] = [0; 8],
    slot_gen: i64[8] = [1; 8],
}

struct HotplugEvent {
    ok:        bool = false,
    rc:        i64  = 0,
    kind:      i64  = 0,
    dev_id:    i64  = -1,
    gen_after: i64  = 0,
}

inline fn hotplug_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "no pending hotplug device event";
}

inline fn push_event(q: HotplugQueue&, kind: i64, dev_id: i64) -> bool {
    if (kind != 1 && kind != 2) || dev_id < 0 || dev_id >= 8 || q.len >= q.cap { return false; }
    q.ev_kind[(q.tail) & 7] = kind;
    q.ev_dev[(q.tail) & 7] = dev_id;
    q.tail = device_hotplug_core::step_idx(q.tail, q.cap);
    q.len += 1;
    return true;
}

inline fn next_device(q: HotplugQueue&) -> HotplugEvent {
    if q.len <= 0 {
        return HotplugEvent { ok: false, rc: 1, .. };
    }
    let idx = q.head;
    let kind = q.ev_kind[(idx) & 7];
    let dev_id = q.ev_dev[(idx) & 7];
    q.head = device_hotplug_core::step_idx(q.head, q.cap);
    q.len -= 1;
    if kind == 2 { q.slot_gen[dev_id] += 1; }
    return HotplugEvent { ok: true, rc: 0, kind: kind, dev_id: dev_id, gen_after: q.slot_gen[(dev_id) & 7] };
}
