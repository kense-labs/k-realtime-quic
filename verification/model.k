import std;
import realtime_quic from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { var s = realtime_quic::Stream { 1, 8, .. }; let pos = i / 8; let a: u8[1] = [pos as u8]; let b: u8[1] = [(i % 8) as u8];
        assert(realtime_quic::receive(s, pos, a, false)); let ok = realtime_quic::receive(s, pos, b, false);
        law(i, pos == i % 8, ok, s.high == pos + 1 && s.data[pos] == pos && s.seen[pos]); }
}
