namespace id_gtin_core;
import std;

inline fn gs1_check_digit_checked(body: const u8[:]) -> i64 {
    let n = body.len;
    var sum: i64 = 0;
    for i in 0..n {
        let b = body[i];
        if b < 48 || b > 57 { return -1; }
        let from_right = n - 1 - i;
        let v = (b - 48) as i64;
        sum += if (from_right & 1) == 0 { 3 * v } else { v };
    }
    let rem = sum % 10;
    return if rem == 0 { 0 } else { 10 - rem };
}
