Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292107;
	b=TmlQj4hnpyjdMSv1l+EwYHG7HYxhF6Npu9O0q7W3zBEaoxYT53hze/xWTQHdKJ9yNA/l
	 vWmmg6odcXtpxyg6i+pQDnMMAVXK/zxlTo1QwwicYg3iBQ3WXhGiHQ6U2gB8/soGzhD9j
	 s9fbj4ADMOfbtizYc0z2CMRkPN36yjJ33BogAoyFNNP1W/ozfsTzSq8HYvkYTlm40ocZS
	 xkEt9DrRUfKXYfvS/rwwKHJisnvGJ1Y2Ec/oi50mHPqTll452KKaTDoFEflZ8+d0zp1vV
	 NaQKpC/rUvJ2f7ZjcNHl5KZtLrNMJawNAh0LsbhX2JhqZfdQ/+PcCQpS813MK4n6+Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8THhwGzvitFlDlHmuidq/rmpkq35nQP4KmLCLXu7fy8=;
	b=eg6KRlCceONsxi8RKEdFLzhYsCkFdn1Rgg1ZIv8gGsn3c6h8H8ZdmsgFo1pR2OFtHwMW
	 el7GzKBZ0xhRY/2eEfbQSc28iTn5yg9o8C9OjWtGed5cosw7ZEmx1zCjI0BUe2V28+nVL
	 lUFWhoZSSlpy/mccl0B/bil5Sbd9WS0Fl4d3orfKmVNeI9cllxo52+Hd4FFXiBPIQit/q
	 9WK5RoQpZPQzh9WiUNtNvI+nO5spoYEz1LeiDBtt4ZmMod/6+39pklGyubpO1SB1No3cK
	 SLSD3n73Ka2MT9aozan/M1UmLdzE6IqAQ9m4ev8Gd0nI5FQzt8agdTl5tW9wPmzxvZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QORS13xC;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD71606A33E
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD71606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QORS13xC
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5ffcf15feso109683c88.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292106; x=1797896906; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8THhwGzvitFlDlHmuidq/rmpkq35nQP4KmLCLXu7fy8=;
        b=QORS13xCEjjM+28jSwIeA83PbCcUDOBSMVVG5kqshsKuqhYHfwxIz/z/UXtMXUkMjP
         ElBFG3k4MUjQAPrDDCglVEaQVX7wzYYRm5MsBv2RteHUgN2lSkU3m8hglRfHlqYuzsPg
         HnqH9icTuYWZERGQLzttsaywrEtzqc1S9QMnUHUmIoL9mwj5PwH/mkFc6AyRmUNWXwXM
         SIqzDYGUk0ADjGir8iIf9zRCPAat4FvX8hAGd2GAy7Xq131gA3nm97xQSyJ4rAU7Rg7y
         /ScUrYqHiMa6uu5zY0pdKViIm/svVro+qrLfVnyQhMpZWk8S89/nVeDoESbHDdRl5F8W
         vYVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292106; x=1797896906;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8THhwGzvitFlDlHmuidq/rmpkq35nQP4KmLCLXu7fy8=;
        b=b4ksiIWo8vEpTHltkSJssYHQw1gEcZLfiCC4IivC2JJT+UoZ5yEzGVd5VX4FcH/6YD
         zXp0ADzXcnprB/o0+xLA6aJQ53+jW068YuoLEVJgCC1XLCiK1sZZTPrkPmGfb5a87496
         htAoLFgZ7DcscFk3UhX1ZZj+hQzbWhaJYJc9e47Ie26sZCc2yPndq/yw2cEmw0YaNWcb
         klL+2iUZqQYEvftIn2e2MEQ5u4MlfisjgSKgShloXZtyk63fD32syrwcImM8Zuyf/vBZ
         tAZEnnWdkIEgVs39DG4HaNMT2mm4YID3qbn6YKYPVOI8fn8yrPB373A1FMgAyMFRzsVw
         hXlw==
X-Forwarded-Encrypted: i=1; AL+hErG7tf9ib/8I5iBXgGmF936NMtzFkSWvFvT41jyaaZMLPFKXEdNTL+uo856ZeEvc2nU5Q2gd+hH9wpfEs+qByEU9@vger.kernel.org
X-Gm-Message-State: APuU4Z8KUEF43ODBWxtpgjadwSdFG5FdQp5dyu4vYI5Tru78H79EHOxs
	HjaUbWVaB+Surj7CcaqSaRp2PAECDnHJrLr4Wr4kKQ93MB3uJAgzk5qAvydVmjhAks2/UCzQ7vb
	Dfq7MJyB9kQ==
