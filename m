Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378553;
	b=2CGFBcgXNFFCHEriIL0ilDuq+Hqxmto3pcQu+uzLs/3faabe1dVfBqUUE/VgcvqcMMxz
	 W/D+qGrPBngbxCimuJHRrrak2R/ULwCGLIzJYz2jCS9thihZQpmNTe4m00q6P9R7i/eoK
	 muMsYfl6T1v8QEYN2LhEwNdEgVLIMwQFhjmuxaXfXFmB/sWw9jYCqjJZueKHlQBEMGp9T
	 gxeYCGCY2KC8U/ZPpL/3CbX1M1wzjY5Y9vLyRWJmjK6eO4vFPFx5MpA8123t5ywiUi4fb
	 /OXwnyce0ALg/wVUtdhXbyUHJvB+n6hTkilGZvllRfa5E5Gl1N5Sx04oBgXdLz1SPoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GgcifFbGhpCZJ5qGC5pZM3H2CAvdkCwWbDgYtgpd4V0=;
	b=hHfOhHLiZGvCHZU+Xm+sD9jcRwO07sH/o3tzDwyeOMsxxI86Wq/+3pOoxo6Iq2Y8xvvV
	 7egD0EgUW1Zwxw3PZ1dBcpFq9Hg2A1P9UrraLWRTI9MraQew5gIt299YpXqDHeZ5D2gRt
	 d3yWyYlqzLWdC/ywtUaAfk07cZ+cRTTxG45hGqtsF8c6w9/dlhGOV8Q/p20f6Oe2lqOk6
	 5uXJAdGTBxnMqZloRojlxsAOkioId2E51pffZRW3TSV1wAZ5kRSXOdTCgpvlSpQnkvx+0
	 a8FuYWlrNSlP5o2709oaLaf/b5uyEHWQUqOHZO2hyxlY4eGdq05Ud+t3fvhZercpRtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUwxWyWJ;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E05606A329
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E05606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUwxWyWJ
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1333522a91.3
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 15:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378552; x=1797983352; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GgcifFbGhpCZJ5qGC5pZM3H2CAvdkCwWbDgYtgpd4V0=;
        b=jUwxWyWJLfjWR6yaxlXgVEH2D6H8j2meaPkSxouIJWo5Sfv8d7uZlAYxvNS2fHM2l4
         /HB5RGRA0glqEq5qeAcBzNfIvvJEevjChCzB/tPVi4mlWr9qCospUiJ6XJFWQGlnU5pQ
         MmJrIDed+FEFvyTUC3xzZX26MEnxB6G1KB9DKmh/gw+39FEXepTb5OCsN7a9ZtNX66DX
         BeEX4Ukw0uZEYN5svHLgCYfvlS0o1IQA4dHE11akwc52UeBQYcIke5cJV68HM9Rv41Rr
         0rJnNU+dw17k/9AHrWm7nysQSb/rLB6pRYMBHXGw2Ww1+15tHX8EGNgbi5GKfv4wY/qh
         eWkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378552; x=1797983352;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GgcifFbGhpCZJ5qGC5pZM3H2CAvdkCwWbDgYtgpd4V0=;
        b=G6jsLbjT5JcfX4PcG3zwvsAwGPLncBhij23FA4+eQY3bRGlNUdgU6A9+57fwKUQlMw
         bfbElcthqLyGgH9T1RELR8NiHz0kpdelw62nwZUN7WrwEdcxe0Alvy2NWWNL4fMUiZPC
         NUHdtAaEUyDNBjDMh0RIx6AHg0tiYBNxfMokoOHJ78l3TP6So0kcDFIvyAHkMYfJlxhE
         TOuAS33euQkTqMWLVBAcWJ1HpNPtYaZaSBnfkwYgkK98fnA5nDZmyYco1qOAvth9ljPo
         Lqo7jFDnUhPoxdjc6DF0E1x20Kg5/HuSXcQFhbadw71QbBGOJAr/f2iFGNNyZjqN7MH+
         mq8Q==
