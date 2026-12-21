namespace realtime_quic;

import std;

struct Stream { id: i64, limit: i64, final_size: i64 = -1, high: i64 = 0, ready: i64 = 0, data: u8[4096] = [0; 4096], seen: bool[4096] = [false; 4096] }
inline fn open_stream(id: i64, limit: i64, s: Stream&) -> bool {
    if id < 0 || id > 4611686018427387903 || limit < 0 || limit > 4096 { return false; } s = Stream { id, limit, .. }; return true;
}
inline fn read_varint(s: const u8[:], p: i64&) -> i64 {
    let pos = p;
    if pos < 0 || pos >= s.len { return -1; } let n = 1 << (s[pos] >> 6); if n > s.len - pos { return -1; }
    var v = (s[pos] & 63) as i64; for i in 1..n { v = (v << 8) | (s[pos + i] as i64); } p = pos + n; return v;
}
inline fn receive_core(tmp: Stream&, offset: i64, data: const u8[:], fin: bool, end: i64) -> bool {
    for i in data.len { let j = offset + i; if tmp.seen[j] && tmp.data[j] != data[i] { return false; }
    }
    let dst = tmp.data[offset..end]; let sdst = tmp.seen[offset..end];
    for i in data.len { sdst[i] = true; dst[i] = data[i]; }
    if fin { tmp.final_size = end; } tmp.high = max(tmp.high, end);
    var r = tmp.ready; let h = tmp.high;
    while r < h && tmp.seen[r] { r += 1; }
    tmp.ready = r; return true;
}
inline fn receive(s: Stream&, offset: i64, data: const u8[:], fin: bool) -> bool {
    if offset < 0 || offset > s.limit || data.len > s.limit - offset || s.limit > 4096 { return false; }
    let end = offset + data.len;
    if s.final_size >= 0 && (end > s.final_size || (fin && end != s.final_size)) { return false; }
    if fin && end < s.high { return false; }
    return receive_core(s, offset, data, fin, end);
}
inline fn frame(s: Stream&, b: const u8[:]) -> bool {
    if b.len == 0 || b[0] < 8 || b[0] > 15 { return false; }
    var pos = 1; if read_varint(b, pos) != s.id { return false; }
    let offset = if (b[0] & 4) != 0 { read_varint(b, pos) } else { 0 };
    if (b[0] & 2) != 0 { let n = read_varint(b, pos); if n != b.len - pos { return false; } }
    return receive(s, offset, b[pos..], (b[0] & 1) != 0);
}
