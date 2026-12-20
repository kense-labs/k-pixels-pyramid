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
    assert(pixels_pyramid::pyramid_diagnostic(0) == "ok");
    assert(pixels_pyramid::pyramid_diagnostic(1) == "invalid_source_dimensions");
    assert(pixels_pyramid::pyramid_diagnostic(2) == "levels_exceed_pyramid_depth");
    assert(pixels_pyramid::pyramid_diagnostic(99) == "unknown_error");
    var cov_s_1 = pixels_pyramid::PyramidSpec { width: 0, height: 8, levels: 3, uniform_val: 120 };
    let cov_r_1 = pixels_pyramid::downsample(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
