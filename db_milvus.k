namespace db_milvus;

import std;
import .internal.db_milvus_core;

struct VectorCollection {
    nlist: i64     = 4,
    count: i64     = 0,
    ids:   i64[16] = [0; 16],
    part:  i64[16] = [0; 16],
    vx:    i64[16] = [0; 16],
    vy:    i64[16] = [0; 16],
}

struct AnnResult {
    ok:           bool = false,
    rc:           i64  = 0,
    req_id:       i64  = 0,
    candidates:   i64  = 0,
    nearest_id:   i64  = -1,
    nearest_dist: i64  = -1,
}

inline fn milvus_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid nprobe, top_k, or partition mask";
}

inline fn insert_vec(c: VectorCollection&, id: i64, part: i64, x: i64, y: i64) -> bool {
    if c.count >= 16 || id <= 0 || part < 0 || part >= 4 { return false; }
    let i = c.count;
    c.ids[(i) & 15] = id;
    c.part[(i) & 15] = part;
    c.vx[(i) & 15] = x;
    c.vy[(i) & 15] = y;
    c.count = i + 1;
    return true;
}

inline fn search_vectors(c: VectorCollection&, req_id: i64, qx: i64, qy: i64, part_mask: i64, nprobe: i64, top_k: i64) -> AnnResult {
    if req_id <= 0 || part_mask <= 0 || nprobe <= 0 || nprobe > c.nlist || top_k <= 0 {
        return AnnResult { ok: false, rc: 1, req_id: req_id, nearest_id: -1, nearest_dist: -1, .. };
    }
    var cand:      i64 = 0;
    var best_id:   i64 = -1;
    var best_dist: i64 = 999999;
    for i in 0..c.count {
        if (part_mask & (1 << c.part[(i) & 15])) == 0 { continue; }
        let d = db_milvus_core::l1_dist(qx, qy, c.vx[(i) & 15], c.vy[(i) & 15]);
        cand += 1;
        if d < best_dist {
            best_dist = d;
            best_id = c.ids[(i) & 15];
        }
    }
    let ret = if cand < top_k { cand } else { top_k };
    return AnnResult {
        ok:           true,
        rc:           0,
        req_id:       req_id,
        candidates:   ret,
        nearest_id:   best_id,
        nearest_dist: if cand > 0 { best_dist } else { -1 },
    };
}
