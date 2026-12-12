import std;
import build_cache from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let s = "abcdefgh"; for i in 81 { let a = i / 9; let b = i % 9;
        let x = build_cache::cache_key("k", "host", s[..a], s[a..]); let y = build_cache::cache_key("k", "host", s[..b], s[b..]);
        law(i, a == b, build_cache::hit(x, y), x.len == 64 && y.len == 64); }
}
