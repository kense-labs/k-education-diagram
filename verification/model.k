import std;
import education_diagram from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let srcs:   const i64[2]  = [0, 1];
    let dsts:   const i64[4]  = [-1, 0, 1, 3];
    let allows: const bool[2] = [false, true];
    for si in 0..2 {
        for di in 0..4 {
            for ai in 0..2 {
                let s: const i64[1] = [srcs[si]];
                let d: const i64[1] = [dsts[di]];
                let in_rng = dsts[di] >= 0 && dsts[di] < 3;
                let loop_ok = allows[ai] || srcs[si] != dsts[di];
                let exp = in_rng && loop_ok;
                let r = education_diagram::draw_graph(3, s[..], d[..], 1, allows[ai]);
                let post = if exp { r.rc == 0 && r.edge_count == 1 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
