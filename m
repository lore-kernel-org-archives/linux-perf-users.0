Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549438;
	b=BEp45HXmOGuoGwseZuYeaSHTp3CsP5PaAy+YUc/ZtVchVLV5rFS1MN6Kw1/XM0jExE/q
	 k0zo6p1L1RYBB4tTElfiwyUo3KhILEik7a7AtAU9209VQ7Fk1SYhAondwmOD/bAhuiafG
	 FBqoV2pHCUe0uCOoZtapsiUHsbdRDNPaByDreBLlIi3mWIru/tQoyEpddzdH9Ww0wN2UA
	 OeNXWnZ28c5PB51h6fSfPwkRIxqbHz1j1qqhFpkS/VOtrvcfEJMGkjP5SIW+nji4iAt7E
	 8qFKqbiHltgtpFheES81At3a0m4/YAfLYuhs5M9PJTWdW3EjmJhHSim0DSq2xBDaAXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pWVU2zXJLdQ+KYkjfSabjEKsXOJxccj70r8oIiaIOJA=;
	b=DDplCHzeiCLsDb2ETAsiYfscbKBJoeQkoXT9SwHdVt1CX+IwEbYe+vPH+lXDK6LgIGcy
	 GaAJswuRSw+LyZEjq70Y3bFRlf08x0Z79y5fLz6bXq2fZO2BdyRLAixftq/VFs1BJKeEm
	 fQwIpy8QyGOxY+X0373Sgy6CHISErBRriviHaxqmYhu4Pas+felL+oOn88sZL/MkOfD0m
	 d1jEzwh4R/c6nKIDEwmH1TgqDmREl3FL9Qk635dQg2f2Nx+RxGY4Jal4Y7wwIRcq/JKqK
	 +gR380DS6oUuG+gf3OQDgrkA+dFtU+krqg8naiY/mAoCONQfJvG8mVZ2La9giQPY9uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAk76U+b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8EE606A6A1;
	Thu, 17 Dec 2026 23:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAk76U+b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F1171F000DB;
	Thu, 17 Dec 2026 23:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549437;
	bh=pWVU2zXJLdQ+KYkjfSabjEKsXOJxccj70r8oIiaIOJA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CAk76U+bX05H7VEAxxz0iQKvotw8uGLDGphkC7X/P+dWwkLY5Sc8kDU8EdJQrGNHS
	 l5TQn1oGMi2yvDW4altHBBAxAMVXNxSl66n6Ia6cnAGm5kQPMW5I0raPlAvlxqGWP2
	 90sk7xiMlCGwfgEYN57CPvuZvUafWD1U3v17+vzULFB6GE3gZryIZ/LRwUotHeOTH1
	 bTQO80BJpKisIZ6h0kN8d4Z6GxtRz54nXH+swvN+j3DITgtxDJw95aqDbDVjv+eVep
	 0Xb6YewiQMcV1wgpPab5BM0xgd9KDzs+JTKFUi2WVtNxDK3IPypLiWr4TiHIzT3vnz
	 NvjqTKxo9Jo6w==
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
Subject: [PATCH v8 16/19] perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed test
Date: Thu, 17 Dec 2026 15:17:00 -0800
Message-ID: <20261217231703.1736290-17-namhyung@kernel.org>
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

Lower RLIMIT_NOFILE before the first lazy symbol lookup in
test__symbol_lazy_open_failed(), so the failure is exercised cleanly
even when subsequent lookups keep the DSO data fd and page cached.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/symbol-lazy.c | 48 +++++++++++++++++++++++++++++-----
 1 file changed, 41 insertions(+), 7 deletions(-)

diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-lazy.c
index cfedfaf8f41b604c..f0671cfce36953cb 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -306,8 +306,7 @@ static int test__symbol_lazy_open_failed(struct test_suite *test __maybe_unused,
 	symbol_conf.lazy_load_symbols = true;
 	if (lazy_fixture__init(&f, len, ARRAY_SIZE(len)))
 		goto out;
-	sym = dso__find_symbol_nocache(f.dso, LAZY_SYM_START);
-	if (!lazy_symbol_ok(sym, &f, 0) || getrlimit(RLIMIT_NOFILE, &saved_limit))
+	if (getrlimit(RLIMIT_NOFILE, &saved_limit))
 		goto out_exit;
 	/* Lower the limit to the lowest free file descriptor, so open() fails. */
 	fd = open("/dev/null", O_RDONLY);
@@ -318,18 +317,53 @@ static int test__symbol_lazy_open_failed(struct test_suite *test __maybe_unused,
 	limit.rlim_cur = fd;
 	if (setrlimit(RLIMIT_NOFILE, &limit))
 		goto out_exit;
-	sym = dso__find_symbol_nocache(f.dso, LAZY_SYM_START + LAZY_SYM_SIZE);
+	sym = dso__find_symbol_nocache(f.dso, LAZY_SYM_START);
 	if (setrlimit(RLIMIT_NOFILE, &saved_limit))
 		goto out_exit;
 	if (sym) {
-		pr_debug("name 1 read while no file could be opened: %s\n", sym->name);
+		pr_debug("name 0 read while no file could be opened: %s\n", sym->name);
+		goto out_exit;
+	}
+	sym = dso__find_symbol_nocache(f.dso, LAZY_SYM_START + LAZY_SYM_SIZE);
+	if (!lazy_symbol_ok(sym, &f, 1)) {
+		pr_debug("name 1 not read after the file could be opened again\n");
 		goto out_exit;
 	}
 	sym = dso__find_symbol_nocache(f.dso, LAZY_SYM_START + 2 * LAZY_SYM_SIZE);
-	if (lazy_symbol_ok(sym, &f, 2))
-		ret = TEST_OK;
-	else
+	if (!lazy_symbol_ok(sym, &f, 2)) {
 		pr_debug("name 2 not read after the file could be opened again\n");
+		goto out_exit;
+	}
+
+	/* Bounded -EMFILE retries should fall back to DSO_DATA_STATUS_ERROR. */
+	dso__data_close(f.dso);
+	fd = open("/dev/null", O_RDONLY);
+	if (fd < 0)
+		goto out_exit;
+	close(fd);
+	limit.rlim_cur = fd;
+	if (setrlimit(RLIMIT_NOFILE, &limit))
+		goto out_exit;
+	for (int i = 0; i < 4; i++) {
+		enum dso_binary_type type = dso__symtab_type(f.dso);
+		enum dso_data_status want = i < 3 ? DSO_DATA_STATUS_UNKNOWN :
+						    DSO_DATA_STATUS_ERROR;
+
+		if (dso__data_size(f.dso, /*machine=*/NULL, type) >= 0) {
+			setrlimit(RLIMIT_NOFILE, &saved_limit);
+			pr_debug("dso__data_size unexpectedly succeeded under -EMFILE\n");
+			goto out_exit;
+		}
+		if (dso__data_status(f.dso, type) != want) {
+			setrlimit(RLIMIT_NOFILE, &saved_limit);
+			pr_debug("unexpected status %d on -EMFILE attempt %d\n",
+				 dso__data_status(f.dso, type), i);
+			goto out_exit;
+		}
+	}
+	if (setrlimit(RLIMIT_NOFILE, &saved_limit))
+		goto out_exit;
+	ret = TEST_OK;
 out_exit:
 	lazy_fixture__exit(&f);
 out:
-- 
2.98.0.rc1.299.g237ac43ce3-goog

