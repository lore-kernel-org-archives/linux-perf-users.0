Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407135;
	b=C4BXe5nr4asDNlU9eLJ1V0JHBZ4X+V6ABJC25RBOW/qNDEKIhShZ++ElbFPXhCiu6SuI
	 10h3oSxXoIMNOy4iXyqogqMxCWbeZfFL79UEGY2VabQW6LmyUFkLMzf7hFCwM67/bVxkN
	 BlvlUyar501ceS8c1RFl8ALM8S76PCg9o8CzBdufUvnZZvrNSMNQQPUnXNskQes9rUS7i
	 nElBdzT2YJwzKgkpDwje22euyn3ztpoo2QuKm5T8oeMY7+0ny+TPABEetS0C8MNk9BZAU
	 Iyzyrnjy5DWJU1Axi41TCZqwsf1RYz7r7KSxaugG7bplHSuo5Ntm/7FEH9ewwW5coUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Pfn61o/izZeH4zDTNE/ppkOGC/FdWdo752Trg0jOzkY=;
	b=qiqY4+ssgStcAgt8iKZVRe0/e4ldZfvkDLqcArthPDt385S00VpAAeVGR+r1BxuKgI9Y
	 vtv9SS3yt/8Kwobkdog7mEyLM0D+QMzmHCpva3v/dUL1VPCggQ72Ki/JctNZ1Dih5rWIL
	 4rAGwLqwTcc/pzdZKbcuRLwU8+vPHWgBWKIpNNCxejDEtfapQ/ruZjIfve9+3qUd0SUa1
	 kF5jPiQLrE7s6zzIcPjvn3vx1cZZIyRbqw0RtBmgumtC/kz3+D5wJAtouuBApG5RZXCbQ
	 gcgni825UqzKg/uznV2KMRFVul0wveprPkDT7naB3VkhQWtPdfmYiPyTlrqxAAWzQlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QZIgvxsj;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52EC4606A331
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52EC4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QZIgvxsj
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso4276671eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407134; x=1798011934; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pfn61o/izZeH4zDTNE/ppkOGC/FdWdo752Trg0jOzkY=;
        b=QZIgvxsjkh7lnoDFU/uTvDgDAhZJP7hCB0MA1D0Qpp8aUAqMFhX5OIWk0ndf+z180U
         N1UZOhTNh840lXmWJ0kFBgdm+P3UVYifGFPb1vnM4UyAmUi0eiJhopf/hJsxPU/P+d0F
         7ecVXIvTZemDyB6NbjBUFlsuzfESNCo7SNp3+wtNy32vmsolpvPbsd6tKHB7mjupT0LU
         nO9mUNulvI3J+8DCFyLLETVPSalaQlpcTwNulyVtYVusaqJ24fmBAG0KudTVBMPylyRv
         Yn7U0DJndH7XvRrfzn/boM+W+pOtL/meHlJXrkzBsuorUcuMyIeIUIs5xMQpAVbzInI6
         C0cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407134; x=1798011934;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pfn61o/izZeH4zDTNE/ppkOGC/FdWdo752Trg0jOzkY=;
        b=PgEB4J/VwjbSzh1Z4QY1Sz5/STw1V4S3zAfy1xD+MRg7A1jBlBbhNgMU/e4fDToaHQ
         3wtGSX06d/MO1l57xZZ3o8Gno+SQMv5ugTlsBpsF3A23ErbGAoHmXtTDSm/Coh/yhoYk
         v6zXdic03FHMe3M2Bp4/pA1cyU7PnLnwaQ2j2SjO8KOEwYgxXOezuieVG1N/Y3Wdbqyq
         l173z7dvHmhW0sEX+68K0c7zhYG5sf7AiXVz85R3fHe7V/zsDcvehV7V1VZP/rPRyfQx
         yveFlXiULhHr1/lD7a/GOctSkWsOJgzNPTQNYTBgMV1e3adHJz9L2puiAc5uoOsblPP5
         hN0A==
X-Forwarded-Encrypted: i=1; AL+hErEQ7bvEx09W1ZeqQM8qe0uLF4APeJeVXtMyKeOqliSb6TYaEqCoP8M2jkN/by81cND2K3Heh3PBvA4k2szctl8w@vger.kernel.org
X-Gm-Message-State: AB4q+uEUuhIv8YtD+eJ1rGFIzDEzkT+TQeahyWnm6HTsBHDIf6418SH5
	+5Wi7Id/3rB2dvDZggfA1GxKnPhHHlsVC8c9TvaNNASzOgDVHsazqDLUieHBaM4XD1o/ScK+BF2
	9Qe+1RjznrA==
