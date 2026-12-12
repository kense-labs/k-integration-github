import std;
import integration_github from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { var s = str("["); for j in i % 8 { if j > 0 { s.push(44); } format(s, "{\"id\":", j + 1, ",\"full_name\":\"x/y\"}"); } s.push(93);
        var out: u8[>..] = []; let ok = integration_github::parse_page(s, i / 8, out); law(i, i % 8 <= i / 8, ok, if ok { out.len == 4 * (i % 8) } else { out.len == 0 }); }
}
