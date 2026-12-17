Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549439;
	b=ymLSPvqAsGzjrd2EuOzqWjn/c3kKUQ5lL86tHJ9o7z/YRG0W7AIuLsVG+LieOXEjGYP9
	 OLSYEwviIil3tONyTKxscLXi1m+ASlB0duzOVsTKkcVsh+GBZ8yKTdZ82DYXTWGquhN/m
	 RbVczGi/Oq7IhJUmRF27CU6exCuiWpUbo/ux0Nf7kQJfbNRM+xrl7vuS8d/e9YFmNEic9
	 ag9fZ0B8tqMsOoAhq7ZYRBEeA7wmGljaNGxxqHg//Lx/VdvsNz/XY/HHQUZZI9TRkX9D2
	 I9QkXDz8hQp/GmlaeS+Zt+u8LBjIFb8souTTA+vLuqtWK/gY/QwPxeShSDio3W4xZVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AAADm4cmv40Z94hbout+5REY/2ZGCOcJpMSRKEIXbdA=;
	b=KPhsrbyu+kk0nnk12vbufTHw1bKKAZ+6iafpi6bg2p6bdIYSvcWZ3ZyfbSlHWj5f582k
	 yDtt98u53WJfAPpKlBz05K4sswZv3/hRn49nsvQsaRL9YnjTMpqkkkLyB3OrcqMLpSE+3
	 WPq0ne/WCN21yXcRTh9bPLjhi4I3cxD5IIsI3etyxArTn8KkceM8kdCQsyvmevwrBqNrH
	 P8WSbP7W1f8t1AIp2DgcgL88LzLnDSxps+dvCK3aTyb1EXXk7SQNGXsDUQ/AVas1PTQ2i
	 XNLghudnStvM6LoeGahjxG9IE5zIAAW8eYj3BtPLxpD020RHJyN8PHqeXsHUjVpY09Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="no/p3iFQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BD960A5BCF;
	Thu, 17 Dec 2026 23:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=no/p3iFQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3821F00AF3;
	Thu, 17 Dec 2026 23:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549439;
	bh=AAADm4cmv40Z94hbout+5REY/2ZGCOcJpMSRKEIXbdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=no/p3iFQ59WLlhGywKr/aXkULiDMTpYRD28ZYOiVS22q1irEMttfHi1zRRcvAzyh/
	 Soq+xR6aCx77gqb1aMLwNAAwkjDyH8ITMxcIR8AQd3gkS3rKNF9QnnAGu/SobpR07g
	 DDoY2JVtsRQXaG54VnYQL79kEoyGT4aEUTASTMXvSpof/j8uQbNKq/BWfhCWhurd03
	 X/0N6nPuWvFS4UUlK4BAy5ThnvKyoD/jllxZE+ja8gfiQZWvL2CfXZitSiW4U4UbBQ
	 5UegWvUMEzsRlN7p6CwVsx+pfuljuBPl/eD8y1hFsBB0b0np1SM03lH2ekrmWRqO0b
	 oVbi7SLoI+YiA==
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
Subject: [PATCH v8 19/19] perf test: Add lazy symbol DSO data cache test
Date: Thu, 17 Dec 2026 15:17:03 -0800
Message-ID: <20261217231703.1736290-20-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261217231703.1736290-1-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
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
cached pages even after truncating the backing file, and keeps the fd
open when dso__named_symbols() runs.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/symbol-lazy.c | 107 +++++++++++++++++++++++++++++++++
 1 file changed, 107 insertions(+)

diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-lazy.c
index f0671cfce36953cb..81bcd85b8dc87f96 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -742,6 +742,112 @@ static int test__symbol_lazy_bulk_read(struct test_suite *test __maybe_unused,
 	return ret;
 }
 
+/*
+ * Verify lazy symbol name loading uses the DSO data cache (keeping the fd open
+ * for symtab_type, reopening after dso__data_close(), serving cached pages
+ * after truncating the backing file, and keeping the fd open when
+ * dso__named_symbols() runs).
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
+	 * Verify the cached page still serves @off even though the backing
+	 * file is truncated, and that dso__named_symbols() keeps the fd open.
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
+	if (dso__data_read_offset(f.dso, /*machine=*/NULL, type, off, &byte, 1) != 1) {
+		pr_debug("cached page should remain accessible after dso__named_symbols\n");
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
@@ -752,6 +858,7 @@ static struct test_case tests__symbol_lazy[] = {
 	TEST_CASE("Lazy and eager symbol parity", symbol_lazy_parity),
 	TEST_CASE("Lazy symbol names after a failed open", symbol_lazy_open_failed),
 	TEST_CASE("Lazy symbol bulk read", symbol_lazy_bulk_read),
+	TEST_CASE("Lazy symbol names use DSO data cache", symbol_lazy_cache),
 #endif
 	{ .name = NULL, }
 };
-- 
2.98.0.rc1.299.g237ac43ce3-goog

