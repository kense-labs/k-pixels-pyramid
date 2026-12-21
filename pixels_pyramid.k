namespace pixels_pyramid;

import std;
import .internal.pixels_pyramid_core;

struct PyramidSpec {
    width:       i64 = 8,
    height:      i64 = 8,
    levels:      i64 = 1,
    uniform_val: i64 = 100,
}

struct PyramidResult {
    ok:       bool = false,
    rc:       i64  = 0,
    out_w:    i64  = 0,
    out_h:    i64  = 0,
    mean_val: i64  = 0,
}

inline fn pyramid_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_source_dimensions"; }
    if rc == 2 { return "levels_exceed_pyramid_depth"; }
    return "unknown_error";
}

inline fn downsample(req: PyramidSpec&) -> PyramidResult {
    if req.width <= 0 || req.height <= 0 || req.width > 16384 || req.height > 16384 {
        return PyramidResult { ok: false, rc: 1, .. };
    }
    let max_lv = pixels_pyramid_core::max_downsamples(req.width, req.height);
    if req.levels < 0 || req.levels > max_lv {
        return PyramidResult { ok: false, rc: 2, .. };
    }
    var cw = req.width;
    var ch = req.height;
    var mv = req.uniform_val;
    for _ in 0..req.levels {
        cw /= 2;
        ch /= 2;
        mv = pixels_pyramid_core::box2x2(mv, mv, mv, mv);
    }
    return PyramidResult { ok: true, rc: 0, out_w: cw, out_h: ch, mean_val: mv };
}