X-Forwarded-Encrypted: i=1; AL+hErGeLvzIL9SvpwMgQXwYOxpe0zTj8Vtv8HOZ8Uh7RgLjn/N8tVIGTGsGqLarkc2F5rmfHJk7yi11JLy26mRFDCZZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHQJiH8cAJQlVhrsaOPLXlI64PanoYMvX6KwlxQVbhYuzXPJJmS
	MP6HNk/H2el6Tsf0HdO4HnicZsUDL2PN4ir5Uc9yBK0fFNbhMuDfaHrlO/og8DrTfQPiACtEQcl
	AD69bTJYadA==
X-Received: from pjbgo21.prod.google.com ([2002:a17:90b:3d5:b0:3b6:3258:ba79])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:180c:b0:3b8:bbab:1c4e
 with SMTP id 98e67ed59e1d1-3b94ca3dd02mr161569a91.54.1797378552299; Tue, 15
 Dec 2026 15:49:12 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:27 -0800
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
Message-ID: <20261215234834.2625121-11-irogers@google.com>
Subject: [PATCH v5 10/16] perf pmu-events: Add e_machine to struct pmu_events_map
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
map_for_cpu() first search non-EM_NONE tables matching EM_HOST using
e_machine__same_arch() (so architectures where EM_HOST falls back to
EM_NONE do not match the common or test tables in the first pass, while
pmu_events_map__e_machine_matches() explicitly matches EM_NONE entries
for the architecture-independent test and common tables). When
PERF_CPUID is set in the environment and no host-architecture table
matches, fall back to searching the remaining non-common tables so
PERF_CPUID=testcpu and cross-architecture PERF_CPUID overrides continue
to work without rescanning host-architecture entries, and track whether
the cached result came from PERF_CPUID so environment changes invalidate
the cache.

Signed-off-by: Ian Rogers <irogers@google.com>
Reviewed-by: James Clark <james.clark@linaro.org>
---
 tools/perf/pmu-events/empty-pmu-events.c | 51 +++++++++++++++++--
 tools/perf/pmu-events/jevents.py         | 62 ++++++++++++++++++++++--
 2 files changed, 107 insertions(+), 6 deletions(-)

diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-events/empty-pmu-events.c
index 5a4f4dede1f9..7b735968d40d 100644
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
@@ -5797,22 +5804,40 @@ int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 	return PMU_METRICS__NOT_FOUND;
 }
 
