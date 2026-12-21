namespace pixels_pyramid_core;

import std;

inline fn max_downsamples(w: i64, h: i64) -> i64 {
    var cw = w;
    var ch = h;
    var lv: i64 = 0;
    while cw >= 2 && ch >= 2 {
        cw /= 2;
        ch /= 2;
        lv += 1;
    }
    return lv;
}

inline fn box2x2(a: i64, b: i64, c: i64, d: i64) -> i64 {
    return (a + b + c + d + 2) / 4;
}
