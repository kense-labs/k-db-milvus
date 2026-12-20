import std;
import db_milvus from "..";

fn main() {
    var c = db_milvus::VectorCollection { nlist: 4, .. };
    assert(db_milvus::insert_vec(c, 10, 0, 5, 5));
    assert(db_milvus::insert_vec(c, 20, 1, 2, 1));

    let r = db_milvus::search_vectors(c, 1, 1, 1, 3, 2, 5);
    assert(r.ok && r.candidates == 2 && r.nearest_id == 20 && r.nearest_dist == 1);

    let bad = db_milvus::search_vectors(c, 2, 1, 1, 3, 9, 5);
    assert(!bad.ok && bad.rc == 1 && bad.req_id == 2);
    assert(db_milvus::milvus_diagnostic(bad.rc) == "invalid nprobe, top_k, or partition mask");
    print("E2E OK");
}