+static bool pmu_events_map__e_machine_matches(const struct pmu_events_map *map,
+					      uint16_t e_machine)
+{
+	if (e_machine == EM_NONE)
+		return map->e_machine == EM_NONE;
+	return e_machine__same_arch(map->e_machine, e_machine);
+}
+
+static bool pmu_events_map__is_host_arch(const struct pmu_events_map *map)
+{
+	return map->e_machine != EM_NONE &&
+	       pmu_events_map__e_machine_matches(map, EM_HOST);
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
+	bool from_env = getenv("PERF_CPUID");
 	char *cpuid = NULL;
 	size_t i;
 
-	if (has_last_result && last_result.cpu.cpu == cpu.cpu)
+	if (has_last_result && !from_env && !last_result.from_env &&
+	    last_result.cpu.cpu == cpu.cpu)
 		return last_result.map;
 
 	cpuid = get_cpuid_allow_env_override(cpu);
@@ -5824,7 +5849,8 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 	if (!cpuid)
 		goto out_update_last_result;
 
-	if (has_last_map_search && !strcmp(last_map_search.cpuid, cpuid)) {
+	if (has_last_map_search && last_map_search.from_env == from_env &&
+	    !strcmp(last_map_search.cpuid, cpuid)) {
 		map = last_map_search.map;
 		free(cpuid);
 	} else {
@@ -5837,17 +5863,36 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 				break;
 			}
 
-			if (!strcmp_cpuid_str(map->cpuid, cpuid))
+			if (pmu_events_map__is_host_arch(map) &&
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
+				    !pmu_events_map__is_host_arch(map) &&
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
index cd3286779799..2dc14b3506e2 100755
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
@@ -1411,6 +1420,8 @@ struct pmu_metrics_table {
 struct pmu_events_map {
 \tconst char *arch;
 \tconst char *cpuid;
+\t/* The ELF machine of the architecture's CPUIDs, EM_NONE for test and common. */
+\tuint16_t e_machine;
 \tstruct pmu_events_table event_table;
 \tstruct pmu_metrics_table metric_table;
 };
@@ -1427,6 +1438,7 @@ static const struct pmu_events_map pmu_events_map[] = {
       _args.output_file.write(f"""{{
 \t.arch = "testarch",
 \t.cpuid = "testcpu",
+\t.e_machine = EM_NONE,
 \t.event_table = {{
 \t\t.pmus = pmu_events__test_soc_cpu,
 \t\t.num_pmus = ARRAY_SIZE(pmu_events__test_soc_cpu),
@@ -1445,6 +1457,7 @@ static const struct pmu_events_map pmu_events_map[] = {
       _args.output_file.write(f"""{{
 \t.arch = "common",
 \t.cpuid = "common",
+\t.e_machine = EM_NONE,
 \t.event_table = {{
 \t\t.pmus = pmu_events__common,
 \t\t.num_pmus = ARRAY_SIZE(pmu_events__common),
@@ -1459,6 +1472,7 @@ static const struct pmu_events_map pmu_events_map[] = {
 }},
 """)
     else:
+      e_machine = _arch_e_machine[arch]
       with open(f'{_args.starting_dir}/{arch}/mapfile.csv', encoding='utf-8') as csvfile:
         table = csv.reader(csvfile)
         first = True
@@ -1487,6 +1501,7 @@ static const struct pmu_events_map pmu_events_map[] = {
             _args.output_file.write(f"""{{
 \t.arch = "{arch}",
 \t.cpuid = "{cpuid}",
+\t.e_machine = {e_machine},
 \t.event_table = {{
 \t\t.pmus = {event_tblname},
 \t\t.num_pmus = {event_size}
@@ -1505,6 +1520,7 @@ static const struct pmu_events_map pmu_events_map[] = {
   _args.output_file.write("""{
 \t.arch = 0,
 \t.cpuid = 0,
+\t.e_machine = EM_NONE,
 \t.event_table = { 0, 0 },
 \t.metric_table = { 0 },
 }
@@ -1887,22 +1903,40 @@ int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 \treturn PMU_METRICS__NOT_FOUND;
 }
 
+static bool pmu_events_map__e_machine_matches(const struct pmu_events_map *map,
+\t\t\t\t\t      uint16_t e_machine)
+{
+\tif (e_machine == EM_NONE)
+\t\treturn map->e_machine == EM_NONE;
+\treturn e_machine__same_arch(map->e_machine, e_machine);
+}
+
+static bool pmu_events_map__is_host_arch(const struct pmu_events_map *map)
+{
+\treturn map->e_machine != EM_NONE &&
+\t       pmu_events_map__e_machine_matches(map, EM_HOST);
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
+\tbool from_env = getenv("PERF_CPUID");
 \tchar *cpuid = NULL;
 \tsize_t i;
 
-\tif (has_last_result && last_result.cpu.cpu == cpu.cpu)
+\tif (has_last_result && !from_env && !last_result.from_env &&
+\t    last_result.cpu.cpu == cpu.cpu)
 \t\treturn last_result.map;
 
 \tcpuid = get_cpuid_allow_env_override(cpu);
@@ -1914,7 +1948,8 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 \tif (!cpuid)
 \t\tgoto out_update_last_result;
 
-\tif (has_last_map_search && !strcmp(last_map_search.cpuid, cpuid)) {
+\tif (has_last_map_search && last_map_search.from_env == from_env &&
+\t    !strcmp(last_map_search.cpuid, cpuid)) {
 \t\tmap = last_map_search.map;
 \t\tfree(cpuid);
 \t} else {
@@ -1927,17 +1962,36 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 \t\t\t\tbreak;
 \t\t\t}
 
-\t\t\tif (!strcmp_cpuid_str(map->cpuid, cpuid))
+\t\t\tif (pmu_events_map__is_host_arch(map) &&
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
+\t\t\t\t    !pmu_events_map__is_host_arch(map) &&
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
@@ -2246,6 +2300,8 @@ such as "arm/cortex-a34".''',
 #include <pmu-events/pmu-events.h>
 #include "util/header.h"
 #include "util/pmu.h"
+#include <dwarf-regs.h>
+#include <elf.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdint.h>
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

