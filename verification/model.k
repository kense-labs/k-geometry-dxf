import std;
import geometry_dxf from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let docs: const u8[:][16] = [
        "ENTITIES LINE EOF",
        "ENTITIES CIRCLE EOF",
        "ENTITIES ARC EOF",
        "ENTITIES LINE LINE CIRCLE EOF",
        "ENTITIES LINE ARC EOF",
        "ENTITIES CIRCLE CIRCLE EOF",
        "ENTITIES LINE",
        "LINE EOF",
        "ENTITIES EOF",
        "",
        "ENTITIES UNKNOWN EOF",
        "SECTION ENTITIES ARC ARC EOF",
        "SECTION ENTITIES LINE CIRCLE ARC EOF",
        "SECTION ENTITIES CIRCLE",
        "ENTITIES LINE LINE LINE EOF",
        "EOF",
    ];
    let exps: const bool[16] = [
        true, true, true, true, true, true,
        false, false, false, false, false,
        true, true, false, true, false,
    ];
    for i in 0..16 {
        let r = geometry_dxf::read_entities(docs[i]);
        let post = if exps[i] { r.rc == 0 && r.total_entities == r.lines + r.circles + r.arcs && r.total_entities >= 1 } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
