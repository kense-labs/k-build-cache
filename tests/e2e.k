import std;
import build_cache from "..";

fn main() {
    let a = build_cache::cache_key("0.2.2", "arm64", "abc", "v1"); let b = build_cache::cache_key("0.2.2", "arm64", "abc", "v1");
    let c = build_cache::cache_key("0.2.2", "arm64", "abc", "v2");
    assert(build_cache::hit(a, b) && !build_cache::hit(a, c) && !build_cache::hit(a, ""));
    var long_s = str(""); for i in 120 { long_s.push(97); }
    let d = build_cache::cache_key("0.2.2", "arm64", long_s, "v1"); assert(build_cache::hit(d, d));
    var st = build_cache::sha256_init(); build_cache::sha256_update(st, long_s[..30]); build_cache::sha256_update(st, long_s[30..]);
    let _ = build_cache::sha256_final(st);
    print("E2E OK");
}
