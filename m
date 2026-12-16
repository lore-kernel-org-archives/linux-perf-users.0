Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455055;
	b=JYiaCsBiIWNz7HFITUEpv0nHOKThFON7DXy2+mV138nOhtM5wA+ao7NFZY09odQIPoJf
	 zOf1QvFkOCLiXABmJ+nY+DA2sL7K+0wVx/OUYDJDmULQQyKWyyGgHTF4vApnuHpGjzOm7
	 8oAKfir5jAK31/cxvrsP/iTgqfvX/PKkgU/oeZsazncZZYR8kRNkPjHGXRLBgEkbxvhFZ
	 FzfH7TLSwoSnW+sKIVrMMpNYgioUwpjytVvRqZG4L3Y7ro33EIsMpUFcJ9CBQ92l7AlAL
	 IVTTMn8txm1WxEBoTLHr7up8/EiHps/LgiJLdUkeOg+TW7Nwk2zYS/BRSbn7X7n55Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mbTPA4U1PNFK6dr5FJ+CVLA+eRMBnTLlvVXf5V2HdEA=;
	b=SyoSQdyGgnv/KI8vLg/UE+4aYM8q8ZnhASdLRMmwqx9UbLDEfh7bOyj1g/jRP8UNgRgA
	 yKdv3L81IAa/9CcvEGAWPvlgF/2W2TL8H86x0jv6YfRrZhgSXzFacb9az6x+eVR1Kd+gN
	 G5+a0BOL6neyUiR7t4Ijxe6MeMAFjGWw8Zxctq5hyMWEWywM43XLguO8xi12HU6EFzHlc
	 WsmzBoIWBvX/1x28UICcewDOxGyustQbHwXI0l0KpYcUGIEsxTFdoae6uduZf/SXydo0w
	 Q5ekMDrtF6aC2qt9Jcwysnr9VEPOeQ5RAI0JT9czGhynY6fC9rAq2+KHb961bP6/sJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ER7gLT9v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E116077026;
	Wed, 16 Dec 2026 21:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ER7gLT9v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 112931F01562;
	Wed, 16 Dec 2026 21:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455055;
	bh=mbTPA4U1PNFK6dr5FJ+CVLA+eRMBnTLlvVXf5V2HdEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ER7gLT9viO6xVnKnQpV9Je5tawN9RR40c7+QMoM5P92xIRPnoEJIScu6j2l7MTXfg
	 zP+r3EZv7ZzGQ49VSM8n+XC2p0UIn8KiqOmCghIP0tpE1oOxpJqgoyvMt6AoiTe2hh
	 22NfnvsgADV9//PKygRPiDFmPJfb+DQ2dRM2BnrfPzm57tZR3/cpCw40udDNxBLlAT
	 4veCuBZC5x0rXDk1ZGQyYczIxp1x7nDxIB7ldmAHKyWh4du9FM+cjHbInnRLWs6Hop
	 9VIwSWtCXYOjCDUB4VMEYRanbZP2/MswNUZUDjuitzmaPL0Z4cFNFZxyH32YuvXB45
	 CGx5g6mMLgFsw==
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
Subject: [PATCH v7 29/29] perf test: Add lazy symbol DSO data cache test
Date: Wed, 16 Dec 2026 13:03:57 -0800
Message-ID: <20261216210357.1287996-30-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216210357.1287996-1-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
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
index 820b455a6703cb83..1aa59d299f26b58d 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -736,6 +736,113 @@ static int test__symbol_lazy_bulk_read(struct test_suite *test __maybe_unused,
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
@@ -746,6 +853,7 @@ static struct test_case tests__symbol_lazy[] = {
 	TEST_CASE("Lazy and eager symbol parity", symbol_lazy_parity),
 	TEST_CASE("Lazy symbol names after a failed open", symbol_lazy_open_failed),
 	TEST_CASE("Lazy symbol bulk read", symbol_lazy_bulk_read),
+	TEST_CASE("Lazy symbol names use DSO data cache", symbol_lazy_cache),
 #endif
 	{ .name = NULL, }
 };
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

