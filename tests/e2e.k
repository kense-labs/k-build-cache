import std;
import build_cache from "..";

fn main() {
    let a = build_cache::cache_key("0.2.2", "arm64", "abc", "v1"); let b = build_cache::cache_key("0.2.2", "arm64", "abc", "v1");
    let c = build_cache::cache_key("0.2.2", "arm64", "abc", "v2");
    assert(build_cache::hit(a, b) && !build_cache::hit(a, c) && !build_cache::hit(a, ""));
    print("E2E OK");
}
