Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788824;
	b=iI130f8yYqzqSpnS9dks0xFr+BSUrzG9kyjbzPNbCxsZ452e8VjiG9VcGliMBN5+vExj
	 fEaNWcblqlzErbuB+/loUFJPWpi1W7q+2rD0S1IXryG1wsVsci7r+3pY/57VjAAXq/Dg1
	 zQXYFSrFA5gEqo7hDP0mWUNRhhrEA8dOTUC/1NHGZNagSv5GE9LPm7CT9DPFvzM8am3kr
	 scMzvBOjEDFnxPHJhciycwrszC7eIIweectNMbULqoY8w2h+uFZaeIImmSMPnYtl3lLl6
	 N889lARWLeNjEzAAAvX41kFKkLji9+JwvJ/z44CUYDWHw3mfJ8M3uPMH4ZYNWbpBpjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RsUZTFK1WEE9ZT93/Lf5U/MLd09HfnHRpGlb+WyaDRY=;
	b=KfgzDgK2Muc5HGOfItWQMgox5tUQcT054UukSJ2aSzhLziXZI/lUdIcoc4LLaYFH26t7
	 6ky0M1hgLDkyunzX01rfbberAAob+Zn3nHFP1j4ou87H9rKe/2BxBuCRssFsEJ6KDkSaT
	 2up6dH/PgyJBAJDJHrFgFBgTJl6+jBW88Gk1yCfi0UhMDbgyHXtO+Fiu3aF4AF+CgTOiq
	 aoJuLUPl+f2L8Iov00/Y3hFqW4n/qxs65mtuFnzqhO/HGTxWYVuFV6I5ACblBlvjMr+4Q
	 LKQnA88A3CdK8PXa5gdh1H0uIrEF2mq+Knx5wlsh6JpNoAyLhi1luRY3Oy1FVs1PzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SAyyyrz5;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82E4606A336
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 04:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82E4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SAyyyrz5
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b588e4bd7fso895871c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 20:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788823; x=1797393623; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RsUZTFK1WEE9ZT93/Lf5U/MLd09HfnHRpGlb+WyaDRY=;
        b=SAyyyrz5Lcw474K0WyH5axnxuvdEhftvYR9kfxB/nNqMvCA+kGtKHpXqDqAxz6T+xW
         BAcpe68wYWjqbZkvtuWHA5lqO8lfD0UIcusKWSNoU7NUUvxrOfEzPmythr6FRAc1PPyt
         QMib3ZlFFW0q4TAlrmv7Eo3cBhQBgJQZHklfrwyPIqlpJgkAQZc1Her1sbLRgGapTvUq
         kBNZx5KzvvTVt+XWnE/7RZdVLEkSom3IebFNF1rzfy3uwIu3Zd+K8EyctAYDi3Rzhz8c
         fwHpeowF8hcyn/TKTHf2k3wCAC4cuFgpa7zAUWxZC7Thga/90Vt4KROpiUWZkrAW1SmP
         8G1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788823; x=1797393623;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RsUZTFK1WEE9ZT93/Lf5U/MLd09HfnHRpGlb+WyaDRY=;
        b=PWljc8Vt2k5tGt++N40/wY/znnU9m4/H02VzOpfMinnl2ZSM//F1kwRX4J8qaN1ozI
         70iF8LPmUVFVOhJhx1MJjZQd0bmd1M5WF992Y0n0iQR+qtOhxZpfzGNpKFiLwYNMIxlD
         R4Ai+Bpjgl+ZBhPEWFflAHxNl4iHvTGz7NQJOebXykJax2KeWIRfi+TdTwOdYL1MYCiY
         S6twktSr0GCd3k0+qq9+PwL+9fLvcasEGqsZUJXyDtr/Ch2lVE6MCHc8d1e5x9LFH8Ok
         gSGkTnpYkfY3eEE5rmlnoMAoJthXfUtKmWfFQUKVOSxdIXjKgDd1fzykRExdoC3IPznS
         alNA==
X-Forwarded-Encrypted: i=1; AL+hErFsFFkGbT/RPU4cOXlbgL0Tt6H8E3lPvIZeD4Xw4q15CQ2Ece5lieR1E0a3X3qVnJlzYkv6GhovwXGgC3L5TcLU@vger.kernel.org
X-Gm-Message-State: APuU4Z/C6sY3u04kwamJ/Yu11hD5ksImKkHlvHcECJk+lAFeBbtFE6uq
	Rlgz4AuNxdt0SpvT3kM+ggcKkt3NkDt9TEkjtc2H6gfQkx3sAywGO4cpkl/3Dj4Zw5d8vUDiMOH
	qJWT5AnSfwA==
