Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052671;
	b=2Ov0NWJVYF+7uVkreyG/iEdd9L3+NaptlxHAeimqV1KfsYHR8GAHkvsHJeFWZJOe5Bij
	 sN82lY75ORMUZOsvOAOmixFqTCv6zi7cK78ksLPzHsOPJ0U76lrvXqIV5E4CTKjurwIYC
	 DRLQU1ShEobSRVM2rp4MzQp0Cg4EjduFyOw1RqjZqmo2vmVi09vTs481WUmsxjmo3MqX1
	 geqwiB1MkHHFXnlv4O2n5Y967GMljJXuFMMxsOQlNuv8XGtYkkIWKE1y4KLfqs5ZTZcUe
	 8NslhSU3hf4kVd1I+KVW95YewJRm70upUyXL/fxgxurLzSDgkLPCo1N+6KpnZq0aepQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EFjyhT30gsh6v5T3eZE4deIxtl7TOoWAYeZJEHVP/Ws=;
	b=rcqX4KVoCyOcPWneuYl3RC/enSGWyntw57UEOx+yvOKOQCKM77AsM656g3HSE3GfzMni
	 bfb50jzXIsQ0V3BqTD2vKVKxyjpIAA3pIGDBmNUmUApxHRtE14updIf5w3bvPKfg9hp+x
	 OuQKbC1O4fKkbN0/akHTe7YAR0HSlgaBIf2UYCAbxbbdgSMc9nFUeYtUHMEAvFEPgAXCK
	 px5aCEnqqfVH5p4k/zGFUj1QljLUSmwFBpUb2W9Gyc2f0y64p1kLuTVHpENzNvH+Qza8w
	 O1B79uGtMmttp97gE9pVtHNxkxKXQfcyFsT8P4aa7goqAbrSWDWDUs6y1olbtnRCttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oizBN7ie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C3D606B4EB;
	Sat, 12 Dec 2026 05:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oizBN7ie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5903A1F0156C;
	Sat, 12 Dec 2026 05:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052671;
	bh=EFjyhT30gsh6v5T3eZE4deIxtl7TOoWAYeZJEHVP/Ws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oizBN7ieZm+sGsT/JXJ54ixQXhcxIYkbnKSakCxHan78as/hE//+fWsQVHl80uW5e
	 YB6Uc+xsOeOKO1VPu0JKgTFsY96F7lztGSzrW/69QG+GKgpYqVHu8gkG41QvAEAwA3
	 YlT6ATqOSxrhaazdM4zHmZy3f9o9k51+T7t+pxjwGOOEfnFfplzeesN5OUt1hLvR4h
	 d5AW6EL4LwViN+QS13Qm6HVZ5LzjbHVVHYl07FVJuWbWXTqhRwvrnllXxKqvZN6PZc
	 uzA0xpIcDdxlnb3Bd97RC3pCY2T0UWd1jhNLhYWaRKJIVL6TsiHQyAw6d6jQTsoW/J
	 GdnwEdVDiIClA==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v3 26/26] perf test: Add lazy symbol DSO data cache test
Date: Fri, 11 Dec 2026 21:17:35 -0800
Message-ID: <20261212051736.195902-27-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261212051736.195902-1-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add test__symbol_lazy_cache() to verify that lazy symbol loading caches
the symtab_type fd, reopens it cleanly after dso__data_close(), serves
cached pages even after truncating the backing file, and frees the
symtab_type page cache (while keeping the fd open) when
dso__named_symbols() runs.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/symbol-lazy.c | 108 +++++++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-lazy.c
index 08fb2fe1d8c751f3..4ba0df095521e69a 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -632,6 +632,113 @@ static int test__symbol_lazy_parity(struct test_suite *test __maybe_unused,
 	return ret;
 }
 
