Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618085;
	b=APu2oWiVJxEbYm0vUcIpg6Qd+MWqVhShYwAtvaq8cbODTchrZynIKfGpyJtPnlNBIGlb
	 FNrggLMq8gKFoPopLFNPaoTWoAqLpUbX3S5eFAXuG37/9t63eGiiLQTcniaOHyTmte9JL
	 pE9W+bw5DUOm2sd//dEhdIEB9u+miuTYLbor/yZhodq/4fGZRRO9g8jMcCTXJzZvDGNR7
	 Z5Qxe2s6qb6g6QfT/1MYHBxUpipwIH4QLxwFMZZRsjicnt6CdMyXLV9gT7Z1xYmISmJWI
	 ziGsl5UFW7zsUM7y7iqAh+hQo0GrnDTuFoHx0YvCWfa89f9ym6slljivODF1bJ1Sw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wp6YEKbvuDidGB1GiL35E9+gZ9Fa/vyURmDGNO16BaE=;
	b=JiacJcknHe8Q2bRLrZ+S8fR8udR6P9VVSoZYoqwhrOC+HTQnRWbHmSAM4iCMfOYpFdZ4
	 /WO/wu8H10RbbEUN1VS7FQSFv9Qd1jS+8E6VpYoSWgsm7OaWgVBFExtLMoXohpAOUifU+
	 +5tZk7H4nAsStUpm7FOR9TWg/o4UV245UlSmU9lCB58ke3uWr6yIKgo/spUkHRO7pEjnA
	 JkqcS7QrVdz96WbO2qwNMRqihKj4BwuHuE0AkEX3/WJRwYp0+KSkv9xE6rJwskUdj4PV9
	 zUFkb0pKwQJNnWPCESHueRqkRtUUooPhMp62DhX6tvRopDzppIcux1IRuAPcmtOJVmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="d3a4n/Rw";
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C954F606A68D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C954F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d3a4n/Rw
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so2848670c88.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618083; x=1797222883; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wp6YEKbvuDidGB1GiL35E9+gZ9Fa/vyURmDGNO16BaE=;
        b=d3a4n/RwUcwAfwSnl8VcBk313WFEULztOSajXzze2aNJASF5XJXj/6sywO+Lrqq4TB
         eNGlYDW15FAnVMOsumB7CbVhjgwqjTYYwBkDrZaK07HFnLT3c8W3VKtEJJnx8shhMM6O
         j3uuxqZVIQIFu8k6d4SEPMvhy5booIfpYoqkACoro/5R/0qDbf3Mqa5heTCFT3rwweJG
         lA/HG/CgWOTd8ovcm8C7eWVFQYUdKGJqAKx8QCkruYS/zB+AZQeIVeTvXMicEbXANfkF
         krQ1+qbXYCZ7ndo2WLZuXKsHrI2C08fDcxe9goAurGRS17Tu5v+NkdW22xi3UWYbK0e4
         3ZDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618083; x=1797222883;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wp6YEKbvuDidGB1GiL35E9+gZ9Fa/vyURmDGNO16BaE=;
        b=pRcxdNtzOROoVJfWijOr9QmZbUcT2BUTawes6nsXs/UWHg5v+v4cLn/I0r10sl6K79
         75MZqS4Z4Yy3z0Z5t3TxurUKqA3hCFne+NsSCJdCKT2mFdh3VlxEAhZly1+YJ1h8yqyM
         E/dG/8EbMdlXlLWG8uk6yeD3zcvPuWSGT8MyNS/iUkWIrG0bpnirguv/QAPXsL/9hB3m
         Ogyev8MCl37hbTn+bBt0FFq+Yd095zJtD0iBAaWtMDFGQ/vg8IIObmct18805HutEapp
         magnLEce9FC7GSB7njvSuCit+XivqwRe8qQbATzpfalwjnisSnfGXS2JA9u0e7X9qEX+
         EquA==
X-Gm-Message-State: APuU4Z/f7+/obMxXgH/yVByX58u2o+EIYufiMGDH5VmEiJDrA3PeaIAz
	5+SPEOlAqxyQBlBor7WZTlctaD1fh0/UP7a2ZkwdJqvIcCn40iwIggCvbbwBDWr89Dd6yfHAFp1
	84e1z2SIz6A==
