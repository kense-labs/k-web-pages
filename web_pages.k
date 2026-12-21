namespace web_pages;
import std;
import .internal.web_pages_core;

struct PageSlice {
    ok:          bool = false,
    rc:          i64  = 0,
    start:       i64  = 0,
    count:       i64  = 0,
    has_prev:    bool = false,
    has_next:    bool = false,
    next_cursor: i64  = -1,
}

inline fn pages_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_page_limit"; }
    if rc == 2 { return "negative_total_or_cursor"; }
    if rc == 3 { return "cursor_past_end"; }
    return "unknown_pages_error";
}

inline fn page_after(total: i64, offset: i64, limit: i64, max_limit: i64) -> PageSlice {
    if max_limit < 1 || limit < 1 || limit > max_limit {
        return PageSlice { ok: false, rc: 1, .. };
    }
    if total < 0 || offset < 0 {
        return PageSlice { ok: false, rc: 2, .. };
    }
    if offset > total {
        return PageSlice { ok: false, rc: 3, .. };
    }
    let rem = total - offset;
    let take = web_pages_core::min_i64(rem, limit);
    let has_next = offset + take < total;
    return PageSlice {
        ok:          true,
        rc:          0,
        start:       offset,
        count:       take,
        has_prev:    offset > 0,
        has_next:    has_next,
        next_cursor: if has_next { offset + take } else { -1 },
    };
}
