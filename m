Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455054;
	b=eU+z8RJT57dREz4YkBBOaC5DJuNLfzdEQmC7bnD1pA6E1fbsa5enlO3E0jI3Kh9J3UVy
	 5F0zB0K2hZw0DZqbCqId/wccAaPs8dM+fDAhm6m4R7Jql4/3uJE2PVxCjC14Y16p3QBJf
	 iCn/M2TwEt0oZaP4/5cU7GlhjLBdclcz9nSPZuAM6wcBDEBXNy6QUJsDMN+46PY9apL/p
	 eiKbdLPttExrEtuYFNMqevBVkOQMZA49DPbsRIvVs0sGsM5s8dmhkDtuXMrYeIGOJMb+t
	 3ugIBOgqycgOnZ3u/0xp8Q9C5r5/PQglhzie2Hosc++/U0RUaSvtgWlhHHsbF2+BJEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X5nplSEg2UYKhgNB5hM44dQT32DhsXJwkf3UXIhpOwU=;
	b=np7HqJeX6CTnXJ/0J2Tnj7o0vjvRPqpMNsfXD11BZX2zdgAH/j6vs5noSLowRNt781j9
	 nJHUnQecohLlVafiL63WUNjRzw6km3xJnBb8e2MhlLEZ1AYG86hscUQJkpGlx/10VgerW
	 8TMCAx6inkQn3oirP68o8KPPQ/yC645uhErffaqgGC2OV6hpahMUATW74VD4Sje0y3PvT
	 t7xsXQXCS6l/saetwCntSJTCjDmKVWBo7Q+iIdS8bGeSLR0KnN2xPqMw3le9yYzXloH2c
	 np6Ep1Jy0rDPJeXrgA948A4GMVPMBVJnOOuZShTLVJW3frBzPd4SdkjK6LhAF2I9tOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0WDacle;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BB1607632D;
	Wed, 16 Dec 2026 21:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0WDacle
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B90F1F01570;
	Wed, 16 Dec 2026 21:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455053;
	bh=X5nplSEg2UYKhgNB5hM44dQT32DhsXJwkf3UXIhpOwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V0WDaclezY5VcKMi8Z9aM3gaFKRkBnOCNOUgqzcBEP7d6PI/IdUsHBm0dMG+G4OHj
	 aEPemzhugGvdhCekmHyrdrtMZ1rwQbhv78ca7ZjsZ1cTCyPl1tR43oZIZpzyknN3Z+
	 siswGYNL5UvUOnUblc2Yja7WmJlSeSlghtChs5QSEnfWTQZy4RwyYShtMF5RJAF2AS
	 +bTt9JF0W559VqDhyPAsN/DmruaWQKxtTKqGMS9OUJGUPVNWTNgtD90KNl+D1zPseO
	 MlNCvxi1j5RFb3DRbNjLHxT/Fu3vTLhCheD7qErTiIx46jjSKwhKrxAp5QuIUNAWou
	 HTCNnXWfbErNw==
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
Subject: [PATCH v7 26/29] perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed test
Date: Wed, 16 Dec 2026 13:03:54 -0800
Message-ID: <20261216210357.1287996-27-namhyung@kernel.org>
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

Lower RLIMIT_NOFILE before the first lazy symbol lookup in
test__symbol_lazy_open_failed(), so the failure is exercised cleanly
even when subsequent lookups keep the DSO data fd and page cached.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/symbol-lazy.c | 48 +++++++++++++++++++++++++++++-----
 1 file changed, 41 insertions(+), 7 deletions(-)

diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-lazy.c
index 0e182838948b98e9..820b455a6703cb83 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -300,8 +300,7 @@ static int test__symbol_lazy_open_failed(struct test_suite *test __maybe_unused,
 	symbol_conf.lazy_load_symbols = true;
 	if (lazy_fixture__init(&f, len, ARRAY_SIZE(len)))
 		goto out;
-	sym = dso__find_symbol_nocache(f.dso, LAZY_SYM_START);
-	if (!lazy_symbol_ok(sym, &f, 0) || getrlimit(RLIMIT_NOFILE, &saved_limit))
+	if (getrlimit(RLIMIT_NOFILE, &saved_limit))
 		goto out_exit;
 	/* Lower the limit to the lowest free file descriptor, so open() fails. */
 	fd = open("/dev/null", O_RDONLY);
@@ -312,18 +311,53 @@ static int test__symbol_lazy_open_failed(struct test_suite *test __maybe_unused,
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
2.98.0.rc1.278.g4ba0cf19fe-goog