X-Received: from dlgn23-n1.prod.google.com ([2002:a05:7022:b197:10b0:1ac:91b6:8ddc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:5f0a:b0:1b5:330f:6209
 with SMTP id a92af1059eb24-1b5d70e0ffdmr8415226c88.20.1796618082483; Sun, 06
 Dec 2026 20:34:42 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:06 -0800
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
Message-ID: <20261207043316.1158103-24-irogers@google.com>
Subject: [PATCH v4 23/32] perf metricgroup: Share metric events by their
 counter encoding
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Metrics share events to reduce multiplexing. Events were shared by the
names of the identifiers in the metric expressions: the identifiers of
ungrouped metrics were combined into one set of events, and a grouped
metric reused the events of an earlier metric whose identifiers were a
superset of its own. Events spelled differently but counting the same
thing, such as "slots" and "cpu_core/TOPDOWN.SLOTS/" or "cycles" and
"cpu-cycles", weren't shared, and events were only shared within the
metrics of one metricgroup__parse_groups() call.

Add an evsel matcher that compares a key of the counter an evsel
programs: the PMU name, the perf_event_attr type and config fields, the
exclusion bits and other modifiers, the CPUs, and the cgroup. Legacy
hardware events of core PMUs are compared using the encoding of the
equivalent sysfs or json event. Parse the events of each metric and then
move them to the evlist, unless the evlist already has an event counting
the same thing with compatible metric leadership, such as from an
earlier metric, an earlier metricgroup__parse_groups() call or the
command line, in which case that event is used. Events of a grouped
metric are only shared when all of them are found in one group; when
grouping was only forced by the architecture (such as x86 topdown slots
and perf-metrics events), new members are appended to an existing forced
group. Ungrouped events only match ungrouped events so that a metric's
events aren't split across multiplexing groups. The metric ids of a
metric's events are added to the shared events, and the metric's events
refer to the shared events. --metric-no-merge disables the sharing.

Remove build_combined_expr_ctx(), find_tool_events(), which added every
tool event to every metric so that the identifier sets could be
supersets, and expr__subset_of_ids(), now unused.

For example, on an Alder Lake system "--cputype=core -e
'{cpu_core/instructions/,cpu_core/cpu-cycles/}' -M tma_info_thread_ipc"
now shares that 2-event group on cpu_core rather than also opening
"{INST_RETIRED.ANY,CPU_CLK_UNHALTED.THREAD}".

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/lib/perf/evlist.c                  |   78 +-
 tools/lib/perf/include/internal/evlist.h |    2 +
 tools/perf/util/evlist.c                 |    4 +
 tools/perf/util/expr.c                   |   15 -
 tools/perf/util/expr.h                   |    2 -
 tools/perf/util/metricgroup.c            | 1693 +++++++++++++++++++---
 6 files changed, 1553 insertions(+), 241 deletions(-)

diff --git a/tools/lib/perf/evlist.c b/tools/lib/perf/evlist.c
index c1c5b0684eed..753bbed6109a 100644
--- a/tools/lib/perf/evlist.c
+++ b/tools/lib/perf/evlist.c
@@ -33,38 +33,43 @@ void perf_evlist__init(struct perf_evlist *evlist)
 	perf_evlist__reset_id_hash(evlist);
 }
 
-static void __perf_evlist__propagate_maps(struct perf_evlist *evlist,
-					  struct perf_evsel *evsel)
+struct perf_cpu_map *perf_evlist__propagated_cpus(const struct perf_evlist *evlist,
+						  const struct perf_evsel *evsel)
 {
-	if (perf_cpu_map__is_empty(evsel->cpus)) {
-		if (perf_cpu_map__is_empty(evsel->pmu_cpus)) {
+	struct perf_cpu_map *pmu_cpus = perf_cpu_map__get(evsel->pmu_cpus);
+	struct perf_cpu_map *cpus = perf_cpu_map__get(evsel->cpus);
+
+	if (perf_cpu_map__is_empty(cpus)) {
+		perf_cpu_map__put(cpus);
+		if (perf_cpu_map__is_empty(pmu_cpus)) {
 			/*
 			 * Assume the unset PMU cpus were for a system-wide
 			 * event, like a software or tracepoint.
 			 */
-			evsel->pmu_cpus = perf_cpu_map__new_online_cpus();
+			perf_cpu_map__put(pmu_cpus);
+			pmu_cpus = perf_cpu_map__new_online_cpus();
 		}
 		if (evlist->has_user_cpus && !evsel->system_wide) {
 			/*
 			 * Use the user CPUs unless the evsel is set to be
 			 * system wide, such as the dummy event.
 			 */
-			evsel->cpus = perf_cpu_map__get(evlist->user_requested_cpus);
+			cpus = perf_cpu_map__get(evlist->user_requested_cpus);
 		} else {
 			/*
 			 * System wide and other modes, assume the cpu map
 			 * should be set to all PMU CPUs.
 			 */
-			evsel->cpus = perf_cpu_map__get(evsel->pmu_cpus);
+			cpus = perf_cpu_map__get(pmu_cpus);
 		}
 	}
 	/*
 	 * Avoid "any CPU"(-1) for uncore and PMUs that require a CPU, even if
 	 * requested.
 	 */
-	if (evsel->requires_cpu && perf_cpu_map__has_any_cpu(evsel->cpus)) {
-		perf_cpu_map__put(evsel->cpus);
-		evsel->cpus = perf_cpu_map__get(evsel->pmu_cpus);
+	if (evsel->requires_cpu && perf_cpu_map__has_any_cpu(cpus)) {
+		perf_cpu_map__put(cpus);
+		cpus = perf_cpu_map__get(pmu_cpus);
 	}
 
 	/*
@@ -73,20 +78,20 @@ static void __perf_evlist__propagate_maps(struct perf_evlist *evlist,
 	 */
 	if (evlist->has_user_cpus && !evsel->system_wide) {
 		assert(!perf_cpu_map__has_any_cpu(evlist->user_requested_cpus));
-		if (!perf_cpu_map__equal(evsel->cpus, evlist->user_requested_cpus)) {
-			perf_cpu_map__put(evsel->cpus);
-			evsel->cpus = perf_cpu_map__get(evlist->user_requested_cpus);
+		if (!perf_cpu_map__equal(cpus, evlist->user_requested_cpus)) {
+			perf_cpu_map__put(cpus);
+			cpus = perf_cpu_map__get(evlist->user_requested_cpus);
 		}
 	}
 
 	/* Ensure cpus only references valid PMU CPUs, except for uncore PMUs. */
 	if (!evsel->is_pmu_uncore &&
-	    !perf_cpu_map__has_any_cpu(evsel->cpus) &&
-	    !perf_cpu_map__is_subset(evsel->pmu_cpus, evsel->cpus)) {
-		struct perf_cpu_map *tmp = perf_cpu_map__intersect(evsel->pmu_cpus, evsel->cpus);
+	    !perf_cpu_map__has_any_cpu(cpus) &&
+	    !perf_cpu_map__is_subset(pmu_cpus, cpus)) {
+		struct perf_cpu_map *tmp = perf_cpu_map__intersect(pmu_cpus, cpus);
 
-		perf_cpu_map__put(evsel->cpus);
-		evsel->cpus = tmp;
+		perf_cpu_map__put(cpus);
+		cpus = tmp;
 	}
 
 	/*
@@ -96,10 +101,10 @@ static void __perf_evlist__propagate_maps(struct perf_evlist *evlist,
 	 */
 	if (!evsel->system_wide &&
 	    !evsel->requires_cpu &&
-	    perf_cpu_map__equal(evsel->cpus, evsel->pmu_cpus) &&
+	    perf_cpu_map__equal(cpus, pmu_cpus) &&
 	    perf_cpu_map__has_any_cpu(evlist->user_requested_cpus)) {
-		perf_cpu_map__put(evsel->cpus);
-		evsel->cpus = perf_cpu_map__get(evlist->user_requested_cpus);
+		perf_cpu_map__put(cpus);
+		cpus = perf_cpu_map__get(evlist->user_requested_cpus);
 	}
 
 	/*
@@ -108,22 +113,45 @@ static void __perf_evlist__propagate_maps(struct perf_evlist *evlist,
 	 * that single entry otherwise we may spend time changing affinity to
 	 * CPUs that just have tool events, etc.
 	 */
-	if (evsel->reads_only_on_cpu_idx0 && perf_cpu_map__nr(evsel->cpus) > 0) {
+	if (evsel->reads_only_on_cpu_idx0 && perf_cpu_map__nr(cpus) > 0) {
 		struct perf_cpu_map *srcs[3] = {
 			evlist->all_cpus,
 			evlist->user_requested_cpus,
-			evsel->pmu_cpus,
+			pmu_cpus,
 		};
+
 		for (size_t i = 0; i < ARRAY_SIZE(srcs); i++) {
 			if (!srcs[i])
 				continue;
 
-			perf_cpu_map__put(evsel->cpus);
-			evsel->cpus = perf_cpu_map__new_int(perf_cpu_map__cpu(srcs[i], 0).cpu);
+			perf_cpu_map__put(cpus);
+			cpus = perf_cpu_map__new_int(perf_cpu_map__cpu(srcs[i], 0).cpu);
 			break;
 		}
 	}
 
+	perf_cpu_map__put(pmu_cpus);
+	return cpus;
+}
+
+static void __perf_evlist__propagate_maps(struct perf_evlist *evlist,
+					  struct perf_evsel *evsel)
+{
+	struct perf_cpu_map *cpus;
+
+	if (perf_cpu_map__is_empty(evsel->cpus) && perf_cpu_map__is_empty(evsel->pmu_cpus)) {
+		/*
+		 * Assume the unset PMU cpus were for a system-wide
+		 * event, like a software or tracepoint.
+		 */
+		perf_cpu_map__put(evsel->pmu_cpus);
+		evsel->pmu_cpus = perf_cpu_map__new_online_cpus();
+	}
+
+	cpus = perf_evlist__propagated_cpus(evlist, evsel);
+	perf_cpu_map__put(evsel->cpus);
+	evsel->cpus = cpus;
+
 	/* Sanity check assert before the evsel is potentially removed. */
 	assert(!evsel->requires_cpu || !perf_cpu_map__has_any_cpu(evsel->cpus));
 
diff --git a/tools/lib/perf/include/internal/evlist.h b/tools/lib/perf/include/internal/evlist.h
index f43bdb9b6227..faa0869b9a44 100644
--- a/tools/lib/perf/include/internal/evlist.h
+++ b/tools/lib/perf/include/internal/evlist.h
@@ -61,6 +61,8 @@ int perf_evlist__mmap_ops(struct perf_evlist *evlist,
 
 void perf_evlist__init(struct perf_evlist *evlist);
 void perf_evlist__exit(struct perf_evlist *evlist);
+struct perf_cpu_map *perf_evlist__propagated_cpus(const struct perf_evlist *evlist,
+						  const struct perf_evsel *evsel);
 
 /**
  * __perf_evlist__for_each_entry - iterate thru all the evsels
diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index faf5ce62811b..b942cbf73736 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -453,6 +453,10 @@ void evlist__add(struct evlist *evlist, struct evsel *entry)
 {
 	perf_evlist__add(evlist__core(evlist), &entry->core);
 	evlist__put(entry->evlist);
+	if (list_empty(&entry->core.node)) {
+		entry->evlist = NULL;
+		return;
+	}
 	entry->evlist = evlist__get(evlist);
 	entry->tracking = !entry->core.idx;
 
diff --git a/tools/perf/util/expr.c b/tools/perf/util/expr.c
index 09ced31ef59e..09dad66e3835 100644
--- a/tools/perf/util/expr.c
+++ b/tools/perf/util/expr.c
@@ -235,21 +235,6 @@ int expr__get_id(struct expr_parse_ctx *ctx, const char *id,
 	return hashmap__find(ctx->ids, id, data) ? 0 : -1;
 }
 
-bool expr__subset_of_ids(struct expr_parse_ctx *haystack,
-			 struct expr_parse_ctx *needles)
-{
-	struct hashmap_entry *cur;
-	size_t bkt;
-	struct expr_id_data *data;
-
-	hashmap__for_each_entry(needles->ids, cur, bkt) {
-		if (expr__get_id(haystack, cur->pkey, &data))
-			return false;
-	}
-	return true;
-}
-
-
 int expr__resolve_id(struct expr_parse_ctx *ctx, const char *id,
 		     struct expr_id_data **datap)
 {
diff --git a/tools/perf/util/expr.h b/tools/perf/util/expr.h
index ed12e4007d2d..7e22a1ea6ce1 100644
--- a/tools/perf/util/expr.h
+++ b/tools/perf/util/expr.h
@@ -42,8 +42,6 @@ int expr__add_id_val_source_count_aggr_nr(struct expr_parse_ctx *ctx, const char
 int expr__add_ref(struct expr_parse_ctx *ctx, struct metric_ref *ref);
 int expr__get_id(struct expr_parse_ctx *ctx, const char *id,
 		 struct expr_id_data **data);
-bool expr__subset_of_ids(struct expr_parse_ctx *haystack,
-			 struct expr_parse_ctx *needles);
 int expr__resolve_id(struct expr_parse_ctx *ctx, const char *id,
 		     struct expr_id_data **datap);
 
diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
index 77efd2a09ef6..853f48548f44 100644
--- a/tools/perf/util/metricgroup.c
+++ b/tools/perf/util/metricgroup.c
@@ -9,6 +9,7 @@
 #include "debug.h"
 #include "evlist.h"
 #include "evsel.h"
+#include "evsel_config.h"
 #include "strbuf.h"
 #include "pmu.h"
 #include "pmus.h"
@@ -17,7 +18,9 @@
 #include "tool_pmu.h"
 #include "expr.h"
 #include "rblist.h"
+#include <stdint.h>
 #include <string.h>
+#include <sys/types.h>
 #include <errno.h>
 #include "strlist.h"
 #include <assert.h>
@@ -25,6 +28,7 @@
 #include <linux/list_sort.h>
 #include <linux/string.h>
 #include <linux/zalloc.h>
+#include <internal/cpumap.h>
 #include <perf/cpumap.h>
 #include <subcmd/parse-options.h>
 #include <api/fs/fs.h>
@@ -155,11 +159,15 @@ struct metric {
 	/** Show events even if in the Default metric group. */
 	bool default_show_events;
 	/**
-	 * Parsed events for the metric. Optional as events may be taken from a
-	 * different metric whose group contains all the IDs necessary for this
-	 * one.
+	 * Events parsed for the metric before they are moved to, or replaced by
+	 * equivalent events in, the evlist the metrics are added to.
 	 */
 	struct evlist *evlist;
+	/**
+	 * The NULL terminated events of the metric's expression, placed in a
+	 * metric_expr.
+	 */
+	struct evsel **metric_events;
 };
 
 static void metric__watchdog_constraint_hint(const char *name, bool foot)
@@ -215,6 +223,7 @@ static void metric__free(struct metric *m)
 	expr__ctx_free(m->pctx);
 	zfree(&m->modifier);
 	evlist__put(m->evlist);
+	free(m->metric_events);
 	free(m);
 }
 
@@ -379,6 +388,9 @@ static int setup_metric_events(const char *pmu, struct hashmap *ids,
 		 * metric_events.
 		 */
 		evlist__for_each_entry_continue(metric_evlist, ev) {
+			if (!all_pmus && ev->pmu && evsel__is_hybrid(ev) &&
+			    strcmp(ev->pmu->name, pmu))
+				continue;
 			if (evsel__shares_metric_id(ev, metric_events[i]))
 				ev->metric_leader = metric_events[i];
 		}
@@ -471,6 +483,824 @@ int metricgroup__for_each_metric(struct perf_pmus *pmus, const struct pmu_metric
 	return pmu_for_each_sys_metric(metricgroup__sys_event_iter, &sys_data);
 }
 
+/*
+ * A key identifying the counter an evsel programs, used to find evsels counting
+ * the same thing, such as when metrics share events.
+ */
+struct counter_key {
+	/** @pmu_name: Name of the evsel's PMU, or NULL if unknown. */
+	const char *pmu_name;
+	/** @cpus: CPUs the evsel counts. */
+	const struct perf_cpu_map *cpus;
+	/** @owned_cpus: Reference-counted CPU map owned by this key, or NULL. */
+	struct perf_cpu_map *owned_cpus;
+	/** @cgrp: The cgroup the evsel counts. */
+	const struct cgroup *cgrp;
+	/** @filter: Tracepoint/address filter attached to the evsel, or NULL. */
+	const char *filter;
+	/** @type: perf_event_attr type, PERF_TYPE_RAW for any dynamic PMU type. */
+	__u32 type;
+	/** @config: perf_event_attr config without legacy extended type bits. */
+	__u64 config;
+	/** @config1: perf_event_attr config1. */
+	__u64 config1;
+	/** @config2: perf_event_attr config2. */
+	__u64 config2;
+	/** @config3: perf_event_attr config3. */
+	__u64 config3;
+	/** @config4: perf_event_attr config4. */
+	__u64 config4;
+	/** @exclude: perf_event_attr exclude bits, a mask of COUNTER_KEY_EXCLUDE_*. */
+	unsigned int exclude;
+	/**
+	 * @modifiers: Other perf_event_attr and evsel modifiers affecting what
+	 * is counted, a mask of COUNTER_KEY_MOD_*.
+	 */
+	unsigned int modifiers;
+	/** @precise_ip: perf_event_attr precise_ip. */
+	unsigned int precise_ip;
+};
+
+#define COUNTER_KEY_EXCLUDE_USER	BIT(0)
+#define COUNTER_KEY_EXCLUDE_KERNEL	BIT(1)
+#define COUNTER_KEY_EXCLUDE_HV		BIT(2)
+#define COUNTER_KEY_EXCLUDE_HOST	BIT(3)
+#define COUNTER_KEY_EXCLUDE_GUEST	BIT(4)
+#define COUNTER_KEY_EXCLUDE_IDLE	BIT(5)
+
+#define COUNTER_KEY_MOD_PINNED		BIT(0)
+#define COUNTER_KEY_MOD_EXCLUSIVE	BIT(1)
+#define COUNTER_KEY_MOD_PERCORE		BIT(2)
+#define COUNTER_KEY_MOD_RETIRE_LAT	BIT(3)
+#define COUNTER_KEY_MOD_PRECISE_MAX	BIT(4)
+#define COUNTER_KEY_MOD_BPF		BIT(5)
+#define COUNTER_KEY_MOD_INHERIT		BIT(6)
+#define COUNTER_KEY_MOD_TERM_INHERIT	BIT(7)
+#define COUNTER_KEY_MOD_TERM_NOINHERIT	BIT(8)
+#define COUNTER_KEY_MOD_BPF_FILTER	BIT(9)
+#define COUNTER_KEY_MOD_PER_PKG		BIT(10)
+#define COUNTER_KEY_MOD_SNAPSHOT	BIT(11)
+
+/* Cached sysfs encodings of legacy hardware events on a PMU. */
+struct legacy_hw_key {
+	struct list_head list;
+	char *pmu_name;
+	__u64 hw_config;
+	struct counter_key key;
+};
+
+struct evsel_matcher_entry {
+	struct evsel *evsel;
+	struct counter_key key;
+	int source_count;
+	ssize_t key_next;
+	ssize_t group_next;
+};
+
+/**
+ * struct evsel_matcher - Find the evsel, in a set of evsels, counting the same
+ * thing as another evsel.
+ */
+struct evsel_matcher {
+	/** @evlist: Target evlist whose events are being matched. */
+	struct evlist *evlist;
+	/** @entries: The evsels that may be matched and their counter keys. */
+	struct evsel_matcher_entry *entries;
+	/** @nr_entries: Number of entries in use. */
+	size_t nr_entries;
+	/** @max_entries: Number of entries allocated. */
+	size_t max_entries;
+	/** @by_key: Maps counter bucket to head index + 1 in @entries. */
+	struct hashmap by_key;
+	/** @by_evsel: Maps struct evsel * to index + 1 in @entries. */
+	struct hashmap by_evsel;
+	/** @query_key: Temporary lookup key for @by_key sentinel key 0. */
+	const struct counter_key *query_key;
+	/** @legacy_hw_keys: Cache of legacy_hw_key. */
+	struct list_head legacy_hw_keys;
+};
+
+static void counter_key__exit(struct counter_key *key)
+{
+	perf_cpu_map__put(key->owned_cpus);
+	key->owned_cpus = NULL;
+}
+
+static void counter_key__init_attr(struct counter_key *key, const char *pmu_name,
+				   const struct perf_event_attr *attr)
+{
+	memset(key, 0, sizeof(*key));
+	key->pmu_name = pmu_name;
+	key->type = attr->type;
+	key->config = attr->config;
+	key->config1 = attr->config1;
+	key->config2 = attr->config2;
+	key->config3 = attr->config3;
+	key->config4 = attr->config4;
+	key->exclude = (attr->exclude_user ? COUNTER_KEY_EXCLUDE_USER : 0) |
+		       (attr->exclude_kernel ? COUNTER_KEY_EXCLUDE_KERNEL : 0) |
+		       (attr->exclude_hv ? COUNTER_KEY_EXCLUDE_HV : 0) |
+		       (attr->exclude_host ? COUNTER_KEY_EXCLUDE_HOST : 0) |
+		       (attr->exclude_guest ? COUNTER_KEY_EXCLUDE_GUEST : 0) |
+		       (attr->exclude_idle ? COUNTER_KEY_EXCLUDE_IDLE : 0);
+	key->modifiers = (attr->pinned ? COUNTER_KEY_MOD_PINNED : 0) |
+			 (attr->exclusive ? COUNTER_KEY_MOD_EXCLUSIVE : 0) |
+			 (attr->inherit ? COUNTER_KEY_MOD_INHERIT : 0);
+	key->precise_ip = attr->precise_ip;
+	if (attr->type == PERF_TYPE_HARDWARE || attr->type == PERF_TYPE_HW_CACHE) {
+		key->config &= PERF_HW_EVENT_MASK;
+	} else if (attr->type >= PERF_TYPE_MAX && pmu_name) {
+		/*
+		 * Dynamic PMU type numbers may differ between machines, compare
+		 * the PMU name instead. Without a PMU name keep the type so
+		 * that the event doesn't match the same config on any PMU.
+		 */
+		key->type = PERF_TYPE_RAW;
+	}
+}
+
+/* Copy the counter encoding, but not the PMU name or modifiers, of @src. */
+static void counter_key__set_counter(struct counter_key *key, const struct counter_key *src)
+{
+	key->type = src->type;
+	key->config = src->config;
+	key->config1 = src->config1;
+	key->config2 = src->config2;
+	key->config3 = src->config3;
+	key->config4 = src->config4;
+}
+
+/*
+ * Parse "<pmu_name>/<name>/" and, if the encoding isn't a legacy hardware
+ * event, such as because sysfs or json provide an encoding that is preferred
+ * by the perf tool, set @key to the encoding.
+ */
+static bool core_event_key(const char *pmu_name, const char *name, struct counter_key *key)
+{
+	struct parse_events_error err;
+	struct evlist *evlist;
+	struct evsel *evsel;
+	char *str;
+	bool found = false;
+
+	if (asprintf(&str, "%s/%s/", pmu_name, name) < 0)
+		return false;
+
+	evlist = evlist__new();
+	if (!evlist) {
+		free(str);
+		return false;
+	}
+	parse_events_error__init(&err);
+	if (!parse_events(evlist, str, &err) && evlist__nr_entries(evlist) == 1) {
+		evsel = evlist__first(evlist);
+		if (evsel->core.attr.type != PERF_TYPE_HARDWARE) {
+			counter_key__init_attr(key, pmu_name, &evsel->core.attr);
+			found = true;
+		}
+	}
+	parse_events_error__exit(&err);
+	evlist__put(evlist);
+	free(str);
+	return found;
+}
+
+struct legacy_hw_name_args {
+	const char *pmu_name;
+	struct counter_key *key;
+};
+
+/* Is there a non-legacy encoding of the legacy hardware event @name? */
+static int legacy_hw_name_cb(const char *name, void *data)
+{
+	struct legacy_hw_name_args *args = data;
+
+	return core_event_key(args->pmu_name, name, args->key) ? 1 : 0;
+}
+
+/*
+ * Legacy hardware events, such as "cycles" in "perf record -e cycles", are
+ * commonly also available as a sysfs or json event of the core PMU, such as
+ * "cpu_core/cpu-cycles/", whose encoding is preferred by the perf tool and is
+ * the encoding metrics use. Find the names of the legacy hardware event and
+ * compute the key of the preferred encoding using the live host PMU of the same
+ * name so that the two encodings match.
+ */
+static bool legacy_hw_key(struct evsel_matcher *matcher, const char *pmu_name,
+			  __u64 hw_config, struct counter_key *key)
+{
+	struct legacy_hw_key *pos;
+	struct legacy_hw_name_args name_args;
+	struct perf_pmu *pmu;
+
+	list_for_each_entry(pos, &matcher->legacy_hw_keys, list) {
+		if (pos->hw_config == hw_config && !strcmp(pos->pmu_name, pmu_name)) {
+			if (pos->key.type == PERF_TYPE_HARDWARE)
+				return false;
+			counter_key__set_counter(key, &pos->key);
+			return true;
+		}
+	}
+	pos = zalloc(sizeof(*pos));
+	if (!pos)
+		return false;
+	pos->pmu_name = strdup(pmu_name);
+	if (!pos->pmu_name) {
+		free(pos);
+		return false;
+	}
+	pos->hw_config = hw_config;
+	pos->key.type = PERF_TYPE_HARDWARE;
+	list_add(&pos->list, &matcher->legacy_hw_keys);
+
+	pmu = perf_pmus__find(perf_env__pmus(host_env()), pmu_name);
+	if (!pmu || !pmu->is_core)
+		return false;
+
+	name_args.pmu_name = pos->pmu_name;
+	name_args.key = &pos->key;
+	if (perf_pmu__for_each_name_from_config(pmu, PERF_TYPE_HARDWARE, hw_config,
+						legacy_hw_name_cb, &name_args) != 1) {
+		pos->key.type = PERF_TYPE_HARDWARE;
+		return false;
+	}
+	pos->key.pmu_name = pos->pmu_name;
+	counter_key__set_counter(key, &pos->key);
+	return true;
+}
+
+static size_t evsel_ptr_hash(long key, void *ctx __maybe_unused)
+{
+	return hash_bits((size_t)key, 32);
+}
+
+static bool evsel_ptr_equal(long k1, long k2, void *ctx __maybe_unused)
+{
+	return k1 == k2;
+}
+
+static const struct counter_key *matcher_bucket_key(const struct evsel_matcher *matcher,
+						    long key)
+{
+	return key == 0 ? matcher->query_key : &matcher->entries[(size_t)key - 1].key;
+}
+
+static size_t counter_bucket_hash(long key, void *ctx)
+{
+	const struct counter_key *ck = matcher_bucket_key(ctx, key);
+	size_t h = hash_bits(ck->type, 32) ^ (size_t)ck->config ^
+		   ((size_t)(ck->config >> 32) * 31);
+
+	if ((ck->type == PERF_TYPE_RAW || ck->type >= PERF_TYPE_MAX) && ck->pmu_name)
+		h ^= str_hash(ck->pmu_name);
+	return h;
+}
+
+static bool counter_bucket_equal(long k1, long k2, void *ctx)
+{
+	const struct counter_key *a = matcher_bucket_key(ctx, k1);
+	const struct counter_key *b = matcher_bucket_key(ctx, k2);
+
+	if (a->type != b->type || a->config != b->config)
+		return false;
+	if (a->type == PERF_TYPE_RAW || a->type >= PERF_TYPE_MAX) {
+		if (!a->pmu_name != !b->pmu_name)
+			return false;
+		return !a->pmu_name || !strcmp(a->pmu_name, b->pmu_name);
+	}
+	return true;
+}
+
+static void evsel_matcher__key(struct evsel_matcher *matcher, struct evsel *evsel,
+			       struct counter_key *key)
+{
+	struct perf_pmu *pmu = evsel__find_pmu(evsel);
+	struct evsel_config_term *inherit_term = evsel__get_config_term(evsel, INHERIT);
+
+	counter_key__init_attr(key, pmu ? pmu->name : NULL, &evsel->core.attr);
+	if (matcher->evlist && evlist__core(matcher->evlist)->needs_map_propagation &&
+	    evsel->evlist != matcher->evlist) {
+		key->owned_cpus = perf_evlist__propagated_cpus(evlist__core(matcher->evlist),
+							       &evsel->core);
+		key->cpus = key->owned_cpus;
+	} else {
+		key->cpus = evsel->core.cpus;
+	}
+	key->cgrp = evsel->cgrp;
+	key->filter = evsel->filter;
+	if (evsel->percore)
+		key->modifiers |= COUNTER_KEY_MOD_PERCORE;
+	if (evsel->per_pkg)
+		key->modifiers |= COUNTER_KEY_MOD_PER_PKG;
+	if (evsel->snapshot)
+		key->modifiers |= COUNTER_KEY_MOD_SNAPSHOT;
+	if (evsel__is_retire_lat(evsel))
+		key->modifiers |= COUNTER_KEY_MOD_RETIRE_LAT;
+	if (evsel->precise_max)
+		key->modifiers |= COUNTER_KEY_MOD_PRECISE_MAX;
+	if (evsel->bpf_counter)
+		key->modifiers |= COUNTER_KEY_MOD_BPF;
+	if (!list_empty(&evsel->bpf_filters))
+		key->modifiers |= COUNTER_KEY_MOD_BPF_FILTER;
+	if (inherit_term) {
+		key->modifiers |= inherit_term->val.inherit ? COUNTER_KEY_MOD_TERM_INHERIT
+							    : COUNTER_KEY_MOD_TERM_NOINHERIT;
+	}
+	if (key->type == PERF_TYPE_HARDWARE && pmu && pmu->is_core)
+		legacy_hw_key(matcher, pmu->name, key->config, key);
+}
+
+/* Do @a and @b count the same thing? */
+static bool counter_key__equal(const struct counter_key *a, const struct counter_key *b)
+{
+	if (a->type != b->type || a->config != b->config ||
+	    a->config1 != b->config1 || a->config2 != b->config2 ||
+	    a->config3 != b->config3 || a->config4 != b->config4)
+		return false;
+
+	if ((a->type == PERF_TYPE_RAW || a->type >= PERF_TYPE_MAX) &&
+	    !a->pmu_name != !b->pmu_name)
+		return false;
+
+	if (a->pmu_name && b->pmu_name && strcmp(a->pmu_name, b->pmu_name))
+		return false;
+
+	if ((a->modifiers | b->modifiers) & COUNTER_KEY_MOD_BPF_FILTER)
+		return false;
+
+	if (!a->filter != !b->filter || (a->filter && strcmp(a->filter, b->filter)))
+		return false;
+
+	return a->exclude == b->exclude && a->modifiers == b->modifiers &&
+	       a->precise_ip == b->precise_ip && a->cgrp == b->cgrp &&
+	       perf_cpu_map__equal(a->cpus, b->cpus);
+}
+
+static bool evsel__is_grouped(const struct evsel *evsel)
+{
+	return evsel__leader(evsel)->core.nr_members > 1 ||
+	       (evsel->core.attr.read_format & PERF_FORMAT_GROUP);
+}
+
+static int evsel_matcher__index_key(struct evsel_matcher *matcher, size_t idx)
+{
+	long old_val = 0;
+	int ret;
+
+	ret = hashmap__set(&matcher->by_key, (long)(idx + 1), (long)(idx + 1),
+			   /*old_key=*/NULL, &old_val);
+	if (ret)
+		return ret;
+	matcher->entries[idx].key_next = old_val ? (ssize_t)(old_val - 1) : -1;
+	return 0;
+}
+
+static void evsel_matcher__adjust_source_count(struct evsel_matcher *matcher,
+					       const struct evsel *leader, int delta)
+{
+	long val = 0;
+
+	if (leader && hashmap__find(&matcher->by_evsel, leader, &val))
+		matcher->entries[(size_t)val - 1].source_count += delta;
+}
+
+/**
+ * evsel_matcher__add() - Add @evsel to the evsels that may be matched.
+ * @matcher: The matcher.
+ * @evsel: The evsel to add.
+ * @source_count: Number of events led by @evsel when @evsel->metric_leader == @evsel.
+ */
+static int evsel_matcher__add(struct evsel_matcher *matcher, struct evsel *evsel,
+			      int source_count)
+{
+	struct evsel_matcher_entry *entry;
+	struct evsel *leader;
+	size_t idx;
+	int ret;
+
+	if (matcher->nr_entries == matcher->max_entries) {
+		size_t max_entries = matcher->max_entries ? matcher->max_entries * 2 : 16;
+		struct evsel_matcher_entry *entries =
+			realloc(matcher->entries, max_entries * sizeof(*entries));
+
+		if (!entries)
+			return -ENOMEM;
+		matcher->entries = entries;
+		matcher->max_entries = max_entries;
+	}
+	idx = matcher->nr_entries;
+	entry = &matcher->entries[idx];
+	entry->evsel = evsel;
+	entry->source_count = source_count;
+	entry->key_next = -1;
+	entry->group_next = -1;
+	evsel_matcher__key(matcher, evsel, &entry->key);
+	matcher->nr_entries++;
+
+	ret = hashmap__add(&matcher->by_evsel, evsel, (long)(idx + 1));
+	if (ret) {
+		counter_key__exit(&entry->key);
+		matcher->nr_entries--;
+		return ret;
+	}
+	ret = evsel_matcher__index_key(matcher, idx);
+	if (ret) {
+		hashmap__delete(&matcher->by_evsel, evsel, NULL, NULL);
+		counter_key__exit(&entry->key);
+		matcher->nr_entries--;
+		return ret;
+	}
+	leader = evsel__leader(evsel);
+	if (leader != evsel) {
+		long leader_val = 0;
+
+		if (hashmap__find(&matcher->by_evsel, leader, &leader_val)) {
+			size_t leader_idx = (size_t)leader_val - 1;
+
+			matcher->entries[idx].group_next = matcher->entries[leader_idx].group_next;
+			matcher->entries[leader_idx].group_next = idx;
+		}
+	}
+	return 0;
+}
+
+/**
+ * evsel_matcher__init() - Initialize a matcher of the evsels in @evlist.
+ * @matcher: The matcher to initialize.
+ * @evlist: The evsels that may be matched, more may be added with
+ *          evsel_matcher__add().
+ */
+static int evsel_matcher__init(struct evsel_matcher *matcher, struct evlist *evlist)
+{
+	struct evsel *evsel;
+
+	memset(matcher, 0, sizeof(*matcher));
+	matcher->evlist = evlist;
+	hashmap__init(&matcher->by_key, counter_bucket_hash, counter_bucket_equal, matcher);
+	hashmap__init(&matcher->by_evsel, evsel_ptr_hash, evsel_ptr_equal, NULL);
+	INIT_LIST_HEAD(&matcher->legacy_hw_keys);
+	evlist__for_each_entry(evlist, evsel) {
+		int ret = evsel_matcher__add(matcher, evsel, /*source_count=*/0);
+
+		if (ret)
+			return ret;
+	}
+	for (size_t i = 0; i < matcher->nr_entries; i++) {
+		struct evsel *ml = matcher->entries[i].evsel->metric_leader;
+
+		if (ml)
+			evsel_matcher__adjust_source_count(matcher, ml, 1);
+	}
+	return 0;
+}
+
+static void evsel_matcher__exit(struct evsel_matcher *matcher)
+{
+	struct legacy_hw_key *pos, *tmp;
+
+	hashmap__clear(&matcher->by_key);
+	hashmap__clear(&matcher->by_evsel);
+	list_for_each_entry_safe(pos, tmp, &matcher->legacy_hw_keys, list) {
+		list_del(&pos->list);
+		counter_key__exit(&pos->key);
+		free(pos->pmu_name);
+		free(pos);
+	}
+	for (size_t i = 0; i < matcher->nr_entries; i++)
+		counter_key__exit(&matcher->entries[i].key);
+	zfree(&matcher->entries);
+	matcher->nr_entries = matcher->max_entries = 0;
+}
+
+static bool evsel__is_forced_group(struct evsel *leader)
+{
+	struct evsel *pos;
+
+	if (leader->dont_regroup)
+		return false;
+
+	for_each_group_evsel(pos, leader) {
+		if (!arch_evsel__must_be_in_group(pos))
+			return false;
+	}
+	return true;
+}
+
+/*
+ * Does @entry have a metric_leader compatible with @evsel when @evsel's metric
+ * leader has @metric_sources events and was mapped to @mapped_metric_leader?
+ */
+static bool metric_leader_compatible(const struct evsel *evsel, int metric_sources,
+				     const struct evsel *mapped_metric_leader,
+				     const struct evsel_matcher_entry *entry)
+{
+	const struct evsel *pos = entry->evsel;
+
+	if (!evsel->metric_leader || metric_sources == 0)
+		return true;
+
+	if (evsel->metric_leader == evsel) {
+		if (!pos->metric_leader)
+			return true;
+		return pos->metric_leader == pos && entry->source_count == metric_sources;
+	}
+
+	if (!mapped_metric_leader)
+		return false;
+	if (!mapped_metric_leader->metric_leader)
+		return !pos->metric_leader && pos != mapped_metric_leader;
+	return pos->metric_leader == mapped_metric_leader;
+}
+
+struct own_evsel_map {
+	struct evsel **own;
+	struct evsel **map;
+	struct evsel **extend_leader;
+	struct evsel **drop_remap;
+	struct evsel **fwm_remap;
+	int *own_sources;
+	int *ml_sources;
+	int *ml_head;
+	int *ml_next;
+	int *grp_head;
+	int *grp_next;
+	int *queue;
+	bool *dropped;
+	bool *ml_queued;
+	bool *grp_cleared;
+	struct hashmap idx_map;
+	int nr;
+};
+
+static int own_evsel__idx(const struct own_evsel_map *st, const struct evsel *ev)
+{
+	long val = 0;
+
+	if (!ev || !hashmap__find(&st->idx_map, ev, &val))
+		return -1;
+	return (int)val;
+}
+
+static void own_evsel__metric_match_info(const struct own_evsel_map *st,
+					 const struct evsel *ev,
+					 int *metric_sources,
+					 const struct evsel **mapped_metric_leader)
+{
+	int l_idx;
+
+	*metric_sources = 0;
+	*mapped_metric_leader = NULL;
+	if (!ev->metric_leader)
+		return;
+
+	l_idx = own_evsel__idx(st, ev->metric_leader);
+	if (l_idx < 0)
+		return;
+
+	*metric_sources = st->ml_sources[l_idx];
+	*mapped_metric_leader = st->map[l_idx];
+}
+
+enum evsel_group_match {
+	EVSEL_GROUP_MATCH_UNGROUPED,
+	EVSEL_GROUP_MATCH_ANY,
+	EVSEL_GROUP_MATCH_FORCED_LEADER,
+};
+
+static bool evsel_matcher__consider_entry(struct evsel *evsel,
+					  const struct counter_key *key,
+					  const struct evsel *leader,
+					  int metric_sources,
+					  const struct evsel *mapped_metric_leader,
+					  enum evsel_group_match group_match,
+					  bool grouped, bool fake,
+					  const struct evsel_matcher_entry *entry,
+					  size_t idx, struct evsel **best,
+					  int *best_score, size_t *best_idx)
+{
+	struct evsel *pos = entry->evsel;
+	int score;
+
+	if (pos == evsel || (leader && evsel__leader(pos) != leader))
+		return false;
+
+	/*
+	 * Don't match an ungrouped event to a member of a group, as the
+	 * group may multiplex differently from the metric's other events.
+	 */
+	if (!leader && group_match == EVSEL_GROUP_MATCH_UNGROUPED &&
+	    evsel__is_grouped(pos))
+		return false;
+
+	if (group_match == EVSEL_GROUP_MATCH_FORCED_LEADER &&
+	    (!evsel__is_group_leader(pos) || !evsel__is_forced_group(pos)))
+		return false;
+
+	/* Skip if the evsels don't program the same counter. */
+	if (!counter_key__equal(key, &entry->key))
+		return false;
+
+	if (!metric_leader_compatible(evsel, metric_sources, mapped_metric_leader, entry))
+		return false;
+
+	/* The encoding of events on a fake PMU, used in testing, is meaningless. */
+	if ((fake || (pos->pmu && perf_pmu__is_fake(pos->pmu))) &&
+	    !evsel__shares_metric_id(evsel, pos))
+		return false;
+
+	score = (!strcmp(evsel__name(evsel), evsel__name(pos)) ? 2 : 0) +
+		(grouped == evsel__is_grouped(pos) ? 1 : 0);
+	if (score > *best_score || (score == *best_score && idx < *best_idx)) {
+		*best = pos;
+		*best_score = score;
+		*best_idx = idx;
+	}
+	return true;
+}
+
+static struct evsel *evsel_matcher__find_for_metric_key(struct evsel_matcher *matcher,
+							struct evsel *evsel,
+							const struct counter_key *key,
+							const struct evsel *leader,
+							int metric_sources,
+							const struct evsel *mapped_metric_leader,
+							enum evsel_group_match group_match)
+{
+	struct evsel *best = NULL;
+	bool grouped = evsel__is_grouped(evsel);
+	bool fake = evsel->pmu && perf_pmu__is_fake(evsel->pmu);
+	int best_score = -1;
+	size_t best_idx = SIZE_MAX;
+	long val = 0;
+
+	if (leader) {
+		if (!hashmap__find(&matcher->by_evsel, leader, &val))
+			return NULL;
+		for (ssize_t i = (ssize_t)val - 1; i >= 0; i = matcher->entries[i].group_next) {
+			evsel_matcher__consider_entry(evsel, key, leader, metric_sources,
+						      mapped_metric_leader, group_match,
+						      grouped, fake, &matcher->entries[i],
+						      (size_t)i, &best, &best_score, &best_idx);
+		}
+		return best;
+	}
+
+	matcher->query_key = key;
+	if (!hashmap__find(&matcher->by_key, 0L, &val))
+		return NULL;
+	for (ssize_t i = (ssize_t)val - 1; i >= 0; i = matcher->entries[i].key_next) {
+		evsel_matcher__consider_entry(evsel, key, /*leader=*/NULL, metric_sources,
+					      mapped_metric_leader, group_match,
+					      grouped, fake, &matcher->entries[i],
+					      (size_t)i, &best, &best_score, &best_idx);
+	}
+	return best;
+}
+
+/**
+ * evsel_matcher__find_for_metric() - Find the evsel counting the same thing as
+ *                                    @evsel with compatible metric leadership.
+ * @matcher: The matcher.
+ * @evsel: The evsel to match.
+ * @leader: If not NULL, the group leader of the matched evsel.
+ * @metric_sources: Number of events in @evsel's metric_leader family, or 0.
+ * @mapped_metric_leader: Replacement of @evsel->metric_leader when @evsel is
+ *                        not its own metric leader.
+ * @group_match: Whether grouped events may be matched when @leader is NULL.
+ *
+ * The same counter may be present more than once, such as when the counter is
+ * in different groups. Prefer an evsel with the same name and the same group
+ * membership.
+ */
+static struct evsel *evsel_matcher__find_for_metric(struct evsel_matcher *matcher,
+						    struct evsel *evsel,
+						    const struct evsel *leader,
+						    int metric_sources,
+						    const struct evsel *mapped_metric_leader,
+						    enum evsel_group_match group_match)
+{
+	struct counter_key key;
+	struct evsel *best;
+
+	evsel_matcher__key(matcher, evsel, &key);
+	best = evsel_matcher__find_for_metric_key(matcher, evsel, &key, leader,
+						  metric_sources, mapped_metric_leader,
+						  group_match);
+	counter_key__exit(&key);
+	return best;
+}
+
+static __maybe_unused struct evsel *evsel_matcher__find(struct evsel_matcher *matcher,
+							struct evsel *evsel,
+							const struct evsel *leader)
+{
+	return evsel_matcher__find_for_metric(matcher, evsel, leader,
+					      /*metric_sources=*/0,
+					      /*mapped_metric_leader=*/NULL,
+					      EVSEL_GROUP_MATCH_UNGROUPED);
+}
+
+/**
+ * evsel_matcher__find_group() - Find a group of evsels counting the same thing
+ *                               as the members of the group led by @leader.
+ * @matcher: The matcher.
+ * @leader: The leader of the group to match.
+ * @st: Indexed state of the metric's own events and current replacements.
+ * @out: Array, in the order of the group members, of the matched evsels.
+ */
+static bool evsel_matcher__find_group(struct evsel_matcher *matcher, struct evsel *leader,
+				      const struct own_evsel_map *st, struct evsel **out)
+{
+	int nr_members = leader->core.nr_members;
+	struct evsel **members = NULL;
+	struct counter_key *keys = NULL;
+	int *sources = NULL;
+	const struct evsel **mapped_leaders = NULL;
+	struct evsel **cand_out = NULL;
+	struct evsel *member;
+	size_t best_leader_idx = SIZE_MAX;
+	bool matched = false;
+	long val = 0;
+	int j = 0;
+
+	if (nr_members <= 0)
+		return false;
+
+	members = calloc(nr_members, sizeof(*members));
+	keys = calloc(nr_members, sizeof(*keys));
+	sources = calloc(nr_members, sizeof(*sources));
+	mapped_leaders = calloc(nr_members, sizeof(*mapped_leaders));
+	cand_out = calloc(nr_members, sizeof(*cand_out));
+	if (!members || !keys || !sources || !mapped_leaders || !cand_out)
+		goto out_free;
+
+	for_each_group_evsel(member, leader) {
+		if (j >= nr_members)
+			break;
+		members[j] = member;
+		evsel_matcher__key(matcher, member, &keys[j]);
+		own_evsel__metric_match_info(st, member,
+					     &sources[j], &mapped_leaders[j]);
+		j++;
+	}
+	nr_members = j;
+	if (!nr_members)
+		goto out_free;
+
+	/*
+	 * Any matching group must contain an entry matching members[0]
+	 * (leader). Walk only the counter bucket for members[0] rather than
+	 * scanning every group leader in the matcher.
+	 */
+	matcher->query_key = &keys[0];
+	if (!hashmap__find(&matcher->by_key, 0L, &val))
+		goto out_free;
+
+	for (ssize_t i = (ssize_t)val - 1; i >= 0; i = matcher->entries[i].key_next) {
+		struct evsel *pos_leader = evsel__leader(matcher->entries[i].evsel);
+		long leader_val = 0;
+		size_t leader_idx;
+		bool found = true;
+
+		if (pos_leader->core.nr_members < leader->core.nr_members)
+			continue;
+		if (!hashmap__find(&matcher->by_evsel, pos_leader, &leader_val))
+			continue;
+		leader_idx = (size_t)leader_val - 1;
+		if (leader_idx >= best_leader_idx)
+			continue;
+
+		for (int m = 0; m < nr_members; m++) {
+			cand_out[m] = evsel_matcher__find_for_metric_key(matcher, members[m],
+									 &keys[m], pos_leader,
+									 sources[m],
+									 mapped_leaders[m],
+									 EVSEL_GROUP_MATCH_ANY);
+			if (!cand_out[m]) {
+				found = false;
+				break;
+			}
+		}
+		if (found) {
+			memcpy(out, cand_out, nr_members * sizeof(*out));
+			best_leader_idx = leader_idx;
+			matched = true;
+		}
+	}
+
+out_free:
+	if (keys) {
+		for (int m = 0; m < nr_members; m++)
+			counter_key__exit(&keys[m]);
+	}
+	free(members);
+	free(keys);
+	free(sources);
+	free(mapped_leaders);
+	free(cand_out);
+	return matched;
+}
+
 struct find_matching_metrics_args {
 	struct evlist *evlist;
 	bool system_wide;
@@ -1342,89 +2172,20 @@ static void metricgroup__free_metrics(struct list_head *metric_list)
 	}
 }
 
-/**
- * find_tool_events - Search for the pressence of tool events in metric_list.
- * @metric_list: List to take metrics from.
- * @tool_events: Array of false values, indices corresponding to tool events set
- *               to true if tool event is found.
- */
-static void find_tool_events(const struct list_head *metric_list,
-			     bool tool_events[TOOL_PMU__EVENT_MAX])
-{
-	struct metric *m;
-
-	list_for_each_entry(m, metric_list, nd) {
-		int i;
-
-		tool_pmu__for_each_event(i) {
-			struct expr_id_data *data;
-
-			if (!tool_events[i] &&
-			    !expr__get_id(m->pctx, tool_pmu__event_to_str(i), &data))
-				tool_events[i] = true;
-		}
-	}
-}
-
-/**
- * build_combined_expr_ctx - Make an expr_parse_ctx with all !group_events
- *                           metric IDs, as the IDs are held in a set,
- *                           duplicates will be removed.
- * @metric_list: List to take metrics from.
- * @combined: Out argument for result.
- */
-static int build_combined_expr_ctx(const struct list_head *metric_list,
-				   struct expr_parse_ctx **combined)
-{
-	struct hashmap_entry *cur;
-	size_t bkt;
-	struct metric *m;
-	char *dup;
-	int ret;
-
-	*combined = expr__ctx_new();
-	if (!*combined)
-		return -ENOMEM;
-
-	list_for_each_entry(m, metric_list, nd) {
-		if (!m->group_events && !m->modifier) {
-			hashmap__for_each_entry(m->pctx->ids, cur, bkt) {
-				dup = strdup(cur->pkey);
-				if (!dup) {
-					ret = -ENOMEM;
-					goto err_out;
-				}
-				ret = expr__add_id(*combined, dup);
-				if (ret)
-					goto err_out;
-			}
-		}
-	}
-	return 0;
-err_out:
-	expr__ctx_free(*combined);
-	*combined = NULL;
-	return ret;
-}
-
 /**
  * parse_ids - Build the event string for the ids and parse them creating an
  *             evlist. The encoded metric_ids are decoded.
- * @metric_no_merge: is metric sharing explicitly disabled.
  * @fake_pmu: use a fake PMU when testing metrics not supported by the current CPU.
  * @ids: the event identifiers parsed from a metric.
  * @modifier: any modifiers added to the events.
  * @group_events: should events be placed in a weak group.
- * @tool_events: entries set true if the tool event of index could be present in
- *               the overall list of metrics.
  * @out_evlist: the created list of events.
+ * @filter_pmu: only parse events of this PMU, or NULL for all PMUs.
+ * @cputype_filter: is @filter_pmu from --cputype.
  */
-static int parse_ids(bool metric_no_merge, bool fake_pmu,
-		     struct expr_parse_ctx *ids, const char *modifier,
-		     bool group_events, const bool tool_events[TOOL_PMU__EVENT_MAX],
-		     struct evlist **out_evlist,
-		     const char *filter_pmu,
-		     bool cputype_filter)
+static int parse_ids(bool fake_pmu, struct expr_parse_ctx *ids, const char *modifier,
+		     bool group_events, struct evlist **out_evlist,
+		     const char *filter_pmu, bool cputype_filter)
 {
 	struct parse_events_error parse_error;
 	struct evlist *parsed_evlist;
@@ -1432,39 +2193,18 @@ static int parse_ids(bool metric_no_merge, bool fake_pmu,
 	int ret;
 
 	*out_evlist = NULL;
-	if (!metric_no_merge || hashmap__size(ids->ids) == 0) {
-		bool added_event = false;
-		int i;
+	if (hashmap__size(ids->ids) == 0) {
 		/*
-		 * We may fail to share events between metrics because a tool
-		 * event isn't present in one metric. For example, a ratio of
-		 * cache misses doesn't need duration_time but the same events
-		 * may be used for a misses per second. Events without sharing
-		 * implies multiplexing, that is best avoided, so place
-		 * all tool events in every group.
-		 *
-		 * Also, there may be no ids/events in the expression parsing
-		 * context because of constant evaluation, e.g.:
+		 * There may be no ids/events in the expression parsing context
+		 * because of constant evaluation, e.g.:
 		 *    event1 if #smt_on else 0
 		 * Add a tool event to avoid a parse error on an empty string.
 		 */
-		tool_pmu__for_each_event(i) {
-			if (tool_events[i]) {
-				char *tmp = strdup(tool_pmu__event_to_str(i));
+		char *tmp = strdup("duration_time");
 
-				if (!tmp)
-					return -ENOMEM;
-				ids__insert(ids->ids, tmp);
-				added_event = true;
-			}
-		}
-		if (!added_event && hashmap__size(ids->ids) == 0) {
-			char *tmp = strdup("duration_time");
-
-			if (!tmp)
-				return -ENOMEM;
-			ids__insert(ids->ids, tmp);
-		}
+		if (!tmp)
+			return -ENOMEM;
+		ids__insert(ids->ids, tmp);
 	}
 	ret = metricgroup__build_event_string(&events, ids, modifier,
 					      group_events);
@@ -1553,6 +2293,611 @@ static struct evsel *pick_display_evsel(struct list_head *metric_list,
 	return selected;
 }
 
+/* Find @evsel in @st->own and transitively resolve replacements and drop remaps. */
+static struct evsel *own_evsel__mapped(const struct own_evsel_map *st,
+				       struct evsel *evsel)
+{
+	for (int steps = 0; steps < st->nr && evsel; steps++) {
+		int idx = own_evsel__idx(st, evsel);
+
+		if (idx < 0)
+			return evsel;
+		if (st->map[idx])
+			return st->map[idx];
+		if (st->dropped && st->dropped[idx]) {
+			evsel = st->drop_remap ? st->drop_remap[idx] : NULL;
+			continue;
+		}
+		return evsel;
+	}
+	return NULL;
+}
+
+static void own_evsel_map__exit(struct own_evsel_map *st)
+{
+	if (st->dropped) {
+		for (int i = 0; i < st->nr; i++) {
+			if (st->dropped[i])
+				evsel__put(st->own[i]);
+		}
+	}
+	hashmap__clear(&st->idx_map);
+	free(st->own);
+	free(st->map);
+	free(st->extend_leader);
+	free(st->drop_remap);
+	free(st->fwm_remap);
+	free(st->own_sources);
+	free(st->ml_sources);
+	free(st->ml_head);
+	free(st->ml_next);
+	free(st->grp_head);
+	free(st->grp_next);
+	free(st->queue);
+	free(st->dropped);
+	free(st->ml_queued);
+	free(st->grp_cleared);
+}
+
+static int own_evsel_map__init(struct own_evsel_map *st, struct evlist *evlist,
+			       bool *single_hw_metric)
+{
+	int nr = evlist__nr_entries(evlist);
+	struct evsel *ev, *first_hw_leader = NULL;
+	int i = 0;
+
+	memset(st, 0, sizeof(*st));
+	st->nr = nr;
+	hashmap__init(&st->idx_map, evsel_ptr_hash, evsel_ptr_equal, NULL);
+
+	st->own = calloc(nr, sizeof(*st->own));
+	st->map = calloc(nr, sizeof(*st->map));
+	st->extend_leader = calloc(nr, sizeof(*st->extend_leader));
+	st->drop_remap = calloc(nr, sizeof(*st->drop_remap));
+	st->fwm_remap = calloc(nr, sizeof(*st->fwm_remap));
+	st->own_sources = calloc(nr, sizeof(*st->own_sources));
+	st->ml_sources = calloc(nr, sizeof(*st->ml_sources));
+	st->ml_head = calloc(nr, sizeof(*st->ml_head));
+	st->ml_next = calloc(nr, sizeof(*st->ml_next));
+	st->grp_head = calloc(nr, sizeof(*st->grp_head));
+	st->grp_next = calloc(nr, sizeof(*st->grp_next));
+	st->queue = calloc(nr, sizeof(*st->queue));
+	st->dropped = calloc(nr, sizeof(*st->dropped));
+	st->ml_queued = calloc(nr, sizeof(*st->ml_queued));
+	st->grp_cleared = calloc(nr, sizeof(*st->grp_cleared));
+	if (!st->own || !st->map || !st->extend_leader || !st->drop_remap ||
+	    !st->fwm_remap || !st->own_sources || !st->ml_sources ||
+	    !st->ml_head || !st->ml_next || !st->grp_head || !st->grp_next ||
+	    !st->queue || !st->dropped || !st->ml_queued || !st->grp_cleared)
+		return -ENOMEM;
+
+	*single_hw_metric = true;
+	evlist__for_each_entry(evlist, ev) {
+		if (!evsel__is_tool(ev)) {
+			struct evsel *ml = ev->metric_leader ?: ev;
+
+			if (!first_hw_leader)
+				first_hw_leader = ml;
+			else if (ml != first_hw_leader)
+				*single_hw_metric = false;
+		}
+		st->own[i] = ev;
+		st->ml_head[i] = -1;
+		st->ml_next[i] = -1;
+		st->grp_head[i] = -1;
+		st->grp_next[i] = -1;
+		if (hashmap__add(&st->idx_map, ev, i) < 0)
+			return -ENOMEM;
+		i++;
+	}
+	st->nr = i;
+
+	/* Build forward-ordered per-metric_leader and per-group index lists. */
+	for (i = st->nr - 1; i >= 0; i--) {
+		int l_idx = own_evsel__idx(st, st->own[i]->metric_leader);
+		int g_idx = own_evsel__idx(st, evsel__leader(st->own[i]));
+
+		if (l_idx >= 0) {
+			st->ml_sources[l_idx]++;
+			st->ml_next[i] = st->ml_head[l_idx];
+			st->ml_head[l_idx] = i;
+		}
+		if (g_idx >= 0) {
+			st->grp_next[i] = st->grp_head[g_idx];
+			st->grp_head[g_idx] = i;
+		}
+	}
+	return 0;
+}
+
+static void metric__rollback_group(struct own_evsel_map *st, int g_idx, int *q_tail)
+{
+	if (g_idx < 0 || st->grp_cleared[g_idx])
+		return;
+	st->grp_cleared[g_idx] = true;
+	for (int k = st->grp_head[g_idx]; k >= 0; k = st->grp_next[k]) {
+		bool was_mapped = st->map[k] != NULL;
+		int kl_idx;
+
+		if (!was_mapped && !st->extend_leader[k])
+			continue;
+		st->map[k] = NULL;
+		st->extend_leader[k] = NULL;
+		if (!was_mapped)
+			continue;
+		kl_idx = own_evsel__idx(st, st->own[k]->metric_leader);
+		if (kl_idx >= 0 && !st->ml_queued[kl_idx]) {
+			st->ml_queued[kl_idx] = true;
+			st->queue[(*q_tail)++] = kl_idx;
+		}
+	}
+}
+
+/*
+ * All events sharing a metric_leader across PMUs must either be replaced
+ * together or kept together so metric_leader and source_count remain
+ * consistent. Propagate rollbacks across linked event groups in O(nr).
+ */
+static void metric__rollback_inconsistent_leaders(struct own_evsel_map *st)
+{
+	int q_head = 0, q_tail = 0;
+
+	for (int i = 0; i < st->nr; i++) {
+		struct evsel *ml = st->own[i]->metric_leader;
+		int l_idx;
+
+		if (!ml || ml == st->own[i])
+			continue;
+		l_idx = own_evsel__idx(st, ml);
+		if (l_idx < 0 || !st->map[i] == !st->map[l_idx] || st->ml_queued[l_idx])
+			continue;
+		st->ml_queued[l_idx] = true;
+		st->queue[q_tail++] = l_idx;
+	}
+
+	while (q_head < q_tail) {
+		int l_idx = st->queue[q_head++];
+
+		for (int j = st->ml_head[l_idx]; j >= 0; j = st->ml_next[j]) {
+			int g_idx = own_evsel__idx(st, evsel__leader(st->own[j]));
+
+			metric__rollback_group(st, g_idx, &q_tail);
+		}
+	}
+}
+
+static bool evsel_array_contains(struct evsel **arr, int len, const struct evsel *ev)
+{
+	for (int k = 0; k < len; k++) {
+		if (arr[k] == ev)
+			return true;
+	}
+	return false;
+}
+
+/*
+ * Different events of the metric may be replaced by the same event,
+ * whose metric ids are those of both. Only keep the first so the
+ * event's value isn't counted more than once.
+ */
+static void metric__dedup_metric_events(struct metric *m, const struct own_evsel_map *st)
+{
+	struct hashmap seen;
+	bool seen_complete = true;
+	int j = 0;
+
+	hashmap__init(&seen, evsel_ptr_hash, evsel_ptr_equal, NULL);
+	for (int i = 0; m->metric_events[i]; i++) {
+		struct evsel *mapped = own_evsel__mapped(st, m->metric_events[i]);
+		int err;
+
+		if (!mapped)
+			continue;
+		err = hashmap__add(&seen, mapped, 0);
+		if (err == -EEXIST)
+			continue;
+		if (err < 0)
+			seen_complete = false;
+		if (!seen_complete && evsel_array_contains(m->metric_events, j, mapped))
+			continue;
+		m->metric_events[j++] = mapped;
+	}
+	m->metric_events[j] = NULL;
+	hashmap__clear(&seen);
+}
+
+static void metric__handle_dropped_evsel(struct evsel_matcher *matcher,
+					 struct own_evsel_map *st, int idx)
+{
+	struct evsel *ev = st->own[idx];
+	struct evsel *orig_leader = evsel__leader(ev);
+	struct evsel *ml = ev->metric_leader;
+
+	st->dropped[idx] = true;
+
+	/*
+	 * Update group leadership and member counts for surviving members
+	 * before detaching @ev. If @ev was extending an existing group,
+	 * evlist__add_to_group() returned before modifying that leader.
+	 */
+	if (orig_leader == ev) {
+		struct evsel *new_leader = NULL;
+		int new_nr = 0, prev = -1;
+
+		for (int j = st->grp_head[idx]; j >= 0; ) {
+			int next = st->grp_next[j];
+
+			if (j > idx && !st->map[j] && !st->dropped[j] &&
+			    evsel__leader(st->own[j]) == ev) {
+				if (!new_leader) {
+					new_leader = st->own[j];
+					st->grp_head[j] = j;
+				} else {
+					st->grp_next[prev] = j;
+				}
+				evsel__set_leader(st->own[j], new_leader);
+				st->own[j]->core.nr_members = 0;
+				st->grp_next[j] = -1;
+				prev = j;
+				new_nr++;
+			}
+			j = next;
+		}
+		st->grp_head[idx] = -1;
+		if (new_leader)
+			new_leader->core.nr_members = new_nr;
+	} else if (!st->extend_leader[idx] && orig_leader &&
+		   orig_leader->core.nr_members > 1) {
+		orig_leader->core.nr_members--;
+	}
+
+	evsel__set_leader(ev, ev);
+	ev->core.nr_members = 0;
+
+	if (ml == ev) {
+		struct evsel *new_ml = NULL;
+		int new_ml_idx = -1, prev = -1, count = 0;
+
+		for (int j = st->ml_head[idx]; j >= 0; ) {
+			int next = st->ml_next[j];
+
+			if (j > idx && !st->map[j] && !st->dropped[j] &&
+			    st->own[j]->metric_leader == ev) {
+				if (!new_ml) {
+					new_ml = st->own[j];
+					new_ml_idx = j;
+					st->own_sources[j] = st->own_sources[idx] - 1;
+					st->ml_head[j] = j;
+				} else {
+					st->ml_next[prev] = j;
+				}
+				st->own[j]->metric_leader = new_ml;
+				st->ml_next[j] = -1;
+				prev = j;
+				count++;
+			}
+			j = next;
+		}
+		if (new_ml_idx >= 0)
+			st->ml_sources[new_ml_idx] = count;
+		st->ml_head[idx] = -1;
+		st->ml_sources[idx] = 0;
+		st->drop_remap[idx] = new_ml;
+	} else if (ml) {
+		int ml_idx = own_evsel__idx(st, ml);
+
+		if (ml_idx >= 0 && st->ml_sources[ml_idx] > 0)
+			st->ml_sources[ml_idx]--;
+		if (matcher)
+			evsel_matcher__adjust_source_count(matcher, ml, -1);
+	}
+}
+
+/* Add @evsel to the end of the group in @evlist led by @leader. */
+static void evlist__add_to_group(struct evlist *evlist, struct evsel *leader,
+				 struct evsel *evsel)
+{
+	struct evsel *pos, *last = leader;
+
+	for_each_group_evsel(pos, leader)
+		last = pos;
+
+	evlist__add(evlist, evsel);
+	if (list_empty(&evsel->core.node))
+		return;
+
+	evsel__set_leader(evsel, leader);
+	evsel->core.nr_members = 0;
+	if (leader->core.nr_members < 1)
+		leader->core.nr_members = 1;
+	leader->core.nr_members++;
+
+	if (list_next_entry(last, core.node) != evsel) {
+		int idx = 0;
+
+		list_move(&evsel->core.node, &last->core.node);
+		evlist__for_each_entry(evlist, pos) {
+			pos->core.idx = idx++;
+			pos->tracking = !pos->core.idx;
+		}
+	}
+}
+
+/*
+ * Match a group created for arch_evsel__must_be_in_group() events, such as x86
+ * topdown slots and perf-metrics events, to an existing such group, marking any
+ * new members to be appended to it so ungrouped topdown metrics share one group.
+ */
+static void metric__match_forced_group(struct evsel_matcher *matcher, struct evsel *ev,
+				       struct own_evsel_map *st, int start)
+{
+	int metric_sources;
+	const struct evsel *mapped_leader;
+	struct evsel *pos_leader;
+
+	own_evsel__metric_match_info(st, ev, &metric_sources, &mapped_leader);
+	pos_leader = evsel_matcher__find_for_metric(matcher, ev, /*leader=*/NULL,
+						    metric_sources, mapped_leader,
+						    EVSEL_GROUP_MATCH_FORCED_LEADER);
+	if (!pos_leader)
+		return;
+
+	st->map[start] = pos_leader;
+	for (int j = start + 1; j < st->nr && evsel__leader(st->own[j]) == ev; j++) {
+		own_evsel__metric_match_info(st, st->own[j],
+					     &metric_sources, &mapped_leader);
+		st->map[j] = evsel_matcher__find_for_metric(matcher, st->own[j], pos_leader,
+							    metric_sources, mapped_leader,
+							    EVSEL_GROUP_MATCH_ANY);
+		if (st->map[j])
+			continue;
+		if (evsel_matcher__find(matcher, st->own[j], pos_leader)) {
+			for (int k = start; k < j; k++) {
+				st->map[k] = NULL;
+				st->extend_leader[k] = NULL;
+			}
+			return;
+		}
+		st->extend_leader[j] = pos_leader;
+	}
+}
+
+/* Match an ungrouped event (and any multi-PMU siblings) to an earlier event of this metric. */
+static bool metric__match_ungrouped_intra(struct evsel_matcher *matcher,
+					  struct own_evsel_map *st, int idx)
+{
+	struct evsel *ev = st->own[idx];
+	const struct evsel *mapped_leader;
+	struct evsel *cand;
+	int metric_sources;
+
+	if (!evsel__is_group_leader(ev) || ev->core.nr_members > 1 ||
+	    (ev->metric_leader && ev->metric_leader != ev))
+		return false;
+
+	own_evsel__metric_match_info(st, ev, &metric_sources, &mapped_leader);
+	cand = evsel_matcher__find_for_metric(matcher, ev, /*leader=*/NULL,
+					      metric_sources, mapped_leader,
+					      EVSEL_GROUP_MATCH_UNGROUPED);
+	if (!cand)
+		return false;
+
+	if (metric_sources > 1) {
+		for (int j = st->ml_head[idx]; j >= 0; j = st->ml_next[j]) {
+			if (j == idx)
+				continue;
+			if (j < idx || st->map[j] || st->extend_leader[j] ||
+			    !evsel__is_group_leader(st->own[j]) ||
+			    st->own[j]->core.nr_members > 1 ||
+			    !evsel_matcher__find_for_metric(matcher, st->own[j],
+							    /*leader=*/NULL,
+							    metric_sources, cand,
+							    EVSEL_GROUP_MATCH_UNGROUPED))
+				return false;
+		}
+	}
+
+	st->map[idx] = cand;
+	if (metric_sources > 1) {
+		for (int j = st->ml_head[idx]; j >= 0; j = st->ml_next[j]) {
+			if (j == idx)
+				continue;
+			st->map[j] = evsel_matcher__find_for_metric(matcher, st->own[j],
+								    /*leader=*/NULL,
+								    metric_sources, cand,
+								    EVSEL_GROUP_MATCH_UNGROUPED);
+		}
+	}
+	return true;
+}
+
+/**
+ * metric__adopt_events - Move the events parsed for @m to @perf_evlist.
+ * @m: The metric whose events, in m->evlist, are moved.
+ * @perf_evlist: The evlist the metric's events are added to.
+ * @matcher: If not NULL, a matcher of the events of @perf_evlist. An event of
+ *           @perf_evlist counting the same thing as an event of the metric,
+ *           such as from an earlier metric, an earlier metric group or the
+ *           command line, is used instead of the metric's event. A group of
+ *           the metric is only replaced if all of its events are found in one
+ *           group of @perf_evlist, unless grouping was only forced by the
+ *           architecture (e.g. x86 topdown perf-metrics), in which case new
+ *           members are added to the existing forced group.
+ *
+ * The metric's metric_events, and the metric leaders of the events, are
+ * updated to refer to the events used in @perf_evlist.
+ */
+static int metric__adopt_events(struct metric *m, struct evlist *perf_evlist,
+				struct evsel_matcher *matcher)
+{
+	struct own_evsel_map st;
+	struct evsel *ev;
+	bool single_hw_metric;
+	int i, nr, ret = 0;
+
+	if (!evlist__nr_entries(m->evlist))
+		return 0;
+
+	ret = own_evsel_map__init(&st, m->evlist, &single_hw_metric);
+	if (ret)
+		goto out;
+	nr = st.nr;
+
+	for (i = 0; matcher && i < nr; i++) {
+		int metric_sources;
+		const struct evsel *mapped_leader;
+
+		ev = st.own[i];
+		if (!evsel__is_group_leader(ev))
+			continue;
+
+		if (ev->core.nr_members > 1) {
+			if (!evsel_matcher__find_group(matcher, ev, &st, &st.map[i]) &&
+			    !m->group_events && evsel__is_forced_group(ev)) {
+				metric__match_forced_group(matcher, ev, &st, i);
+			}
+		} else {
+			if (!m->group_events && evsel__is_forced_group(ev))
+				metric__match_forced_group(matcher, ev, &st, i);
+			if (!st.map[i]) {
+				enum evsel_group_match group_match =
+					(m->group_events || evsel__is_forced_group(ev)) &&
+					single_hw_metric && !evsel__is_tool(ev)
+					? EVSEL_GROUP_MATCH_ANY
+					: EVSEL_GROUP_MATCH_UNGROUPED;
+
+				own_evsel__metric_match_info(&st, ev,
+							     &metric_sources, &mapped_leader);
+				st.map[i] = evsel_matcher__find_for_metric(matcher, ev,
+									   /*leader=*/NULL,
+									   metric_sources,
+									   mapped_leader,
+									   group_match);
+			}
+		}
+	}
+
+	metric__rollback_inconsistent_leaders(&st);
+
+	/*
+	 * Compute the full multi-PMU family size for each kept metric_leader
+	 * before moving events into perf_evlist and the matcher, so intra-metric
+	 * matching sees the true source_count before siblings have moved.
+	 */
+	for (i = 0; i < nr; i++) {
+		struct evsel *ml = st.own[i]->metric_leader;
+		int l_idx;
+
+		if (st.map[i] || !ml)
+			continue;
+		l_idx = own_evsel__idx(&st, ml);
+		if (l_idx >= 0)
+			st.own_sources[l_idx]++;
+	}
+
+	/* Move the events not replaced, making them available to match. */
+	for (i = 0; i < nr; i++) {
+		if (st.map[i])
+			continue;
+		if (matcher && st.extend_leader[i]) {
+			int metric_sources;
+			const struct evsel *mapped_leader;
+
+			own_evsel__metric_match_info(&st, st.own[i],
+						     &metric_sources, &mapped_leader);
+			st.map[i] = evsel_matcher__find_for_metric(matcher, st.own[i],
+								   st.extend_leader[i],
+								   metric_sources, mapped_leader,
+								   EVSEL_GROUP_MATCH_ANY);
+			if (st.map[i]) {
+				st.extend_leader[i] = NULL;
+				continue;
+			}
+		} else if (matcher && metric__match_ungrouped_intra(matcher, &st, i)) {
+			continue;
+		}
+		evlist__remove(m->evlist, st.own[i]);
+		if (st.extend_leader[i])
+			evlist__add_to_group(perf_evlist, st.extend_leader[i], st.own[i]);
+		else
+			evlist__add(perf_evlist, st.own[i]);
+		if (list_empty(&st.own[i]->core.node)) {
+			metric__handle_dropped_evsel(matcher, &st, i);
+			continue;
+		}
+		if (matcher) {
+			int sc = st.own[i]->metric_leader == st.own[i] ? st.own_sources[i] : 0;
+
+			ret = evsel_matcher__add(matcher, st.own[i], sc);
+			if (ret)
+				goto out;
+		}
+	}
+
+	/*
+	 * Update first_wildcard_match on kept events if the first match was
+	 * replaced or dropped and will be freed.
+	 */
+	for (i = 0; i < nr; i++) {
+		struct evsel *fwm = st.own[i]->first_wildcard_match;
+		int fwm_idx;
+
+		if (st.map[i] || st.dropped[i] || !fwm)
+			continue;
+		if (own_evsel__mapped(&st, fwm) == fwm)
+			continue;
+		fwm_idx = own_evsel__idx(&st, fwm);
+		if (fwm_idx < 0)
+			continue;
+		if (!st.fwm_remap[fwm_idx]) {
+			st.own[i]->first_wildcard_match = NULL;
+			st.fwm_remap[fwm_idx] = st.own[i];
+		} else {
+			st.own[i]->first_wildcard_match = st.fwm_remap[fwm_idx];
+		}
+	}
+
+	/* Fix up the metric ids and metric leaders of the events. */
+	for (i = 0; i < nr; i++) {
+		struct evsel *leader;
+
+		if (st.dropped[i])
+			continue;
+		leader = st.own[i]->metric_leader;
+		if (leader)
+			leader = own_evsel__mapped(&st, leader);
+		if (!st.map[i]) {
+			st.own[i]->metric_leader = leader;
+			continue;
+		}
+		pr_debug("Using event %s for metric %s's event %s\n",
+			 evsel__name(st.map[i]), m->metric_name, evsel__name(st.own[i]));
+		ret = evsel__copy_metric_ids(st.map[i], st.own[i]);
+		if (ret)
+			goto out;
+		if (st.own[i]->collect_stat)
+			st.map[i]->collect_stat = true;
+		if (leader && !st.map[i]->metric_leader) {
+			st.map[i]->metric_leader = leader;
+			if (matcher)
+				evsel_matcher__adjust_source_count(matcher, leader, 1);
+		}
+	}
+
+	metric__dedup_metric_events(m, &st);
+
+	/* Free the replaced events. */
+	for (i = 0; i < nr; i++) {
+		if (st.map[i]) {
+			evlist__remove(m->evlist, st.own[i]);
+			evsel__put(st.own[i]);
+		}
+	}
+out:
+	own_evsel_map__exit(&st);
+	return ret;
+}
+
 static int parse_groups(struct evlist *perf_evlist,
 			const char *pmu, bool cputype_filter, const char *str,
 			bool metric_no_group,
@@ -1564,13 +2909,23 @@ static int parse_groups(struct evlist *perf_evlist,
 			const struct pmu_metrics_table *table)
 {
 	struct perf_pmus *pmus = perf_env__pmus(evlist__env(perf_evlist) ?: host_env());
-	struct evlist *combined_evlist = NULL;
+	struct evsel_matcher matcher;
 	LIST_HEAD(metric_list);
 	struct metric *m;
-	bool tool_events[TOOL_PMU__EVENT_MAX] = {false};
 	bool is_default = !strcmp(str, "Default");
+	const char *filter_pmu = (pmu && strcmp(pmu, "all") == 0) ? NULL : pmu;
 	int ret;
 
+	/*
+	 * Unless sharing is disabled, metrics use the events of other metrics,
+	 * and those already in perf_evlist, that count the same thing.
+	 */
+	if (!metric_no_merge) {
+		ret = evsel_matcher__init(&matcher, perf_evlist);
+		if (ret)
+			goto out;
+	}
+
 	ret = metricgroup__add_metric_list(pmus, pmu, str, metric_no_group, metric_no_threshold,
 					   user_requested_cpu_list,
 					   system_wide, fake_pmu,
@@ -1578,28 +2933,27 @@ static int parse_groups(struct evlist *perf_evlist,
 	if (ret)
 		goto out;
 
-	/* Sort metrics from largest to smallest. */
+	/*
+	 * Sort metrics from largest to smallest so that the groups of smaller
+	 * metrics can be found within the groups of larger ones.
+	 */
 	list_sort(NULL, &metric_list, metric_list_cmp);
 
-	if (!metric_no_merge) {
-		struct expr_parse_ctx *combined = NULL;
-
-		find_tool_events(&metric_list, tool_events);
-
-		ret = build_combined_expr_ctx(&metric_list, &combined);
+	list_for_each_entry(m, &metric_list, nd) {
+		ret = parse_ids(fake_pmu, m->pctx, m->modifier, m->group_events, &m->evlist,
+				filter_pmu, cputype_filter);
+		if (ret)
+			goto out;
 
-		if (!ret && combined && hashmap__size(combined->ids)) {
-			ret = parse_ids(metric_no_merge, fake_pmu, combined,
-					/*modifier=*/NULL,
-					/*group_events=*/false,
-					tool_events,
-					&combined_evlist,
-					(pmu && strcmp(pmu, "all") == 0) ? NULL : pmu,
-					cputype_filter);
+		ret = setup_metric_events(fake_pmu ? "all" : m->pmu, m->pctx->ids,
+					  m->evlist, &m->metric_events);
+		if (ret) {
+			pr_err("Cannot resolve IDs for %s: %s\n",
+				m->metric_name, m->metric_expr);
+			goto out;
 		}
-		if (combined)
-			expr__ctx_free(combined);
 
+		ret = metric__adopt_events(m, perf_evlist, metric_no_merge ? NULL : &matcher);
 		if (ret)
 			goto out;
 	}
@@ -1608,72 +2962,24 @@ static int parse_groups(struct evlist *perf_evlist,
 		list_sort(NULL, &metric_list, default_metricgroup_cmp);
 
 	list_for_each_entry(m, &metric_list, nd) {
+		struct evsel *display_evsel = pick_display_evsel(&metric_list, m->metric_events);
 		struct metric_event *me;
-		struct evsel **metric_events;
-		struct evlist *metric_evlist = NULL;
-		struct metric *n;
 		struct metric_expr *expr;
 
-		if (combined_evlist && !m->group_events) {
-			metric_evlist = combined_evlist;
-		} else if (!metric_no_merge) {
-			/*
-			 * See if the IDs for this metric are a subset of an
-			 * earlier metric.
-			 */
-			list_for_each_entry(n, &metric_list, nd) {
-				if (m == n)
-					break;
-
-				if (n->evlist == NULL)
-					continue;
-
-				if ((!m->modifier && n->modifier) ||
-				    (m->modifier && !n->modifier) ||
-				    (m->modifier && n->modifier &&
-					    strcmp(m->modifier, n->modifier)))
-					continue;
-
-				if ((!m->pmu && n->pmu) ||
-				    (m->pmu && !n->pmu) ||
-				    (m->pmu && n->pmu && strcmp(m->pmu, n->pmu)))
-					continue;
-
-				if (expr__subset_of_ids(n->pctx, m->pctx)) {
-					pr_debug("Events in '%s' fully contained within '%s'\n",
-						 m->metric_name, n->metric_name);
-					metric_evlist = n->evlist;
-					break;
-				}
-
-			}
-		}
-		if (!metric_evlist) {
-			ret = parse_ids(metric_no_merge, fake_pmu, m->pctx, m->modifier,
-					m->group_events, tool_events, &m->evlist,
-					(pmu && strcmp(pmu, "all") == 0) ? NULL : pmu,
-					cputype_filter);
-			if (ret)
-				goto out;
-
-			metric_evlist = m->evlist;
-		}
-		ret = setup_metric_events(fake_pmu ? "all" : m->pmu, m->pctx->ids,
-					  metric_evlist, &metric_events);
-		if (ret) {
-			pr_err("Cannot resolve IDs for %s: %s\n",
-				m->metric_name, m->metric_expr);
-			goto out;
-		}
+		if (!display_evsel)
+			continue;
 
 		me = metricgroup__lookup(evlist__metric_events(perf_evlist),
-					 pick_display_evsel(&metric_list, metric_events),
+					 display_evsel,
 					 /*create=*/true);
+		if (!me) {
+			ret = -ENOMEM;
+			goto out;
+		}
 
 		expr = malloc(sizeof(struct metric_expr));
 		if (!expr) {
 			ret = -ENOMEM;
-			free(metric_events);
 			goto out;
 		}
 
@@ -1692,44 +2998,33 @@ static int parse_groups(struct evlist *perf_evlist,
 
 		if (!expr->metric_name) {
 			ret = -ENOMEM;
+			free(expr->metric_refs);
 			free(expr);
-			free(metric_events);
 			goto out;
 		}
 		if (m->default_show_events) {
 			struct evsel *pos;
 
-			for (int i = 0; metric_events[i]; i++)
-				metric_events[i]->default_show_events = true;
-			evlist__for_each_entry(metric_evlist, pos) {
+			for (int i = 0; m->metric_events[i]; i++)
+				m->metric_events[i]->default_show_events = true;
+			evlist__for_each_entry(perf_evlist, pos) {
 				if (pos->metric_leader && pos->metric_leader->default_show_events)
 					pos->default_show_events = true;
 			}
 		}
 		expr->metric_threshold = m->metric_threshold;
 		expr->metric_unit = m->metric_unit;
-		expr->metric_events = metric_events;
+		expr->metric_events = m->metric_events;
+		m->metric_events = NULL;
 		expr->runtime = m->pctx->sctx.runtime;
 		expr->default_metricgroup_name = m->default_metricgroup_name;
 		me->is_default = is_default;
 		list_add(&expr->nd, &me->head);
 	}
 
-
-	if (combined_evlist) {
-		evlist__splice_list_tail(perf_evlist, &evlist__core(combined_evlist)->entries);
-		evlist__put(combined_evlist);
-		combined_evlist = NULL;
-	}
-
-	list_for_each_entry(m, &metric_list, nd) {
-		if (m->evlist)
-			evlist__splice_list_tail(perf_evlist, &evlist__core(m->evlist)->entries);
-	}
-
 out:
-	if (combined_evlist)
-		evlist__put(combined_evlist);
+	if (!metric_no_merge)
+		evsel_matcher__exit(&matcher);
 	metricgroup__free_metrics(&metric_list);
 	return ret;
 }
-- 
2.56.1.915.g69d5ec7298-goog

