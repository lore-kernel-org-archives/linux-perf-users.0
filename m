Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597265;
	b=Uzbk+tBEHrwGlG4NBDcGAuw47xVuncX+93WOD3pDxWWn3TmP+b15KNKLH/s8FrxlhX4P
	 enz67o9d9KpmgOym2bI3MPIgghWWjmaYqPzWu0mHi+GBbmWdQpP5MBLHWLo/bJ6B+f7jL
	 IC7EoLznBd9Iyx4Y4CLRhbIYK+xguEoDu0JLEhSdatL7nhPlF43U1bKsAA/t4lUEA4BUH
	 vzGnx2blk39trHLwKiqvyg+ImYK2h54GVVt4sO+z82hapmUeoCoenKVsLsDP9nWGQLLmg
	 Q4C8M9qzl26DbeSs0muqQ33N8gE+fMS/78d9TCMnz7oxrYQE5Vs3x0nPsW/tnZT2Pyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=igFW5LIFmyaHLLp8LXsroJ/zCy/FXVbDToFBDStGZe4=;
	b=sf9PQR6i5YjUn+WOFJzSXavhkLVBOL7BXG49Ti7nLpXgNtQzgPFeCAxwPAymsHL+XimC
	 B1XVs/vW+lt3AyjxoJna7o14VyQNxqSUb4Pzciu+nlPeyWRlDIwsMJ2BUARnO/4RwjSL1
	 +CLhOW5txHSwu0T+dlRV96jnDSKKEVewf8KSpL1fojk4YGxF8E52teTKCq6h9Y35uPJff
	 WA79JClHpHyrsfmiRNpuF0pYY9D8q2uF5Tld0SxOG5/ev+AHjV//LtTJZQi2ZkndLUm6f
	 q0TdaVEQP4x1GXd/mL4MJiERxvbb5hif1gnHoELXt6/MRpI1ZTeVcMWLOwRVN17FX/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuGQjBK3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E478760A2623;
	Sun,  6 Dec 2026 22:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuGQjBK3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E5611F00AC3;
	Sun,  6 Dec 2026 22:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597264;
	bh=igFW5LIFmyaHLLp8LXsroJ/zCy/FXVbDToFBDStGZe4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kuGQjBK3Sat9iLKX14AmdCqB7L/pnUD9qAZD2uCrihmb5+Kt7cvQ/13uzkeLxdp5+
	 uZm/nvZlrHlLdQ/OPVousgQX6EJI0+sWxSlTlC/bCD7IJ0W5L3UKvxkcPn9FKRSJLF
	 2N6KQ1aqKHMVqqKE1ahULNky71Ri6Eot0wDQKy20xmWNsIHrrcx3u9f6Ej0G3VmZTs
	 kghAe94/EGSP7eJjjrp5S5dqK9jhCgK/9xiv+xOynUF6BZKFpMlOmXQPggP2r0fwZt
	 /AI2qNO8PGR+wLGezVPzsWF3YF72hGg3uIJTl5uIQEosiPjlfryZHv4jJopMkVuFzK
	 gheft0nbEVPgA==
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
Subject: [PATCH v1 21/21] perf test: Add lazy symbol DSO data cache test
Date: Sun,  6 Dec 2026 14:47:31 -0800
Message-ID: <20261206224731.3306351-22-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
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

Add test__symbol_lazy_cache() to verify that lazy symbol loading keeps
the symtab_type fd open in the DSO data cache, leaves other binary types
closed, reopens after dso__data_close(), and serves cached pages.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/symbol-lazy.c | 74 ++++++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-lazy.c
index 08fb2fe1d8c751f3..60ea3987251c8a2e 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -632,6 +632,79 @@ static int test__symbol_lazy_parity(struct test_suite *test __maybe_unused,
 	return ret;
 }
 
+/*
+ * Verify lazy symbol name loading uses the DSO data cache (keeping the fd open
+ * for symtab_type and serving cached pages after closing/unlinking).
+ */
+static int test__symbol_lazy_cache(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	static const size_t len[] = { 10, 20, 30 };
+	bool saved_lazy = symbol_conf.lazy_load_symbols;
+	struct lazy_fixture f;
+	struct symbol *sym;
+	int ret = TEST_FAIL;
+
+	symbol_conf.lazy_load_symbols = true;
+	if (lazy_fixture__init(&f, len, ARRAY_SIZE(len)))
+		goto out;
+
+	if (dso__data_is_open(f.dso, dso__symtab_type(f.dso))) {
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
+	if (!dso__data_is_open(f.dso, dso__symtab_type(f.dso))) {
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
+	if (dso__data_is_open(f.dso, dso__symtab_type(f.dso))) {
+		pr_debug("symtab fd should be closed after dso__data_close\n");
+		goto out_exit;
+	}
+
+	sym = dso__find_symbol_nocache(f.dso, LAZY_SYM_START + LAZY_SYM_SIZE);
+	if (!lazy_symbol_ok(sym, &f, 1)) {
+		pr_debug("lookup of name 1 failed after dso__data_close\n");
+		goto out_exit;
+	}
+	if (!dso__data_is_open(f.dso, dso__symtab_type(f.dso))) {
+		pr_debug("symtab fd should be open again after lookup\n");
+		goto out_exit;
+	}
+
+	/* Name 2 is in the same cached page and resolves even after unlink. */
+	unlink(f.path);
+	sym = dso__find_symbol_nocache(f.dso, LAZY_SYM_START + 2 * LAZY_SYM_SIZE);
+	if (!lazy_symbol_ok(sym, &f, 2)) {
+		pr_debug("lookup of cached name 2 failed\n");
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
@@ -641,6 +714,7 @@ static struct test_case tests__symbol_lazy[] = {
 	TEST_CASE("Lazy symbol names loaded concurrently", symbol_lazy_race),
 	TEST_CASE("Lazy and eager symbol parity", symbol_lazy_parity),
 	TEST_CASE("Lazy symbol names after a failed open", symbol_lazy_open_failed),
+	TEST_CASE("Lazy symbol names use DSO data cache", symbol_lazy_cache),
 #endif
 	{ .name = NULL, }
 };
-- 
2.56.1.987.g2ec0ab4260-goog

