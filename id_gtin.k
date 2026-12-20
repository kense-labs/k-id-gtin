namespace id_gtin;
import std;
import .internal.id_gtin_core;

struct GtinInfo {
    format_len:  i64 = 0,
    check_digit: i64 = 0,
}

fn gtin_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported gtin length or non-digit"; }
    return "gtin check digit mismatch";
}

fn valid_gtin(code: const u8[:], info: GtinInfo&) -> i64 {
    info = GtinInfo { .. };
    let n = code.len;
    if n != 8 && n != 12 && n != 13 && n != 14 {
        return 1;
    }
    if !id_gtin_core::all_digits(code) { return 1; }
    let expected = id_gtin_core::gs1_check_digit(code[0..n - 1]);
    let actual = (code[n - 1] - 48) as i64;
    if expected != actual {
        return 2;
    }
    info = GtinInfo { format_len: n, check_digit: actual };
    return 0;
}
