Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618032;
	b=O2hOziiHNbBGStMY40cBWJf+60bmJbA5agBtk2eAlasSeZiORQOBN5Ccbb15nXJ7RPJV
	 bjBe/hLZOVK8sEk28iL/thZMjofHT88R8SopfSk/8T8VYS4Xop/M8VeUNpwR5DpJ6XqTu
	 gxHlMqUdhbY8UjWH10nEyqTJCpsnXLPhQSBHuH7PMGTLBFYpLGhl1DZf0bblAKowRCFXL
	 OqgQdinbE33voPY5Kio5Sgla8Ivieze+HW0jkRiZ5og1XaTR8OFU6TkEq5qD1NzznRwHB
	 MUAAyClfDGWahkN2jV2UjJkAdJmtOWj2paLwDQDo2gQk/FxYfAJGENQrF+dlOEkejbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BMaIhSoHTUO4ThIbc+XALZPL1gJbm9cD0yHuirkPuvE=;
	b=KMQBeLD+gVUifChnKH1j7gV1Qvuaz3gw25gi6oRS2orr+9GbEvkSbgTZCRwN4aEio2rm
	 m5fSdyfZ/dqIIa0dWk8p9ONU3lbkBGV8nzUAJCRIIiW4Ig8tBTB2RFrbi0c84d4owBLX8
	 hDGnrNwW90jO6EktLiZjAEdSCFMeJWxYxKiM60CemgZL8y5Zgz9uIQFp4/6QoKKVMKL9b
	 9zHfA3zmUfjX2HqxuRThfA0prvGBlNf+GUVnZFNBSrNUkaGktMNHbn3Z3LYATlS1zqzA8
	 nzvy7nu3maZURsSce5O5fxSnPa9tLZMpFObNgQtzn4TSqIMyt3ly/DXOeUd9kV+zi7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y2QTd806;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F7D606A6BA
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F7D606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y2QTd806
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so5739510c88.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618031; x=1797222831; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BMaIhSoHTUO4ThIbc+XALZPL1gJbm9cD0yHuirkPuvE=;
        b=Y2QTd8063KGgedybsnPBK2PfMsJckBR6gW2rk+xsK8eM+C0RVJmrd8kbQDrnTUsWkN
         eR5Ytso3nPXqmesFYLXSWAToJG/Fnvpt7Z9Pteo9rzX7mgaXbKAP8MUOXuFxjttqPUAa
         7ZLa3Poe8QN1D2NmUUO7trFLFmmQs8hKUPl762WFPmvRSVg4CUBr762LRoG/TFf3LH1T
         En0UEfuzdVw+KFbUorWl/okJP7qL/SuNP1+W3x+1V1eq0wh4MeTzRDnjKJDmgf4RNobD
         HUhOTGnyrH3og9CDhY0O5A/47L8x9ID+gtU6DyAPRP6haaeEcxOqpifaduEYTLGHd/zW
         BqVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618031; x=1797222831;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMaIhSoHTUO4ThIbc+XALZPL1gJbm9cD0yHuirkPuvE=;
        b=wSJkHQzG4TJhWvZHakbefEqwUFoVRn4+BIrQpRBBP27E7yB9p/pSKxsO22bYuF0M/I
         uUnyfAmPgzleDVt0FBWbTn0jqfEaAC8tz/96LxHfjnyv98wiCDhl6nbKIX4wAfu05fId
         zxAWCfGfFO0s6lXpMMFmKzqF1vPGvOnfKJyuNo344n1tCE5dnVRtVjs7ymWkmLTHe3Fr
         /kP/DgM70GbGY1LLUHEUxCYxhMKFFG/XQOjyEgvLOMSaz/nRxAptC1ZeqUyOSWO6Enae
         5OubUpFwMu3zDKyGIxfejopiNHWDDZ1r/Tl34rvfitfZnCRCXME3RCcKPk+0sZvVKsSS
         clag==
X-Gm-Message-State: APuU4Z9sGiB/RCTht61q950pNEBc7j0by9X/QthGN4sORfUANgo62G58
	NsQGwNJsm8aMJvC78Yjs1hpERae6Ia63vbPGkKncFOW25uFKUuUnnqjzBIsSYnPytaw+n3GDjoV
	dg8HuM0HvMg==
