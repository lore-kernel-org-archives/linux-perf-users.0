Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378565;
	b=Zj4hjcTqiAHQP61noyrNIpz8oGvpUa8iUnmbJdc5bZ4kGTUfaOZlZybs/vjpJOwwuclc
	 t9Nocl2sMeXTsh7o84050qEMgIUOdqRad1VB0ieKqUvUHJMNJXbFkwWecciN04OFYE0J1
	 d/4NZ0CJIqe7Jn0apC/SupF1zpiqvPg5N/CcFZyzoop0dv3hcH4BktJ5+4tvjo64Q9HWC
	 Us1HoqPljoJD25lXdO2rTOvlw8MzMwRnZEPwW+bfGWFY9SbsASImAf08E5SRe8P9VQr2e
	 /pDAsC7xmjPpyje1M7zADXfsxenpir7ZLe3R9Wc+oL172YeVJ0PRrpkdk1WxpIUqq7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OkHQZ4g8trJq74Wtg9OrYOG3Dg22dNaf/gelAD7ODVk=;
	b=VHV2iRHslLPOunuZX2P00nQC8eDEbLzYhHaY17bG40WYEPLE+UnBy17vN4e+kC0QXHVy
	 cvg6PArPuG88zBLO2ft+/QhqeUPqmpLTF4+8+Y/CbURXTw3tUK8iIDYhbtj6JJcwUbDV+
	 iL2lIOE7Dz8FkB1BoGErcfVhQDzvvuGX76g3uxHIULZ1KCgx65oRzy14SmL0fxE0uNpsU
	 lIOpZi4q1Mc6X4Pwvil+q7mkp6KTjprH0Of5uZ+L3iiAI1EnUT17d5ZswKyNVdDmQGheg
	 a87ys5doE1JSKy8CRNdH7hd54zDHt8YRSrME/dJGAGcy59NnoDYPdp2aEWFJq3v7gOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iTvpG9Vz;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0663D606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0663D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iTvpG9Vz
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c55ba309c2so1509089b6e.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 15:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378564; x=1797983364; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OkHQZ4g8trJq74Wtg9OrYOG3Dg22dNaf/gelAD7ODVk=;
        b=iTvpG9VzAUdR7w++jUtzssK6YiwGg8rOqZuaQ7K/iRsA3sWpEL4N8UQd23MPiay4Sb
         3KIgZW935aka/6TpaN1aP1KyZUwGKTBfldyg7ZQXtotvop/hQmZCLVqHN7M4b1KuM9jo
         zH5hn98I7panr7+53o87UV+8vRyGITBinkX7tXnlvbGZkwfm7jdQ9DYgsSt/iCg//ri+
         hHFYbzp7o8epfzFi33Z9D3U1H5YiNeJfJfgZQx5lOyq3wwLUwomfjE4BD1h2F4G//5sF
         LA6FMjcHdsKlL2viusRtYeUcD2ohNdjbwYjb072Kx1vMJUGDrOZN2UJ5WO9TU9oBDk8B
         U+uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378564; x=1797983364;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OkHQZ4g8trJq74Wtg9OrYOG3Dg22dNaf/gelAD7ODVk=;
        b=kPdstSTJmP5+FTN11jAFHscRN+/jMMe58dOImmDW6wedVo3/F5W7d37dvTcY4xb+1V
         18Cybn/gVnmOhSoWYE8Xb4Gm7znenFQI5RaPSaL2dxvdF783vZMFY88zCxDObRLR+1Bq
         5AGpxnmNQErBGuVgSFpHfd8Iqu2sl2ZuVgkZK/86QmH2uGyB79VF/Y1dVzThkwZ2WUUw
         LbEGnLJ8GEXxFJJKcxuwhtLrFl4BHccAJOJu1EDMWSpE626DIi83vOnKgIjpoL+D0036
         htzFHZuMmqmSg5BjciPvU9AatTkKSvAsreoyOoGdEAUUyw+hztXJtNEeDv+wJx0nKyb8
         uaKA==
X-Forwarded-Encrypted: i=1; AL+hErGhps3kojK/4+tNv4MwLIC0sPLUaNtNujnQsd82Jr/dhmyd0EdxFgZ9ZMn2TpFt3c7C9rBPcAiYhKky8Y4ctNU9@vger.kernel.org
X-Gm-Message-State: AB4q+uHZWKMA+gA12UHczh64AXz3UuRGhVACTUCnmw3IvEywXi0t43We
	YRXMeGLhU7Fed7BhrTesFtU+D+jPkW4U0Uy+PmeTFEjED90/MPD7lJFOy8Z4hGZqGQ+SJwoN+U5
	xKuw4verbhA==
X-Received: from oiaj9-n1.prod.google.com ([2002:a05:6808:8189:10b0:580:32f7:d02b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1b8b:b0:57f:e08:1e2c
 with SMTP id 5614622812f47-581f1e194b0mr1286738b6e.12.1797378563688; Tue, 15
 Dec 2026 15:49:23 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:31 -0800
In-Reply-To: <20261215234834.2625121-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215234834.2625121-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215234834.2625121-15-irogers@google.com>
Subject: [PATCH v5 14/16] perf test: Make the CPUID matching test architecture independent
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
Reviewed-by: James Clark <james.clark@linaro.org>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