+/*
+ * Verify lazy symbol name loading uses the DSO data cache (keeping the fd open
+ * for symtab_type, reopening after dso__data_close(), serving cached pages
+ * after truncating the backing file, and freeing the symtab_type page cache
+ * when dso__named_symbols() runs).
+ */
+static int test__symbol_lazy_cache(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	static const size_t len[] = { 10, 20, 30 };
+	bool saved_lazy = symbol_conf.lazy_load_symbols;
+	enum dso_binary_type type;
+	struct lazy_fixture f;
+	struct symbol *sym;
+	u64 off;
+	u8 byte;
+	int ret = TEST_FAIL;
+
+	symbol_conf.lazy_load_symbols = true;
+	if (lazy_fixture__init(&f, len, ARRAY_SIZE(len)))
+		goto out;
+
+	type = dso__symtab_type(f.dso);
+	if (dso__data_is_open(f.dso, type)) {
+		pr_debug("symtab fd should not be open before lookup\n");
+		goto out_exit;
+	}
+
+	sym = dso__find_symbol_nocache(f.dso, LAZY_SYM_START);
+	if (!lazy_symbol_ok(sym, &f, 0)) {
+		pr_debug("lookup of name 0 failed\n");
+		goto out_exit;
+	}
+
+	if (!dso__data_is_open(f.dso, type)) {
+		pr_debug("symtab fd should be cached open after lookup\n");
+		goto out_exit;
+	}
+
+	if (dso__data_is_open(f.dso, DSO_BINARY_TYPE__FEDORA_DEBUGINFO)) {
+		pr_debug("unrelated binary type should not be open\n");
+		goto out_exit;
+	}
+
+	/*
+	 * Close the cached fd and verify a subsequent lookup reopens it and
+	 * resolves name 1.
+	 */
+	dso__data_close(f.dso);
+	if (dso__data_is_open(f.dso, type)) {
+		pr_debug("symtab fd should be closed after dso__data_close\n");
+		goto out_exit;
+	}
+
+	sym = dso__find_symbol_nocache(f.dso, LAZY_SYM_START + LAZY_SYM_SIZE);
+	if (!lazy_symbol_ok(sym, &f, 1)) {
+		pr_debug("lookup of name 1 failed after dso__data_close\n");
+		goto out_exit;
+	}
+	if (!dso__data_is_open(f.dso, type)) {
+		pr_debug("symtab fd should be open again after lookup\n");
+		goto out_exit;
+	}
+
+	/* Name 2 is in the same cached page and resolves even after truncate. */
+	sym = symbols__find(dso__symbols(f.dso), LAZY_SYM_START + 2 * LAZY_SYM_SIZE);
+	if (!sym || !symbol__needs_lazy_name(sym)) {
+		pr_debug("name 2 should still be lazy\n");
+		goto out_exit;
+	}
+	off = sym->name_off;
+	if (truncate(f.path, 0) < 0) {
+		pr_debug("truncate failed\n");
+		goto out_exit;
+	}
+	sym = dso__find_symbol_nocache(f.dso, LAZY_SYM_START + 2 * LAZY_SYM_SIZE);
+	if (!lazy_symbol_ok(sym, &f, 2)) {
+		pr_debug("lookup of cached name 2 failed\n");
+		goto out_exit;
+	}
+
+	/*
+	 * Before dso__named_symbols(), the cached page still serves @off even
+	 * though the backing file is truncated.  Afterwards the page cache for
+	 * symtab_type is freed (leaving the fd open), so reading @off hits EOF.
+	 */
+	if (dso__data_read_offset(f.dso, /*machine=*/NULL, type, off, &byte, 1) != 1) {
+		pr_debug("cached page should still serve offset before named_symbols\n");
+		goto out_exit;
+	}
+	dso__named_symbols(f.dso);
+	if (!dso__data_is_open(f.dso, type)) {
+		pr_debug("symtab fd should remain open after dso__named_symbols\n");
+		goto out_exit;
+	}
+	if (dso__data_read_offset(f.dso, /*machine=*/NULL, type, off, &byte, 1) != 0) {
+		pr_debug("symtab page cache should be freed after dso__named_symbols\n");
+		goto out_exit;
+	}
+	ret = TEST_OK;
+out_exit:
+	lazy_fixture__exit(&f);
+out:
+	symbol_conf.lazy_load_symbols = saved_lazy;
+	return ret;
+}
+
 #endif
 
 static struct test_case tests__symbol_lazy[] = {
@@ -641,6 +748,7 @@ static struct test_case tests__symbol_lazy[] = {
 	TEST_CASE("Lazy symbol names loaded concurrently", symbol_lazy_race),
 	TEST_CASE("Lazy and eager symbol parity", symbol_lazy_parity),
 	TEST_CASE("Lazy symbol names after a failed open", symbol_lazy_open_failed),
+	TEST_CASE("Lazy symbol names use DSO data cache", symbol_lazy_cache),
 #endif
 	{ .name = NULL, }
 };
-- 
2.56.1.987.g2ec0ab4260-goog

