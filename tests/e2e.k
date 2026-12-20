import std;
import geometry_dxf from "..";

fn main() {
    let doc = "0\nSECTION\n2\nENTITIES\n0\nLINE\n0\nCIRCLE\n0\nARC\n0\nENDSEC\n0\nEOF\n";
    let r = geometry_dxf::read_entities(doc);
    assert(r.ok && r.lines == 1 && r.circles == 1 && r.arcs == 1 && r.total_entities == 3);

    let bad = geometry_dxf::read_entities("0\nSECTION\n2\nENTITIES\n0\nLINE\n");
    assert(!bad.ok && bad.rc == 2);
    assert(geometry_dxf::dxf_diagnostic(bad.rc) == "missing_eof_marker");

    let b1 = geometry_dxf::read_entities("0\nEOF\n");
    assert(!b1.ok && b1.rc == 1);
    let b3 = geometry_dxf::read_entities("0\nSECTION\n2\nENTITIES\n0\nEOF\n");
    assert(!b3.ok && b3.rc == 3);
    assert(geometry_dxf::dxf_diagnostic(0) == "ok");
    assert(geometry_dxf::dxf_diagnostic(1) == "missing_entities_section");
    assert(geometry_dxf::dxf_diagnostic(3) == "no_dxf_entities_found");
    print("E2E OK");
}