X-Received: from dlbsn7.prod.google.com ([2002:a05:7022:b907:b0:1b5:2d3d:de79])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:418f:20b0:179:a1d0:be39
 with SMTP id a92af1059eb24-1b783c0a250mr172664c88.29.1797292106069; Mon, 14
 Dec 2026 15:48:26 -0800 (PST)
Date: Mon, 14 Dec 2026 15:47:43 -0800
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
Message-ID: <20261214234747.2858617-13-irogers@google.com>
Subject: [PATCH v4 12/16] perf header: Pass e_machine to strcmp_cpuid_str()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The format of a CPUID depends on its architecture, but
strcmp_cpuid_str() is only given the two CPUID strings and its
architecture specific implementations assume the CPUIDs are for the
architecture perf was built for.

Pass the ELF machine of the CPUIDs' architecture to strcmp_cpuid_str()
so that CPUIDs can be compared according to their architecture rather
than the host's (explicitly including <stdint.h> in util/header.h for
uint16_t). The pmu-events tables pass their e_machine, comparisons
against the live host's CPUID pass EM_HOST, the arm64 CPUID matching
test passes EM_AARCH64, and expr__strcmp_cpuid_str() uses a new
pmu_metrics_table__find_e_machine() helper so cross-architecture
PERF_CPUID overrides (including PERF_CPUID=testcpu) use the matched
table's e_machine instead of EM_HOST. The architecture specific
implementations don't yet use the argument.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/arch/arm64/tests/cpuid-match.c | 17 +++++++++--------
 tools/perf/arch/arm64/util/header.c       |  2 +-
 tools/perf/arch/x86/util/header.c         |  2 +-
 tools/perf/arch/x86/util/pmu.c            | 10 ++++++----
 tools/perf/pmu-events/empty-pmu-events.c  | 16 ++++++++++++----
 tools/perf/pmu-events/jevents.py          | 16 ++++++++++++----
 tools/perf/pmu-events/pmu-events.h        |  5 +++++
 tools/perf/util/expr.c                    |  3 ++-
 tools/perf/util/header.c                  |  3 ++-
 tools/perf/util/header.h                  |  7 ++++++-
 10 files changed, 56 insertions(+), 25 deletions(-)

diff --git a/tools/perf/arch/arm64/tests/cpuid-match.c b/tools/perf/arch/arm64/tests/cpuid-match.c
index e8e3947cca18..b073ac33ea9b 100644
--- a/tools/perf/arch/arm64/tests/cpuid-match.c
+++ b/tools/perf/arch/arm64/tests/cpuid-match.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/compiler.h>
+#include <elf.h>
 
 #include "arch-tests.h"
 #include "tests/tests.h"
