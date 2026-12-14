Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292102;
	b=ZXxcl3/ZaBzmjjv/ZnY1Kxb4R/1vdsITf4AOTh21208NLtDFMlQsxiXp8uInmlY4TwrZ
	 UseHg+LQK54ZdnM6Vl72j3YDvitSwwL9IyDpsYxgGAZYdeVtmijXBarBbfYdlc4XOkSiW
	 dUQCV0nseSsOJYBgZ1+g4pr1NGIVEtajcX5Zg5WRB4BPvInQQbD0UM/dHYmtGed4dyr13
	 QDJVgFVwGtqONhSyGdGTli3PD1Ofjf1w+lx2qRqhp7VIZqqATFd3dD9QQsf30C7x17arN
	 v3M7/CKvWSzJJrqTcu2hkzQUt7TfMVb4ufnvsBRgyTuLgN3ddJHd7Azc4ALGkmFwB8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RbmXqYuztlMLZf6tpm9Liqpn3S5LVxD+fyPTlJRmi2A=;
	b=Bs64UkTDyup1XqZ1Q+E17Mg39LnI0F06H0Uy9AcnICu2/6l0pmNZjN0RW1r9tIZLvpcj
	 v+yah2Ld06AQTSg8EzJohKTos9mMQzPfE0DW0OaT4XTKU+teE2Oyjz91FgYscx38Fu2bY
	 vaJAv9NvMJDzdX9C0o5Bbt7kDkBeCGRj93z5IicsdnyyOH/5hErbhgIdLACyOhd2MPDbs
	 K0IqaTp6voED6lB7qhOmdvi8O7rtEGbKlq6T5Lz6mvPIikAH/LMI6LDEJpEgGFfr6OvER
	 vFnxBiyjkdFKAM6pOcFW2fV6kUjFVd9EocMTPJycco+3kfFRl6dmltE1Cr+k7O+aLjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f1J5SFES;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C985606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C985606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f1J5SFES
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71be335b7b9so336831eaf.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292101; x=1797896901; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbmXqYuztlMLZf6tpm9Liqpn3S5LVxD+fyPTlJRmi2A=;
        b=f1J5SFESuXGBgeYHsUHroqh0XdGELmQDcZyURjTRlPW/RNbn3NVuIDvZrp7vbcdMqb
         Yn0IPWsaNKHfEquelfYny2dAAlHQhvbMJq31pj+K67IA+xavlNlyr/G3jtQlyAAdhTxo
         dntXke5RYbsFn4UU4imoZYaUZyJMVeDpOv/RZRYwz+N2WlNRRy5tZakPZeWKSWSFkGj6
         FX5H67PrnFCPBBLP8PbJuU+dNcQd56CKymuIR8nNZ5UAVT6njvVCWehHjfCRo6YLQXEE
         1/OaQ56KkJ6vqJwrn2RKvV6e9Qeffw2HseizLIEuCtWvThMRaPyg03CuTm85VhGnsA+d
         i0bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292101; x=1797896901;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RbmXqYuztlMLZf6tpm9Liqpn3S5LVxD+fyPTlJRmi2A=;
        b=Qmzjvm3rwi26hGornCJPd/gY85E21OqxVTaoTGyqfx7N+1xdVKabISflE2iKi8ZvlS
         uImoqf9+RrX3NsF229tPpaZjBDj3fvnmWqp/ocVc8Vqm9iacJK9QKV2E9Vgdx8qIIqUz
         v1UGqFJHedr8BWy6e84B/PEXz9FgG+YastP2Str5uEavItDQYjrfLy25gSNl+2V8tZbV
         Rz8XnJ0OFYpwBTiZEMgg8gWzDYeD3H+U6ZN1+zjKx/XJIv1n2L5o0T8gDov6j7rRAllZ
         /WbB/wKTL3OHrzjybbel+cy7U+rk3UuxMWprvY3FVBS1S+7KtYTQNlXLpwmF0VRm50+2
         +qHA==
X-Forwarded-Encrypted: i=1; AL+hErHUbx81OqHJZjqQkP7SlV7BvjJy8g7NrALr4XF2XMAPzK3pqWtL+cmanFQOtk8TVis9pSrGAFRGyJ/bHxeJPg0Y@vger.kernel.org
X-Gm-Message-State: APuU4Z8Mg5N5eRbgn5clQD3BD5bL52+Y2rfk+oPLrfV/Kf/9vibmXcI5
	bWluxwPl2Y0hnwokUv0ZoyaI5AcL/HZBslrjsrxmi47e6a6oNExBPBD9zeusuaaSg2DPlWdxBWM
	h8/FwPrNf5w==
X-Received: from oadwi6-n1.prod.google.com ([2002:a05:687c:2346:10b0:49e:198c:70ad])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:160f:b0:71c:5dad:cba0
 with SMTP id 006d021491bc7-71c62390727mr8322567eaf.14.1797292101140; Mon, 14
 Dec 2026 15:48:21 -0800 (PST)
Date: Mon, 14 Dec 2026 15:47:41 -0800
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
Message-ID: <20261214234747.2858617-11-irogers@google.com>
Subject: [PATCH v4 10/16] perf pmu-events: Add e_machine to struct pmu_events_map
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
2.56.1.987.g2ec0ab4260-goog

