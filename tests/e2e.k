import std;
import education_diagram from "..";

fn main() {
    let s: const i64[2] = [0, 1];
    let d: const i64[2] = [1, 2];
    let r = education_diagram::draw_graph(3, s[..], d[..], 2, false);
    assert(r.ok && r.node_count == 3 && r.edge_count == 2);

    let sl: const i64[1] = [1];
    let bad = education_diagram::draw_graph(3, sl[..], sl[..], 1, false);
    assert(!bad.ok && bad.rc == 3);
    assert(education_diagram::diagram_diagnostic(bad.rc) == "self_loop_disallowed_in_diagram");
    print("E2E OK");
}