@@ -9,28 +10,28 @@ int test__cpuid_match(struct test_suite *test __maybe_unused,
 			     int subtest __maybe_unused)
 {
 	/* midr with no leading zeros matches */
-	if (strcmp_cpuid_str("0x410fd0c0", "0x00000000410fd0c0"))
+	if (strcmp_cpuid_str(EM_AARCH64, "0x410fd0c0", "0x00000000410fd0c0"))
 		return -1;
 	/* Upper case matches */
-	if (strcmp_cpuid_str("0x410fd0c0", "0x00000000410FD0C0"))
+	if (strcmp_cpuid_str(EM_AARCH64, "0x410fd0c0", "0x00000000410FD0C0"))
 		return -1;
 	/* r0p0 = r0p0 matches */
-	if (strcmp_cpuid_str("0x00000000410fd480", "0x00000000410fd480"))
+	if (strcmp_cpuid_str(EM_AARCH64, "0x00000000410fd480", "0x00000000410fd480"))
 		return -1;
 	/* r0p1 > r0p0 matches */
-	if (strcmp_cpuid_str("0x00000000410fd480", "0x00000000410fd481"))
+	if (strcmp_cpuid_str(EM_AARCH64, "0x00000000410fd480", "0x00000000410fd481"))
 		return -1;
 	/* r1p0 > r0p0 matches*/
-	if (strcmp_cpuid_str("0x00000000410fd480", "0x00000000411fd480"))
+	if (strcmp_cpuid_str(EM_AARCH64, "0x00000000410fd480", "0x00000000411fd480"))
 		return -1;
 	/* r0p0 < r0p1 doesn't match */
-	if (!strcmp_cpuid_str("0x00000000410fd481", "0x00000000410fd480"))
+	if (!strcmp_cpuid_str(EM_AARCH64, "0x00000000410fd481", "0x00000000410fd480"))
 		return -1;
 	/* r0p0 < r1p0 doesn't match */
-	if (!strcmp_cpuid_str("0x00000000411fd480", "0x00000000410fd480"))
+	if (!strcmp_cpuid_str(EM_AARCH64, "0x00000000411fd480", "0x00000000410fd480"))
 		return -1;
 	/* Different CPU doesn't match */
-	if (!strcmp_cpuid_str("0x00000000410fd4c0", "0x00000000430f0af0"))
+	if (!strcmp_cpuid_str(EM_AARCH64, "0x00000000410fd4c0", "0x00000000430f0af0"))
 		return -1;
 
 	return 0;
diff --git a/tools/perf/arch/arm64/util/header.c b/tools/perf/arch/arm64/util/header.c
index 95e71c4f6c78..ee28add836b5 100644
--- a/tools/perf/arch/arm64/util/header.c
+++ b/tools/perf/arch/arm64/util/header.c
@@ -87,7 +87,7 @@ char *get_cpuid_str(struct perf_cpu cpu)
  *
  * Return 1 if the CPU type is different or the version of idstr is lower.
  */
-int strcmp_cpuid_str(const char *mapcpuid, const char *idstr)
+int strcmp_cpuid_str(uint16_t e_machine __maybe_unused, const char *mapcpuid, const char *idstr)
 {
 	u64 map_id = strtoull(mapcpuid, NULL, 16);
 	char map_id_variant = FIELD_GET(MIDR_VARIANT_MASK, map_id);
diff --git a/tools/perf/arch/x86/util/header.c b/tools/perf/arch/x86/util/header.c
index 412977f8aa83..b65856f3b846 100644
--- a/tools/perf/arch/x86/util/header.c
+++ b/tools/perf/arch/x86/util/header.c
@@ -91,7 +91,7 @@ static bool is_full_cpuid(const char *id)
 	return false;
 }
 
-int strcmp_cpuid_str(const char *mapcpuid, const char *id)
+int strcmp_cpuid_str(uint16_t e_machine __maybe_unused, const char *mapcpuid, const char *id)
 {
 	regex_t re;
 	regmatch_t pmatch[1];
diff --git a/tools/perf/arch/x86/util/pmu.c b/tools/perf/arch/x86/util/pmu.c
index fd4491fda117..37269154e5e7 100644
--- a/tools/perf/arch/x86/util/pmu.c
+++ b/tools/perf/arch/x86/util/pmu.c
@@ -22,6 +22,7 @@
 #include "util/debug.h"
 #include "util/env.h"
 #include "util/header.h"
+#include "dwarf-regs.h"
 
 #define GENUINE_INTEL_SPR "GenuineIntel-6-8F"
 #define GENUINE_INTEL_EMR "GenuineIntel-6-CF"
@@ -41,7 +42,8 @@ static void init_snc_support(void)
 	char *cpuid = get_cpuid_str((struct perf_cpu){0});
 
 	for (size_t i = 0; i < ARRAY_SIZE(supported_cpuids); i++) {
-		cached_snc_supported = cpuid && strcmp_cpuid_str(supported_cpuids[i], cpuid) == 0;
+		cached_snc_supported = cpuid &&
+			strcmp_cpuid_str(EM_HOST, supported_cpuids[i], cpuid) == 0;
 		if (cached_snc_supported)
 			break;
 	}
@@ -173,11 +175,11 @@ static void init_snc_map(void)
 	case 2:
 		cpuid = get_cpuid_str((struct perf_cpu){ 0 });
 		if (cpuid) {
-			if (strcmp_cpuid_str(GENUINE_INTEL_SPR, cpuid) == 0 ||
-			    strcmp_cpuid_str(GENUINE_INTEL_EMR, cpuid) == 0) {
+			if (strcmp_cpuid_str(EM_HOST, GENUINE_INTEL_SPR, cpuid) == 0 ||
+			    strcmp_cpuid_str(EM_HOST, GENUINE_INTEL_EMR, cpuid) == 0) {
 				cached_imc_snc_map = spr_emr_snc2_map;
 				cached_imc_snc_map_len = ARRAY_SIZE(spr_emr_snc2_map);
-			} else if (strcmp_cpuid_str(GENUINE_INTEL_GNR, cpuid) == 0) {
+			} else if (strcmp_cpuid_str(EM_HOST, GENUINE_INTEL_GNR, cpuid) == 0) {
 				cached_imc_snc_map = gnr_snc2_map;
 				cached_imc_snc_map_len = ARRAY_SIZE(gnr_snc2_map);
 			}
diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-events/empty-pmu-events.c
index 21dd1c9104f7..d36892237062 100644
--- a/tools/perf/pmu-events/empty-pmu-events.c
+++ b/tools/perf/pmu-events/empty-pmu-events.c
@@ -5864,7 +5864,7 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 			}
 
 			if (pmu_events_map__is_host_arch(map) &&
-			    !strcmp_cpuid_str(map->cpuid, cpuid))
+			    !strcmp_cpuid_str(map->e_machine, map->cpuid, cpuid))
 				break;
 		}
 		if (!map && from_env) {
@@ -5879,7 +5879,7 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 
 				if (strcmp(map->arch, "common") != 0 &&
 				    !pmu_events_map__is_host_arch(map) &&
-				    !strcmp_cpuid_str(map->cpuid, cpuid))
+				    !strcmp_cpuid_str(map->e_machine, map->cpuid, cpuid))
 					break;
 			}
 		}
