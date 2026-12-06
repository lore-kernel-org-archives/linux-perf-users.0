Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597263;
	b=31UYdSFP/69C3N2ue6ndWiQzSw4vV75MfCu/7yU01HRasvUaJiChEMQJ8HWFU7/VRJ8B
	 OIlZ/3revDiLVRHHhCP7iiTtF/8mWj5EakcpE5imhvkKgfIoyKOv3DTarLkZ2jryNeEGa
	 N1+JmtFhG7fACOKpDqP2DObYmbk0b6neQfRTIXjeSL6Ut00MPzzRkgbd6XmEhLhQv6MPi
	 rjSS/cpbPptjhgqKOdNtkGpbe6SU9K3JerTQLarshDRjtKlcz0vHHTX18Ud6y7q7lJVnr
	 bUKArc7i3Wt6AeAzJ8gVCvIm0PZCAfWsGDFsyWE/y6x1vbO+8TuCGORWVRc/GoeECeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pB9NZWtY3KeG7ydYn3Pjr4iI5Qcw2pVsAONu0ecCs4Y=;
	b=LeUkeAWRcLQ5SW4Y1/+uuHcEWabGZHA0+lH+qcP+b58r9R0ZHgpQZ0wv5QqCp7NNp8z+
	 xJPFBkZ1qLBys16eemD/AQEJD6meyAkWmcRozRWUsNHNdIlUIFKPa4OfJs9B+jhU4wCde
	 tGaKirkov4gNPKg8F/yEm9cEt4QbRzXLbsD9mYDG94Ywud6nlYrHjAOryQrPL+5nZ/2QU
	 r1e9TLHyOZThjqryTRuAlBpHfosDKnrLao0nL4EJgNRGOgGXo9CfpnmOLwvccxyz7SYZN
	 +K8Z+J83aPWHY8zYR1VQ3SZBVSFxs+QG2iLstJyVn9c+2VXVDCZ459gcXSoHS1VTTVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMwGAMnD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D07D60A5BC4;
	Sun,  6 Dec 2026 22:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMwGAMnD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E491F00A2D;
	Sun,  6 Dec 2026 22:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597263;
	bh=pB9NZWtY3KeG7ydYn3Pjr4iI5Qcw2pVsAONu0ecCs4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fMwGAMnDUVkWKeRQV1bukI3HRNyr55g4iKxdBbXQQOxXuelYDNStai7ChhQ3vVW8s
	 ds/vX9PGmgAP1oszBrK8NT3bglTYtnzDzchpefBRfbp++3194f23djz7yXSwJc4Zti
	 465CZTLYOuQ58vN/cxILfTEZYt/mKReIEP4elxTT5qT5vHyGDEtuXT4Q5bQrc+zZS5
	 47+GEzsFUduWIIN22OsRYoYZc89xviOqiv0SMWSGWM1S/jrt2OyaznSGN9ZOOuN7qH
	 Is2hxS5LOBguzv+SsJEPOV3WAFP+yOPatI60IpyovINDpP1GaEmEJTWDBMMId3qxzN
	 tHqIiwbwdxUKA==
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
Subject: [PATCH v1 19/21] perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed test
Date: Sun,  6 Dec 2026 14:47:29 -0800
Message-ID: <20261206224731.3306351-20-namhyung@kernel.org>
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

Lower RLIMIT_NOFILE before the first lazy symbol lookup in
test__symbol_lazy_open_failed(), so the failure is exercised cleanly
even when subsequent lookups keep the DSO data fd and page cached.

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

