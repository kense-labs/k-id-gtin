namespace id_gtin_core;
import std;

inline fn _k_at(b: const u8[:], i: i64) -> u8 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn _k_sub(b: const u8[:], a: i64, c: i64) -> const u8[:] {
    let lo = if a < 0 { 0 } else if a > b.len { b.len } else { a };
    let hi = if c < lo { lo } else if c > b.len { b.len } else { c };
    return b[lo..hi];
}
inline fn all_digits(s: const u8[:]) -> bool {
    for i in s.len {
        if s[i] < 48 || s[i] > 57 { return false; }
    }
    return true;
}

inline fn gs1_check_digit(body: const u8[:]) -> i64 {
    var sum: i64 = 0;
    for i in body.len {
        let from_right = body.len - 1 - i;
        let w = if (from_right & 1) == 0 { 3 } else { 1 };
        sum += w * ((body[i] - 48) as i64);
    }
    let rem = sum % 10;
    return if rem == 0 { 0 } else { 10 - rem };
}
