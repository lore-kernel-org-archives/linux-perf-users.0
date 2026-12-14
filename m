Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292115;
	b=rahtqqtonNpghu4sNm72G764qMCrDIlfNLXBZ49zVthHCDga88GEq14yoGNZGwI3WmfY
	 Nx9lxCv/BWnKrtGoYJbwZLJkr7cQ2t113g8+/RAYUY1OlCrCzcEcYFlmZahye/FD8Nas7
	 4tnMGVZMsiqaIYSUIdfST1528pY/BoR4RZt1yWK+ml2+AQUuefhPH9ZvgtISzjQ5mBiPG
	 4lyStz/lEHYKvVVG/T58Yzngolw908sDqlo+Zh0194HeEnjmdx/7H1UJRMz+VLB0maQPZ
	 GfaqRtIhkgA2+WxODY6EFxUXl/0ot+y9YlF6N6Y0KjkMakm75pofdogwvIoo5JB/WBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EgD4zXt7QUWnrUGaXd5e6dK1dbcrPB0MFWUnSyQQoig=;
	b=BN61ld4IbwFZq/oi/N8388XN3347PVyE7AzxVQbKOKg7VWw5eNpPk1RSKb8CBufN/78h
	 rBMH4/G3jJZFDJK38GjTTvVVuA8UldT2EL4FHmWuNUoFXrTgLd6gDTA4EE5A+iARbMuI2
	 J8QttWaJq31aHj708ZzfQO9khKXXXLghCuOvM7cS5tX592IuUl/4+s7SQJStctcK1tIyJ
	 VB/o/fPT/iaHoZBmwT0HgdvTI8lpJ1y2X+Y2oM6dR92jnrACIOXj0072/9A72Pn7ub7gl
	 3chVpQ4Smmfj6HOcgLWrMmKciLtxhWr0KMtQTrV1yLxivRajhslPvlvRTagq6EtkPxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eQZTlH4d;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB41606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eQZTlH4d
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4ba0e4ca606so76605fac.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292114; x=1797896914; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgD4zXt7QUWnrUGaXd5e6dK1dbcrPB0MFWUnSyQQoig=;
        b=eQZTlH4dN5PPAq6Rm2EG2MtkQOe1ayDKahaorZsR6kkKOfs6SwUjC/cOAs1cbyEL0V
         nSkBu7JM/tscxkqx+ap58Kjdp9XSvnv2xUyXrff77Uh9fPkLWZ3ecDx+d2HH25w3+c2w
         Pv4ClOTUNALkGnEU9BcvxXmPLPOvC9V5IOEeKlrDuT87HFu5y5A6I9/Q0PqkxN4pzMrF
         gwsyxK/l2wkepyfHHPUpocmHQvqUtJ19qDX0l/OFgjv2UsbhKFbeDnR8cTOlPslUiPXq
         I6hf/Gyqw7H9xA4Lv9F4lHH1MWjp3e7RN/Kya2fzev6OMotsARMGHLl3Q5IIpaEuUFWI
         H85A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292114; x=1797896914;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EgD4zXt7QUWnrUGaXd5e6dK1dbcrPB0MFWUnSyQQoig=;
        b=o8azvr5W7bEPmo4QVWWhUqL7aZO8WBonHqtrC2215kSOL6WDOgeBT2Gzdh9KjAgVYj
         NMJCAwN9r53rkbRRKH1sYhDwjdRa/tO47N0XXNpeA2rpoNZ1Z//8G64cwxAYd6TmpxLl
         eLOKHZcBYsWiUUO3dr9mqvjSCyAEV0jFLM4cP37g648Bt3YT566R1wNf65OeMK4dz72e
         VRdF7Acr+T77cQBlO5EIcACxI8Kknmb5EyXiQeiPH7j42wnYVGvUJ6uIC/1daw8UelUk
         gwSmsBdRYabxJGK0KmPU7c3ccpnQdhLnMeGxRjqmVrr1YyE1mQt30sRehtxTQxvD4Nj7
         9rtg==
X-Forwarded-Encrypted: i=1; AL+hErEOCqxXOrywEN4ql+L08DRqf6pfO5XiOErTpfxJ8kz7yT9sTHrQZPZRvOPOd30hCi9OreOqx5u1HG/pm5KKaJ8k@vger.kernel.org
X-Gm-Message-State: AB4q+uEOw/IMKPrAhg2ZNENsamUv1oCJFkUJ4Ht4rcf0rSY0+gQ4JgFh
	RKNDn4QHCpyR99j/XaJKlZCtWyIz20iVCVl4ueaKJW45Smx3aMWzEFSz85nbiqzECnS9oNvlHOS
	UwFGCESxPdQ==
X-Received: from oacoj41.prod.google.com ([2002:a05:6871:5829:b0:494:aed6:35aa])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:1f19:b0:4e5:6555:bd3c
 with SMTP id 586e51a60fabf-4fef2d778d5mr7449473fac.25.1797292113504; Mon, 14
 Dec 2026 15:48:33 -0800 (PST)
Date: Mon, 14 Dec 2026 15:47:45 -0800
In-Reply-To: <20261214234747.2858617-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214234747.2858617-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234747.2858617-15-irogers@google.com>
Subject: [PATCH v4 14/16] perf test: Make the CPUID matching test architecture independent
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

