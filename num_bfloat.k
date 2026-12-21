namespace num_bfloat;
import std;
import binary;
struct BFloat { bits: u16 = 0, inexact: bool = false }
inline fn bfloat_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "overflow"; } return "inexact"; }
inline fn to_bfloat(x: f32, exact: bool, out: BFloat&) -> i64 {
    let raw: i64 = binary::bits_of_f32(x); var top = raw >> 16; let tail = raw & 65535;
    if (top & 32640) == 32640 {
        if tail != 0 && (top & 127) == 0 { top |= 64; }
    } else {
        if tail > 32768 || (tail == 32768 && (top & 1) != 0) { top += 1; }
        if (top & 32767) == 32640 { return 1; }
    }
    if exact && tail != 0 { return 2; }
    out.bits = top as u16; out.inexact = tail != 0; return 0;
}
inline fn from_bfloat(bits: u16) -> f32 { return binary::f32_of_bits((bits as u32) << 16); }
