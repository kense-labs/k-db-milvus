namespace db_milvus_core;

import std;

inline fn l1_dist(ax: i64, ay: i64, bx: i64, by: i64) -> i64 {
    return abs(ax - bx) + abs(ay - by);
}