X-Received: from dldz8-n2.prod.google.com ([2002:a05:701b:4188:20b0:1b3:b6c4:6fd4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2219:b0:1ae:b906:7733
 with SMTP id a92af1059eb24-1b5fe84e71cmr1060874c88.23.1796788822479; Tue, 08
 Dec 2026 20:00:22 -0800 (PST)
Date: Tue,  8 Dec 2026 19:59:40 -0800
In-Reply-To: <20261209035943.18788-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com> <20261209035943.18788-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209035943.18788-15-irogers@google.com>
Subject: [PATCH v2 14/16] perf test: Make the CPUID matching test architecture independent
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The arm64 CPUID matching test called strcmp_cpuid_str(), whose arm64
MIDR comparison was only built for arm64. Now that strcmp_cpuid_str()
is given the ELF machine of the CPUIDs and all of its comparisons are
in util/header.c, the test can run on every architecture.

Move the test from arch/arm64/tests to tests, as a "CPUID matching"
suite with an "arm64 MIDR" test case. Include "dwarf-regs.h" so
EM_AARCH64 and EM_RISCV are defined on older <elf.h> headers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/arch/arm64/include/arch-tests.h    |  1 -
 tools/perf/arch/arm64/tests/Build             |  1 -
 tools/perf/arch/arm64/tests/arch-tests.c      |  4 ----
 tools/perf/tests/Build                        |  1 +
 tools/perf/tests/builtin-test.c               |  1 +
 .../perf/{arch/arm64 => }/tests/cpuid-match.c | 20 ++++++++++++++-----
 tools/perf/tests/tests.h                      |  1 +
 7 files changed, 18 insertions(+), 11 deletions(-)
 rename tools/perf/{arch/arm64 => }/tests/cpuid-match.c (73%)

diff --git a/tools/perf/arch/arm64/include/arch-tests.h b/tools/perf/arch/arm64/include/arch-tests.h
index 474d7cf5afbd..2b3834a5ddbb 100644
--- a/tools/perf/arch/arm64/include/arch-tests.h
+++ b/tools/perf/arch/arm64/include/arch-tests.h
@@ -4,7 +4,6 @@
 
 struct test_suite;
 
-int test__cpuid_match(struct test_suite *test, int subtest);
 extern struct test_suite *arch_tests[];
 
 #endif
diff --git a/tools/perf/arch/arm64/tests/Build b/tools/perf/arch/arm64/tests/Build
index d44c9de92d42..bd15c6bbc1b2 100644
--- a/tools/perf/arch/arm64/tests/Build
+++ b/tools/perf/arch/arm64/tests/Build
@@ -2,4 +2,3 @@ perf-test-y += regs_load.o
 perf-test-$(CONFIG_DWARF_UNWIND) += dwarf-unwind.o
 
 perf-test-y += arch-tests.o
-perf-test-y += cpuid-match.o
diff --git a/tools/perf/arch/arm64/tests/arch-tests.c b/tools/perf/arch/arm64/tests/arch-tests.c
index 74932e72c727..ad16b4f8f63e 100644
--- a/tools/perf/arch/arm64/tests/arch-tests.c
+++ b/tools/perf/arch/arm64/tests/arch-tests.c
@@ -3,13 +3,9 @@
 #include "tests/tests.h"
 #include "arch-tests.h"
 
-
-DEFINE_SUITE("arm64 CPUID matching", cpuid_match);
-
 struct test_suite *arch_tests[] = {
 #ifdef HAVE_DWARF_UNWIND_SUPPORT
 	&suite__dwarf_unwind,
 #endif
-	&suite__cpuid_match,
 	NULL,
 };
diff --git a/tools/perf/tests/Build b/tools/perf/tests/Build
index ce36ee23a5e9..4bf4468084df 100644
--- a/tools/perf/tests/Build
+++ b/tools/perf/tests/Build
@@ -46,6 +46,7 @@ perf-test-y += stat.o
 perf-test-y += event_update.o
 perf-test-y += event-times.o
 perf-test-y += expr.o
+perf-test-y += cpuid-match.o
 perf-test-y += backward-ring-buffer.o
 perf-test-y += sdt.o
 perf-test-y += is_printable_array.o
diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index 859b2b70b768..50c384d9f648 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -195,6 +195,7 @@ static struct test_suite *generic_tests[] = {
 	&suite__subcmd_help,
 	&suite__kallsyms_split,
 	&suite__namespaces,
+	&suite__cpuid_match,
 	NULL,
 };
 
diff --git a/tools/perf/arch/arm64/tests/cpuid-match.c b/tools/perf/tests/cpuid-match.c
similarity index 73%
rename from tools/perf/arch/arm64/tests/cpuid-match.c
rename to tools/perf/tests/cpuid-match.c
index b073ac33ea9b..68c9058e5768 100644
--- a/tools/perf/arch/arm64/tests/cpuid-match.c
+++ b/tools/perf/tests/cpuid-match.c
@@ -1,13 +1,13 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/compiler.h>
-#include <elf.h>
+#include <stddef.h>
 
-#include "arch-tests.h"
-#include "tests/tests.h"
+#include "dwarf-regs.h"
+#include "tests.h"
 #include "util/header.h"
 
-int test__cpuid_match(struct test_suite *test __maybe_unused,
-			     int subtest __maybe_unused)
+static int test__cpuid_match_arm64(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
 {
 	/* midr with no leading zeros matches */
 	if (strcmp_cpuid_str(EM_AARCH64, "0x410fd0c0", "0x00000000410fd0c0"))
@@ -36,3 +36,13 @@ int test__cpuid_match(struct test_suite *test __maybe_unused,
 
 	return 0;
 }
+
+static struct test_case tests__cpuid_match[] = {
+	TEST_CASE("arm64 MIDR", cpuid_match_arm64),
+	{ .name = NULL, }
+};
+
+struct test_suite suite__cpuid_match = {
+	.desc = "CPUID matching",
+	.test_cases = tests__cpuid_match,
+};
diff --git a/tools/perf/tests/tests.h b/tools/perf/tests/tests.h
index 7d259c24a917..53a831876cdb 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -206,6 +206,7 @@ DECLARE_SUITE(uncore_event_sorting);
 DECLARE_SUITE(subcmd_help);
 DECLARE_SUITE(kallsyms_split);
 DECLARE_SUITE(namespaces);
+DECLARE_SUITE(cpuid_match);
 
 /*
  * PowerPC and S390 do not support creation of instruction breakpoints using the
-- 
2.56.1.987.g2ec0ab4260-goog

