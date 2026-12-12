import std;
import realtime_quic from "..";

fn main() {
    var s = realtime_quic::Stream { 0, 0, .. }; assert(realtime_quic::open_stream(4, 6, s));
    let late: u8[7] = [15, 4, 3, 3, 100, 101, 102]; let early: u8[6] = [10, 4, 3, 97, 98, 99];
    assert(realtime_quic::frame(s, late) && s.ready == 0 && realtime_quic::frame(s, late) && realtime_quic::frame(s, early) && s.ready == s.final_size && s.data[..6] == "abcdef");
    assert(!realtime_quic::receive(s, 6, "x", false) && !realtime_quic::receive(s, 1, "z", false));
    print("E2E OK");
}
