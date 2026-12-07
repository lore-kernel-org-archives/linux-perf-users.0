Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618050;
	b=sXYUY7HVuoVqdJ0KNq9CvMsn+Xh0VGkacgukl+myzAsicDY2omhzLbKPG1gvlODigPlx
	 IeOUjmJxxXvPg+13VWl9ftGPyj4zawWnQtFMfvJr+E+ZdbKkKkN1EuB8S+g4M3v3/lD6C
	 kTmvjJKt/DbIZ0hPlgS287FonsDToLlfrNeLEfqwJyJxVZ97bg/UGUeSEwtYFqGkDvWr0
	 eqYupd1Y4JZ1mw+63TZuJi9FSyOGNqq6+GyOcltpskgTCw6zsvgES7LPlfHN4bxCLy71B
	 LuRR6G9ZaNL2IzagApD7hgxgF4bPo/sTwMk8lQsVAhG0pgRYMsT+Plh5yW65PVNHrcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4otg6Gn8n2Dql3BDSZV29l3v0L06DuBv9PvB6qLGz0E=;
	b=r9mfU/rVvuevTPLapCa5byMhCtB4I51Vf5fmg5MDJJxAdIHqtDKplZpVIrPLjk8nYHJO
	 dyQ3bqbBlwEZGGJP76Y+smwhHfq8idHqE6cARV46YFy3aUfV7nn5+4MGtmEVtjiL0cttx
	 gfoFHG2B0IZIsFmpKRbkqcIRxPeYoufxtmK/NF1LPvjdeV4oQq4rIwk0jw4t4B6fUg43h
	 7zNUpifbU61U5IzewksIXUBAiFYS8RnASkeWJ7TvbAnekk6t70NQDHeDt3XcXAJ1DisL2
	 hi9qCLIq+Jc4GWUq+Urlin+F5YU+pSqQyPRI+Ei/3HJDPzX/TChN7U8LG03wVPN9A0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mZGpBDfP;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99A5606A324
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A99A5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mZGpBDfP
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so5031662eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618049; x=1797222849; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4otg6Gn8n2Dql3BDSZV29l3v0L06DuBv9PvB6qLGz0E=;
        b=mZGpBDfPvPPN+639AP+wDz9jYXvFADzyKx+qTQ+7ZzgpB2ZuxovxNPgZDb8AHlt7gr
         z/MgSIS/PRQTNIoQDQcNGaQc4hg62B6UjRi2vnRbIpA9nH6Jiqhgm+xcrysy/YZmv48A
         vetzXEc9uhNYAzvnjBaYukZdf2VBpENTY+QBC+n/JGQI130BiDq49VRP24LGqIUviIFB
         dxXSOjeHZpNe4RwHjpGukaEAZroCSrdb22Qo02oxt7BTBvrJb6O6FJH8wp7Xgr9v0jC4
         h7oQiKbCr+mo7uxBrjxpo9PSoXpPmCUMN+bIu4v7QJY16mm7B3PBw6TgG0C/zmTuloF2
         gQ0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618049; x=1797222849;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4otg6Gn8n2Dql3BDSZV29l3v0L06DuBv9PvB6qLGz0E=;
        b=LJzhk95L1UYRJdwhSPbJDUIzb16kDvPqHwmiWPP7o0ufp7+K66/tOhAUr8HknC9WKx
         H4/K7MIme5cns6igBpttPkgoYW3FT21FiIkewYBAVyZKH+reAg5XxLjs4anCmsElx4uC
         R9paZtXIUGopK9yW7xO9dZJuBKqReKhfT7Lp71IjboywuCN4wrEF8dL5XH84fKrBMyrb
         s6Z6MC6HmehoTlUV1oZgBpSYSIoDmkKuPCwJbQ5SMNhpWvp9npLFBQ6BH0I/iJqZDIKi
         3B/9Y7HknSrCyriQgRy8iLG4iz92eCfhD0Kd/BYtVEN6SoJR9PeqlIFoLgNfoEW13B2z
         DYnA==
