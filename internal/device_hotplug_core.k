namespace device_hotplug_core;

import std;

fn step_idx(i: i64, cap: i64) -> i64 {
    return (i + 1) % cap;
}
