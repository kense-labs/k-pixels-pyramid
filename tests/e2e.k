import std;
import pixels_pyramid from "..";

fn main() {
    var p = pixels_pyramid::PyramidSpec { width: 16, height: 8, levels: 3, uniform_val: 120 };
    let r = pixels_pyramid::downsample(p);
    assert(r.ok && r.rc == 0 && r.out_w == 2 && r.out_h == 1 && r.mean_val == 120);

    var bad = pixels_pyramid::PyramidSpec { width: 16, height: 8, levels: 4, uniform_val: 120 };
    let e = pixels_pyramid::downsample(bad);
    assert(!e.ok && e.rc == 2);
    assert(pixels_pyramid::pyramid_diagnostic(e.rc) == "levels_exceed_pyramid_depth");

    var p0 = pixels_pyramid::PyramidSpec { width: 5, height: 5, levels: 0, uniform_val: 42 };
    let r2 = pixels_pyramid::downsample(p0);
    assert(r2.ok && r2.out_w == 5 && r2.out_h == 5 && r2.mean_val == 42);
    print("E2E OK");
}
