namespace education_diagram;

import std;
import .internal.education_diagram_core;

struct GraphDiagram {
    ok:         bool = false,
    rc:         i64  = 0,
    node_count: i64  = 0,
    edge_count: i64  = 0,
}

inline fn diagram_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_graph_node_or_edge_count"; }
    if rc == 2 { return "edge_endpoint_out_of_range"; }
    return "self_loop_disallowed_in_diagram";
}

inline fn draw_graph(nodes: i64, src: const i64[:], dst: const i64[:], edges: i64, allow_self_loop: bool) -> GraphDiagram {
    if nodes <= 0 || edges < 0 || edges > src.len || edges > dst.len {
        return GraphDiagram { ok: false, rc: 1, .. };
    }
    for i in 0..edges {
        if !education_diagram_core::in_nodes(src[i], nodes) || !education_diagram_core::in_nodes(dst[i], nodes) {
            return GraphDiagram { ok: false, rc: 2, .. };
        }
        if !allow_self_loop && src[i] == dst[i] {
            return GraphDiagram { ok: false, rc: 3, .. };
        }
    }
    return GraphDiagram { ok: true, rc: 0, node_count: nodes, edge_count: edges };
}
