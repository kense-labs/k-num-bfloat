import std;
import num_bfloat from "..";
import binary;
fn main() {
    var out = num_bfloat::BFloat { .. };
    for i in 65536 {
        let f = num_bfloat::from_bfloat(i as u16);
        assert(binary::bits_of_f32(f) == i * 65536 && num_bfloat::to_bfloat(f, true, out) == 0 && out.bits == i && !out.inexact);
    }
    assert(num_bfloat::to_bfloat(1.00390625, false, out) == 0 && out.bits == 16256 && out.inexact);
    assert(num_bfloat::bfloat_diagnostic(num_bfloat::to_bfloat(binary::f32_of_bits(2139095039), false, out)) == "overflow" && out.bits == 16256);
    assert(num_bfloat::to_bfloat(binary::f32_of_bits(1), true, out) == 2 && out.bits == 16256);
    var b = num_bfloat::BFloat { .. }; assert(num_bfloat::to_bfloat(binary::f32_of_bits(2139095041), false, b) == 0 && b.bits == 32704 && b.inexact);
    assert(num_bfloat::to_bfloat(-0.0, true, b) == 0 && b.bits == 32768 && out.bits == 16256);
    print("E2E OK");
}
