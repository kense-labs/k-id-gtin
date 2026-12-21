namespace id_gtin;
import std;
import .internal.id_gtin_core;

struct GtinInfo {
    format_len:  i64 = 0,
    check_digit: i64 = 0,
}

inline fn gtin_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported gtin length or non-digit"; }
    return "gtin check digit mismatch";
}

inline fn gtin_type_name(format_len: i64) -> const u8[:] {
    if format_len == 8 { return "GTIN-8"; }
    if format_len == 12 { return "GTIN-12"; }
    if format_len == 13 { return "GTIN-13"; }
    if format_len == 14 { return "GTIN-14"; }
    return "unknown";
}

inline fn compute_check_digit(body: const u8[:]) -> i64 {
    let n = body.len;
    if n != 7 && n != 11 && n != 12 && n != 13 { return -1; }
    return id_gtin_core::gs1_check_digit_checked(body);
}

inline fn valid_gtin(code: const u8[:], info: GtinInfo&) -> i64 {
    info = GtinInfo { .. };
    let n = code.len;
    if n != 8 && n != 12 && n != 13 && n != 14 {
        return 1;
    }
    let last = code[n - 1];
    if last < 48 || last > 57 { return 1; }
    let expected = id_gtin_core::gs1_check_digit_checked(code[0 .. n - 1]);
    if expected < 0 { return 1; }
    let actual = (last - 48) as i64;
    if expected != actual {
        return 2;
    }
    info = GtinInfo { format_len: n, check_digit: actual };
    return 0;
}

inline fn is_valid_gtin(code: const u8[:]) -> bool {
    var info = GtinInfo { .. };
    return valid_gtin(code, info) == 0;
}

inline fn to_gtin14(code: const u8[:], out: u8[>..]&) -> i64 {
    var info = GtinInfo { .. };
    let rc = valid_gtin(code, info);
    if rc != 0 { return rc; }
    let zeros = 14 - code.len;
    for _ in 0..zeros { out.push(48); }
    for i in 0..code.len { out.push(code[i]); }
    return 0;
}
