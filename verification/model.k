import std;
import id_gtin from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for i in 0..16 {
        var s: const u8[:] = "";
        var want = true;
        var exp_len: i64 = 8;
        if i == 0 { s = "96385074"; exp_len = 8; }
        else if i == 1 { s = "00000000"; exp_len = 8; }
        else if i == 2 { s = "036000291452"; exp_len = 12; }
        else if i == 3 { s = "012345678905"; exp_len = 12; }
        else if i == 4 { s = "4006381333931"; exp_len = 13; }
        else if i == 5 { s = "9780306406157"; exp_len = 13; }
        else if i == 6 { s = "00012345600012"; exp_len = 14; }
        else if i == 7 { s = "10012345678902"; exp_len = 14; }
        else if i == 8 { s = "96385073"; want = false; }
        else if i == 9 { s = "036000291453"; want = false; }
        else if i == 10 { s = "4006381333932"; want = false; }
        else if i == 11 { s = "00012345600019"; want = false; }
        else if i == 12 { s = "1234567"; want = false; }
        else if i == 13 { s = "123456789"; want = false; }
        else if i == 14 { s = "9638507x"; want = false; }
        else { s = ""; want = false; }

        var info = id_gtin::GtinInfo { .. };
        let rc = id_gtin::valid_gtin(s, info);
        var ok = true;
        if want {
            if rc != 0 || info.format_len != exp_len { ok = false; }
        } else {
            if rc == 0 || info.format_len != 0 { ok = false; }
        }
        law(k, want, rc == 0, ok);
        k += 1;
    }
    var g14: u8[>..] = [];
    let rc14 = id_gtin::to_gtin14("96385074", g14);
    let post14 = rc14 == 0 && id_gtin::is_valid_gtin(g14[..])
        && id_gtin::compute_check_digit("9638507") == 4
        && id_gtin::gtin_type_name(14) == "GTIN-14";
    law(k, true, rc14 == 0, post14);
}
