Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400846;
	b=1nfG76O5jI7IBATDbqHdC0WulUC6NGHObNVp8XCEYjM9ZRtCg9/8qnoXMljVJcdAqCvU
	 dQWenkW8wDZOXXOC0OwI9ZmH8/c5tgu3PnYLkrrK1sX6Q0xsqoTDHeZNnYuebLCgb2LYc
	 Bn+yviFvBLqtEVAuT4p5Lidvl5kcJxbXEpQDqeUvBcIWYlXrt9dmVwgZu5r9T0mUCjoPO
	 WMDS39KNOCpRvGrNQEKXZ8AiTNapNB5DXYhZCU3CIKBisRjE9dghh815bvoDWB7nGNTRh
	 hKHEixWv5MkjexpzcHlu/ms6JPz56/xRJ+GRaYLo3pBjahcfQ8P0Y9f3nvC5GBv9lvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lfqXhi/3Fcqt7sQlo2tWtpoI3XjTlIl1/KxMNnoq6xQ=;
	b=HIzBaECHMY0tnGGXEn995WV72UtciRj6yrHgP4yXIw6f5qMuBo2tSPTrvSmGUGA5HqXf
	 OImQ6BgCu7DU/gO8g3niIiFzf+OdQFQr2zYywQ8ztAN6cBxwnMnGzPZvKsRh92Pnh8Gog
	 3Mif+hgDU+AroSHbYEEozeccXjuoRkuO6ScyBoJKsVEPShvo5tIfH0GPQ497A7zAbo29H
	 SzKM/NWoi0um5w7jtlLJgbYB2hkZ0JkGgpPgayRRGx2NrLImlusrhY92BthJHSrqOiKL1
	 EOcMxybbHYhMU5jK0sSjLNGU3V+g+UCn5ctjawVaFzzT9M/mtzvnW8evbfiq5/VPHHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxbKiBqb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEFA60A260A;
	Wed, 16 Dec 2026 06:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxbKiBqb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05A4B1F01569;
	Wed, 16 Dec 2026 06:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400846;
	bh=lfqXhi/3Fcqt7sQlo2tWtpoI3XjTlIl1/KxMNnoq6xQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jxbKiBqbNIQiuedncB3SkcOEbacT0S9ZKJJnIf1mYwtbdrCrYpHbZEisSRT3cPEdW
	 q7P3Al6IQP5nA4VFsYi9S1ztLSqRyUdOW6/Ca2y4v2LwtqpFwDbDDCVK7f5OqWMt0Q
	 UMk1LB2GUgRsAL1MbXbFuQpoxESlYi78zb0vkgPoE6RsW14cu66liJvTFF8CtL2rKS
	 apbjHZNdjwe7QYJ7P5Vz6y92fERboeuBIXfWTN7hGvDtWOu1X+oxFLpI/dqDban4/D
	 8xWEFOuFk1AhaDf6K+BMx6t0cwc1yYF4130b2njej0O6d1lSkHBR8L2TPwAHR8pLgz
	 tHEsfo9bB0sgw==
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
Subject: [PATCH v5 26/29] perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed test
Date: Tue, 15 Dec 2026 22:00:27 -0800
Message-ID: <20261216060030.1035826-27-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216060030.1035826-1-namhyung@kernel.org>
References: <20261216060030.1035826-1-namhyung@kernel.org>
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
 tools/perf/tests/symbol-lazy.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-lazy.c
index 8bba54bf345b2835..08fb2fe1d8c751f3 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -292,8 +292,7 @@ static int test__symbol_lazy_open_failed(struct test_suite *test __maybe_unused,
 	symbol_conf.lazy_load_symbols = true;
 	if (lazy_fixture__init(&f, len, ARRAY_SIZE(len)))
 		goto out;
-	sym = dso__find_symbol_nocache(f.dso, LAZY_SYM_START);
-	if (!lazy_symbol_ok(sym, &f, 0) || getrlimit(RLIMIT_NOFILE, &saved_limit))
+	if (getrlimit(RLIMIT_NOFILE, &saved_limit))
 		goto out_exit;
 	/* Lower the limit to the lowest free file descriptor, so open() fails. */
 	fd = open("/dev/null", O_RDONLY);
@@ -304,11 +303,16 @@ static int test__symbol_lazy_open_failed(struct test_suite *test __maybe_unused,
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
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

