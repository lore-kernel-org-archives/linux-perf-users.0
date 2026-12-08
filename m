Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766697;
	b=mZxRjRAtXdM9Mk1QezCipHHI75pz0YZJAIE+fI51iBSEK6mO32Y0HPNCTnoA4BPPeu29
	 i61Cwazmw2T9lxER1kcrqE1q3BWuzUShI5W8T2lth6TT+5VAM2AzzPKn3SySkromP2OwC
	 zBwhNJfvuaxtWyjdVcwWJKOYSZLvH41LsAdHKbFKKue66YUuNaAbClZXngjjK0rxyhAH1
	 n6XyU+rI+rjA7sTRgJ20vyB4l0s6DCEs5WpEgX3MmhuYe5GBsTkH6pS6ZEMfVxZsm2/8P
	 hsDVHcZyl4n6WyrC9FD/j9QLamOcaMPQP3vL3WMssqiwiFU8f+OLD0oSnaf8pvuPehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xk5NWUFurvLt2QFqfgl8oEisQMQeGsGNei6z1f1T4U0=;
	b=kepcxHChc/jhsR86K6tP2OiZumIboi0sSPrg56rkBWPLo0vW3Nb7LH/65pMZGBvJDQ0T
	 evg3lRd+zDQTNawkM+0yskVjNOWJRevkx9T+L72dTZ7aQZ6TG4WbzkMVVYwmoxCtwmDuu
	 T8q3ZtaT2ft8Ud908YsLT+2FTnhdRiIWzkVmKxs1Kcj4YCNGG05hvaJFCYExzgXXihitb
	 MnkH1/waaj0DuviCibEV2FTsfy6IHAt4LxVj5zNlviJH7wshlTV1LxA9doN9HuXsG61F2
	 ZzdaVMZRVx0uWi1FB4geahBJxa3AjA1ZBGN9OJ2WN7Yj7Ya8kPQU5nzhnwZ2HCCcXdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FIdYKGcD;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBED606A32F
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 21:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CBED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FIdYKGcD
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-45a07949855so94131fac.2
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 13:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766695; x=1797371495; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xk5NWUFurvLt2QFqfgl8oEisQMQeGsGNei6z1f1T4U0=;
        b=FIdYKGcDgzMf7xNvq6IkfB+wFMSlYSIQx/J2kq4QhfxYwdRgDY5/2uqDDi/xV4TDN7
         KZVydJIivfVAb3Zz7SHUnhbP55D14iF4oUHWAxmCNWdXl7mW5P1TwuUJmRxrRo/sYCQM
         S9+XvzW/va61URhXYHVMFpBI67+cZK2FdBWbHKorudZ0W25eJ1MbqFMjvQ7IQ10EQOib
         7KLfaXf79devJAJsz1ToTN0wyKYqPY6tvmfCcJbAQaoVqpPTYX1ibi62HvY13MBQ+feK
         w1PymM1cUL/HlX+U2LtU3D1fAVErbtmv3jNHNDfZ/SGQmNQWCveqNRTosOGGJA7S2wqF
         eekw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766695; x=1797371495;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xk5NWUFurvLt2QFqfgl8oEisQMQeGsGNei6z1f1T4U0=;
        b=NTptTHIZR9fbrC4RfcvPBjnrgtx8UGv9jZuwVr72nrSwELdLmh+wu7LHZix8MjXAfb
         PgQzedxYMWav98obCrtnPvwheNyeIMrVTT2ugsL6zUR19xWkmOQy7p2ngPVMbNGsBKy4
         0JO6gC8HJNImfySidAkw119/YTCwodNcpKI/TmJRXZeCQWwQBkNvVplh3OD/xBUnj6C4
         R7Dp1TADqsCrYPeriJ0EdXY9Q14I5onLBw6EcjpAg0OU8AwjMRKb5OEkM5IVa2r9/TFZ
         1IGEBORoOnlyBh8K2a12gANAFtwgZZxndG7SjF7MxRzfYM3vxmcWkbISQbyY90TaPdGJ
         n3Ig==
X-Forwarded-Encrypted: i=1; AL+hErGjDzlkGUbUedfQAnB7Q9hP8vuwKQqQEpS2VG3jd5rWF/Wsj8QFQqZBCuag2kRZkjDZEg0jIC1YcLj74D4/Jb5g@vger.kernel.org
X-Gm-Message-State: APuU4Z84qk5DgwH90Yp9d4sE76fVOkfDU3Ra5cX88AIOybrRbgzJX7Qd
	gTQwa6PWZEOQIGhVZq9Dvw+N0tFFA87EXtqgaTUSDk1CXId8bcCPZjocqpBNdDu4fEofwgOBQGJ
	Asi8mHQW3mQ==