@@ -5975,13 +5975,21 @@ const struct pmu_metrics_table *pmu_metrics_table__default(void)
 	return NULL;
 }
 
+uint16_t pmu_metrics_table__find_e_machine(void)
+{
+	struct perf_cpu cpu = { -1 };
+	const struct pmu_events_map *map = map_for_cpu(cpu);
+
+	return map ? map->e_machine : EM_HOST;
+}
+
 const struct pmu_events_table *find_core_events_table(uint16_t e_machine, const char *cpuid)
 {
 	for (const struct pmu_events_map *tables = &pmu_events_map[0];
 	     tables->arch;
 	     tables++) {
 		if (pmu_events_map__e_machine_matches(tables, e_machine) &&
-		    !strcmp_cpuid_str(tables->cpuid, cpuid))
+		    !strcmp_cpuid_str(tables->e_machine, tables->cpuid, cpuid))
 			return &tables->event_table;
 	}
 	return NULL;
@@ -5993,7 +6001,7 @@ const struct pmu_metrics_table *find_core_metrics_table(uint16_t e_machine, cons
 	     tables->arch;
 	     tables++) {
 		if (pmu_events_map__e_machine_matches(tables, e_machine) &&
-		    !strcmp_cpuid_str(tables->cpuid, cpuid))
+		    !strcmp_cpuid_str(tables->e_machine, tables->cpuid, cpuid))
 			return &tables->metric_table;
 	}
 	return NULL;
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 07a3acae1a10..b474c28068c2 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -1963,7 +1963,7 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 \t\t\t}
 
 \t\t\tif (pmu_events_map__is_host_arch(map) &&
-\t\t\t    !strcmp_cpuid_str(map->cpuid, cpuid))
+\t\t\t    !strcmp_cpuid_str(map->e_machine, map->cpuid, cpuid))
 \t\t\t\tbreak;
 \t\t}
 \t\tif (!map && from_env) {
@@ -1978,7 +1978,7 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 
 \t\t\t\tif (strcmp(map->arch, "common") != 0 &&
 \t\t\t\t    !pmu_events_map__is_host_arch(map) &&
-\t\t\t\t    !strcmp_cpuid_str(map->cpuid, cpuid))
+\t\t\t\t    !strcmp_cpuid_str(map->e_machine, map->cpuid, cpuid))
 \t\t\t\t\tbreak;
 \t\t\t}
 \t\t}
@@ -2074,13 +2074,21 @@ const struct pmu_metrics_table *pmu_metrics_table__default(void)
 \treturn NULL;
 }
 
+uint16_t pmu_metrics_table__find_e_machine(void)
+{
+\tstruct perf_cpu cpu = { -1 };
+\tconst struct pmu_events_map *map = map_for_cpu(cpu);
+
+\treturn map ? map->e_machine : EM_HOST;
+}
+
 const struct pmu_events_table *find_core_events_table(uint16_t e_machine, const char *cpuid)
 {
 \tfor (const struct pmu_events_map *tables = &pmu_events_map[0];
 \t     tables->arch;
 \t     tables++) {
 \t\tif (pmu_events_map__e_machine_matches(tables, e_machine) &&
-\t\t    !strcmp_cpuid_str(tables->cpuid, cpuid))
+\t\t    !strcmp_cpuid_str(tables->e_machine, tables->cpuid, cpuid))
 \t\t\treturn &tables->event_table;
 \t}
 \treturn NULL;
