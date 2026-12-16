Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443516;
	b=lPHGSlp+jkZLVcCvPcMWoETLfwovguoK36oF2REjB8ezao8T/JhBvpkk1zwQbKZDMn/s
	 pojAyDtXX/KND1K4WRiFA9JlnUaKZFfV4P+sV9sYlTS+APzKNdOAN1Plp0BlXySHt4BmS
	 WibHsLCv/x/oA5kEwSIRp0PPRzb3KCKgWBI6N9KzPff6FRR1S9tm2fnIgzCC79vY6F1wh
	 Inrrl/UWs/hBCZx6ZeXLFnPZx0ah6FVmklgGYcf8KqrSa6xAQW1hE/Hv3n59X6p7gpdNR
	 XDPc68Q3y85Ugmr54TtefS74HMkZtZJwaohe+XF2PX/PC4SBK/njyZV9Rb9EJIhuG+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X5nplSEg2UYKhgNB5hM44dQT32DhsXJwkf3UXIhpOwU=;
	b=K/5xWDnUxpw10yahP6INvwMRpDYpwi59KPkVRWSIB+jyKr7AAtB42fzWRiY1F4dOoVus
	 IY5/FsmE9JhHXyeBOluvCy0DvdxI+qf63LhAKOsjllRvIGqBx1lvgsnU1GQEKvCHixysB
	 O2Jxslu67KU5WGdDOHhgjWx94yzGMUmFPhrGEDgo4Zm8aJkH5XC4zDl6OfTKTyQIwF7XW
	 awz9Y/7S1GO2wyyjDhr7i6Oa+CTMVzzt7oUiY+i5h+ttY+Toa1ZBpXZMtvbM8O5camy7C
	 dgprayuCAFgmOgps0GU2chqfwtbIdjUnsiabQ5J40/KpWsQxk3G8cUHydYPQ8b9Uyyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNG3nI+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B51606A680;
	Wed, 16 Dec 2026 17:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNG3nI+E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 100461F0156D;
	Wed, 16 Dec 2026 17:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443516;
	bh=X5nplSEg2UYKhgNB5hM44dQT32DhsXJwkf3UXIhpOwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XNG3nI+EZCYggc5vM3TTVzJ/T4TMH0FSK8TEynp6BrQTDvqwOEEEbc5eGOwSQusfU
	 Ni+AMPeBMgB9UxIVYknuCVg7EAVhOx/D1nVj6TtcrB7kx9955Ul+ZYFNu00CwhfPn2
	 xforyL2NvcyJ/LnXID9MmPToqoYeGO6CfOZPZIzu/MS+t8H3ivXMBsHBKMLf6KY+6y
	 AnQo4W+A2Eq4VH18yrUFENXMw6ObTV+AY7t6u8zkcMUWoOT97Zw4MBA2BLoKF4xxoT
	 yv/QLe3OV/+gG40EuuNvjlotR5eu7UkrcEIcYZS5cmTcZoTKgKF3NpvtQugcf3Y6Yv
	 C257qBZedz6uQ==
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
Subject: [PATCH v6 26/29] perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed test
Date: Wed, 16 Dec 2026 09:51:37 -0800
Message-ID: <20261216175141.1175133-27-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216175141.1175133-1-namhyung@kernel.org>
References: <20261216175141.1175133-1-namhyung@kernel.org>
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