X-Received: from oatm8-n1.prod.google.com ([2002:a05:687c:4488:10b0:4ad:6635:a7a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a1e:b0:574:54c:4e08
 with SMTP id 5614622812f47-57f93f967f2mr574968b6e.64.1796766695350; Tue, 08
 Dec 2026 13:51:35 -0800 (PST)
Date: Tue,  8 Dec 2026 13:50:41 -0800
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
Message-ID: <20261208215047.2349040-11-irogers@google.com>
Subject: [PATCH v1 10/16] perf pmu-events: Add e_machine to struct pmu_events_map
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The CPUID strings in the pmu-events mapfile.csv files have an
architecture specific format, such as "GenuineIntel-6-55-[56789ABCDEF]"
on x86 or a MIDR value like "0x00000000410fd0c0" on arm64. When perf is
built with JEVENTS_ARCH=all the tables of every architecture are
present and map_for_cpu() compared the host's CPUID against all of
them, even though only the host architecture's tables can match.

Record the ELF machine of each architecture's CPUIDs in struct
pmu_events_map, EM_NONE for the test and common tables, and have
map_for_cpu() first search tables matching EM_HOST using
e_machine__same_arch(). When PERF_CPUID is set in the environment and
no host-architecture table matches, fall back to searching the
non-common tables so PERF_CPUID=testcpu and cross-architecture
PERF_CPUID overrides continue to work, and track whether the cached
result came from PERF_CPUID so environment changes invalidate the
cache.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/empty-pmu-events.c | 42 +++++++++++++++++--
 tools/perf/pmu-events/jevents.py         | 53 ++++++++++++++++++++++--
 2 files changed, 89 insertions(+), 6 deletions(-)

diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-events/empty-pmu-events.c
index 5a4f4dede1f9..1a1c56bb3d25 100644
--- a/tools/perf/pmu-events/empty-pmu-events.c
+++ b/tools/perf/pmu-events/empty-pmu-events.c
@@ -4,6 +4,8 @@
 #include <pmu-events/pmu-events.h>
 #include "util/header.h"
 #include "util/pmu.h"
+#include <dwarf-regs.h>
+#include <elf.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdint.h>
@@ -5431,6 +5433,8 @@ struct pmu_metrics_table {
 struct pmu_events_map {
 	const char *arch;
 	const char *cpuid;
+	/* The ELF machine of the architecture's CPUIDs, EM_NONE for test and common. */
+	uint16_t e_machine;
 	struct pmu_events_table event_table;
 	struct pmu_metrics_table metric_table;
 };
@@ -5443,6 +5447,7 @@ static const struct pmu_events_map pmu_events_map[] = {
 {
 	.arch = "common",
 	.cpuid = "common",
+	.e_machine = EM_NONE,
 	.event_table = {
 		.pmus = pmu_events__common,
 		.num_pmus = ARRAY_SIZE(pmu_events__common),
@@ -5458,6 +5463,7 @@ static const struct pmu_events_map pmu_events_map[] = {
 {
 	.arch = "testarch",
 	.cpuid = "testcpu",
+	.e_machine = EM_NONE,
 	.event_table = {
 		.pmus = pmu_events__test_soc_cpu,
 		.num_pmus = ARRAY_SIZE(pmu_events__test_soc_cpu),
@@ -5473,6 +5479,7 @@ static const struct pmu_events_map pmu_events_map[] = {
 {
 	.arch = 0,
 	.cpuid = 0,
+	.e_machine = EM_NONE,
 	.event_table = { 0, 0 },
 	.metric_table = { 0 },
 }
@@ -5797,22 +5804,32 @@ int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 	return PMU_METRICS__NOT_FOUND;
 }
 
+static bool pmu_events_map__e_machine_matches(const struct pmu_events_map *map,
+					      uint16_t e_machine)
+{
+	return e_machine__same_arch(map->e_machine, e_machine);
+}
+
 static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 {
 	static struct {
 		const struct pmu_events_map *map;
 		struct perf_cpu cpu;
+		bool from_env;
 	} last_result;
 	static struct {
 		const struct pmu_events_map *map;
 		char *cpuid;
+		bool from_env;
 	} last_map_search;
 	static bool has_last_result, has_last_map_search;
 	const struct pmu_events_map *map = NULL;
+	bool from_env = getenv("PERF_CPUID") != NULL;
 	char *cpuid = NULL;
 	size_t i;
 
-	if (has_last_result && last_result.cpu.cpu == cpu.cpu)
+	if (has_last_result && !from_env && !last_result.from_env &&
+	    last_result.cpu.cpu == cpu.cpu)
 		return last_result.map;
 
 	cpuid = get_cpuid_allow_env_override(cpu);
@@ -5824,7 +5841,8 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 	if (!cpuid)
 		goto out_update_last_result;
 
-	if (has_last_map_search && !strcmp(last_map_search.cpuid, cpuid)) {
+	if (has_last_map_search && last_map_search.from_env == from_env &&
+	    !strcmp(last_map_search.cpuid, cpuid)) {
 		map = last_map_search.map;
 		free(cpuid);
 	} else {
@@ -5837,17 +5855,35 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 				break;
 			}
 
-			if (!strcmp_cpuid_str(map->cpuid, cpuid))
+			if (pmu_events_map__e_machine_matches(map, EM_HOST) &&
+			    !strcmp_cpuid_str(map->cpuid, cpuid))
 				break;
 		}
+		if (!map && from_env) {
+			i = 0;
+			for (;;) {
+				map = &pmu_events_map[i++];
+
+				if (!map->arch) {
+					map = NULL;
+					break;
+				}
+
+				if (strcmp(map->arch, "common") != 0 &&
+				    !strcmp_cpuid_str(map->cpuid, cpuid))
+					break;
+			}
+		}
 		free(last_map_search.cpuid);
 		last_map_search.cpuid = cpuid;
 		last_map_search.map = map;
+		last_map_search.from_env = from_env;
 		has_last_map_search = true;
 	}
 out_update_last_result:
 	last_result.cpu = cpu;
 	last_result.map = map;
+	last_result.from_env = from_env;
 	has_last_result = true;
 	return map;
 }
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 50bfce7d07d4..ebd4c8179fee 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -28,6 +28,15 @@ _sys_event_table_to_metric_table_mapping: Dict[str, str] = {}
 # JsonEvent. Architecture standard events are in json files in the top
 # f'{_args.starting_dir}/{_args.arch}' directory.
 _arch_std_events: Dict[str, "JsonEvent"] = {}
+# The ELF machine of the CPUIDs in each architecture's mapfile.csv.
+_arch_e_machine: Dict[str, str] = {
+    'arm64': 'EM_AARCH64',
+    'nds32': 'EM_NDS32',
+    'powerpc': 'EM_PPC64',
+    'riscv': 'EM_RISCV',
+    's390': 'EM_S390',
+    'x86': 'EM_X86_64',
+}
 # Events to write out when the table is closed
 _pending_events: list["JsonEvent"] = []
 # Name of events table to be written out
@@ -1423,6 +1432,8 @@ struct pmu_metrics_table {
 struct pmu_events_map {
 \tconst char *arch;
 \tconst char *cpuid;
+\t/* The ELF machine of the architecture's CPUIDs, EM_NONE for test and common. */
+\tuint16_t e_machine;
 \tstruct pmu_events_table event_table;
 \tstruct pmu_metrics_table metric_table;
 };
@@ -1439,6 +1450,7 @@ static const struct pmu_events_map pmu_events_map[] = {
       _args.output_file.write(f"""{{
 \t.arch = "testarch",
 \t.cpuid = "testcpu",
+\t.e_machine = EM_NONE,
 \t.event_table = {{
 \t\t.pmus = pmu_events__test_soc_cpu,
 \t\t.num_pmus = ARRAY_SIZE(pmu_events__test_soc_cpu),
@@ -1457,6 +1469,7 @@ static const struct pmu_events_map pmu_events_map[] = {
       _args.output_file.write(f"""{{
 \t.arch = "common",
 \t.cpuid = "common",
+\t.e_machine = EM_NONE,
 \t.event_table = {{
 \t\t.pmus = pmu_events__common,
 \t\t.num_pmus = ARRAY_SIZE(pmu_events__common),
@@ -1471,6 +1484,7 @@ static const struct pmu_events_map pmu_events_map[] = {
 }},
 """)
     else:
+      e_machine = _arch_e_machine[arch]
       with open(f'{_args.starting_dir}/{arch}/mapfile.csv', encoding='utf-8') as csvfile:
         table = csv.reader(csvfile)
         first = True
@@ -1499,6 +1513,7 @@ static const struct pmu_events_map pmu_events_map[] = {
             _args.output_file.write(f"""{{
 \t.arch = "{arch}",
 \t.cpuid = "{cpuid}",
+\t.e_machine = {e_machine},
 \t.event_table = {{
 \t\t.pmus = {event_tblname},
 \t\t.num_pmus = {event_size}
@@ -1517,6 +1532,7 @@ static const struct pmu_events_map pmu_events_map[] = {
   _args.output_file.write("""{
 \t.arch = 0,
 \t.cpuid = 0,
+\t.e_machine = EM_NONE,
 \t.event_table = { 0, 0 },
 \t.metric_table = { 0 },
 }
@@ -1899,22 +1915,32 @@ int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 \treturn PMU_METRICS__NOT_FOUND;
 }
 
+static bool pmu_events_map__e_machine_matches(const struct pmu_events_map *map,
+\t\t\t\t\t      uint16_t e_machine)
+{
+\treturn e_machine__same_arch(map->e_machine, e_machine);
+}
+
 static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 {
 \tstatic struct {
 \t\tconst struct pmu_events_map *map;
 \t\tstruct perf_cpu cpu;
+\t\tbool from_env;
 \t} last_result;
 \tstatic struct {
 \t\tconst struct pmu_events_map *map;
 \t\tchar *cpuid;
+\t\tbool from_env;
 \t} last_map_search;
 \tstatic bool has_last_result, has_last_map_search;
 \tconst struct pmu_events_map *map = NULL;
+\tbool from_env = getenv("PERF_CPUID") != NULL;
 \tchar *cpuid = NULL;
 \tsize_t i;
 
-\tif (has_last_result && last_result.cpu.cpu == cpu.cpu)
+\tif (has_last_result && !from_env && !last_result.from_env &&
+\t    last_result.cpu.cpu == cpu.cpu)
 \t\treturn last_result.map;
 
 \tcpuid = get_cpuid_allow_env_override(cpu);
@@ -1926,7 +1952,8 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 \tif (!cpuid)
 \t\tgoto out_update_last_result;
 
-\tif (has_last_map_search && !strcmp(last_map_search.cpuid, cpuid)) {
+\tif (has_last_map_search && last_map_search.from_env == from_env &&
+\t    !strcmp(last_map_search.cpuid, cpuid)) {
 \t\tmap = last_map_search.map;
 \t\tfree(cpuid);
 \t} else {
@@ -1939,17 +1966,35 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 \t\t\t\tbreak;
 \t\t\t}
 
-\t\t\tif (!strcmp_cpuid_str(map->cpuid, cpuid))
+\t\t\tif (pmu_events_map__e_machine_matches(map, EM_HOST) &&
+\t\t\t    !strcmp_cpuid_str(map->cpuid, cpuid))
 \t\t\t\tbreak;
 \t\t}
+\t\tif (!map && from_env) {
+\t\t\ti = 0;
+\t\t\tfor (;;) {
+\t\t\t\tmap = &pmu_events_map[i++];
+
+\t\t\t\tif (!map->arch) {
+\t\t\t\t\tmap = NULL;
+\t\t\t\t\tbreak;
+\t\t\t\t}
+
+\t\t\t\tif (strcmp(map->arch, "common") != 0 &&
+\t\t\t\t    !strcmp_cpuid_str(map->cpuid, cpuid))
+\t\t\t\t\tbreak;
+\t\t\t}
+\t\t}
 \t\tfree(last_map_search.cpuid);
 \t\tlast_map_search.cpuid = cpuid;
 \t\tlast_map_search.map = map;
+\t\tlast_map_search.from_env = from_env;
 \t\thas_last_map_search = true;
 \t}
 out_update_last_result:
 \tlast_result.cpu = cpu;
 \tlast_result.map = map;
+\tlast_result.from_env = from_env;
 \thas_last_result = true;
 \treturn map;
 }
@@ -2246,6 +2291,8 @@ such as "arm/cortex-a34".''',
 #include <pmu-events/pmu-events.h>
 #include "util/header.h"
 #include "util/pmu.h"
+#include <dwarf-regs.h>
+#include <elf.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdint.h>
-- 
2.56.1.987.g2ec0ab4260-goog

