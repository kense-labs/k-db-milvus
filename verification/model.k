import std;
import db_milvus from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var c = db_milvus::VectorCollection { nlist: 2, .. };
    db_milvus::insert_vec(c, 1, 0, 2, 0); // dist from (0,0) = 2
    db_milvus::insert_vec(c, 2, 1, 0, 2); // dist from (0,0) = 2 (tie: id 1 wins with strict <)
    var idx: i64 = 0;
    for np in 0..4 {
        for tk in 0..3 {
            for pm in 1..4 {
                let exp = np >= 1 && np <= 2 && tk > 0;
                var cnt: i64 = 0;
                var bid: i64 = -1;
                var bd:  i64 = -1;
                if exp {
                    if (pm & 1) != 0 { cnt += 1; bid = 1; bd = 2; }
                    if (pm & 2) != 0 { cnt += 1; if bid == -1 { bid = 2; bd = 2; } }
                }
                let ret = if cnt < tk { cnt } else { tk };
                let r = db_milvus::search_vectors(c, 4, 0, 0, pm, np, tk);
                let post = if exp {
                    r.rc == 0 && r.candidates == ret && r.nearest_id == bid && r.nearest_dist == bd
                } else {
                    r.rc > 0 && r.nearest_id == -1 && r.req_id == 4
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
