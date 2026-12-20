namespace id_gtin_core;
import std;

fn all_digits(s: const u8[:]) -> bool {
    for i in s.len {
        if s[i] < 48 || s[i] > 57 { return false; }
    }
    return true;
}

fn gs1_check_digit(body: const u8[:]) -> i64 {
    var sum: i64 = 0;
    for i in body.len {
        let from_right = body.len - 1 - i;
        let w = if (from_right & 1) == 0 { 3 } else { 1 };
        sum += w * ((body[i] - 48) as i64);
    }
    let rem = sum % 10;
    return if rem == 0 { 0 } else { 10 - rem };
}
