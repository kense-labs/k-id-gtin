import std;
import id_gtin from "..";

fn main() {
    var info = id_gtin::GtinInfo { .. };
    // 01: valid GTIN-8, GTIN-12, GTIN-13, GTIN-14
    assert(id_gtin::valid_gtin("96385074", info) == 0 && info.format_len == 8 && info.check_digit == 4);
    assert(id_gtin::valid_gtin("036000291452", info) == 0 && info.format_len == 12);
    assert(id_gtin::valid_gtin("4006381333931", info) == 0 && info.format_len == 13);
    assert(id_gtin::valid_gtin("00012345600012", info) == 0 && info.format_len == 14);

    // 02: bad check digit & unsupported length diagnostics
    let rc_chk = id_gtin::valid_gtin("96385075", info);
    assert(rc_chk == 2 && id_gtin::gtin_diagnostic(rc_chk) == "gtin check digit mismatch");
    let rc_len = id_gtin::valid_gtin("1234567890", info);
    assert(rc_len == 1 && id_gtin::gtin_diagnostic(rc_len) == "unsupported gtin length or non-digit");

    // 03: non-digit rejected
    assert(id_gtin::valid_gtin("9638507a", info) == 1);
    print("E2E OK");
}
