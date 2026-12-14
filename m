Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268763;
	b=aem4xkb0BtpFCV8WxV+X96kTsmzaBtlCuCLxgyBv8HJuYIZJClkwdY4kG6jS2gCK4e+P
	 8aE8/yAaY0pMtz0Cb/0YV8bUmdCFtg8XWD3aus+K1KvjMFQuEyzBL4JoXCcCul8mptPx8
	 yZ1nM9dNLLHGmcWmyh4AiViYb/+C/Xu7tLb0wGx27Co3kO7Uswk4ApS8uXsS08rxKLQKX
	 Q1pFsVWOiO88T7ZL4EWy2A9MSyPVZWVcgAJQD5eq8Rwbdq7UQRtF1EEXVO9ZrhxVfuMC7
	 qDrpvsAZ07YJeDgxCuXXkBm/JGV+sKrrAA+SvnP3onZfWCFRRtoScwyPTYqt3NutoWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EgD4zXt7QUWnrUGaXd5e6dK1dbcrPB0MFWUnSyQQoig=;
	b=T/U9jcItdhZNOKGmiRB5Cz78EwQFwbI7ymM1ICdTPhcviK2gfltNIgs+LDjFGQFMYTsE
	 oJPKlwM2nfxH6IYKoAX/ghVQtq3kJE7HdqWU4zcUXZx2gpSyoQSEARsoewxWbhRIPziV/
	 JEk57CnnTOzAJwCzHZvQq+h95OWz/8ycnGqnZ5jnJI5cE2lxKOXC3qAQTu5M/YGNyDLzP
	 HQt7dsWqR5Of5/vJgnJE+X6smt+2FxTp2Kya5s7sRakf1iETs83Bc1ZrNakqvWRYDIdDQ
	 WB5TSpEwvbQEQWS4KW5my9/fav+OE7eqIX5xaoEZ/bP/V+hKoRSS3YrbtUHOK6do7rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oYrlLC+a;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C55606A6AD
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 17:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C55606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oYrlLC+a
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso5130427eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 09:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797268762; x=1797873562; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgD4zXt7QUWnrUGaXd5e6dK1dbcrPB0MFWUnSyQQoig=;
        b=oYrlLC+aryRukXTgFAWDHrdC5BfYrNgOl+2B87HwkkBM5Wz3/Wn2qS3bFXMFVtmwqg
         4fEzFfjYzzvpms2kcevA9akZ2Gr8I9ZrQfbLiSvxi9agbbJSkukbga6kCfAlnnH+aw34
         Z7DpfYFfq7ZtllfxetPGVCfHqW2k5PbAKnb33g+zzjWOyQlc3s2tgY65GmXxJ2ObuQAh
         jBFLvuPurrH4astaBQAFe2RXBtU+hBqCKYwPDyjQnHIFlQ56RBHXN+KEurtXnuUNQ+OR
         xEIxKp15Sxs271sIyCP8EGlxUC/q/eQst8R8edpxlLx6acZWf0xuYL4o+h+QI53zu64l
         2yBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268762; x=1797873562;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EgD4zXt7QUWnrUGaXd5e6dK1dbcrPB0MFWUnSyQQoig=;
        b=dn/XDK2VYmfivh7iCQUPjBTiCq6N7+DYocKE7fzN1kImVng9dmuCjxq89ppFJlB9OU
         EabhWeQigTvbvAjEV1+CIrwn8XEPB57zhdRU5XuYlXnvc56FnpcpA0kCSQY6ABp6amlP
         qhbDF2PR/WU4LT/9JH1fBpYwvtnGpz/cCKvz7FMkyU5t5Zyd4c7gE47Wk1EHqmRTDOT8
         FU2ls1p23trfALj3Wi9jhT93tR+CU8h2X+9TxUpd7D+VJrOZ7m/41qNvez+ZDtvPxiBj
         wR2XnF08J9cIepNsX6ZyhivluLNLqOZboXB59/UZOrHD74nh5KLFwMLpEsA9dvAq8Xzd
         k2rg==
X-Forwarded-Encrypted: i=1; AL+hErFQdCdXQbYBAbXhQDL/GH5brc98JxT1OabLO1LneEjTapSUyUpxVLctuKuHWhWF6ZFp5/a8GHo4p0F3OOlme5/0@vger.kernel.org
X-Gm-Message-State: AB4q+uGmvC9PpspeSERL8GzOX5xKGsFsX8F7jd1M6oBbdfNhFnK/k6OD
	YoDsISb0f+CEg+7oirHA4RNI4UNyCPy7+ed1aymo4gmKvbDl/Up8cngHr4C+fk9zS/jWymvTuDc
	vAeh1ZbKoiQ==
X-Received: from dyq13-n1.prod.google.com ([2002:a05:693c:a78d:10b0:38a:e73:b79a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:5792:b0:36e:b3e6:ebe7
 with SMTP id 5a478bee46e88-389f643c1b9mr10089493eec.26.1797268762233; Mon, 14
 Dec 2026 09:19:22 -0800 (PST)
Date: Mon, 14 Dec 2026 09:18:43 -0800
In-Reply-To: <20261214171845.152676-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214171845.152676-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214171845.152676-15-irogers@google.com>
Subject: [PATCH v3 14/16] perf test: Make the CPUID matching test architecture independent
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
index 26e608167d9f..7ee3f44d97d5 100644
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
index 1cef7de18183..9818583138a5 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -208,6 +208,7 @@ DECLARE_SUITE(uncore_event_sorting);
 DECLARE_SUITE(subcmd_help);
 DECLARE_SUITE(kallsyms_split);
 DECLARE_SUITE(namespaces);
+DECLARE_SUITE(cpuid_match);
 
 /*
  * PowerPC and S390 do not support creation of instruction breakpoints using the
-- 
2.56.1.987.g2ec0ab4260-goog

