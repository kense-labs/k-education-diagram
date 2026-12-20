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

    let e1 = education_diagram::draw_graph(0, s[..], d[..], 0, false);
    assert(!e1.ok && e1.rc == 1);
    let oob: const i64[1] = [9];
    let z0:  const i64[1] = [0];
    let e2 = education_diagram::draw_graph(3, oob[..], z0[..], 1, false);
    assert(!e2.ok && e2.rc == 2);
    assert(education_diagram::diagram_diagnostic(0) == "ok");
    assert(education_diagram::diagram_diagnostic(1) == "invalid_graph_node_or_edge_count");
    assert(education_diagram::diagram_diagnostic(2) == "edge_endpoint_out_of_range");
    print("E2E OK");
}
