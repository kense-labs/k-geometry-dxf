namespace geometry_dxf;

import std;
import .internal.geometry_dxf_core;

struct DxfSummary {
    ok:             bool = false,
    rc:             i64  = 0,
    lines:          i64  = 0,
    circles:        i64  = 0,
    arcs:           i64  = 0,
    total_entities: i64  = 0,
}

inline fn dxf_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_entities_section"; }
    if rc == 2 { return "missing_eof_marker"; }
    return "no_dxf_entities_found";
}

inline fn read_entities(doc: const u8[:]) -> DxfSummary {
    if geometry_dxf_core::find_dxf(doc, 0, "ENTITIES") < 0 {
        return DxfSummary { ok: false, rc: 1, .. };
    }
    if geometry_dxf_core::find_dxf(doc, 0, "EOF") < 0 {
        return DxfSummary { ok: false, rc: 2, .. };
    }
    let lines = geometry_dxf_core::count_occ(doc, "LINE");
    let circles = geometry_dxf_core::count_occ(doc, "CIRCLE");
    let arcs = geometry_dxf_core::count_occ(doc, "ARC");
    let total = lines + circles + arcs;
    if total == 0 {
        return DxfSummary { ok: false, rc: 3, .. };
    }
    return DxfSummary { ok: true, rc: 0, lines: lines, circles: circles, arcs: arcs, total_entities: total };
}
