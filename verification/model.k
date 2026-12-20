import std;
import device_hotplug from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for has_ev in 0..2 {
        for kind in 1..3 {
            for dev in 0..4 {
                var q = device_hotplug::HotplugQueue { .. };
                if has_ev == 1 { let _ = device_hotplug::push_event(q, kind, dev); }
                let exp = has_ev == 1;
                let want_gen = if kind == 2 { 2 } else { 1 };
                let r = device_hotplug::next_device(q);
                let post = if exp {
                    r.rc == 0 && r.kind == kind && r.dev_id == dev && r.gen_after == want_gen && q.len == 0
                } else {
                    r.rc == 1 && q.len == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
