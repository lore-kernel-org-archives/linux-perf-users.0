Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206697;
	b=KlAFBQM86iPWhxQk2nUrkEEU+hahuVXV3v81kJg7RfzXdSveX+QCuiO+MypGuHmTLval
	 8Xj5kqhjyHACH3vaAjjUf/6cfEtuO927Xhjmva8oAOiy4GU853hMPefXzVN+nOZFeT/Qo
	 3kL6eUT3tPGm8MlJ67W18khqhlOKQG0YZewjmCIt8vexRXm0HCZDN9N2KYvgYhQaeYqP0
	 1c3Xf1HZibXJKOvRRaGdZJ/zLjorFIVMfTJ20XYBmv/PRU4bbzwFtIW6S4PSB69B4e4oP
	 9wFloupq/e+G3y86UIFI6ot1Exrmpkgovo/Vk0X46S36/6MA3yatvDMv08zsCmowFFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LKe9+ue0STqrhSVguVHnMUQ6h2z7d69tDl9cL2LYTUw=;
	b=ek/df6OM44Lr2t0C+NhYl6bmACsUtNfu1dDyCTfvgFc4+Id96cJr9qQUkzqZKeUBGOZv
	 uLn/gKgn1HmXMYJz2pDGXMY9N2U/q3h+IozIZeN/ZlIpduUDKnB49UZWC3YpmrSkKnwVL
	 39kRLpHW9vCOHYjm+hB+b6dFydEGhFWEZMCudjHwWC+7KyNrtQ/+ChSo0lngckNzFmuMh
	 bNLg4gjvOertc7jKm+stPlQj2V+gOYgu0aIf/ahjDZazPON05507ZTAnOu8qIXsnErUHm
	 YyApw3Q0tLWSG2QtddKGk6g85/mj07AdJ6D2EgVA8OV7IaumKN2MW/UWtGmRvhSTwHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QrXWG/Ti";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B06460A2604;
	Mon, 14 Dec 2026 00:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrXWG/Ti
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6811F01563;
	Mon, 14 Dec 2026 00:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206696;
	bh=LKe9+ue0STqrhSVguVHnMUQ6h2z7d69tDl9cL2LYTUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QrXWG/TiWTz37a6yiFZ4At2cVPCwCS199e7xXKXBGydmW8R425tfnbeRtEEpLHm4H
	 GsGayna+2+kePwYyp1tjKq6CU5RjGJTi+48OWWgzYq6duMPeTOpPPrG7s+VqPyE6bt
	 TwPBcHiVM7FU67urLKeDrho8BNSaDDjO2u0G8crgEDOdQLv6/kaVjVGsjWDskVlKXo
	 Y7cS5tCnJyKJWGa1nvSJ0HDpbWxYlVsGTrcSy7DKdpvAOPRmPmqXP7p7k4xODgGj4a
	 QZRAnkIJETSG9OraNAYk50GKbiSOtBSjeHtIaxv8N77epaEOQ8pwMGsBJ4FgkWLSm6
	 rAgZYGR77Ru8Q==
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
Subject: [PATCH v4 23/26] perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed test
Date: Sun, 13 Dec 2026 16:04:17 -0800
Message-ID: <20261214000421.407395-24-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214000421.407395-1-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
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