X-Received: from dlbur8-n1.prod.google.com ([2002:a05:7022:ea48:10b0:1b5:25e:958b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:a4b:20b0:1b3:ac53:da84
 with SMTP id a92af1059eb24-1b5d7108c04mr9137473c88.32.1796618030577; Sun, 06
 Dec 2026 20:33:50 -0800 (PST)
Date: Sun,  6 Dec 2026 20:32:54 -0800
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
Message-ID: <20261207043316.1158103-12-irogers@google.com>
Subject: [PATCH v4 11/32] perf pmu-events: Add e_machine to struct pmu_events_map
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The CPUID strings in the pmu-events mapfile.csv files have an
architecture specific format, such as "GenuineIntel-6-55-[56789ABCDEF]"
on x86 or a MIDR value like "0x00000000410fd0c0" on arm64. When perf is
built with JEVENTS_ARCH=all the tables of every architecture are
present and map_for_cpu() compared the host's CPUID against all of
them, even though only the host architecture's tables can match.

Record the ELF machine of each architecture's CPUIDs in struct
pmu_events_map, EM_NONE for the test and common tables, and have
map_for_cpu() only consider tables for the host's ELF machine. The 32
and 64-bit variants of x86 and PowerPC share tables.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/empty-pmu-events.c | 24 +++++++++++++++-
 tools/perf/pmu-events/jevents.py         | 35 +++++++++++++++++++++++-
 2 files changed, 57 insertions(+), 2 deletions(-)

diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-events/empty-pmu-events.c
index 5a4f4dede1f9..71a8002ac206 100644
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
@@ -5797,6 +5804,20 @@ int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 	return PMU_METRICS__NOT_FOUND;
 }
 
+/*
+ * Is the map for the architecture of @e_machine? The 32 and 64-bit variants of
+ * an architecture share tables.
+ */
+static bool pmu_events_map__e_machine_matches(const struct pmu_events_map *map,
+					      uint16_t e_machine)
+{
+	if (e_machine == EM_386)
+		e_machine = EM_X86_64;
+	else if (e_machine == EM_PPC)
+		e_machine = EM_PPC64;
+	return map->e_machine == e_machine;
+}
+
 static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 {
 	static struct {
@@ -5837,7 +5858,8 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 				break;
 			}
 
-			if (!strcmp_cpuid_str(map->cpuid, cpuid))
+			if (pmu_events_map__e_machine_matches(map, EM_HOST) &&
+			    !strcmp_cpuid_str(map->cpuid, cpuid))
 				break;
 		}
 		free(last_map_search.cpuid);
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 50bfce7d07d4..bb94a93c7537 100755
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
@@ -1899,6 +1915,20 @@ int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 \treturn PMU_METRICS__NOT_FOUND;
 }
 
+/*
+ * Is the map for the architecture of @e_machine? The 32 and 64-bit variants of
+ * an architecture share tables.
+ */
+static bool pmu_events_map__e_machine_matches(const struct pmu_events_map *map,
+\t\t\t\t\t      uint16_t e_machine)
+{
+\tif (e_machine == EM_386)
+\t\te_machine = EM_X86_64;
+\telse if (e_machine == EM_PPC)
+\t\te_machine = EM_PPC64;
+\treturn map->e_machine == e_machine;
+}
+
 static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 {
 \tstatic struct {
@@ -1939,7 +1969,8 @@ static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
 \t\t\t\tbreak;
 \t\t\t}
 
-\t\t\tif (!strcmp_cpuid_str(map->cpuid, cpuid))
+\t\t\tif (pmu_events_map__e_machine_matches(map, EM_HOST) &&
+\t\t\t    !strcmp_cpuid_str(map->cpuid, cpuid))
 \t\t\t\tbreak;
 \t\t}
 \t\tfree(last_map_search.cpuid);
@@ -2246,6 +2277,8 @@ such as "arm/cortex-a34".''',
 #include <pmu-events/pmu-events.h>
 #include "util/header.h"
 #include "util/pmu.h"
+#include <dwarf-regs.h>
+#include <elf.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdint.h>
-- 
2.56.1.915.g69d5ec7298-goog

