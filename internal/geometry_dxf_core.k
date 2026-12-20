namespace geometry_dxf_core;

import std;

fn find_dxf(hay: const u8[:], start: i64, needle: const u8[:]) -> i64 {
    if needle.len == 0 || start + needle.len > hay.len { return -1; }
    for i in start..(hay.len - needle.len + 1) {
        var ok = true;
        for j in 0..needle.len {
            if hay[i + j] != needle[j] { ok = false; break; }
        }
        if ok { return i; }
    }
    return -1;
}

fn count_occ(hay: const u8[:], needle: const u8[:]) -> i64 {
    var cnt: i64 = 0;
    var pos: i64 = 0;
    while pos < hay.len {
        let hit = find_dxf(hay, pos, needle);
        if hit < 0 { break; }
        cnt += 1;
        pos = hit + needle.len;
    }
    return cnt;
}
