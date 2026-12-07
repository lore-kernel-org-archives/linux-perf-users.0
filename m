Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618112;
	b=2S54A2oHeU37AMKujOVLvsL2wUnLJlioIY4TbAPw2w1eUlQpx2pcLxUGFSZPrJl5Cx5D
	 uW5oNq7b82eiZnT2CZMUWviBh9Vh5t/z48ltLPeuPeHEZ3vpMkgi9dBv8MZBPicB/ZoB3
	 UJ/L7rxzoYE9lMzvrby8D8Qqkn7uZznhkNXw9U0h4bWfTMd9kMDtcbtd1EplHBqGcei+L
	 COw3TpDSDdRcE/uVKvVV12eaXchYPOtBHzoPgSnmSxx6zINPxE13USH8U/PQ/ixo0hr+I
	 KUvIwmIOARfMmlCKF2XKrQcRWJUr/h8wxR4pcqphK6L4UA5dtfrXf1kMqsqIdfLGsFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=21AVySVH0ZWVCswcHXa7aFxpw3hkHYFPHybZvXQq28k=;
	b=XXGFkJuuT9ftT15b3e9rgXyOjRCbHRPBWzvd/I+hn8cudgvkXSvnvyBefaE165W1gj2e
	 34gpsLy4VktOmoOfCMS0DeJXKfZrCJnj1NP7v+FI2zI/Hy4WizxlXttXlKpHY3JSuUwZD
	 LxZRbFEa+HQ9fAmJuta2pzRQpzAlyUtV7EksXVbJhvvx9sS6Cs4ClwzhXChwE02vKjpWl
	 9Y1XLB8PBfrRM+JIqfqKtAvEFKofW0ECB0iAtNCrINDqgS4yJez0xWvMP8sSKiUZBET3o
	 FYv3S9dsDGfE1IB2KOFEm8nB78rAFvazARlYesxhXl+GKf8Kfd6iwaMuHYfGY3U2r3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SM0UMWzi;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A949B606A330
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A949B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SM0UMWzi
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so5033449eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618110; x=1797222910; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21AVySVH0ZWVCswcHXa7aFxpw3hkHYFPHybZvXQq28k=;
        b=SM0UMWziNSfxr9FGB2e60Z/rTcuCxs3wjhtyRAHYT40h+UdbGQ29Z4m2YPWyE4ijnv
         fHz75dM7ubYVlV9AO9ledXGVsbZH6ytJBCOo0qFguuA6Fw/Owpwsr6aoNMk6v9yojFzI
         LSiaA8hByscucfv99sE1NXENVVLFzjSqsAAs+3+Qqn+SrBJyKmAdP87IktGuvLR3KH+d
         s1e5eU3hl9I8X6DBZF/9TY2LrczbeMLU+7ilog22dnOz7DK+hCzBtvMhSpxW6uDI5/2Z
         M475caFvoMbVOVItNUyqllftcd7LIfqYeTkOHdmCxLNLOzTbrpVn/PLicWFN3uq4phYR
         z4SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618110; x=1797222910;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21AVySVH0ZWVCswcHXa7aFxpw3hkHYFPHybZvXQq28k=;
        b=Iwh5EPNmXkqtEKroo6j8/+0FFtmeSUwI/zm6OE1BqwTCDL+l1b44uW8qutwVgsdiZZ
         ejQX6MUz5h6S4Q0jH5NlkeZIRwiHjCym12CrhcT6r1L2L/Srj4wAfpiQWq/9miZdinZx
         1sFoUwGSR4f6wuzKA1IldyD6ZlsMW3UlaTapGyJSHGcOINP2tT/SkDJ8lqgsOg6ogMrA
         O2J1emJEvoIxeo0I7bncxM1Boo3eGzzqNjSS0vIhcm/6ssUTykLT/zkdo0174bRQiKJu
         rwAi3Ve6O2G4nQmVQGuV1t6mt2mlud5H830dJeTYFuOJlKAXz2CAab/sQFoQl2vALQcl
         C9Vw==
X-Gm-Message-State: AB4q+uEmKhZtXJRbBn32m+uJh1bm+7XidKv9x/jUPOSdWd4nKXVUN5QO
	ChuUSNo7J0qk3WbSH4LDgqBtHf/LrIQokNcppQxaHI/mbFQu84LDdoeV6O3YGGOAamvhu4ElYN8
	qUVU3f0mL7A==
