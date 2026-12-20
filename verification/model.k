import std;
import web_pages from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let totals = [0, 5, 10];
    let offsets = [-1, 0, 5, 10, 11];
    let limits = [0, 3, 10, 21];
    for ti in 3 {
        for oi in 5 {
            for li in 4 {
                let r = web_pages::page_after(totals[ti], offsets[oi], limits[li], 20);
                let exp = limits[li] >= 1 && limits[li] <= 20 && offsets[oi] >= 0 && offsets[oi] <= totals[ti];
                let post = if exp {
                    r.rc == 0 && r.start == offsets[oi] && r.start + r.count <= totals[ti] && r.has_next == (r.start + r.count < totals[ti])
                } else {
                    r.rc != 0 && r.count == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
