Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888981;
	b=GQwnXL9WDwPIY+elo/wbanfdGXoM7B3UiHRTsbuVQpWCYT8tiFUy6NVTfG5Nu8KuuJUB
	 g/fr6o8SqxW+O3yg+v4ubz1oJHVyrDkEl9ekxUguqGCzAyJpe9pUPrSUsKdZwYST4sZBU
	 IbBkdPkJ1qzobvD0DwDtHZH4Rsk1CUm2GGUWTfXWNZs+iTRp/xHDBPblk+4vzq2MuGQ7B
	 +uq83Spe+GWKJsxeKh9tHVr8kEtrPwFMgLEs6SLXv32rcXb29VRCUI1QWaijk0OuiAyf6
	 Ul6vZxErSqOL1rB8IafFOUjHs/NaWwlugUtSL6e4gcOnZYRRDZs/FbGW9iB4bg/+5RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MVEZLtfQqR1LsE3z54Lpr7YLB7O/1qS2vExUq32u9yU=;
	b=eerksOrTt3eEzQ1IE3KQ9CA46EDqCnps4WIi8dWByILJ60L2n+4mGpLj5Y7/VyaxVMNs
	 OLE0pemfBSYEz7Sv5Dhuut4VLVc8hiT6gpjvNtFV3WS1Ehi4EJKK1j46M6SX7SCKE7uDJ
	 3hjOjcAw/r43jbnjDe/YiVmv+AfhAJOJW1EHBSjeTA0QLBNoKgttplr6neQ1XntuS4vMw
	 82OMNfeRR+2d11crbXBy1644XMPij9biDgqWMgZrmV1w3TbxjCxfbPK7KWI4rbXqwEK0B
	 RCzGGxY9bDgLfo6sU1ExsdQodUh8SJSUnbaGkVLrkfSPEalPDCxjzHaEnvfPL7nU4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bx9BVUtf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBE8606A681;
	Thu, 10 Dec 2026 07:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bx9BVUtf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37521F00A07;
	Thu, 10 Dec 2026 07:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888981;
	bh=MVEZLtfQqR1LsE3z54Lpr7YLB7O/1qS2vExUq32u9yU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bx9BVUtfGIq1f5Wga2H8DAQvg4DC1orhDVu43JjDtkhEGXnRZ6pZ8MY0YTZYRv8bC
	 XNS9vwi5dqmsOegOOOHDN21JSIj8U3CK1zLchtTyFJ6G1tWS+sm4TAagfd51sOgWS2
	 2K7mIPFf01ouE3i/qF2h20sn3SaEHtVLkH89Aco7FL6SIAkoJczP2EqakuedZYRPdd
	 GbPAb1FgtZVrnxn3erHcZ0E5cQ4oK5G34KYLEPbF9nu3k/y57mioyrl6yvfymu+M1i
	 3ALoKIo4VpmabDMOCehUMd2vPG4FcGeCusFUDuUl9+L44pubum/8dqeQ51RkXNt9Jz
	 2Q37EFfsvkerw==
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
Subject: [PATCH v2 23/26] perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed test
Date: Wed,  9 Dec 2026 23:49:23 -0800
Message-ID: <20261210074926.84472-24-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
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
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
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