X-Received: from dybkz12.prod.google.com ([2002:a05:7301:1a0c:b0:387:484b:dc7d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:c8c8:b0:386:ea31:7123
 with SMTP id 5a478bee46e88-38752153975mr8925021eec.25.1796618109324; Sun, 06
 Dec 2026 20:35:09 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:11 -0800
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
Message-ID: <20261207043316.1158103-29-irogers@google.com>
Subject: [PATCH v4 28/32] perf metricgroup: Improve matching of metrics to
 recorded events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Matching metrics to the events of a perf.data file compared only the
perf_event_attr type and config of events, which failed for common
cases:

 - Legacy hardware events, such as "cycles" with "perf record -e
   cycles", didn't match the sysfs event, such as "cpu_core/cpu-cycles/",
   that metrics are parsed to. Use the evsel matcher, as used for metrics
   sharing events, which compares the PMU name and counter encoding,
   converting legacy hardware events of core PMUs to the equivalent
   sysfs event's encoding. Add an EVSEL_MATCH_RECORDED mode to the
   matcher that tolerates the exclusion bits evsel__fallback() may have
   changed when recording, requires equal CPUs when either event
   explicitly restricts CPUs (e.g. cpu=cpu_core), skips unsupported
   events and prefers events with counts.

 - A recorded event could be used by only one metric leader, as metrics
   set the event's metric_leader and later metrics with a different
   leader were skipped. Instead attach a copy of each metric expression
   to the recorded event of each PMU the metric applies to, adding the
   metric's event identifiers to the matched recorded evsels.

 - When the same counter was recorded more than once, such as for the
   default metrics of perf stat in different groups, the first was
   matched. Prefer a supported event with the same name, exclusion bits,
   counts, CPUs and, when the metric's events are grouped, the same
   group membership, as the matcher does.

 - On hybrid systems a metric was skipped unless the events of every
   core PMU were recorded. Add the metric for each PMU whose events were
   all recorded.

 - When analyzing a perf.data file recorded on a different CPU or
   architecture, look up metrics via perf_env__metrics_table() and
   propagate struct perf_env through metric__new(), parse_ids(),
   legacy_hw_key(), core_event_key(), setup_metric_events(),
   recorded_evsel_user_cpus(), and tool PMU name/skip helpers so metric
   parsing and matching use the recorded environment rather than the
   live host. Seed missing sysfs-only aliases (such as Intel topdown-*
   or msr/tsc) onto from_env PMUs from the recorded events via
   perf_pmu__add_alias(), and fall back to matching recorded legacy
   event names when the host lacks a matching core PMU. For older
   perf.data files lacking HEADER_PMU_FORMATS, mark formatless JSON
   alias events parsed against from_env PMUs with
   evsel->formatless_config and fall back to normalized event-name
   matching on the same PMU.

Also avoid adding duplicate metrics, avoid counting a recorded event
twice when different metric events match it, and avoid event grouping
warnings when parsing the metrics. Metrics of a single event are kept as
they may usefully scale the event, for example from cache lines to
bytes.

For example, on an Alder Lake system with legacy cycles and instructions
events recorded:

  $ perf record -e '{cycles,instructions}:S' -a sleep 1
  $ perf script -vv -F comm,metric 2>&1 | grep "Found metric" | \
    sed 's/ whose.*//' | sort | uniq
  Found metric 'insn_per_cycle'
  Found metric 'tma_info_core_cpi'
  Found metric 'tma_info_core_ipc'
  Found metric 'tma_info_inst_mix_instructions'
  Found metric 'tma_info_system_mux'
  Found metric 'tma_info_thread_clks'
  Found metric 'tma_info_thread_cpi'
  Found metric 'tma_info_thread_ipc'

where the json metrics use sysfs and json encodings of the events, such
as cpu_core/INST_RETIRED.ANY/, that now match the recorded legacy
events.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/evsel.c        |    2 +
 tools/perf/util/evsel.h        |    2 +
 tools/perf/util/metricgroup.c  | 1071 +++++++++++++++++++++++++++-----
 tools/perf/util/metricgroup.h  |    5 +-
 tools/perf/util/parse-events.c |   37 +-
 tools/perf/util/pmu.c          |   11 +-
 tools/perf/util/pmu.h          |    1 +
 tools/perf/util/pmus.c         |   46 +-
 tools/perf/util/pmus.h         |   15 +
 9 files changed, 1008 insertions(+), 182 deletions(-)

diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index cd443f05c403..9d3c66ca21ee 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -619,6 +619,8 @@ struct evsel *evsel__clone(struct evsel *orig)
 	evsel->use_config_name = orig->use_config_name;
 	evsel->skippable = orig->skippable;
 	evsel->dont_regroup = orig->dont_regroup;
+	evsel->has_user_cpus = orig->has_user_cpus;
+	evsel->formatless_config = orig->formatless_config;
 	evsel->default_metricgroup = orig->default_metricgroup;
 	evsel->default_show_events = orig->default_show_events;
 
diff --git a/tools/perf/util/evsel.h b/tools/perf/util/evsel.h
index e776ca60a9a5..339380386674 100644
--- a/tools/perf/util/evsel.h
+++ b/tools/perf/util/evsel.h
@@ -99,6 +99,7 @@ struct evsel {
 		bool			skippable;
 		bool			retire_lat;
 		bool			dont_regroup;
+		bool			has_user_cpus;
 		bool			default_metricgroup; /* A member of the Default metricgroup */
 		bool			default_show_events; /* If a default group member, show the event */
 		struct list_head	config_terms;
@@ -120,6 +121,7 @@ struct evsel {
 	u64			db_id;
 	bool			uniquified_name;
 	bool 			supported;
+	bool			formatless_config;
 	bool			support_probe;	/* Opened just to check for support. */
 	bool 			needs_swap;
 	bool 			disabled;
diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
index 0ea1bf866e82..bc4edadac7d1 100644
--- a/tools/perf/util/metricgroup.c
+++ b/tools/perf/util/metricgroup.c
@@ -8,18 +8,24 @@
 #include "metricgroup.h"
 #include "debug.h"
 #include "evlist.h"
+#include "env.h"
 #include "evsel.h"
 #include "evsel_config.h"
+#include "cpumap.h"
+#include "counts.h"
 #include "strbuf.h"
 #include "pmu.h"
 #include "pmus.h"
+#include "parse-events.h"
 #include "print-events.h"
 #include "smt.h"
 #include "tool_pmu.h"
 #include "expr.h"
 #include "rblist.h"
 #include <stdint.h>
+#include <stdlib.h>
 #include <string.h>
+#include <strings.h>
 #include <sys/types.h>
 #include <errno.h>
 #include "strlist.h"
@@ -91,18 +97,24 @@ static struct rb_node *metric_event_new(struct rblist *rblist __maybe_unused,
 	return &me->nd;
 }
 
+static void metric_expr__delete(struct metric_expr *expr)
+{
+	if (!expr)
+		return;
+	zfree(&expr->metric_name);
+	zfree(&expr->metric_refs);
+	zfree(&expr->metric_events);
+	free(expr);
+}
+
 static void metric_event_delete(struct rblist *rblist __maybe_unused,
 				struct rb_node *rb_node)
 {
 	struct metric_event *me = container_of(rb_node, struct metric_event, nd);
 	struct metric_expr *expr, *tmp;
 
-	list_for_each_entry_safe(expr, tmp, &me->head, nd) {
-		zfree(&expr->metric_name);
-		zfree(&expr->metric_refs);
-		zfree(&expr->metric_events);
-		free(expr);
-	}
+	list_for_each_entry_safe(expr, tmp, &me->head, nd)
+		metric_expr__delete(expr);
 
 	free(me);
 }
@@ -228,6 +240,7 @@ static void metric__free(struct metric *m)
 }
 
 static struct metric *metric__new(const struct pmu_metric *pm,
+				  struct perf_env *env,
 				  const char *modifier,
 				  bool metric_no_group,
 				  bool metric_no_threshold,
@@ -246,6 +259,8 @@ static struct metric *metric__new(const struct pmu_metric *pm,
 	if (!m->pctx)
 		goto out_err;
 
+	m->pctx->sctx.env = env;
+
 	m->pmu = pm->pmu ?: "cpu";
 	m->metric_name = pm->metric_name;
 	m->default_metricgroup_name = pm->default_metricgroup_name ?: "";
@@ -330,8 +345,21 @@ static int setup_metric_events(const char *pmu, struct hashmap *ids,
 	size_t ids_size, matched_events, i;
 	struct perf_pmus *pmus = perf_env__pmus(evlist__env(metric_evlist) ?: host_env());
 	bool all_pmus = !strcmp(pmu, "all") || !strcmp(pmu, "default_core") ||
-			perf_pmus__num_core_pmus(pmus) == 1 ||
-			!is_pmu_core(pmu);
+			perf_pmus__num_core_pmus(pmus) == 1;
+
+	if (!all_pmus) {
+		struct perf_pmu *core_pmu = NULL;
+		bool is_core = false;
+
+		while ((core_pmu = perf_pmus__scan_core(pmus, core_pmu)) != NULL) {
+			if (!strcmp(core_pmu->name, pmu) ||
+			    (core_pmu->alias_name && !strcmp(core_pmu->alias_name, pmu))) {
+				is_core = true;
+				break;
+			}
+		}
+		all_pmus = !is_core;
+	}
 
 	*out_metric_events = NULL;
 	ids_size = hashmap__size(ids);
@@ -485,7 +513,8 @@ int metricgroup__for_each_metric(struct perf_pmus *pmus, const struct pmu_metric
 
 /*
  * A key identifying the counter an evsel programs, used to find evsels counting
- * the same thing, such as when metrics share events.
+ * the same thing, such as when metrics share events or when matching evsels
+ * parsed from a metric with those read from a perf.data file.
  */
 struct counter_key {
 	/** @pmu_name: Name of the evsel's PMU, or NULL if unknown. */
@@ -494,7 +523,7 @@ struct counter_key {
 	const struct perf_cpu_map *cpus;
 	/** @owned_cpus: Reference-counted CPU map owned by this key, or NULL. */
 	struct perf_cpu_map *owned_cpus;
-	/** @cgrp: The cgroup the evsel counts. */
+	/** @cgrp: The cgroup the evsel counts, compared by EVSEL_MATCH_LIVE. */
 	const struct cgroup *cgrp;
 	/** @filter: Tracepoint/address filter attached to the evsel, or NULL. */
 	const char *filter;
@@ -517,8 +546,15 @@ struct counter_key {
 	 * is counted, a mask of COUNTER_KEY_MOD_*.
 	 */
 	unsigned int modifiers;
-	/** @precise_ip: perf_event_attr precise_ip. */
+	/** @precise_ip: perf_event_attr precise_ip, compared by EVSEL_MATCH_LIVE. */
 	unsigned int precise_ip;
+	/** @has_user_cpus: Were @cpus restricted by an explicit cpu= term? */
+	bool has_user_cpus;
+	/**
+	 * @formatless_config: True when parsed against a from_env PMU lacking
+	 * format definitions, so attr.config fields cannot be compared.
+	 */
+	bool formatless_config;
 };
 
 #define COUNTER_KEY_EXCLUDE_USER	BIT(0)
@@ -527,6 +563,8 @@ struct counter_key {
 #define COUNTER_KEY_EXCLUDE_HOST	BIT(3)
 #define COUNTER_KEY_EXCLUDE_GUEST	BIT(4)
 #define COUNTER_KEY_EXCLUDE_IDLE	BIT(5)
+#define COUNTER_KEY_EXCLUDE_PRIV	(COUNTER_KEY_EXCLUDE_USER | COUNTER_KEY_EXCLUDE_KERNEL | \
+					 COUNTER_KEY_EXCLUDE_HV)
 
 #define COUNTER_KEY_MOD_PINNED		BIT(0)
 #define COUNTER_KEY_MOD_EXCLUSIVE	BIT(1)
@@ -549,10 +587,26 @@ struct legacy_hw_key {
 	struct counter_key key;
 };
 
+/** enum evsel_match_mode - How strictly evsels must agree to be matched. */
+enum evsel_match_mode {
+	/**
+	 * @EVSEL_MATCH_LIVE: Evsels parsed by this perf command, such as for
+	 * metrics sharing events, must agree on all modifiers.
+	 */
+	EVSEL_MATCH_LIVE,
+	/**
+	 * @EVSEL_MATCH_RECORDED: Evsels read from a perf.data file may have had
+	 * modifiers changed by evsel__fallback() and the counts of the evsels
+	 * are preferred.
+	 */
+	EVSEL_MATCH_RECORDED,
+};
+
 struct evsel_matcher_entry {
 	struct evsel *evsel;
 	struct counter_key key;
 	int source_count;
+	int count_score;
 	ssize_t key_next;
 	ssize_t group_next;
 };
@@ -578,6 +632,15 @@ struct evsel_matcher {
 	const struct counter_key *query_key;
 	/** @legacy_hw_keys: Cache of legacy_hw_key. */
 	struct list_head legacy_hw_keys;
+	/** @mode: How strictly evsels must agree to be matched. */
+	enum evsel_match_mode mode;
+	/**
+	 * @match_grouping: Prefer evsels whose group membership is the same
+	 * as the evsel being matched.
+	 */
+	bool match_grouping;
+	/** @has_formatless: Whether any entry has formatless_config set. */
+	bool has_formatless;
 };
 
 static void counter_key__exit(struct counter_key *key)
@@ -635,7 +698,8 @@ static void counter_key__set_counter(struct counter_key *key, const struct count
  * event, such as because sysfs or json provide an encoding that is preferred
  * by the perf tool, set @key to the encoding.
  */
-static bool core_event_key(const char *pmu_name, const char *name, struct counter_key *key)
+static bool core_event_key(struct perf_env *env, const char *pmu_name,
+			   const char *name, struct counter_key *key)
 {
 	struct parse_events_error err;
 	struct evlist *evlist;
@@ -651,10 +715,11 @@ static bool core_event_key(const char *pmu_name, const char *name, struct counte
 		free(str);
 		return false;
 	}
+	evlist__set_env(evlist, env);
 	parse_events_error__init(&err);
 	if (!parse_events(evlist, str, &err) && evlist__nr_entries(evlist) == 1) {
 		evsel = evlist__first(evlist);
-		if (evsel->core.attr.type != PERF_TYPE_HARDWARE) {
+		if (evsel->core.attr.type != PERF_TYPE_HARDWARE && !evsel->formatless_config) {
 			counter_key__init_attr(key, pmu_name, &evsel->core.attr);
 			found = true;
 		}
@@ -665,7 +730,37 @@ static bool core_event_key(const char *pmu_name, const char *name, struct counte
 	return found;
 }
 
+static void evsel_base_event_name(const char *name, const char **start, size_t *len)
+{
+	const char *slash = strchr(name, '/');
+	const char *end;
+
+	if (slash) {
+		*start = slash + 1;
+		end = strchr(*start, '/');
+	} else {
+		*start = name;
+		end = strchr(*start, ':');
+	}
+	*len = end ? (size_t)(end - *start) : strlen(*start);
+}
+
+static bool base_names_equal(const char *a, const char *b)
+{
+	const char *a_start, *b_start;
+	size_t a_len, b_len;
+
+	if (!a || !b)
+		return false;
+
+	evsel_base_event_name(a, &a_start, &a_len);
+	evsel_base_event_name(b, &b_start, &b_len);
+	return a_len > 0 && a_len == b_len && !strncasecmp(a_start, b_start, a_len);
+}
+
 struct legacy_hw_name_args {
+	struct evsel_matcher *matcher;
+	struct perf_env *env;
 	const char *pmu_name;
 	struct counter_key *key;
 };
@@ -675,7 +770,31 @@ static int legacy_hw_name_cb(const char *name, void *data)
 {
 	struct legacy_hw_name_args *args = data;
 
-	return core_event_key(args->pmu_name, name, args->key) ? 1 : 0;
+	return core_event_key(args->env, args->pmu_name, name, args->key) ? 1 : 0;
+}
+
+/*
+ * For cross-architecture perf.data files where the host lacks sysfs aliases
+ * for @pmu_name, check whether a recorded non-legacy event on @pmu_name has
+ * the legacy event's name (e.g. "cpu_core/cpu-cycles/u").
+ */
+static int legacy_hw_recorded_name_cb(const char *name, void *data)
+{
+	struct legacy_hw_name_args *args = data;
+	struct evsel_matcher *matcher = args->matcher;
+
+	for (size_t i = 0; i < matcher->nr_entries; i++) {
+		struct evsel_matcher_entry *entry = &matcher->entries[i];
+
+		if (entry->key.type != PERF_TYPE_RAW || !entry->key.pmu_name ||
+		    strcmp(entry->key.pmu_name, args->pmu_name))
+			continue;
+		if (base_names_equal(evsel__name(entry->evsel), name)) {
+			counter_key__set_counter(args->key, &entry->key);
+			return 1;
+		}
+	}
+	return 0;
 }
 
 /*
@@ -683,15 +802,17 @@ static int legacy_hw_name_cb(const char *name, void *data)
  * commonly also available as a sysfs or json event of the core PMU, such as
  * "cpu_core/cpu-cycles/", whose encoding is preferred by the perf tool and is
  * the encoding metrics use. Find the names of the legacy hardware event and
- * compute the key of the preferred encoding using the live host PMU of the same
- * name so that the two encodings match.
+ * compute the key of the preferred encoding using the PMU of the same name so
+ * that the two encodings match.
  */
 static bool legacy_hw_key(struct evsel_matcher *matcher, const char *pmu_name,
 			  __u64 hw_config, struct counter_key *key)
 {
+	struct perf_env *env = evlist__env(matcher->evlist) ?: host_env();
 	struct legacy_hw_key *pos;
 	struct legacy_hw_name_args name_args;
 	struct perf_pmu *pmu;
+	int found;
 
 	list_for_each_entry(pos, &matcher->legacy_hw_keys, list) {
 		if (pos->hw_config == hw_config && !strcmp(pos->pmu_name, pmu_name)) {
@@ -713,14 +834,41 @@ static bool legacy_hw_key(struct evsel_matcher *matcher, const char *pmu_name,
 	pos->key.type = PERF_TYPE_HARDWARE;
 	list_add(&pos->list, &matcher->legacy_hw_keys);
 
-	pmu = perf_pmus__find(perf_env__pmus(host_env()), pmu_name);
+	pmu = perf_pmus__find(perf_env__pmus(env), pmu_name);
 	if (!pmu || !pmu->is_core)
 		return false;
 
+	name_args.matcher = matcher;
+	name_args.env = env;
 	name_args.pmu_name = pos->pmu_name;
 	name_args.key = &pos->key;
-	if (perf_pmu__for_each_name_from_config(pmu, PERF_TYPE_HARDWARE, hw_config,
-						legacy_hw_name_cb, &name_args) != 1) {
+	found = perf_pmu__for_each_name_from_config(pmu, PERF_TYPE_HARDWARE, hw_config,
+						    legacy_hw_name_cb, &name_args);
+	/*
+	 * PMUs reconstructed from perf.data headers do not have sysfs event
+	 * aliases (such as "cpu-cycles" -> event=0x3c on x86). Delegate to the
+	 * matching live host PMU when available, and otherwise infer the raw
+	 * encoding from recorded events on the same PMU.
+	 */
+	if (found != 1 && pmu->from_env) {
+		struct perf_pmu *host_pmu =
+			perf_pmus__find(perf_env__pmus(host_env()), pmu_name);
+
+		if (host_pmu && !host_pmu->from_env &&
+		    host_pmu->events_table == pmu->events_table &&
+		    (pmu->events_table || !pmu->is_core)) {
+			name_args.env = host_env();
+			found = perf_pmu__for_each_name_from_config(host_pmu, PERF_TYPE_HARDWARE,
+								    hw_config, legacy_hw_name_cb,
+								    &name_args);
+		}
+	}
+	if (found != 1 && pmu->from_env && matcher->mode == EVSEL_MATCH_RECORDED) {
+		found = perf_pmu__for_each_name_from_config(pmu, PERF_TYPE_HARDWARE, hw_config,
+							    legacy_hw_recorded_name_cb,
+							    &name_args);
+	}
+	if (found != 1) {
 		pos->key.type = PERF_TYPE_HARDWARE;
 		return false;
 	}
@@ -771,21 +919,78 @@ static bool counter_bucket_equal(long k1, long k2, void *ctx)
 	return true;
 }
 
-static void evsel_matcher__key(struct evsel_matcher *matcher, struct evsel *evsel,
-			       struct counter_key *key)
+/*
+ * Recorded evsels read from perf.data do not set evsel->has_user_cpus, and for
+ * PMUs without a sysfs cpumask (such as "msr") PERF_EVENT_UPDATE__CPUS records
+ * all online CPUs rather than an event's cpu= term. Recover any cpu= terms
+ * from the recorded event's name so per-PMU events like "msr/tsc,cpu=cpu_core/"
+ * and "msr/tsc,cpu=cpu_atom/" match only their corresponding CPU subsets.
+ */
+static struct perf_cpu_map *recorded_evsel_user_cpus(struct evsel *evsel)
+{
+	const char *name = evsel->name;
+	const char *slash = name ? strchr(name, '/') : NULL;
+	const char *end, *tok;
+	struct perf_env *env = evsel__env(evsel) ?: host_env();
+	struct perf_pmus *pmus = perf_env__pmus(env);
+	struct perf_cpu_map *cpus = NULL;
+
+	if (!slash)
+		return NULL;
+
+	end = strchr(slash + 1, '/');
+	if (!end)
+		end = slash + strlen(slash);
+
+	for (tok = slash + 1; tok < end; ) {
+		const char *comma = memchr(tok, ',', end - tok);
+		const char *tok_end = comma ?: end;
+
+		if (tok_end - tok > 4 && strstarts(tok, "cpu=")) {
+			char *val = strndup(tok + 4, tok_end - (tok + 4));
+			struct perf_cpu_map *term_cpus = NULL;
+			struct perf_pmu *pmu;
+
+			if (!val) {
+				perf_cpu_map__put(cpus);
+				return NULL;
+			}
+			pmu = perf_pmus__find(pmus, val);
+			if (pmu) {
+				term_cpus = pmu->is_core && perf_cpu_map__is_empty(pmu->cpus)
+					    ? perf_pmus__online_cpus(pmus)
+					    : perf_cpu_map__get(pmu->cpus);
+			} else {
+				term_cpus = perf_cpu_map__new(val);
+			}
+			free(val);
+			perf_cpu_map__merge(&cpus, term_cpus);
+			perf_cpu_map__put(term_cpus);
+		}
+		tok = comma ? comma + 1 : end;
+	}
+	return cpus;
+}
+
+static void __evsel_matcher__key(struct evsel_matcher *matcher, struct evsel *evsel,
+				 struct counter_key *key, bool resolve_legacy)
 {
 	struct perf_pmu *pmu = evsel__find_pmu(evsel);
 	struct evsel_config_term *inherit_term = evsel__get_config_term(evsel, INHERIT);
 
 	counter_key__init_attr(key, pmu ? pmu->name : NULL, &evsel->core.attr);
-	if (matcher->evlist && evlist__core(matcher->evlist)->needs_map_propagation &&
+	if (matcher->mode == EVSEL_MATCH_LIVE && matcher->evlist &&
+	    evlist__core(matcher->evlist)->needs_map_propagation &&
 	    evsel->evlist != matcher->evlist) {
 		key->owned_cpus = perf_evlist__propagated_cpus(evlist__core(matcher->evlist),
 							       &evsel->core);
 		key->cpus = key->owned_cpus;
 	} else {
-		key->cpus = evsel->core.cpus;
+		key->cpus = !perf_cpu_map__is_empty(evsel->core.cpus)
+			    ? evsel->core.cpus : evsel->core.pmu_cpus;
 	}
+	key->has_user_cpus = evsel->has_user_cpus;
+	key->formatless_config = evsel->formatless_config;
 	key->cgrp = evsel->cgrp;
 	key->filter = evsel->filter;
 	if (evsel->percore)
@@ -806,16 +1011,29 @@ static void evsel_matcher__key(struct evsel_matcher *matcher, struct evsel *evse
 		key->modifiers |= inherit_term->val.inherit ? COUNTER_KEY_MOD_TERM_INHERIT
 							    : COUNTER_KEY_MOD_TERM_NOINHERIT;
 	}
-	if (key->type == PERF_TYPE_HARDWARE && pmu && pmu->is_core)
+	if (resolve_legacy && key->type == PERF_TYPE_HARDWARE && pmu && pmu->is_core)
 		legacy_hw_key(matcher, pmu->name, key->config, key);
 }
 
-/* Do @a and @b count the same thing? */
-static bool counter_key__equal(const struct counter_key *a, const struct counter_key *b)
+static void evsel_matcher__key(struct evsel_matcher *matcher, struct evsel *evsel,
+			       struct counter_key *key)
 {
-	if (a->type != b->type || a->config != b->config ||
-	    a->config1 != b->config1 || a->config2 != b->config2 ||
-	    a->config3 != b->config3 || a->config4 != b->config4)
+	__evsel_matcher__key(matcher, evsel, key, /*resolve_legacy=*/true);
+}
+
+/* Do @a, from the evsel being matched, and @b count the same thing? */
+static bool counter_key__equal(const struct counter_key *a, const struct counter_key *b,
+			       enum evsel_match_mode mode)
+{
+	unsigned int a_priv, b_priv;
+
+	if (a->type != b->type)
+		return false;
+
+	if (!a->formatless_config && !b->formatless_config &&
+	    (a->config != b->config ||
+	     a->config1 != b->config1 || a->config2 != b->config2 ||
+	     a->config3 != b->config3 || a->config4 != b->config4))
 		return false;
 
 	if ((a->type == PERF_TYPE_RAW || a->type >= PERF_TYPE_MAX) &&
@@ -831,9 +1049,67 @@ static bool counter_key__equal(const struct counter_key *a, const struct counter
 	if (!a->filter != !b->filter || (a->filter && strcmp(a->filter, b->filter)))
 		return false;
 
-	return a->exclude == b->exclude && a->modifiers == b->modifiers &&
-	       a->precise_ip == b->precise_ip && a->cgrp == b->cgrp &&
-	       perf_cpu_map__equal(a->cpus, b->cpus);
+	if ((a->modifiers ^ b->modifiers) & COUNTER_KEY_MOD_RETIRE_LAT)
+		return false;
+
+	if (mode == EVSEL_MATCH_LIVE) {
+		return a->exclude == b->exclude && a->modifiers == b->modifiers &&
+		       a->precise_ip == b->precise_ip && a->cgrp == b->cgrp &&
+		       perf_cpu_map__equal(a->cpus, b->cpus);
+	}
+
+	if ((a->has_user_cpus || b->has_user_cpus) &&
+	    !perf_cpu_map__equal(a->cpus, b->cpus))
+		return false;
+
+	/*
+	 * If the metric event specified privilege exclusion bits (e.g. :k or
+	 * :u), require the recorded event to match. Otherwise allow matching a
+	 * recorded event whose exclude_kernel/exclude_hv bits were set by
+	 * evsel__fallback() when perf_event_paranoid > 1.
+	 */
+	a_priv = a->exclude & COUNTER_KEY_EXCLUDE_PRIV;
+	b_priv = b->exclude & COUNTER_KEY_EXCLUDE_PRIV;
+	if (a_priv != b_priv && (a_priv != 0 || (b_priv & COUNTER_KEY_EXCLUDE_USER) != 0))
+		return false;
+
+	/*
+	 * Guest only events (:G) and host only events (:H) must match, except a
+	 * recorded event may exclude the guest when the metric event doesn't if
+	 * exclude_guest was set by evsel__fallback() on EOPNOTSUPP, such as on
+	 * Apple M1.
+	 */
+	if ((a->exclude ^ b->exclude) & COUNTER_KEY_EXCLUDE_HOST)
+		return false;
+	if ((a->exclude & COUNTER_KEY_EXCLUDE_GUEST) && !(b->exclude & COUNTER_KEY_EXCLUDE_GUEST))
+		return false;
+	if ((a->exclude ^ b->exclude) & COUNTER_KEY_EXCLUDE_IDLE)
+		return false;
+
+	return true;
+}
+
+/* Were any counts read for @evsel, for example, from a perf stat record round? */
+static int evsel__count_score(struct evsel *evsel)
+{
+	int score = 0;
+
+	if (!evsel->counts)
+		return 0;
+
+	for (int cpu_idx = 0; cpu_idx < xyarray__max_x(evsel->counts->values); cpu_idx++) {
+		for (int thread = 0; thread < xyarray__max_y(evsel->counts->values); thread++) {
+			struct perf_counts_values *cnt =
+				perf_counts(evsel->counts, cpu_idx, thread);
+
+			if (cnt->run) {
+				if (cnt->val)
+					return 2;
+				score = 1;
+			}
+		}
+	}
+	return score;
 }
 
 static bool evsel__is_grouped(const struct evsel *evsel)
@@ -847,6 +1123,10 @@ static int evsel_matcher__index_key(struct evsel_matcher *matcher, size_t idx)
 	long old_val = 0;
 	int ret;
 
+	if (matcher->entries[idx].key.formatless_config) {
+		matcher->has_formatless = true;
+		return 0;
+	}
 	ret = hashmap__set(&matcher->by_key, (long)(idx + 1), (long)(idx + 1),
 			   /*old_key=*/NULL, &old_val);
 	if (ret)
@@ -864,14 +1144,8 @@ static void evsel_matcher__adjust_source_count(struct evsel_matcher *matcher,
 		matcher->entries[(size_t)val - 1].source_count += delta;
 }
 
-/**
- * evsel_matcher__add() - Add @evsel to the evsels that may be matched.
- * @matcher: The matcher.
- * @evsel: The evsel to add.
- * @source_count: Number of events led by @evsel when @evsel->metric_leader == @evsel.
- */
-static int evsel_matcher__add(struct evsel_matcher *matcher, struct evsel *evsel,
-			      int source_count)
+static int evsel_matcher__add_entry(struct evsel_matcher *matcher, struct evsel *evsel,
+				    int source_count, bool index_key)
 {
 	struct evsel_matcher_entry *entry;
 	struct evsel *leader;
@@ -892,9 +1166,21 @@ static int evsel_matcher__add(struct evsel_matcher *matcher, struct evsel *evsel
 	entry = &matcher->entries[idx];
 	entry->evsel = evsel;
 	entry->source_count = source_count;
+	entry->count_score = evsel__count_score(evsel);
 	entry->key_next = -1;
 	entry->group_next = -1;
-	evsel_matcher__key(matcher, evsel, &entry->key);
+	__evsel_matcher__key(matcher, evsel, &entry->key,
+			     /*resolve_legacy=*/matcher->mode != EVSEL_MATCH_RECORDED);
+	if (matcher->mode == EVSEL_MATCH_RECORDED && !entry->key.has_user_cpus) {
+		struct perf_cpu_map *user_cpus = recorded_evsel_user_cpus(evsel);
+
+		if (user_cpus) {
+			counter_key__exit(&entry->key);
+			entry->key.owned_cpus = user_cpus;
+			entry->key.cpus = user_cpus;
+			entry->key.has_user_cpus = true;
+		}
+	}
 	matcher->nr_entries++;
 
 	ret = hashmap__add(&matcher->by_evsel, evsel, (long)(idx + 1));
@@ -903,12 +1189,14 @@ static int evsel_matcher__add(struct evsel_matcher *matcher, struct evsel *evsel
 		matcher->nr_entries--;
 		return ret;
 	}
-	ret = evsel_matcher__index_key(matcher, idx);
-	if (ret) {
-		hashmap__delete(&matcher->by_evsel, evsel, NULL, NULL);
-		counter_key__exit(&entry->key);
-		matcher->nr_entries--;
-		return ret;
+	if (index_key) {
+		ret = evsel_matcher__index_key(matcher, idx);
+		if (ret) {
+			hashmap__delete(&matcher->by_evsel, evsel, NULL, NULL);
+			counter_key__exit(&entry->key);
+			matcher->nr_entries--;
+			return ret;
+		}
 	}
 	leader = evsel__leader(evsel);
 	if (leader != evsel) {
@@ -924,13 +1212,29 @@ static int evsel_matcher__add(struct evsel_matcher *matcher, struct evsel *evsel
 	return 0;
 }
 
+/**
+ * evsel_matcher__add() - Add @evsel to the evsels that may be matched.
+ * @matcher: The matcher.
+ * @evsel: The evsel to add.
+ * @source_count: Number of events led by @evsel when @evsel->metric_leader == @evsel.
+ */
+static int evsel_matcher__add(struct evsel_matcher *matcher, struct evsel *evsel,
+			      int source_count)
+{
+	return evsel_matcher__add_entry(matcher, evsel, source_count, /*index_key=*/true);
+}
+
 /**
  * evsel_matcher__init() - Initialize a matcher of the evsels in @evlist.
  * @matcher: The matcher to initialize.
  * @evlist: The evsels that may be matched, more may be added with
  *          evsel_matcher__add().
+ * @mode: How strictly evsels must agree to be matched.
+ * @match_grouping: Prefer evsels whose group membership is the same as the
+ *                  evsel being matched.
  */
-static int evsel_matcher__init(struct evsel_matcher *matcher, struct evlist *evlist)
+static int evsel_matcher__init(struct evsel_matcher *matcher, struct evlist *evlist,
+			       enum evsel_match_mode mode, bool match_grouping)
 {
 	struct evsel *evsel;
 
@@ -939,12 +1243,28 @@ static int evsel_matcher__init(struct evsel_matcher *matcher, struct evlist *evl
 	hashmap__init(&matcher->by_key, counter_bucket_hash, counter_bucket_equal, matcher);
 	hashmap__init(&matcher->by_evsel, evsel_ptr_hash, evsel_ptr_equal, NULL);
 	INIT_LIST_HEAD(&matcher->legacy_hw_keys);
+	matcher->mode = mode;
+	matcher->match_grouping = match_grouping;
 	evlist__for_each_entry(evlist, evsel) {
-		int ret = evsel_matcher__add(matcher, evsel, /*source_count=*/0);
+		int ret = evsel_matcher__add_entry(matcher, evsel, /*source_count=*/0,
+						   /*index_key=*/mode != EVSEL_MATCH_RECORDED);
 
 		if (ret)
 			return ret;
 	}
+	if (mode == EVSEL_MATCH_RECORDED) {
+		for (size_t i = 0; i < matcher->nr_entries; i++) {
+			struct counter_key *key = &matcher->entries[i].key;
+			struct perf_pmu *pmu = evsel__find_pmu(matcher->entries[i].evsel);
+			int ret;
+
+			if (key->type == PERF_TYPE_HARDWARE && pmu && pmu->is_core)
+				legacy_hw_key(matcher, pmu->name, key->config, key);
+			ret = evsel_matcher__index_key(matcher, i);
+			if (ret)
+				return ret;
+		}
+	}
 	for (size_t i = 0; i < matcher->nr_entries; i++) {
 		struct evsel *ml = matcher->entries[i].evsel->metric_leader;
 
@@ -1067,7 +1387,54 @@ enum evsel_group_match {
 	EVSEL_GROUP_MATCH_FORCED_LEADER,
 };
 
-static bool evsel_matcher__consider_entry(struct evsel *evsel,
+struct base_name_match_args {
+	const char *target_name;
+};
+
+static int base_name_match_cb(const char *metric_id, void *data)
+{
+	struct base_name_match_args *args = data;
+	const char *at = strchr(metric_id, '@');
+	const char *start = metric_id;
+	const char *end, *target_start;
+	size_t len, target_len;
+
+	if (at) {
+		start = at + 1;
+		end = strchr(start, '@');
+	} else {
+		end = strchr(start, ':');
+	}
+	len = end ? (size_t)(end - start) : strlen(start);
+	evsel_base_event_name(args->target_name, &target_start, &target_len);
+	return len > 0 && len == target_len && !strncasecmp(start, target_start, len) ? 1 : 0;
+}
+
+static bool evsel_base_names_match(struct evsel *a, struct evsel *b)
+{
+	const char *a_name = evsel__name(a);
+	const char *b_name = evsel__name(b);
+
+	if (base_names_equal(a_name, b_name))
+		return true;
+
+	if (b_name) {
+		struct base_name_match_args args = { .target_name = b_name };
+
+		if (evsel__for_each_metric_id(a, base_name_match_cb, &args) == 1)
+			return true;
+	}
+	if (a_name) {
+		struct base_name_match_args args = { .target_name = a_name };
+
+		if (evsel__for_each_metric_id(b, base_name_match_cb, &args) == 1)
+			return true;
+	}
+	return false;
+}
+
+static bool evsel_matcher__consider_entry(const struct evsel_matcher *matcher,
+					  struct evsel *evsel,
 					  const struct counter_key *key,
 					  const struct evsel *leader,
 					  int metric_sources,
@@ -1085,10 +1452,12 @@ static bool evsel_matcher__consider_entry(struct evsel *evsel,
 		return false;
 
 	/*
-	 * Don't match an ungrouped event to a member of a group, as the
-	 * group may multiplex differently from the metric's other events.
+	 * When measuring live events, don't match an ungrouped event to a
+	 * member of a group, as the group may multiplex differently from the
+	 * metric's other events.
 	 */
-	if (!leader && group_match == EVSEL_GROUP_MATCH_UNGROUPED &&
+	if (matcher->mode == EVSEL_MATCH_LIVE && !leader &&
+	    group_match == EVSEL_GROUP_MATCH_UNGROUPED &&
 	    evsel__is_grouped(pos))
 		return false;
 
@@ -1096,8 +1465,19 @@ static bool evsel_matcher__consider_entry(struct evsel *evsel,
 	    (!evsel__is_group_leader(pos) || !evsel__is_forced_group(pos)))
 		return false;
 
+	if (matcher->mode == EVSEL_MATCH_RECORDED && !pos->supported)
+		return false;
+
 	/* Skip if the evsels don't program the same counter. */
-	if (!counter_key__equal(key, &entry->key))
+	if (!counter_key__equal(key, &entry->key, matcher->mode))
+		return false;
+
+	/*
+	 * Older perf.data files without HEADER_PMU_FORMATS cannot pack format
+	 * terms into attr.config; match by normalized event name instead.
+	 */
+	if ((key->formatless_config || entry->key.formatless_config) &&
+	    !evsel_base_names_match(evsel, pos))
 		return false;
 
 	if (!metric_leader_compatible(evsel, metric_sources, mapped_metric_leader, entry))
@@ -1108,8 +1488,11 @@ static bool evsel_matcher__consider_entry(struct evsel *evsel,
 	    !evsel__shares_metric_id(evsel, pos))
 		return false;
 
-	score = (!strcmp(evsel__name(evsel), evsel__name(pos)) ? 2 : 0) +
-		(grouped == evsel__is_grouped(pos) ? 1 : 0);
+	score = (!strcmp(evsel__name(evsel), evsel__name(pos)) ? 32 : 0) +
+		(key->exclude == entry->key.exclude ? 16 : 0) +
+		entry->count_score * 4 +
+		(perf_cpu_map__equal(key->cpus, entry->key.cpus) ? 2 : 0) +
+		(matcher->match_grouping && grouped == evsel__is_grouped(pos) ? 1 : 0);
 	if (score > *best_score || (score == *best_score && idx < *best_idx)) {
 		*best = pos;
 		*best_score = score;
@@ -1137,7 +1520,7 @@ static struct evsel *evsel_matcher__find_for_metric_key(struct evsel_matcher *ma
 		if (!hashmap__find(&matcher->by_evsel, leader, &val))
 			return NULL;
 		for (ssize_t i = (ssize_t)val - 1; i >= 0; i = matcher->entries[i].group_next) {
-			evsel_matcher__consider_entry(evsel, key, leader, metric_sources,
+			evsel_matcher__consider_entry(matcher, evsel, key, leader, metric_sources,
 						      mapped_metric_leader, group_match,
 						      grouped, fake, &matcher->entries[i],
 						      (size_t)i, &best, &best_score, &best_idx);
@@ -1145,11 +1528,22 @@ static struct evsel *evsel_matcher__find_for_metric_key(struct evsel_matcher *ma
 		return best;
 	}
 
+	if (key->formatless_config || matcher->has_formatless) {
+		for (size_t i = 0; i < matcher->nr_entries; i++) {
+			evsel_matcher__consider_entry(matcher, evsel, key, /*leader=*/NULL,
+						      metric_sources, mapped_metric_leader,
+						      group_match, grouped, fake,
+						      &matcher->entries[i], i,
+						      &best, &best_score, &best_idx);
+		}
+		return best;
+	}
+
 	matcher->query_key = key;
 	if (!hashmap__find(&matcher->by_key, 0L, &val))
 		return NULL;
 	for (ssize_t i = (ssize_t)val - 1; i >= 0; i = matcher->entries[i].key_next) {
-		evsel_matcher__consider_entry(evsel, key, /*leader=*/NULL, metric_sources,
+		evsel_matcher__consider_entry(matcher, evsel, key, /*leader=*/NULL, metric_sources,
 					      mapped_metric_leader, group_match,
 					      grouped, fake, &matcher->entries[i],
 					      (size_t)i, &best, &best_score, &best_idx);
@@ -1168,9 +1562,10 @@ static struct evsel *evsel_matcher__find_for_metric_key(struct evsel_matcher *ma
  *                        not its own metric leader.
  * @group_match: Whether grouped events may be matched when @leader is NULL.
  *
- * The same counter may be present more than once, such as when the counter is
- * in different groups. Prefer an evsel with the same name and the same group
- * membership.
+ * The same counter may be present more than once, such as when different
+ * metrics were measured in different groups. Prefer an evsel with the same
+ * name, as a metric would have been parsed to, the same exclusion bits, counts
+ * and, if requested, the same group membership.
  */
 static struct evsel *evsel_matcher__find_for_metric(struct evsel_matcher *matcher,
 						    struct evsel *evsel,
@@ -1190,9 +1585,8 @@ static struct evsel *evsel_matcher__find_for_metric(struct evsel_matcher *matche
 	return best;
 }
 
-static __maybe_unused struct evsel *evsel_matcher__find(struct evsel_matcher *matcher,
-							struct evsel *evsel,
-							const struct evsel *leader)
+static struct evsel *evsel_matcher__find(struct evsel_matcher *matcher, struct evsel *evsel,
+					 const struct evsel *leader)
 {
 	return evsel_matcher__find_for_metric(matcher, evsel, leader,
 					      /*metric_sources=*/0,
@@ -1249,9 +1643,37 @@ static bool evsel_matcher__find_group(struct evsel_matcher *matcher, struct evse
 
 	/*
 	 * Any matching group must contain an entry matching members[0]
-	 * (leader). Walk only the counter bucket for members[0] rather than
-	 * scanning every group leader in the matcher.
+	 * (leader). Walk only the counter bucket for members[0] when format
+	 * packing is available rather than scanning every group leader.
 	 */
+	if (keys[0].formatless_config || matcher->has_formatless) {
+		for (size_t i = 0; i < matcher->nr_entries; i++) {
+			struct evsel *pos_leader = matcher->entries[i].evsel;
+			bool found = true;
+
+			if (!evsel__is_group_leader(pos_leader) ||
+			    pos_leader->core.nr_members < leader->core.nr_members)
+				continue;
+
+			for (int m = 0; m < nr_members; m++) {
+				cand_out[m] = evsel_matcher__find_for_metric_key(
+					matcher, members[m], &keys[m], pos_leader,
+					sources[m], mapped_leaders[m],
+					EVSEL_GROUP_MATCH_ANY);
+				if (!cand_out[m]) {
+					found = false;
+					break;
+				}
+			}
+			if (found) {
+				memcpy(out, cand_out, nr_members * sizeof(*out));
+				matched = true;
+				break;
+			}
+		}
+		goto out_free;
+	}
+
 	matcher->query_key = &keys[0];
 	if (!hashmap__find(&matcher->by_key, 0L, &val))
 		goto out_free;
@@ -1302,150 +1724,456 @@ static bool evsel_matcher__find_group(struct evsel_matcher *matcher, struct evse
 }
 
 struct find_matching_metrics_args {
+	/** @evlist: The evlist of the perf.data file. */
 	struct evlist *evlist;
+	/** @matcher: Matcher of evlist's evsels. */
+	struct evsel_matcher matcher;
 	bool system_wide;
 };
 
-static struct evsel *map_metric_evsel_to_evlist(struct evlist *data_evlist,
-						struct evsel *metric_evsel)
+/*
+ * Find the evsel in @metric_evlist counting @ev, or an event merged with it as
+ * its metric leader, on @pmu.
+ */
+static struct evsel *metric_evsel_on_pmu(struct evlist *metric_evlist, struct evsel *ev,
+					 const struct perf_pmu *pmu)
 {
-	struct evsel *data_evsel;
+	struct evsel *pos;
 
-	evlist__for_each_entry(data_evlist, data_evsel) {
-		/* Skip if perf_event_attr differ. */
-		if (metric_evsel->core.attr.type != data_evsel->core.attr.type)
-			continue;
-		if (metric_evsel->core.attr.config != data_evsel->core.attr.config)
+	if (ev->pmu == pmu)
+		return ev;
+
+	evlist__for_each_entry(metric_evlist, pos) {
+		if (pos->pmu == pmu &&
+		    (pos->metric_leader == ev ||
+		     evsel__shares_metric_id(pos, ev)))
+			return pos;
+	}
+	if (ev->pmu && ev->pmu->is_core && pmu && pmu->is_core)
+		return NULL;
+	return ev;
+}
+
+/*
+ * Copy @expr, whose events are in @metric_evlist, replacing each event with the
+ * corresponding event on @pmu and then with the matching evsel of the data
+ * evlist. The metric identifiers of the events are added to the matched data
+ * evsel as different metrics may refer to the same recorded event by different
+ * names.
+ */
+static struct metric_expr *metric_expr__dup_for_data(struct find_matching_metrics_args *args,
+						     struct evlist *metric_evlist,
+						     const struct metric_expr *expr,
+						     const struct perf_pmu *pmu,
+						     struct evsel *target_data_evsel)
+{
+	struct evsel *data_group = evsel__leader(target_data_evsel);
+	struct metric_expr *copy = zalloc(sizeof(*copy));
+	int nr = 0;
+
+	if (data_group->core.nr_members <= 1)
+		data_group = NULL;
+
+	if (!copy)
+		return NULL;
+
+	copy->metric_expr = expr->metric_expr;
+	copy->metric_threshold = expr->metric_threshold;
+	copy->metric_unit = expr->metric_unit;
+	copy->default_metricgroup_name = expr->default_metricgroup_name;
+	copy->runtime = expr->runtime;
+	copy->metric_name = strdup(expr->metric_name);
+	if (!copy->metric_name)
+		goto err;
+
+	if (expr->metric_refs) {
+		int nr_refs = 0;
+
+		while (expr->metric_refs[nr_refs].metric_name)
+			nr_refs++;
+		copy->metric_refs = calloc(nr_refs + 1, sizeof(*copy->metric_refs));
+		if (!copy->metric_refs)
+			goto err;
+		memcpy(copy->metric_refs, expr->metric_refs, nr_refs * sizeof(*copy->metric_refs));
+	}
+
+	while (expr->metric_events[nr])
+		nr++;
+	copy->metric_events = calloc(nr + 1, sizeof(*copy->metric_events));
+	if (!copy->metric_events)
+		goto err;
+
+	/*
+	 * Map every event before modifying any data evsel so that a failure
+	 * doesn't leave metric ids or leaders on data evsels of an unused copy.
+	 */
+	for (int i = 0; i < nr; i++) {
+		struct evsel *ev = metric_evsel_on_pmu(metric_evlist, expr->metric_events[i], pmu);
+
+		if (!ev)
+			goto err;
+		if (data_group && evsel__is_grouped(ev))
+			copy->metric_events[i] = evsel_matcher__find(&args->matcher, ev,
+								     data_group);
+		if (!copy->metric_events[i])
+			copy->metric_events[i] = evsel_matcher__find(&args->matcher, ev,
+								     /*leader=*/NULL);
+		if (!copy->metric_events[i])
+			goto err;
+	}
+	for (int i = 0, j = 0; i < nr; i++) {
+		struct evsel *data_evsel = copy->metric_events[i];
+		bool dup = false;
+
+		if (evsel__copy_metric_ids(data_evsel, expr->metric_events[i]))
+			goto err;
+		/*
+		 * Different metric events may map to the same data evsel, whose
+		 * metric ids now include those of both. Only keep the first so
+		 * that the data evsel's value isn't counted more than once.
+		 */
+		for (int k = 0; k < j; k++) {
+			if (copy->metric_events[k] == data_evsel) {
+				dup = true;
+				break;
+			}
+		}
+		copy->metric_events[i] = NULL;
+		if (dup)
 			continue;
-		return data_evsel;
+		copy->metric_events[j++] = data_evsel;
+		/*
+		 * As in setup_metric_events(), a matched event without a metric
+		 * leader leads itself so that evsel__source_count() counts it.
+		 */
+		if (!data_evsel->metric_leader)
+			data_evsel->metric_leader = data_evsel;
 	}
+	return copy;
+err:
+	metric_expr__delete(copy);
 	return NULL;
 }
 
+static bool metric_evsel__has_pmu_siblings(struct evlist *metric_evlist,
+					   const struct evsel *ev)
+{
+	struct evsel *pos;
+
+	evlist__for_each_entry(metric_evlist, pos) {
+		if (pos != ev && pos->pmu != ev->pmu &&
+		    pos->metric_leader == ev &&
+		    evsel__shares_metric_id(pos, ev))
+			return true;
+	}
+	return false;
+}
+
+/*
+ * Pick the event in @metric_evlist whose per-PMU instances @expr should be
+ * duplicated and displayed for. pick_display_evsel() may select a single-PMU
+ * event, such as software/cpu-clock/ in branch_frequency, when another event in
+ * @expr was expanded across multiple PMUs (e.g. hybrid core PMUs); prefer the
+ * multi-PMU event so @expr is matched for each PMU.
+ */
+static struct evsel *metric_expr__leader_evsel(struct evlist *metric_evlist,
+					       struct evsel *metric_evsel,
+					       const struct metric_expr *expr)
+{
+	if (metric_evsel__has_pmu_siblings(metric_evlist, metric_evsel))
+		return metric_evsel;
+
+	for (int i = 0; expr->metric_events[i]; i++) {
+		struct evsel *ev = expr->metric_events[i];
+
+		if (metric_evsel__has_pmu_siblings(metric_evlist, ev))
+			return ev;
+	}
+	return metric_evsel;
+}
+
+/* Does @metric_events already contain a metric equivalent to @expr? */
+static bool metric_events__contains(struct rblist *metric_events, const struct metric_expr *expr)
+{
+	for (struct rb_node *nd = rb_first_cached(&metric_events->entries);
+	     nd; nd = rb_next(nd)) {
+		struct metric_event *me = container_of(nd, struct metric_event, nd);
+		const struct metric_expr *pos;
+
+		list_for_each_entry(pos, &me->head, nd) {
+			int j;
+
+			if (strcmp(pos->metric_name, expr->metric_name))
+				continue;
+			for (j = 0; pos->metric_events[j] && expr->metric_events[j]; j++) {
+				if (pos->metric_events[j] != expr->metric_events[j])
+					break;
+			}
+			if (!pos->metric_events[j] && !expr->metric_events[j])
+				return true;
+		}
+	}
+	return false;
+}
+
+static int add_matching_metric_evlist(struct find_matching_metrics_args *args,
+				      struct evlist *metric_evlist,
+				      bool default_metricgroup)
+{
+	struct evlist *data_evlist = args->evlist;
+	struct evsel *metric_evsel;
+
+	if (default_metricgroup) {
+		evlist__for_each_entry(metric_evlist, metric_evsel) {
+			if (metric_evsel->default_show_events) {
+				struct evsel *data_evsel =
+					evsel_matcher__find(&args->matcher, metric_evsel,
+							    /*leader=*/NULL);
+
+				if (data_evsel)
+					data_evsel->default_show_events = true;
+			}
+		}
+	}
+
+	/*
+	 * Metric expressions are associated with a metric leader event and
+	 * computed for each PMU of the events led by it. Rather than share
+	 * metric leaders between metrics, which may conflict, attach a copy of
+	 * the expression to each such data event using the data events of its
+	 * PMU.
+	 */
+	evlist__for_each_entry(metric_evlist, metric_evsel) {
+		struct metric_event *metric_me =
+			metricgroup__lookup(evlist__metric_events(metric_evlist),
+					    metric_evsel,
+					    /*create=*/false);
+		struct metric_expr *expr;
+
+		if (!metric_me || metric_me->evsel != metric_evsel)
+			continue;
+
+		list_for_each_entry(expr, &metric_me->head, nd) {
+			struct evsel *leader =
+				metric_expr__leader_evsel(metric_evlist, metric_evsel, expr);
+			struct evsel *pos;
+
+			evlist__for_each_entry(metric_evlist, pos) {
+				struct evsel *data_evsel;
+				struct metric_event *data_me;
+				struct metric_expr *copy;
+
+				if (pos != leader &&
+				    (pos->metric_leader != leader ||
+				     !evsel__shares_metric_id(pos, leader)))
+					continue;
+
+				data_evsel = evsel_matcher__find(&args->matcher, pos,
+								 /*leader=*/NULL);
+				if (!data_evsel)
+					continue;
+
+				copy = metric_expr__dup_for_data(args, metric_evlist, expr,
+								 pos->pmu, data_evsel);
+				if (!copy)
+					continue;
+				if (metric_events__contains(evlist__metric_events(data_evlist),
+							    copy)) {
+					metric_expr__delete(copy);
+					continue;
+				}
+				data_me = metricgroup__lookup(evlist__metric_events(data_evlist),
+							      data_evsel, /*create=*/true);
+				if (!data_me) {
+					metric_expr__delete(copy);
+					return -ENOMEM;
+				}
+				data_evsel->metric_leader = data_evsel;
+				if (default_metricgroup && metric_me->is_default)
+					data_me->is_default = true;
+				list_add_tail(&copy->nd, &data_me->head);
+				pr_debug("Found metric '%s' whose evsels match those in the perf data\n",
+					 copy->metric_name);
+			}
+		}
+	}
+	return 0;
+}
+
 static int find_matching_metrics_cb(const struct pmu_metric *pm,
 				    const struct pmu_metrics_table *table __maybe_unused,
 				    void *data)
 {
 	struct find_matching_metrics_args *args = data;
-	struct evlist *data_evlist = args->evlist;
 	struct evlist *metric_evlist = evlist__new();
 	struct evsel *metric_evsel;
-	int ret = metricgroup__parse_groups(metric_evlist,
+	bool found;
+	int ret;
+
+	if (!metric_evlist)
+		return -ENOMEM;
+
+	evlist__set_session(metric_evlist, evlist__session(args->evlist));
+	evlist__set_env(metric_evlist, evlist__env(args->evlist));
+	/*
+	 * Event grouping doesn't affect the matching and avoids warnings about
+	 * grouping constraints.
+	 */
+	ret = metricgroup__parse_groups(metric_evlist,
 					/*pmu=*/"all",
 					/*cputype_filter=*/false,
 					pm->metric_name,
-					/*metric_no_group=*/false,
+					/*metric_no_group=*/true,
 					/*metric_no_merge=*/false,
 					/*metric_no_threshold=*/true,
 					/*user_requested_cpu_list=*/NULL,
 					args->system_wide,
 					/*hardware_aware_grouping=*/false);
-
 	if (ret) {
 		/* Metric parsing failed but continue the search. */
+		ret = 0;
 		goto out;
 	}
 
 	/*
-	 * Check the data_evlist has an entry for each metric_evlist entry. If
-	 * the data evsel was already set up avoid changing data that may
-	 * break it.
+	 * Skip metrics none of whose events were recorded. Copies of the
+	 * metric for each PMU, such as on hybrid systems where only one core
+	 * PMU's events may have been recorded, are only added if all their
+	 * events match.
 	 */
+	found = false;
 	evlist__for_each_entry(metric_evlist, metric_evsel) {
-		struct evsel *data_evsel =
-			map_metric_evsel_to_evlist(data_evlist, metric_evsel);
-		struct evsel *new_metric_leader;
-
-		if (!data_evsel) {
-			pr_debug("Skipping metric '%s' as evsel '%s' is missing\n",
-				pm->metric_name, evsel__name(metric_evsel));
-			goto out;
+		if (evsel_matcher__find(&args->matcher, metric_evsel, /*leader=*/NULL)) {
+			found = true;
+			break;
 		}
+	}
+	if (!found) {
+		pr_debug("Skipping metric '%s' as no evsels are in the data\n", pm->metric_name);
+		goto out;
+	}
+
+	ret = add_matching_metric_evlist(args, metric_evlist,
+					 /*default_metricgroup=*/false);
+out:
+	evlist__put(metric_evlist);
+	return ret;
+}
+
+/*
+ * PMUs reconstructed from perf.data headers contain JSON events and format
+ * definitions, but not sysfs-only events (such as Intel topdown-* or msr/tsc).
+ * Seed missing aliases on from_env PMUs from the recorded events in @evlist so
+ * metrics referencing them can be parsed and matched across architectures.
+ */
+static void seed_recorded_pmu_aliases(struct evlist *evlist)
+{
+	struct evsel *evsel;
 
-		if (data_evsel->metric_leader == NULL)
+	evlist__for_each_entry(evlist, evsel) {
+		struct perf_pmu *pmu = evsel__find_pmu(evsel);
+		const char *name = evsel->name;
+		const char *slash, *end, *comma;
+		struct strbuf terms = STRBUF_INIT;
+		char *alias_name;
+		bool valid = true;
+
+		if (!pmu || !pmu->from_env || perf_pmu__kind(pmu) != PERF_PMU_KIND_PE ||
+		    evsel->core.attr.type != pmu->type || !name)
 			continue;
 
-		if (metric_evsel->metric_leader == metric_evsel) {
-			new_metric_leader = data_evsel;
-		} else {
-			new_metric_leader =
-				map_metric_evsel_to_evlist(data_evlist,
-								 metric_evsel->metric_leader);
-		}
-		/* Mismatching evsel leaders. */
-		if (data_evsel->metric_leader != new_metric_leader) {
-			pr_debug("Skipping metric '%s' due to mismatching evsel metric leaders '%s' vs '%s'\n",
-				pm->metric_name, evsel__name(metric_evsel),
-				evsel__name(data_evsel));
-			goto out;
-		}
-	}
-	/*
-	 * Metric events match those in the data evlist, copy metric evsel
-	 * data into the data evlist.
-	 */
-	evlist__for_each_entry(metric_evlist, metric_evsel) {
-		struct evsel *data_evsel =
-			map_metric_evsel_to_evlist(data_evlist, metric_evsel);
-		struct metric_event *metric_me =
-			metricgroup__lookup(evlist__metric_events(metric_evlist),
-					    metric_evsel,
-					    /*create=*/false);
+		slash = strchr(name, '/');
+		if (!slash || (size_t)(slash - name) != strlen(pmu->name) ||
+		    strncmp(name, pmu->name, slash - name))
+			continue;
 
-		if (evsel__copy_metric_ids(data_evsel, metric_evsel))
-			goto out;
+		end = strchr(slash + 1, '/');
+		if (!end || end == slash + 1)
+			continue;
 
-		if (data_evsel->metric_leader == NULL) {
-			if (metric_evsel->metric_leader == metric_evsel) {
-				data_evsel->metric_leader = data_evsel;
-			} else {
-				data_evsel->metric_leader =
-					map_metric_evsel_to_evlist(data_evlist,
-								       metric_evsel->metric_leader);
+		comma = memchr(slash + 1, ',', end - (slash + 1));
+		if (comma) {
+			/* Only allow trailing cpu= qualifiers, not config-altering terms. */
+			for (const char *tok = comma + 1; tok < end; ) {
+				const char *next = memchr(tok, ',', end - tok);
+				const char *tok_end = next ?: end;
+
+				if (tok_end - tok <= 4 || !strstarts(tok, "cpu=")) {
+					valid = false;
+					break;
+				}
+				tok = next ? next + 1 : end;
 			}
 		}
+		if (!valid)
+			continue;
 
-		if (metric_me) {
-			struct metric_expr *expr;
-			struct metric_event *data_me =
-				metricgroup__lookup(evlist__metric_events(data_evlist),
-						    data_evsel,
-						    /*create=*/true);
+		if (!comma)
+			comma = end;
+		if (comma == slash + 1 || memchr(slash + 1, '=', comma - (slash + 1)))
+			continue;
 
-			if (!data_me) {
-				/*
-				 * As the metric_expr is created, the only
-				 * failure is a lack of memory.
-				 */
-				goto out;
-			}
-			list_splice_init(&metric_me->head, &data_me->head);
-			list_for_each_entry(expr, &data_me->head, nd) {
-				for (int i = 0; expr->metric_events[i]; i++) {
-					expr->metric_events[i] =
-						map_metric_evsel_to_evlist(data_evlist,
-									expr->metric_events[i]);
-				}
-			}
+		alias_name = strndup(slash + 1, comma - (slash + 1));
+		if (!alias_name)
+			continue;
+
+		if (!perf_pmu__have_event(pmu, alias_name)) {
+			strbuf_addf(&terms, "config=0x%llx",
+				    (unsigned long long)evsel->core.attr.config);
+			if (evsel->core.attr.config1)
+				strbuf_addf(&terms, ",config1=0x%llx",
+					    (unsigned long long)evsel->core.attr.config1);
+			if (evsel->core.attr.config2)
+				strbuf_addf(&terms, ",config2=0x%llx",
+					    (unsigned long long)evsel->core.attr.config2);
+			if (evsel->core.attr.config3)
+				strbuf_addf(&terms, ",config3=0x%llx",
+					    (unsigned long long)evsel->core.attr.config3);
+			if (evsel->core.attr.config4)
+				strbuf_addf(&terms, ",config4=0x%llx",
+					    (unsigned long long)evsel->core.attr.config4);
+			perf_pmu__add_alias(pmu, alias_name, terms.buf);
+			strbuf_release(&terms);
 		}
+		free(alias_name);
 	}
-	pr_debug("Found metric '%s' whose evsels match those of in the perf data\n",
-		 pm->metric_name);
-out:
-	evlist__put(metric_evlist);
-	return 0;
+}
+
+static int find_matching_metrics_args__init(struct find_matching_metrics_args *args,
+					    struct evlist *evlist, bool system_wide,
+					    bool match_grouping)
+{
+	args->evlist = evlist;
+	args->system_wide = system_wide;
+	seed_recorded_pmu_aliases(evlist);
+	return evsel_matcher__init(&args->matcher, evlist, EVSEL_MATCH_RECORDED, match_grouping);
+}
+
+static void find_matching_metrics_args__exit(struct find_matching_metrics_args *args)
+{
+	evsel_matcher__exit(&args->matcher);
 }
 
 int metricgroup__add_matching_metrics(struct evlist *evlist, bool system_wide)
 {
 	struct perf_env *env = evlist__env(evlist) ?: host_env();
-	struct find_matching_metrics_args args = {
-		.evlist = evlist,
-		.system_wide = system_wide,
-	};
+	struct find_matching_metrics_args args;
+	int ret;
+
+	/*
+	 * The metrics are parsed without event grouping, so don't prefer
+	 * recorded events by their grouping.
+	 */
+	ret = find_matching_metrics_args__init(&args, evlist, system_wide,
+					       /*match_grouping=*/false);
+	if (ret)
+		goto out;
 
-	return metricgroup__for_each_metric(perf_env__pmus(env), pmu_metrics_table__find(),
-					    find_matching_metrics_cb, &args);
+	ret = metricgroup__for_each_metric(perf_env__pmus(env), perf_env__metrics_table(env),
+					   find_matching_metrics_cb, &args);
+out:
+	find_matching_metrics_args__exit(&args);
+	return ret;
 }
 
 static int append_metric_id_cb(const char *metric_id, void *data)
@@ -1535,7 +2263,7 @@ static int metricgroup__build_event_string(struct strbuf *events,
 		pr_debug("found event %s\n", id);
 
 		/* Always move tool events outside of the group. */
-		ev = tool_pmu__str_to_event(id);
+		ev = tool_pmu__str_to_event_for_env(id, ctx->sctx.env);
 		if (ev != TOOL_PMU__EVENT_NONE) {
 			has_tool_events = true;
 			tool_events[ev] = true;
@@ -1606,12 +2334,15 @@ static int metricgroup__build_event_string(struct strbuf *events,
 
 		tool_pmu__for_each_event(i) {
 			if (tool_events[i]) {
+				const char *tool_name =
+					tool_pmu__event_to_str_for_env(i, ctx->sctx.env);
+
 				if (!no_group) {
 					ret = strbuf_addch(events, ',');
 					RETURN_IF_NON_ZERO(ret);
 				}
 				no_group = false;
-				ret = strbuf_addstr(events, tool_pmu__event_to_str(i));
+				ret = strbuf_addstr(events, tool_name);
 				RETURN_IF_NON_ZERO(ret);
 			}
 		}
@@ -1824,7 +2555,8 @@ static int __add_metric(struct list_head *metric_list,
 		 * This metric is the root of a tree and may reference other
 		 * metrics that are added recursively.
 		 */
-		root_metric = metric__new(pm, modifier, metric_no_group, metric_no_threshold,
+		root_metric = metric__new(pm, pmus ? pmus->env : NULL, modifier,
+					  metric_no_group, metric_no_threshold,
 					  runtime, user_requested_cpu_list, system_wide, fake_pmu);
 		if (!root_metric)
 			return -ENOMEM;
@@ -1967,13 +2699,17 @@ static int metric_list_cmp(void *priv __maybe_unused, const struct list_head *l,
 
 	left_count = hashmap__size(left->pctx->ids);
 	tool_pmu__for_each_event(i) {
-		if (!expr__get_id(left->pctx, tool_pmu__event_to_str(i), &data))
+		const char *name = tool_pmu__event_to_str_for_env(i, left->pctx->sctx.env);
+
+		if (name && !expr__get_id(left->pctx, name, &data))
 			left_count--;
 	}
 
 	right_count = hashmap__size(right->pctx->ids);
 	tool_pmu__for_each_event(i) {
-		if (!expr__get_id(right->pctx, tool_pmu__event_to_str(i), &data))
+		const char *name = tool_pmu__event_to_str_for_env(i, right->pctx->sctx.env);
+
+		if (name && !expr__get_id(right->pctx, name, &data))
 			right_count--;
 	}
 
@@ -2216,6 +2952,8 @@ static int parse_ids(bool fake_pmu, struct expr_parse_ctx *ids, const char *modi
 		ret = -ENOMEM;
 		goto err_out;
 	}
+	if (ids->sctx.env)
+		evlist__set_env(parsed_evlist, ids->sctx.env);
 	pr_debug("Parsing metric events '%s'\n", events.buf);
 	parse_events_error__init(&parse_error);
 	ret = __parse_events(parsed_evlist, events.buf, filter_pmu,
@@ -2921,7 +3659,8 @@ static int parse_groups(struct evlist *perf_evlist,
 	 * and those already in perf_evlist, that count the same thing.
 	 */
 	if (!metric_no_merge) {
-		ret = evsel_matcher__init(&matcher, perf_evlist);
+		ret = evsel_matcher__init(&matcher, perf_evlist, EVSEL_MATCH_LIVE,
+					  /*match_grouping=*/true);
 		if (ret)
 			goto out;
 	}
@@ -3041,7 +3780,7 @@ int metricgroup__parse_groups(struct evlist *perf_evlist,
 			      bool system_wide,
 			      bool hardware_aware_grouping)
 {
-	const struct pmu_metrics_table *table = pmu_metrics_table__find();
+	const struct pmu_metrics_table *table = perf_env__metrics_table(evlist__env(perf_evlist));
 
 	if (hardware_aware_grouping)
 		pr_debug("Use hardware aware grouping instead of traditional metric grouping method\n");
@@ -3083,7 +3822,7 @@ static int metricgroup__has_metric_or_groups_callback(const struct pmu_metric *p
 bool metricgroup__has_metric_or_groups(struct perf_pmus *pmus, const char *pmu,
 				       const char *metric_or_groups)
 {
-	const struct pmu_metrics_table *table = pmu_metrics_table__find();
+	const struct pmu_metrics_table *table = perf_env__metrics_table(pmus ? pmus->env : NULL);
 	struct metricgroup__has_metric_data data = {
 		.pmus = pmus,
 		.pmu = pmu,
diff --git a/tools/perf/util/metricgroup.h b/tools/perf/util/metricgroup.h
index 2069211913dc..25398eafd6e2 100644
--- a/tools/perf/util/metricgroup.h
+++ b/tools/perf/util/metricgroup.h
@@ -104,7 +104,10 @@ int metricgroup__for_each_metric(struct perf_pmus *pmus, const struct pmu_metric
  *
  * For every metric whose events all have a corresponding evsel in @evlist,
  * add the metric to the metric events of @evlist so that it is computed and
- * displayed along with the counts of the evsels.
+ * displayed along with the counts of the evsels. Evsels correspond when they
+ * program the same counter on a PMU of the same name, with legacy hardware
+ * events matching the equivalent sysfs event of the PMU. A metric already added
+ * for the same evsels isn't added again.
  *
  * Return: 0 on success or a negative error code.
  */
diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-events.c
index 4069b8fe3c7c..f6390f52c59c 100644
--- a/tools/perf/util/parse-events.c
+++ b/tools/perf/util/parse-events.c
@@ -107,7 +107,7 @@ static struct perf_cpu_map *get_config_cpu(const struct parse_events_terms *head
 
 			if (pmu) {
 				term_cpus = pmu->is_core && perf_cpu_map__is_empty(pmu->cpus)
-					    ? cpu_map__online()
+					    ? perf_pmus__online_cpus(parse_state->pmus)
 					    : perf_cpu_map__get(pmu->cpus);
 			} else {
 				term_cpus = perf_cpu_map__new(term->val.str);
@@ -303,12 +303,14 @@ __add_event(struct list_head *list, int *idx,
 	if (pmu) {
 		is_pmu_core = pmu->is_core;
 		pmu_cpus = perf_cpu_map__get(pmu->cpus);
-		if (perf_cpu_map__is_empty(pmu_cpus))
-			pmu_cpus = cpu_map__online();
+		if (perf_cpu_map__is_empty(pmu_cpus)) {
+			perf_cpu_map__put(pmu_cpus);
+			pmu_cpus = perf_pmus__online_cpus(pmus);
+		}
 	} else {
 		is_pmu_core = (attr->type == PERF_TYPE_HARDWARE ||
 			       attr->type == PERF_TYPE_HW_CACHE);
-		pmu_cpus = is_pmu_core ? cpu_map__online() : NULL;
+		pmu_cpus = is_pmu_core ? perf_pmus__online_cpus(pmus) : NULL;
 	}
 
 	if (has_user_cpus)
@@ -350,6 +352,7 @@ __add_event(struct list_head *list, int *idx,
 	(*idx)++;
 	evsel->core.cpus = cpus;
 	evsel->core.pmu_cpus = pmu_cpus;
+	evsel->has_user_cpus = has_user_cpus;
 	evsel->core.requires_cpu = pmu ? pmu->is_uncore : false;
 	evsel->core.is_pmu_core = is_pmu_core;
 	evsel->core.is_pmu_uncore = pmu ? pmu->is_uncore : false;
@@ -1622,6 +1625,7 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 	LIST_HEAD(config_terms);
 	struct parse_events_terms parsed_terms;
 	bool alias_rewrote_terms = false;
+	bool try_formatless, formatless_config = false;
 	struct perf_cpu_map *term_cpu = NULL;
 	int add_err = -ENOMEM;
 
@@ -1709,12 +1713,25 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 		return -ENOMEM;
 	}
 
-	/* Skip configuring hard coded terms that were applied by config_attr. */
+	/*
+	 * Skip configuring hard coded terms that were applied by config_attr.
+	 * Older perf.data files without HEADER_PMU_FORMATS reconstruct PMUs
+	 * with an empty format list, so JSON alias format terms cannot be
+	 * packed into attr.config. Allow parsing to succeed and mark the evsel
+	 * so recorded-event matching can fall back to event names.
+	 */
+	try_formatless = pmu->from_env && list_empty(&pmu->format) &&
+			 perf_pmu__kind(pmu) == PERF_PMU_KIND_PE &&
+			 alias_rewrote_terms;
 	if (perf_pmu__config(pmu, &attr, &parsed_terms, /*apply_hardcoded=*/false,
-			     parse_state->error)) {
-		free_config_terms(&config_terms);
-		parse_events_terms__exit(&parsed_terms);
-		return -EINVAL;
+			     try_formatless ? NULL : parse_state->error)) {
+		if (!try_formatless) {
+			free_config_terms(&config_terms);
+			parse_events_terms__exit(&parsed_terms);
+			return -EINVAL;
+		}
+		if (attr.type == pmu->type)
+			formatless_config = true;
 	}
 
 	term_cpu = get_config_cpu(&parsed_terms, parse_state);
@@ -1731,6 +1748,8 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 		return add_err;
 	}
 
+	evsel->formatless_config = formatless_config;
+
 	if (evsel->name)
 		evsel->use_config_name = true;
 
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 7e958ef49822..aa32dd20a049 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -568,7 +568,7 @@ static bool assign_str(const char *name, const char *field, char **old_str,
 
 static void read_alias_info(struct perf_pmu *pmu, struct perf_pmu_alias *alias)
 {
-	if (!alias->from_sysfs || alias->info_loaded)
+	if (!alias->from_sysfs || alias->info_loaded || pmu->from_env)
 		return;
 
 	/*
@@ -755,6 +755,15 @@ static int perf_pmu__new_alias(struct perf_pmu *pmu, const char *name,
 	return 0;
 }
 
+int perf_pmu__add_alias(struct perf_pmu *pmu, const char *name, const char *terms)
+{
+	if (!pmu || !name || !name[0] || !terms || !terms[0])
+		return -EINVAL;
+
+	return perf_pmu__new_alias(pmu, name, /*desc=*/NULL, terms,
+				   /*val_fd=*/-1, /*pe=*/NULL, EVENT_SRC_SYSFS);
+}
+
 static inline bool pmu_alias_info_file(const char *name)
 {
 	size_t len;
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 8527bec87957..80928767ca49 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -299,6 +299,7 @@ int perf_pmu__add_format(struct perf_pmu *pmu, const char *name, const char *str
  * Return: 0 on success, negative error code on failure.
  */
 int perf_pmu__clone_formats(struct perf_pmu *dst, const struct perf_pmu *src);
+int perf_pmu__add_alias(struct perf_pmu *pmu, const char *name, const char *terms);
 bool perf_pmu__has_format(const struct perf_pmu *pmu, const char *name);
 int perf_pmu__for_each_format(struct perf_pmu *pmu, void *state, pmu_format_callback cb);
 u64 perf_pmu__format_unpack(unsigned long *format, u64 config_val);
diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
index 95d1362d9de3..50e9c1c82abf 100644
--- a/tools/perf/util/pmus.c
+++ b/tools/perf/util/pmus.c
@@ -144,6 +144,7 @@ void perf_pmus__init(struct perf_pmus *pmus)
 	pmus->num_core_pmus = 0;
 	pmus->extended_type = PERF_PMUS_EXTENDED_TYPE_UNKNOWN;
 	pmus->env = NULL;
+	__atomic_store_n(&pmus->online_cpus, NULL, __ATOMIC_RELEASE);
 	mutex_init(&pmus->lock);
 }
 
@@ -166,6 +167,8 @@ void perf_pmus__clear(struct perf_pmus *pmus)
 			perf_pmu__delete(pmu);
 		}
 	}
+	perf_cpu_map__put(pmus->online_cpus);
+	__atomic_store_n(&pmus->online_cpus, NULL, __ATOMIC_RELEASE);
 	__atomic_store_n(&pmus->read_pmu_types, 0, __ATOMIC_RELEASE);
 	pmus->num_core_pmus = 0;
 	pmus->extended_type = PERF_PMUS_EXTENDED_TYPE_UNKNOWN;
@@ -1442,14 +1445,18 @@ int perf_pmus__read_from_env(struct perf_pmus *pmus, struct perf_env *env)
 	hashmap__clear(&fmt_by_prefix);
 	hashmap__clear(&by_name);
 
-	/* 6. Set default core CPUs on non-hybrid systems */
-	if (env->nr_cpus_avail > 0 && env->nr_hybrid_nodes == 0) {
+	/* 6. Cache online CPUs and set default core CPUs on non-hybrid systems */
+	if (env->nr_cpus_avail > 0) {
 		char buf[64];
 
 		snprintf(buf, sizeof(buf), "0-%d", env->nr_cpus_avail - 1);
-		list_for_each_entry(pmu, &pmus->core_pmus, list) {
-			if (!pmu->cpus)
-				pmu->cpus = perf_cpu_map__new(buf);
+		__atomic_store_n(&pmus->online_cpus, perf_cpu_map__new(buf),
+				 __ATOMIC_RELEASE);
+		if (pmus->online_cpus && env->nr_hybrid_nodes == 0) {
+			list_for_each_entry(pmu, &pmus->core_pmus, list) {
+				if (!pmu->cpus)
+					pmu->cpus = perf_cpu_map__get(pmus->online_cpus);
+			}
 		}
 	}
 
@@ -1458,3 +1465,32 @@ int perf_pmus__read_from_env(struct perf_pmus *pmus, struct perf_env *env)
 	__atomic_store_n(&pmus->read_pmu_types, PERF_TOOL_PMU_TYPE_ALL_MASK, __ATOMIC_RELEASE);
 	return 0;
 }
+
+struct perf_cpu_map *perf_pmus__online_cpus(struct perf_pmus *pmus)
+{
+	struct perf_env *env = pmus ? pmus->env : NULL;
+
+	if (env && env != host_env()) {
+		struct perf_cpu_map *cpus =
+			__atomic_load_n(&pmus->online_cpus, __ATOMIC_ACQUIRE);
+
+		if (cpus)
+			return perf_cpu_map__get(cpus);
+		if (env->nr_cpus_avail <= 0)
+			return NULL;
+
+		mutex_lock(&pmus->lock);
+		cpus = pmus->online_cpus;
+		if (!cpus) {
+			char buf[64];
+
+			snprintf(buf, sizeof(buf), "0-%d", env->nr_cpus_avail - 1);
+			cpus = perf_cpu_map__new(buf);
+			__atomic_store_n(&pmus->online_cpus, cpus, __ATOMIC_RELEASE);
+		}
+		cpus = perf_cpu_map__get(cpus);
+		mutex_unlock(&pmus->lock);
+		return cpus;
+	}
+	return cpu_map__online();
+}
diff --git a/tools/perf/util/pmus.h b/tools/perf/util/pmus.h
index b7b0dd40939e..4e2690633dd6 100644
--- a/tools/perf/util/pmus.h
+++ b/tools/perf/util/pmus.h
@@ -7,6 +7,7 @@
 #include <stddef.h>
 #include "mutex.h"
 
+struct perf_cpu_map;
 struct perf_event_attr;
 struct perf_env;
 struct perf_pmu;
@@ -60,6 +61,10 @@ struct perf_pmus {
 	 * standalone.
 	 */
 	struct perf_env *env;
+	/**
+	 * @online_cpus: Cached default online CPU map for offline @env.
+	 */
+	struct perf_cpu_map *online_cpus;
 };
 
 #define PERF_PMUS_INIT(name, owner_env) {			\
@@ -290,5 +295,15 @@ struct perf_pmu *perf_pmus__fake_pmu(void);
  * Return: Pointer to the first core struct perf_pmu, or NULL if none exists.
  */
 struct perf_pmu *perf_pmus__find_core_pmu(struct perf_pmus *pmus);
+/**
+ * perf_pmus__online_cpus() - Return the default online CPU map for @pmus.
+ * @pmus: The PMU collection whose environment determines the online CPUs.
+ *
+ * For live host PMUs this returns cpu_map__online(). For offline perf_env PMUs
+ * it constructs a CPU map from env->nr_cpus_avail (or NULL if unavailable).
+ *
+ * Return: A reference-counted struct perf_cpu_map, or NULL.
+ */
+struct perf_cpu_map *perf_pmus__online_cpus(struct perf_pmus *pmus);
 
 #endif /* __PMUS_H */
-- 
2.56.1.915.g69d5ec7298-goog

