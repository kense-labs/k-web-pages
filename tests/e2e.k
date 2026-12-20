import std;
import web_pages from "..";

fn main() {
    // 01: traverse 25 items with limit=10
    let p1 = web_pages::page_after(25, 0, 10, 50);
    assert(p1.ok && p1.count == 10 && !p1.has_prev && p1.has_next && p1.next_cursor == 10);
    let p2 = web_pages::page_after(25, 20, 10, 50);
    assert(p2.ok && p2.count == 5 && p2.has_prev && !p2.has_next && p2.next_cursor == -1);
    let p_empty = web_pages::page_after(0, 0, 10, 50);
    assert(p_empty.ok && p_empty.count == 0 && !p_empty.has_next);

    // 02: diagnostics for bad limit, negative offset, cursor past end
    let e1 = web_pages::page_after(25, 0, 51, 50);
    assert(!e1.ok && e1.rc == 1 && web_pages::pages_diagnostic(e1.rc) == "invalid_page_limit");
    let e2 = web_pages::page_after(25, -1, 10, 50);
    assert(!e2.ok && e2.rc == 2 && web_pages::pages_diagnostic(e2.rc) == "negative_total_or_cursor");
    let e3 = web_pages::page_after(25, 26, 10, 50);
    assert(!e3.ok && e3.rc == 3 && web_pages::pages_diagnostic(e3.rc) == "cursor_past_end");

    // 03: exact end cursor (offset == total) returns empty terminal page
    let p_end = web_pages::page_after(25, 25, 10, 50);
    assert(p_end.ok && p_end.count == 0 && !p_end.has_next);
    // diagnostic coverage
    assert(web_pages::pages_diagnostic(0) == "ok");
    assert(web_pages::pages_diagnostic(1) == "invalid_page_limit");
    assert(web_pages::pages_diagnostic(2) == "negative_total_or_cursor");
    assert(web_pages::pages_diagnostic(3) == "cursor_past_end");
    assert(web_pages::pages_diagnostic(99) == "unknown_pages_error");
    assert(web_pages::pages_diagnostic(-1) == "unknown_pages_error");
    print("E2E OK");
}
