import std;
import device_hotplug from "..";

fn main() {
    var q = device_hotplug::HotplugQueue { .. };
    assert(device_hotplug::push_event(q, 1, 2));
    assert(device_hotplug::push_event(q, 2, 2));

    let e1 = device_hotplug::next_device(q);
    assert(e1.ok && e1.kind == 1 && e1.gen_after == 1);
    let e2 = device_hotplug::next_device(q);
    assert(e2.ok && e2.kind == 2 && e2.gen_after == 2);

    let none = device_hotplug::next_device(q);
    assert(!none.ok && none.rc == 1);
    assert(device_hotplug::hotplug_diagnostic(none.rc) == "no pending hotplug device event");
    print("E2E OK");
}
