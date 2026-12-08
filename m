Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766714;
	b=nqAaH98RBLqVlyBOwgf1PTWyBjpl9SMmUFKclAV0I6gBRd1xKgAE+gF+HiIk3na3RPMO
	 kVak0jt48UbnpiZIihv+x0SgIN50UhQ0wQsA3yxI65f0Rn+2EGoYmRkogfwFz6HQmYyHb
	 RyfRX2+qyDoaeLlodXBKOoQOK0E4ubEWz5j+2/trneVtsQ6DjK2bpd8mSM86n+cUrwI51
	 6OKHru4mci5NIpiSv5Q33ivGTrL+Xw1IE2O6SQG5m/omuqleKctHhXE2bdjRffIPN/r2a
	 GjS/+2wgOaGK2E4b16CS7mHzUo9NzvRHnqtLZsi43SnWckWSwNnXIqwLpHUwqoqc5DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RsUZTFK1WEE9ZT93/Lf5U/MLd09HfnHRpGlb+WyaDRY=;
	b=fenSQIeSY+Kuy/FQ8KOS9JNG+r5qemcDOVH++qkeKw9ElNxkjfCcG28TiNkl4gIoCkyQ
	 lM/HYVoIzlmM8lSvDnjqz7OouHyYcxOP57ViZ/sAgLUsSrTWnrPQTd6omFkmWJh2r61q8
	 dXKMgsz/deA9T9aoZcjwR7PEeFVTVVmPRZuCEDyDtrSJ1PiicSnFop6bNeYWoANw+Fg3z
	 BMmY3DEcV3S60FLNfcYu/XrCUEnm0oYtgD7poR1vCZ9QbgasQu0SjRkgLsrHbMZFKDuNi
	 NMcMPbh41Yq6EZ2xtq93jI27PnB6YlQ8aA+yijsqKUGwCra0cVi5RbNxKbNTIkBzgeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WgC4LrGV;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B2E606A689
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 21:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B2E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WgC4LrGV
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-863475627f7so375187a34.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 13:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766712; x=1797371512; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RsUZTFK1WEE9ZT93/Lf5U/MLd09HfnHRpGlb+WyaDRY=;
        b=WgC4LrGV1SUYU2kmmO0EiVAwsKF2qvGozbvA09LXChCnaoFvNO5Mp7sqCXeekbNED8
         8PIPB1qPkBxh/AmJ2KJ8cU9CFLIuw1jJsmLBYloeWKHBODlAAutWOXYfeIfrJHqJovsH
         5Z49qB+qstOFey1rwSY0f+pwLn9XJaFhvs3jBbNzcU2E35RlSqIY60Jrxryu5O/0/Vv9
         b29+DsbY3SK1DdvQ4ov1NRgQPOHej1i6NWn49j01h1DtcNefWWPVMtKXBrcnOKvGZ1e4
         pRa5uTB30vXvoMpFgNQJyrk2tvxEgo/0JHWUY/IjMq4w3CiXwm9BukiLTn1G8sH4Cp26
         FNjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766712; x=1797371512;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RsUZTFK1WEE9ZT93/Lf5U/MLd09HfnHRpGlb+WyaDRY=;
        b=QlQicJYSgPMmMpeo0R8kJ76lRizXutRjmwEbTIGZ1zB+PMdWxi4MO78r929H0botBh
         jWOyE+trtXd8LBRlXlR+JIfvGiKWl9u/m3+UXSkhGxlCP60g76FPsukmYeYoD9h/LwS3
         rH0Ggj5JUUfT+bj5xbfaLRj4B7fN8rJ+qHrt98M3Jc5plJBwEcJ6czge3YI4QRtCkOQz
         OHjYm67NbK/Um5Li3mX0rb2t+qV/mRZtyNVLHV0zg2NslZ8aINAQLhOC53ni7LivPGz0
         fcorTOiOSvgHoYM6Ks9bWyp2pXbpS2qc55aaNRH45CKrQddr+Rp/HOtzZWnHvHYliy1o
         EwDg==
X-Forwarded-Encrypted: i=1; AL+hErGJUmLQmODLkprc1L3QX8tOBAGmTY1rRpC9c57D2Wwo0jaF+ABs5URwqes9ZxaPn736obiKVy463TOKuuF23HEY@vger.kernel.org
X-Gm-Message-State: APuU4Z9bV+xlezF8ToOGgaQ/MIpuaMVh4GVV1VSBKYDTi1lCeebJe95P
	hN82btXe/ZhkQMSelrIIn+1OYguSSZF8Tlxv5dhFP8g1EsPGcPZn7tn5zJbaGAaWy6nxM0o705N
	v27UGIcXqaQ==
X-Received: from otiw26.prod.google.com ([2002:a05:6830:61a:b0:862:a9f9:c7b8])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:2708:b0:861:5605:6b51
 with SMTP id 46e09a7af769-8643c4cfc9dmr523959a34.27.1796766712378; Tue, 08
 Dec 2026 13:51:52 -0800 (PST)
Date: Tue,  8 Dec 2026 13:50:45 -0800
In-Reply-To: <20261208215047.2349040-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208215047.2349040-15-irogers@google.com>
Subject: [PATCH v1 14/16] perf test: Make the CPUID matching test architecture independent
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

