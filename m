Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052670;
	b=nYWFPkSYlPhQDBVBAoMNKldhgnzhDRieCXsjXrWDVjfGeGQcUFr921CiSFSJdo287u/C
	 9AyD7Ht+spQJt51OhQZUcU4wjjXRak2yBgKv8Wkpdao9afELClDZOeWt8aYmulahXN+Xs
	 N4adRzXgMcGh3rOyRdb7AKeikaHCge7qyWb0F1lNKEtASAsFX7gphf7WP6e6BhGpcWfy1
	 xqWFG6BfngqV2NMQvJT2XnbS+zg9ogIZuqqauOFfMFy5zqPBqOmDEWTLSTZy9lfLSkn66
	 aeANfblpCBQZtHxdA0Z6T3PlOMrGPC+beICUBvVe5Iy262dZkD4fCMPxUBqziP/RCXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LKe9+ue0STqrhSVguVHnMUQ6h2z7d69tDl9cL2LYTUw=;
	b=FJN+y6H79jJx7xtgUyo78c+xYDR3fgO2nY64ac7AjbXXOxfG3EVC/hjEvMdgUsV5oi+X
	 r38uvaB8cvfRbMYd7YBUDwmHqypVj7aHsxIR4FCv9JNbDxdxo1bWNI/WsZgj4T0lVaxRs
	 BLmXNap8Pky1vvFbp+45BrP+m9D7R24Ze1U1XjHCXkbdi+ywghngB+n8X+qPu5nLOvEdD
	 J6HkmPGDywWu3TpC3Qk56s1fjMzfDgh4wevs0eA+7GPEhHMFfZvM6LAIl8AaBNBc0T8lV
	 JS7py4H3xcJpiNvqmOot1OOSP6ibDYIYBMrysddgy1TimzbB7VDk4Ox1h6+tkrml2LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cU+N6XFa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5429460A5BD4;
	Sat, 12 Dec 2026 05:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cU+N6XFa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFFC31F01569;
	Sat, 12 Dec 2026 05:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052670;
	bh=LKe9+ue0STqrhSVguVHnMUQ6h2z7d69tDl9cL2LYTUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cU+N6XFaegKNDzQz4QqSpc2jGobb4lRVZoWY4kBWHm52ace9zvBgs1QtxeO28PWtn
	 RAgPwJ0oEg2cAMNsgD91b/fBFCV4iUU3ca3w8xNG4g/dhDwhF6FXsyAXmz9Q+zJs6F
	 oGLO0pxLbp2fONp6ezL/rXlGB7JF4qjQEV5Ym54Z+CHjVJcWacXTsPQiZlWrSPfIeo
	 gTwaN+MjmF1/4UFzQ9gR3dEzsa2WbccLHgkzEQ8M8xD0QVQEyeq0adZw9/cLl64aVg
	 FnlranGGN1JHPTWmlx50OEW5WnKEz5NaYQhbmQ3wJRkRtijPqiLNUJWeZI50dy/9sN
	 Po+sWBJ+qBydQ==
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
Subject: [PATCH v3 23/26] perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed test
Date: Fri, 11 Dec 2026 21:17:32 -0800
Message-ID: <20261212051736.195902-24-namhyung@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