X-Gm-Message-State: AB4q+uF82L7L41N2U0VhIyhdQAydU29dzk23SkiD0M3EhRiMvC4g2Yvt
	1QI34MZfFGatcjSYhIvKpXyD77ns+SsOt3vPQBCD5z1nBrbXpMPReWZ81LywHpReRag33/GZMTn
	XJLF8HBSzBQ==
X-Received: from dybnl5.prod.google.com ([2002:a05:7300:cf85:b0:386:c57e:ee36])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:20c9:10b0:386:b26b:d67a
 with SMTP id 5a478bee46e88-38756aa4c35mr7593090eec.12.1796618048492; Sun, 06
 Dec 2026 20:34:08 -0800 (PST)
Date: Sun,  6 Dec 2026 20:32:58 -0800
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043316.1158103-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-16-irogers@google.com>
Subject: [PATCH v4 15/32] perf test: Make the CPUID matching test architecture independent
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The arm64 CPUID matching test called strcmp_cpuid_str(), whose arm64
MIDR comparison was only built for arm64. Now that strcmp_cpuid_str()
is given the ELF machine of the CPUIDs and all of its comparisons are
in util/header.c, the test can run on every architecture.

Move the test from arch/arm64/tests to tests, as a "CPUID matching"
suite with an "arm64 MIDR" test case.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/arch/arm64/include/arch-tests.h     |  1 -
 tools/perf/arch/arm64/tests/Build              |  1 -
 tools/perf/arch/arm64/tests/arch-tests.c       |  4 ----
 tools/perf/tests/Build                         |  1 +
 tools/perf/tests/builtin-test.c                |  1 +
 .../perf/{arch/arm64 => }/tests/cpuid-match.c  | 18 ++++++++++++++----
 tools/perf/tests/tests.h                       |  1 +
 7 files changed, 17 insertions(+), 10 deletions(-)
 rename tools/perf/{arch/arm64 => }/tests/cpuid-match.c (74%)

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
index a95ca6cbcb6d..23f6a8fbadd1 100644
--- a/tools/perf/tests/Build
+++ b/tools/perf/tests/Build
@@ -45,6 +45,7 @@ perf-test-y += stat.o
 perf-test-y += event_update.o
 perf-test-y += event-times.o
 perf-test-y += expr.o
+perf-test-y += cpuid-match.o
 perf-test-y += backward-ring-buffer.o
 perf-test-y += sdt.o
 perf-test-y += is_printable_array.o
diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index f88e4ad8a319..667dff6b7c8a 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -194,6 +194,7 @@ static struct test_suite *generic_tests[] = {
 	&suite__subcmd_help,
 	&suite__kallsyms_split,
 	&suite__namespaces,
+	&suite__cpuid_match,
 	NULL,
 };
 
diff --git a/tools/perf/arch/arm64/tests/cpuid-match.c b/tools/perf/tests/cpuid-match.c
similarity index 74%
rename from tools/perf/arch/arm64/tests/cpuid-match.c
rename to tools/perf/tests/cpuid-match.c
index b073ac33ea9b..83e2ca39a853 100644
--- a/tools/perf/arch/arm64/tests/cpuid-match.c
+++ b/tools/perf/tests/cpuid-match.c
@@ -1,13 +1,13 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/compiler.h>
 #include <elf.h>
+#include <stddef.h>
 
-#include "arch-tests.h"
-#include "tests/tests.h"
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
index c0fb260d3f2f..281cccbfaec2 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -205,6 +205,7 @@ DECLARE_SUITE(uncore_event_sorting);
 DECLARE_SUITE(subcmd_help);
 DECLARE_SUITE(kallsyms_split);
 DECLARE_SUITE(namespaces);
+DECLARE_SUITE(cpuid_match);
 
 /*
  * PowerPC and S390 do not support creation of instruction breakpoints using the
-- 
2.56.1.915.g69d5ec7298-goog