@@ -2092,7 +2100,7 @@ const struct pmu_metrics_table *find_core_metrics_table(uint16_t e_machine, cons
 \t     tables->arch;
 \t     tables++) {
 \t\tif (pmu_events_map__e_machine_matches(tables, e_machine) &&
-\t\t    !strcmp_cpuid_str(tables->cpuid, cpuid))
+\t\t    !strcmp_cpuid_str(tables->e_machine, tables->cpuid, cpuid))
 \t\t\treturn &tables->metric_table;
 \t}
 \treturn NULL;
diff --git a/tools/perf/pmu-events/pmu-events.h b/tools/perf/pmu-events/pmu-events.h
index 31fb58d8623a..5a26ea1c8858 100644
--- a/tools/perf/pmu-events/pmu-events.h
+++ b/tools/perf/pmu-events/pmu-events.h
@@ -137,6 +137,11 @@ const struct pmu_events_table *perf_pmu__find_events_table(struct perf_pmu *pmu)
 const struct pmu_events_table *perf_pmu__default_core_events_table(void);
 const struct pmu_metrics_table *pmu_metrics_table__find(void);
 const struct pmu_metrics_table *pmu_metrics_table__default(void);
+/*
+ * Return the ELF machine of the active CPUID's pmu_events_map (including any
+ * PERF_CPUID override), or EM_HOST if no map matches.
+ */
+uint16_t pmu_metrics_table__find_e_machine(void);
 /*
  * Find the core events or metrics table for a CPUID of the architecture with
  * ELF machine @e_machine. The test and common tables use EM_NONE.
diff --git a/tools/perf/util/expr.c b/tools/perf/util/expr.c
index f1164c4666b1..f264ddb84f70 100644
--- a/tools/perf/util/expr.c
+++ b/tools/perf/util/expr.c
@@ -14,6 +14,7 @@
 #include <util/expr-flex.h>
 #include "util/hashmap.h"
 #include "util/header.h"
+#include "pmu-events/pmu-events.h"
 #include "util/pmu.h"
 #include <perf/cpumap.h>
 #include <linux/err.h>
@@ -485,7 +486,7 @@ double expr__strcmp_cpuid_str(const struct expr_parse_ctx *ctx __maybe_unused,
 	if (!cpuid)
 		return NAN;
 
-	ret = !strcmp_cpuid_str(test_id, cpuid);
+	ret = !strcmp_cpuid_str(pmu_metrics_table__find_e_machine(), test_id, cpuid);
 
 	free(cpuid);
 	return ret;
diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
index 41585580d7f2..effa7f158c76 100644
--- a/tools/perf/util/header.c
+++ b/tools/perf/util/header.c
@@ -982,7 +982,8 @@ char *get_cpuid_allow_env_override(struct perf_cpu cpu)
  * cpuid string generated on this platform.
  * Otherwise return non-zero.
  */
-int __weak strcmp_cpuid_str(const char *mapcpuid, const char *cpuid)
+int __weak strcmp_cpuid_str(uint16_t e_machine __maybe_unused, const char *mapcpuid,
+			    const char *cpuid)
 {
 	regex_t re;
 	regmatch_t pmatch[1];
diff --git a/tools/perf/util/header.h b/tools/perf/util/header.h
index dfd48f3efb90..92f3e2a7ff34 100644
--- a/tools/perf/util/header.h
+++ b/tools/perf/util/header.h
@@ -7,6 +7,7 @@
 #include <sys/types.h>
 #include <stdio.h> // FILE
 #include <stdbool.h>
+#include <stdint.h>
 #include <linux/bitmap.h>
 #include <linux/types.h>
 #include "env.h"
@@ -220,7 +221,11 @@ char *get_cpuid_str(struct perf_cpu cpu);
 
 char *get_cpuid_allow_env_override(struct perf_cpu cpu);
 
-int strcmp_cpuid_str(const char *s1, const char *s2);
+/*
+ * Compare a CPUID from a pmu-events mapfile.csv, @mapcpuid, with @cpuid for
+ * the architecture with ELF machine @e_machine. Returns 0 on a match.
+ */
+int strcmp_cpuid_str(uint16_t e_machine, const char *mapcpuid, const char *cpuid);
 
 struct cpu_domain_map **build_cpu_domain_map(u32 *schedstat_version, u32 *max_sched_domains,
 					     u32 nr);
-- 
2.56.1.987.g2ec0ab4260-goog