X-Received: from dyvp10.prod.google.com ([2002:a05:693c:884a:b0:38a:51c4:9f12])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2287:b0:386:8d2:929b
 with SMTP id 5a478bee46e88-38a5468ba90mr2649157eec.23.1797407134120; Tue, 15
 Dec 2026 23:45:34 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:53 -0800
In-Reply-To: <20261216074458.971558-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216074458.971558-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216074458.971558-13-irogers@google.com>
Subject: [PATCH 12/16] perf stat: Check metric constituent events in should_skip_zero_counter()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	Chun-Tse Shao <ctshao@google.com>, Perry Taylor <perry.taylor@intel.com>, 
	Dapeng Mi <dapeng1.mi@intel.com>, Sandipan Das <sandipan.das@amd.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

When a metric combines events scoped to different CPUs or sockets (for
example via socket= or cpu= modifiers), the metric is attached to a
single primary display counter in evlist->metric_events. In
non---metric-only aggregation modes such as --per-socket or --per-core,
should_skip_zero_counter() previously only checked whether that single
representative counter (or its merged aliases) matched the queried
aggr_cpu_id, skipping the counter and suppressing metric output on other
sockets where constituent events did count.

Cache a per-evsel bitmap of monitored config->aggr_map indices on
struct perf_stat_evsel (populated once per aggregation configuration by
evlist__ensure_aggr_masks() in linear passes, caching CPU-to-bucket
translations and folding merged uncore and --hybrid-merge wildcard
aliases via bitmap_or()). This turns per-bucket membership and subset
checks into O(1) test_bit() and bitmap_subset() operations without
repeated evlist scans, CPU-map merges, or uncached aggr_get_id() calls
across buckets and interval ticks.

Extend should_skip_zero_counter() to inspect constituent metric events
when counter is the primary display counter
(!counter->metric_leader || counter->metric_leader == counter), while:
- Preserving existing early-return behavior for tool display counters.
- Skipping tool and software constituent events.
- Skipping core/uncore mismatches unless counter is a software counter.
- Skipping wider-scope constituent events whose monitored aggregation
  IDs are a superset of counter's via bitmap_subset(), so narrow display
  counters are not unskipped on unrelated CPUs, cores, or sockets.

Fixes: f60c3f44689a ("perf stat: Use counter cpumask to skip zero values")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/stat-display.c | 230 ++++++++++++++++++++++++++++++++-
 tools/perf/util/stat.c         |   8 ++
 tools/perf/util/stat.h         |  32 +++--
 3 files changed, 253 insertions(+), 17 deletions(-)

diff --git a/tools/perf/util/stat-display.c b/tools/perf/util/stat-display.c
index ec2a77dbe444..e7e7b50bedba 100644
--- a/tools/perf/util/stat-display.c
+++ b/tools/perf/util/stat-display.c
@@ -1,6 +1,9 @@
 #include <stdlib.h>
+#include <errno.h>
 #include <stdio.h>
 #include <inttypes.h>
+#include <linux/bitmap.h>
+#include <linux/bitops.h>
 #include <linux/string.h>
 #include <linux/time64.h>
 #include <math.h>
@@ -20,6 +23,7 @@
 #include <api/fs/fs.h>
 #include "util.h"
 #include "iostat.h"
+#include "metricgroup.h"
 #include "pmu.h"
 #include "pmus.h"
 #include "tool_pmu.h"
@@ -960,10 +964,172 @@ static void printout(struct perf_stat_config *config, struct outstate *os,
 	}
 }
 
