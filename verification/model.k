import std;
import pixels_pyramid from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let dims: i64[2] = [4, 8];
    for di in 0..2 {
        for lv in -1..5 {
            let d = dims[di];
            var p = pixels_pyramid::PyramidSpec { width: d, height: 4, levels: lv, uniform_val: 80 };
            let res = pixels_pyramid::downsample(p);
            let exp = lv >= 0 && lv <= 2;
            let post = if exp {
                res.rc == 0 && res.out_w >= 1 && res.out_h >= 1 && res.mean_val == 80
            } else {
                res.rc > 0 && res.out_w == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
