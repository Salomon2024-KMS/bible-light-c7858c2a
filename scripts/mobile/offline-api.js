/* BIBLE LIGHT — Android offline data layer.
 * Loaded before the app: answers Cloud database reads (Bibles, books, Manuel) from the
 * JSON bundled in the APK when the phone is offline or the network fails, so the real
 * web interface works 100 % offline. Online, requests go to the Cloud as usual. */
(function () {
  var SITE = "https://bible-light.lovable.app";
  var realFetch = window.fetch.bind(window);
  var LOCAL_FIRST = ["translations", "books", "verses", "manual_books", "manual_chapters", "events", "strongs", "entity_verses", "cross_refs"];
  var cache = {};
  function load(p) {
    if (!cache[p]) cache[p] = realFetch("/data/" + p + ".json").then(function (r) { if (!r.ok) throw new Error(p); return r.json(); });
    return cache[p];
  }
  function ord(rows, order) {
    if (!order) return rows;
    var keys = order.split(",").map(function (o) { var a = o.split("."); return { k: a[0], d: a[1] === "desc" ? -1 : 1 }; });
    return rows.slice().sort(function (x, y) {
      for (var i = 0; i < keys.length; i++) { var k = keys[i].k; if (x[k] < y[k]) return -keys[i].d; if (x[k] > y[k]) return keys[i].d; }
      return 0;
    });
  }
  function like(x, pat, ci) {
    // Linear wildcard matcher (no regex) so crafted patterns can't freeze the app.
    var s = String(x || ""), p = String(pat || "");
    if (ci) { s = s.toLowerCase(); p = p.toLowerCase(); }
    var si = 0, pi = 0, star = -1, mark = 0;
    while (si < s.length) {
      if (pi < p.length && p[pi] !== "*" && p[pi] !== "%" && p[pi] === s[si]) { si++; pi++; }
      else if (pi < p.length && (p[pi] === "*" || p[pi] === "%")) { star = pi++; mark = si; }
      else if (star >= 0) { pi = star + 1; si = ++mark; }
      else return false;
    }
    while (pi < p.length && (p[pi] === "*" || p[pi] === "%")) pi++;
    return pi === p.length;
  }
  function filt(rows, q) {
    var out = rows;
    q.forEach(function (v, k) {
      if (["select", "order", "limit", "offset"].indexOf(k) >= 0) return;
      if (k === "or") {
        var parts = v.replace(/^\(|\)$/g, "").split(",").map(function (p) { var a = p.split("."); return { c: a[0], op: a[1], val: a.slice(2).join(".") }; });
        out = out.filter(function (r) { return parts.some(function (p) { return like(r[p.c], p.val, p.op === "ilike"); }); });
        return;
      }
      var neg = /^not\./.test(v); if (neg) v = v.slice(4);
      var m = /^(eq|neq|in|is|ilike|like|gt|gte|lt|lte|cs)\.(.*)$/.exec(v); if (!m) return;
      var val = m[2];
      out = out.filter(function (r) {
        var ok = test(r[k]); return neg ? !ok : ok;
      });
      function test(x) {
        if (m[1] === "gt") return x != null && +x > +val;
        if (m[1] === "gte") return x != null && +x >= +val;
        if (m[1] === "lt") return x != null && +x < +val;
        if (m[1] === "lte") return x != null && +x <= +val;
        if (m[1] === "cs") { var want = val.replace(/[{}"]/g, "").split(",").filter(Boolean); return Array.isArray(x) && want.every(function (w) { return x.map(String).indexOf(w) >= 0; }); }
        if (m[1] === "eq") return String(x) === val;
        if (m[1] === "neq") return String(x) !== val;
        if (m[1] === "is") return val === "null" ? x == null : x != null;
        if (m[1] === "ilike") return like(x, val, true);
        if (m[1] === "like") return like(x, val, false);
        if (m[1] === "in") return val.replace(/[()"]/g, "").split(",").indexOf(String(x)) >= 0;
        return true;
      }
    });
    return out;
  }
  async function rows(table, q) {
    if (table === "translations") return (await load("bibles/index")).map(function (t) { return Object.assign({ source_url: null, has_strongs: false, published: true }, t); });
    if (table === "books") return (await load("books")).books.map(function (b) {
      return Object.assign({ osis: "", name_en: b.name_fr, testament: b.num <= 39 ? "OT" : "NT" }, b);
    });
    if (table === "verses") {
      var tr = (q.get("translation_id") || "eq.ls1910").slice(3), bk = q.get("book"), ch = q.get("chapter");
      var bible = (await load("bibles/" + tr)).bible, out = [];
      var books = bk ? [bk.slice(3)] : Object.keys(bible);
      books.forEach(function (b) {
        var chs = ch ? [ch.slice(3)] : Object.keys(bible[b] || {});
        chs.forEach(function (c) {
          (bible[b] && bible[b][c] || []).forEach(function (t, i) { if (t) out.push({ translation_id: tr, book: +b, chapter: +c, verse: i + 1, text: t }); });
        });
      });
      return out;
    }
    if (table === "manual_books") return (await load("manual")).books.map(function (b) { return Object.assign({ description: null, published: true }, b); });
    if (table === "manual_chapters") return (await load("manual")).chapters.map(function (c) { return Object.assign({ id: c.book_id + "-" + c.number }, c); });
    if (table === "people" || table === "places") return (await load("encyclo"))[table].slice();
    if (table === "strongs") return (await load("strongs")).slice();
    if (table === "events") return (await load("events")).slice();
    if (table === "entity_verses") return (await load("entity_verses")).slice();
    if (table === "cross_refs") {
      var xb = q.get("book"); if (!xb) return null;
      var bk2 = xb.slice(3), xm = await load("xrefs/" + bk2), xo = [];
      Object.keys(xm).forEach(function (k) {
        var cv = k.split(":");
        xm[k].forEach(function (x) { xo.push({ book: +bk2, chapter: +cv[0], verse: +cv[1], to_book: x[0], to_chapter: x[1], to_verse: x[2], to_verse_end: x[3], votes: x[4] }); });
      });
      return xo;
    }
    return null;
  }
  function pick(r, sel) {
    if (!sel || sel === "*") return r;
    var o = {}; sel.split(",").forEach(function (k) { k = k.trim(); if (k in r) o[k] = r[k]; }); return o;
  }
  async function local(url, init) {
    var m = /\/rest\/v1\/([a-z_]+)/.exec(url.pathname); if (!m) return null;
    var data = await rows(m[1], url.searchParams); if (!data) return null;
    var q = url.searchParams;
    data = ord(filt(data, q), q.get("order"));
    var off = +(q.get("offset") || 0), lim = q.get("limit");
    var range = init && init.headers && (init.headers.get ? init.headers.get("Range") : init.headers.Range);
    if (range) { var r = range.split("-"); off = +r[0]; lim = +r[1] - off + 1; }
    data = data.slice(off, lim ? off + +lim : undefined).map(function (r) { return pick(r, q.get("select")); });
    var accept = init && init.headers && (init.headers.get ? init.headers.get("Accept") : init.headers.Accept) || "";
    var body = data;
    if (/vnd\.pgrst\.object/.test(accept)) {
      if (data.length !== 1) return new Response(JSON.stringify({ code: "PGRST116", message: "0 rows", details: "", hint: null }), { status: 406, headers: { "Content-Type": "application/json" } });
      body = data[0];
    }
    return new Response(JSON.stringify(body), { status: 200, headers: { "Content-Type": "application/json", "Content-Range": off + "-" + (off + data.length - 1) + "/*" } });
  }
  window.fetch = async function (input, init) {
    var raw = typeof input === "string" ? input : input instanceof URL ? input.href : input.url;
    var url; try { url = new URL(raw, location.href); } catch (e) { return realFetch(input, init); }
    // Online-only server features (Light AI, statistics…) live on the published site.
    if (url.origin === location.origin && (/^\/_serverFn\//.test(url.pathname) || /^\/api\//.test(url.pathname))) {
      // Windows forwards through its same-origin local host, with no embedded secrets.
      if (window.__BIBLE_LIGHT_DESKTOP__) return realFetch(input, init);
      return realFetch(SITE + url.pathname + url.search, init);
    }
    var isDb = /\/rest\/v1\//.test(url.pathname) && (!init || !init.method || init.method === "GET" || init.method === "HEAD");
    if (!isDb) return realFetch(input, init);
    // Bundled tables (Bibles, books, Manuel) are always read from the phone first: instant, no network wait.
    var tm = /\/rest\/v1\/([a-z_]+)/.exec(url.pathname);
    var meanings = tm && (tm[1] === "people" || tm[1] === "places") && /name_meaning/.test(url.searchParams.get("select") || "") && !url.searchParams.get("slug");
    if (tm && (LOCAL_FIRST.indexOf(tm[1]) >= 0 || meanings)) {
      var l0 = await local(url, init).catch(function () { return null; });
      if (l0 && (l0.status !== 200 || tm[1] !== "verses" || (await l0.clone().text()) !== "[]")) return l0;
    }
    if (!navigator.onLine) {
      var l = await local(url, init).catch(function () { return null; }); if (l) return l;
      // Online-only data (verse links, personal cloud rows): answer "nothing" instantly instead of slow network retries.
      return new Response("[]", { status: 200, headers: { "Content-Type": "application/json", "Content-Range": "*/0" } });
    }
    try {
      var res = await realFetch(input, init);
      if (!res.ok) { var l2 = await local(url, init).catch(function () { return null; }); if (l2) return l2; }
      return res;
    } catch (e) {
      var l3 = await local(url, init).catch(function () { return null; });
      if (l3) return l3;
      throw e;
    }
  };
})();