+/**
+ * aggr_map_find_id() - Find the index of @id in @aggr_map.
+ * @aggr_map: Aggregation map to search.
+ * @id: Target aggregation ID.
+ *
+ * Return: Index in [0, @aggr_map->nr) if found, or %-1 if absent.
+ */
+static int aggr_map_find_id(const struct cpu_aggr_map *aggr_map,
+			    const struct aggr_cpu_id *id)
+{
+	int i;
+
+	cpu_aggr_map__for_each_idx(i, aggr_map) {
+		if (aggr_cpu_id__equal(id, &aggr_map->map[i]))
+			return i;
+	}
+	return -1;
+}
+
+/**
+ * evlist__clear_aggr_masks() - Free all cached per-evsel aggr_map bitmaps.
+ * @evlist: Event list whose cached bitmaps are released.
+ */
+static void evlist__clear_aggr_masks(struct evlist *evlist)
+{
+	struct evsel *evsel;
+
+	evlist__for_each_entry(evlist, evsel) {
+		if (!evsel->stats)
+			continue;
+		bitmap_free(evsel->stats->aggr_mask);
+		evsel->stats->aggr_mask = NULL;
+		evsel->stats->aggr_mask_map = NULL;
+	}
+}
+
+/**
+ * evsel_has_valid_aggr_mask() - Check if @evsel has an up-to-date aggr bitmap.
+ * @config: Perf stat configuration providing current aggregation parameters.
+ * @evsel: Event to inspect.
+ *
+ * Return: %true if @evsel->stats->aggr_mask matches @config's current
+ *         aggregation map, mode, and hybrid-merge setting, %false otherwise.
+ */
+static bool evsel_has_valid_aggr_mask(const struct perf_stat_config *config,
+				      const struct evsel *evsel)
+{
+	return evsel->stats && evsel->stats->aggr_mask &&
+	       evsel->stats->aggr_mask_map == config->aggr_map &&
+	       evsel->stats->aggr_mask_mode == config->aggr_mode &&
+	       evsel->stats->aggr_mask_hybrid_merge == config->hybrid_merge;
+}
+
+/**
+ * evlist__ensure_aggr_masks() - Populate cached per-evsel aggr_map bitmaps.
+ * @config: Perf stat configuration providing @aggr_map and @aggr_get_id.
+ * @evlist: Event list whose per-evsel aggregation bitmaps are populated.
+ *
+ * Builds a bitmap of monitored @config->aggr_map indices for every &struct evsel
+ * in @evlist (folding merged uncore and --hybrid-merge wildcard aliases in a
+ * single linear pass) once per aggregation configuration, caching CPU-to-bucket
+ * lookups so @config->aggr_get_id() is called at most once per unique CPU.
+ *
+ * Return: %0 on success, %-EINVAL if @evlist or @config lacks an aggregation
+ *         map/callback, or %-ENOMEM if bitmap allocation fails.
+ */
+static int evlist__ensure_aggr_masks(struct perf_stat_config *config,
+				     struct evlist *evlist)
+{
+	const struct cpu_aggr_map *aggr_map = config->aggr_map;
+	struct evsel *evsel;
+	int *cpu_to_aggr = NULL;
+	int max_cpu = -1;
+	int nr;
+
+	if (!evlist || !aggr_map || aggr_map->nr <= 0 || !config->aggr_get_id)
+		return -EINVAL;
+
+	nr = aggr_map->nr;
+
+	evlist__for_each_entry(evlist, evsel) {
+		if (!evsel->stats)
+			continue;
+		if (!perf_cpu_map__is_empty(evsel->core.cpus)) {
+			int ev_max = perf_cpu_map__max(evsel->core.cpus).cpu;
+
+			if (ev_max > max_cpu)
+				max_cpu = ev_max;
+		}
+		bitmap_free(evsel->stats->aggr_mask);
+		evsel->stats->aggr_mask = bitmap_zalloc(nr);
+		evsel->stats->aggr_mask_map = NULL;
+		if (!evsel->stats->aggr_mask) {
+			evlist__clear_aggr_masks(evlist);
+			return -ENOMEM;
+		}
+	}
+
+	if (max_cpu >= 0 && max_cpu < 65536) {
+		cpu_to_aggr = malloc((size_t)(max_cpu + 1) * sizeof(*cpu_to_aggr));
+		if (cpu_to_aggr) {
+			for (int c = 0; c <= max_cpu; c++)
+				cpu_to_aggr[c] = -2;
+		}
+	}
+
+	evlist__for_each_entry(evlist, evsel) {
+		struct perf_cpu cpu;
+		unsigned int idx;
+
+		if (!evsel->stats || !evsel->stats->aggr_mask ||
+		    perf_cpu_map__is_empty(evsel->core.cpus))
+			continue;
+
+		perf_cpu_map__for_each_cpu(cpu, idx, evsel->core.cpus) {
+			int aggr_idx;
+
+			if (cpu_to_aggr && cpu.cpu >= 0 && cpu.cpu <= max_cpu) {
+				aggr_idx = cpu_to_aggr[cpu.cpu];
+				if (aggr_idx == -2) {
+					struct aggr_cpu_id own_id =
+						config->aggr_get_id(config, cpu);
+
+					aggr_idx = aggr_map_find_id(aggr_map, &own_id);
+					cpu_to_aggr[cpu.cpu] = aggr_idx;
+				}
+			} else {
+				struct aggr_cpu_id own_id =
+					config->aggr_get_id(config, cpu);
+
+				aggr_idx = aggr_map_find_id(aggr_map, &own_id);
+			}
+			if (aggr_idx >= 0)
+				__set_bit(aggr_idx, evsel->stats->aggr_mask);
+		}
+	}
+	free(cpu_to_aggr);
+
+	evlist__for_each_entry(evlist, evsel) {
+		struct evsel *leader = evsel->first_wildcard_match;
+
+		if (!leader || leader == evsel || !evsel_merges_aliases(config, leader))
+			continue;
+		if (!evsel->stats || !evsel->stats->aggr_mask ||
+		    !leader->stats || !leader->stats->aggr_mask)
+			continue;
+		bitmap_or(leader->stats->aggr_mask, leader->stats->aggr_mask,
+			  evsel->stats->aggr_mask, nr);
+	}
+
+	evlist__for_each_entry(evlist, evsel) {
+		if (evsel->stats && evsel->stats->aggr_mask) {
+			evsel->stats->aggr_mask_map = aggr_map;
+			evsel->stats->aggr_mask_mode = config->aggr_mode;
+			evsel->stats->aggr_mask_hybrid_merge = config->hybrid_merge;
+		}
+	}
+
+	return 0;
+}
+
 /**
  * should_skip_zero_counter() - Check if the event should print 0 values.
  * @config: The perf stat configuration (including aggregation mode).
  * @counter: The evsel with its associated cpumap.
+ * @aggr_idx: Index of @id within @config->aggr_map.
  * @id: The aggregation id that is being queried.
  *
  * Due to mismatch between the event cpumap or thread-map and the
@@ -971,13 +1137,17 @@ static void printout(struct perf_stat_config *config, struct outstate *os,
  * which does not contain any values.
  *
  * For example, uncore events have dedicated CPUs to manage them,
- * result for other CPUs should be zero and skipped.
+ * result for other CPUs should be zero and skipped. When a metric attached to
+ * @counter combines events scoped to different CPUs/sockets (for example via
+ * socket= or cpu= modifiers), also keep @counter if a compatible constituent
+ * metric event monitors @id.
  *
  * Return: %true if the value should NOT be printed, %false if the value
  * needs to be printed like "<not counted>" or "<not supported>".
  */
 static bool should_skip_zero_counter(struct perf_stat_config *config,
 				     struct evsel *counter,
+				     int aggr_idx,
 				     const struct aggr_cpu_id *id)
 {
 	/*
@@ -1019,11 +1189,61 @@ static bool should_skip_zero_counter(struct perf_stat_config *config,
 		return !aggr_cpu_id__equal(id, &own_id);
 	}
 
+	if (aggr_idx < 0 || aggr_idx >= config->aggr_map->nr)
+		return !evsel_or_alias_matches_aggr_id(config, counter, id);
+
+	if (counter->evlist && counter->stats && !evsel_has_valid_aggr_mask(config, counter))
+		evlist__ensure_aggr_masks(config, counter->evlist);
+
+	if (!evsel_has_valid_aggr_mask(config, counter))
+		return !evsel_or_alias_matches_aggr_id(config, counter, id);
+
+	if (test_bit(aggr_idx, counter->stats->aggr_mask))
+		return false;
+
 	/*
-	 * Skip value 0 when the counter's cpumask (or any merged alias)
-	 * doesn't match the given aggr id.
+	 * A metric attached to counter may reference events scoped to a
+	 * different CPU/socket (for example via socket= or cpu= modifiers).
+	 * Only check when counter is the primary display evsel (not a
+	 * redirected secondary PMU instance) and skip wider-scope events.
 	 */
-	return !evsel_or_alias_matches_aggr_id(config, counter, id);
+	if (counter->evlist &&
+	    (!counter->metric_leader || counter->metric_leader == counter)) {
+		struct metric_event *me =
+			metricgroup__lookup(evlist__metric_events(counter->evlist),
+					    counter, /*create=*/false);
+
+		if (me) {
+			bool counter_is_sw = counter->pmu &&
+				perf_pmu__is_software(counter->pmu);
+			int nr = config->aggr_map->nr;
+			struct metric_expr *mexp;
+
+			list_for_each_entry(mexp, &me->head, nd) {
+				if (!mexp->metric_events)
+					continue;
+				for (int i = 0; mexp->metric_events[i]; i++) {
+					struct evsel *mev = mexp->metric_events[i];
+
+					if (mev == counter || evsel__is_tool(mev) ||
+					    (mev->pmu && perf_pmu__is_software(mev->pmu)))
+						continue;
+					if (!counter_is_sw && counter->pmu && mev->pmu &&
+					    counter->pmu->is_core != mev->pmu->is_core)
+						continue;
+					if (!evsel_has_valid_aggr_mask(config, mev))
+						continue;
+					if (!test_bit(aggr_idx, mev->stats->aggr_mask))
+						continue;
+					if (!bitmap_subset(counter->stats->aggr_mask,
+							   mev->stats->aggr_mask, nr))
+						return false;
+				}
+			}
+		}
+	}
+
+	return true;
 }
 
 static void print_counter_aggrdata(struct perf_stat_config *config,
@@ -1061,7 +1281,7 @@ static void print_counter_aggrdata(struct perf_stat_config *config,
 	if (perf_stat__skip_metric_event(counter))
 		return;
 
-	if (val == 0 && should_skip_zero_counter(config, counter, &id))
+	if (val == 0 && should_skip_zero_counter(config, counter, aggr_idx, &id))
 		return;
 
 	if (!metric_only) {
diff --git a/tools/perf/util/stat.c b/tools/perf/util/stat.c
index 2f3dce698d1f..5d418cc565e9 100644
--- a/tools/perf/util/stat.c
+++ b/tools/perf/util/stat.c
@@ -6,6 +6,7 @@
 #include <math.h>
 #include <string.h>
 
+#include <linux/bitmap.h>
 #include <linux/err.h>
 #include <linux/zalloc.h>
 
@@ -105,6 +106,10 @@ static int evsel__alloc_aggr_stats(struct evsel *evsel, int nr_aggr)
 	if (ps == NULL)
 		return 0;
 
+	bitmap_free(ps->aggr_mask);
+	ps->aggr_mask = NULL;
+	ps->aggr_mask_map = NULL;
+
 	ps->nr_aggr = nr_aggr;
 	ps->aggr = calloc(nr_aggr, sizeof(*ps->aggr));
 	if (ps->aggr == NULL)
@@ -151,6 +156,9 @@ static void evsel__free_stat_priv(struct evsel *evsel)
 	if (ps) {
 		zfree(&ps->aggr);
 		zfree(&ps->group_data);
+		bitmap_free(ps->aggr_mask);
+		ps->aggr_mask = NULL;
+		ps->aggr_mask_map = NULL;
 	}
 	zfree(&evsel->stats);
 }
diff --git a/tools/perf/util/stat.h b/tools/perf/util/stat.h
index e3598037a6aa..d71c6df9c8a4 100644
--- a/tools/perf/util/stat.h
+++ b/tools/perf/util/stat.h
@@ -30,18 +30,6 @@ struct perf_stat_aggr {
 	bool				used;
 };
 
-/* per-evsel event stats */
-struct perf_stat_evsel {
-	/* used for repeated runs */
-	struct stats		 res_stats;
-	/* number of allocated 'aggr' */
-	int			 nr_aggr;
-	/* aggregated event values */
-	struct perf_stat_aggr	*aggr;
-	/* used for group read */
-	u64			*group_data;
-};
-
 enum aggr_mode {
 	AGGR_NONE,
 	AGGR_GLOBAL,
@@ -56,6 +44,26 @@ enum aggr_mode {
 	AGGR_MAX
 };
 
+/* per-evsel event stats */
+struct perf_stat_evsel {
+	/* used for repeated runs */
+	struct stats		 res_stats;
+	/* number of allocated 'aggr' */
+	int			 nr_aggr;
+	/* aggregated event values */
+	struct perf_stat_aggr	*aggr;
+	/* used for group read */
+	u64			*group_data;
+	/*
+	 * Cached bitmap of config->aggr_map indices monitored by this event
+	 * (and its merged wildcard aliases, if any).
+	 */
+	unsigned long			*aggr_mask;
+	const struct cpu_aggr_map	*aggr_mask_map;
+	enum aggr_mode			 aggr_mask_mode;
+	bool				 aggr_mask_hybrid_merge;
+};
+
 typedef struct aggr_cpu_id (*aggr_get_id_t)(struct perf_stat_config *config, struct perf_cpu cpu);
 
 struct perf_stat_config {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

