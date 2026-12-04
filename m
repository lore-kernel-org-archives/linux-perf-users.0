Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346638;
	b=yGUyjTmUr9DX+WHtttJVNJagYIXkNP0lM7JNfMV4E/m6ipFhyRVrRkWfcBwEhNxXjhUU
	 VHFNbtrsrzcNe+pFSIliXjetgal9CUAR+fRZpcata6pAZR0cvmWRUaqMyaojg8UuAx+uG
	 j68b70qZRN5VEsTUV4mtqSrE1ahOciRd5C9kIshTXJ8SeeN4btiPf4DD361BtdT2X81v5
	 SGHu0CRUDSEHIX6w50HpiZVZY4Qr6W7vtTAR65vBV/inX6yupU+aZbsQ/Fcrik8IPGqXI
	 5zTUrLei7HaXiuYQoTnEmouT4gwTZIvw9i6BIAMzmDaNEeKPrSZX1O/c3V+ooMWH5Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wP03xea6V8WhdbCh/cm8LyNovDocYOYfSUyfdgov+Ts=;
	b=jALdUeHcon5z6fvfAuDC6Pk38BHkAPiMjJU/LK8glM5o91lUVmwULgFuMKMPm0VfVc51
	 9GOCNiGOrHYBN79VVJq56B8snq4b800YowRkiNknRseKC3H2RZbmMyFRf2u6VT7y/Ubvk
	 2IN6YMZEctMnOSZS1/21vqpqDXUBZigJ4/S47PXPXeztBwz/iZz1b/3s83zXotL24tIrV
	 PZM5h1/lseUOXwPK/26gsD37Qc8aeNbzQSdlkvc0Bx92AmESKWwWYEWKBpnupEmm6oIr3
	 4oLS6Tg9IgbQ1mraFaeYN9UCGIJDqQtdE6WrcspndLEMvgwZkel58ZOhIEWj9j13T1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hTzUXCPN;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208C4606A32F
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 208C4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hTzUXCPN
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86313f7f4faso284403a34.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 17:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796346637; x=1796951437; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wP03xea6V8WhdbCh/cm8LyNovDocYOYfSUyfdgov+Ts=;
        b=hTzUXCPN+S0w7TCg1lySao9e0dOjLsUX2praBwtEfKsMf3RzJkdjebOiMWH1W+Gi6k
         eu9SjyUGee3asO2suhe5zqWPclFDzt8iUBmlZ9sM+Hr5++PWLrOYKVvkbhQChZSi28BZ
         Z8PoM0vyeUxLXNwhuLM9S5gWtdq8nc5BBoEME+gxinPeupo0oZsB4AYYoNt8BLKh27oU
         Km3R1Vwo0H3IkKtffAIYrvPaIS0i0YDIAbzTyHJhrP1tSd1RPJBVjmV3wJs77LDg/+Re
         WmMAAOOOUGxgxvZxNFF26C5Nlg5n76ClCsX9diNEZsWJ4oTUSN+ic8IgN2hbhFwJX9kl
         C/xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346637; x=1796951437;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wP03xea6V8WhdbCh/cm8LyNovDocYOYfSUyfdgov+Ts=;
        b=OmV/fMHFyZvkLoftAUiLLpKk1uFlx7dZh76fkg5F34dVVqNdEsXXvQsLb++8wekQg5
         E3VuyVk0Ucc1JdLrl85QXr/iiWg9pqsPse6bv7Xhanq//Uk8kzMnhgHgAfcWhAYX+92e
         N6RwB8BLuIb16m52eIJ2kflCGX7zIsGqehFIiAU7jCPF6dQRAxXxK89naC+4MKnnfuyp
         UHTfE4qq8ynQuVEaysYZq5ru7bRZWdlSU6NrMVhW395X8EnAU9qQC+nEkzPg1k0iSu0Y
         fvHUgnNu7Z4L7RAwREOB8VNGMXEasla7jiSt7OwrZX9bfT8cXOljWZRbJqClACuUodOx
         Y3EQ==
X-Gm-Message-State: APuU4Z/GzHCgX11rbwfrpnVKvHTQ8n7W3/Be85mFDPxbyOGsUcp+s58j
	BKIU3FTpVYb0ChZPsq5JKHKc4gOAoNAmQYqKE0RaQ9L+o8wnJiQxPI+QbHy8D2hT3n2DSeoRyp4
	BTMhCHLx44Q==
X-Received: from otmq11.prod.google.com ([2002:a9d:664b:0:b0:863:e498:e0cf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:43a0:b0:862:c172:769c
 with SMTP id 46e09a7af769-863f89fac1cmr589868a34.29.1796346636898; Thu, 03
 Dec 2026 17:10:36 -0800 (PST)
Date: Thu,  3 Dec 2026 17:10:19 -0800
In-Reply-To: <20261204011029.1946921-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204011029.1946921-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204011029.1946921-3-irogers@google.com>
Subject: [PATCH v3 02/11] perf pmu: Add metric and metricgroup storage on
 struct perf_pmu
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Extend struct perf_pmu symmetrically with pmu->aliases to own resolved
metrics and metricgroup descriptions for the lifetime of the PMU while
keeping struct perf_pmu_metric and struct perf_pmu_metricgroup private
out of pmu.h:

- Add struct perf_pmu_metric, struct perf_pmu_metricgroup, and
  pmu_metric_file_kind() in pmu.c for metric sidecar extensions
  (.scale-unit, .desc, .long-desc, .group, .no-group, .default-group,
  .threshold, .compat, .aggr-mode, .constraint, and .show-events).
- Initialize pmu->metrics, pmu->metricgroups, and pmu->metrics_table in
  perf_pmu__init(), perf_pmu__lookup(), and
  perf_pmu__create_placeholder_core_pmu().
- Free owned metric and metricgroup strings in perf_pmu__delete().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmu.c | 271 ++++++++++++++++++++++++++++++++++++++++--
 tools/perf/util/pmu.h |  18 +++
 2 files changed, 279 insertions(+), 10 deletions(-)

diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index c5ab6c688199..261eaf75b01f 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/list.h>
 #include <linux/compiler.h>
+#include <linux/err.h>
 #include <linux/string.h>
 #include <linux/zalloc.h>
 #include <linux/ctype.h>
@@ -182,6 +183,95 @@ struct perf_pmu_alias {
 	bool has_retire_lat_max;
 };
 
+/**
+ * enum pmu_metric_file_kind - Kind of file found in a PMU metrics/ directory.
+ * @PMU_METRIC_FILE_BASE: Base metric file containing the metric expression.
+ * @PMU_METRIC_FILE_SCALE_UNIT: Scale and unit string (".scale-unit").
+ * @PMU_METRIC_FILE_DESC: Brief metric description (".desc").
+ * @PMU_METRIC_FILE_LONG_DESC: Extended metric description (".long-desc").
+ * @PMU_METRIC_FILE_GROUP: Semicolon-separated metricgroup names (".group").
+ * @PMU_METRIC_FILE_NO_GROUP: Metricgroups that disable event grouping (".no-group").
+ * @PMU_METRIC_FILE_DEFAULT_GROUP: Default metricgroup display name (".default-group").
+ * @PMU_METRIC_FILE_THRESHOLD: Threshold expression (".threshold").
+ * @PMU_METRIC_FILE_COMPAT: Uncore/system PMU identifier match pattern (".compat").
+ * @PMU_METRIC_FILE_AGGR_MODE: Aggregation mode class (".aggr-mode").
+ * @PMU_METRIC_FILE_CONSTRAINT: Event grouping constraint (".constraint").
+ * @PMU_METRIC_FILE_SHOW_EVENTS: Boolean default-show-events flag (".show-events").
+ */
+enum pmu_metric_file_kind {
+	PMU_METRIC_FILE_BASE,
+	PMU_METRIC_FILE_SCALE_UNIT,
+	PMU_METRIC_FILE_DESC,
+	PMU_METRIC_FILE_LONG_DESC,
+	PMU_METRIC_FILE_GROUP,
+	PMU_METRIC_FILE_NO_GROUP,
+	PMU_METRIC_FILE_DEFAULT_GROUP,
+	PMU_METRIC_FILE_THRESHOLD,
+	PMU_METRIC_FILE_COMPAT,
+	PMU_METRIC_FILE_AGGR_MODE,
+	PMU_METRIC_FILE_CONSTRAINT,
+	PMU_METRIC_FILE_SHOW_EVENTS,
+};
+
+/**
+ * struct perf_pmu_metric - Internal resolved PMU metric entry.
+ *
+ * Cached on &struct perf_pmu->metrics and populated top-down across the
+ * layered PMU stack. Exported to callers outside pmu.c via
+ * perf_pmu_metric__to_pmu_metric() into &struct pmu_metric.
+ */
+struct perf_pmu_metric {
+	/** @pmu: Target PMU name for the metric (or NULL / "default_core"). */
+	char *pmu;
+	/** @metric_name: Canonical metric name. */
+	char *metric_name;
+	/** @metric_group: Optional semicolon-separated metricgroup list. */
+	char *metric_group;
+	/** @metric_expr: Metric formula expression string. */
+	char *metric_expr;
+	/** @metric_threshold: Optional threshold formula expression string. */
+	char *metric_threshold;
+	/** @unit: Optional scale and unit string (e.g. "100%"). */
+	char *unit;
+	/** @compat: Optional uncore/system PMU identifier match pattern. */
+	char *compat;
+	/** @desc: Optional brief description of the metric. */
+	char *desc;
+	/** @long_desc: Optional longer description of the metric. */
+	char *long_desc;
+	/** @metricgroup_no_group: Metricgroups where events should not be grouped. */
+	char *metricgroup_no_group;
+	/** @default_metricgroup_name: Display name when printed as a default group. */
+	char *default_metricgroup_name;
+	/** @aggr_mode: Aggregation mode class (PerChip / PerCore). */
+	enum aggr_mode_class aggr_mode;
+	/** @event_grouping: Event grouping constraint for this metric. */
+	enum metric_event_groups event_grouping;
+	/** @default_show_events: True if constituent events are printed by default. */
+	bool default_show_events;
+	/** @has_aggr_mode: True if @aggr_mode was explicitly set by a layer. */
+	bool has_aggr_mode;
+	/** @has_event_grouping: True if @event_grouping was explicitly set by a layer. */
+	bool has_event_grouping;
+	/** @has_default_show_events: True if @default_show_events was set by a layer. */
+	bool has_default_show_events;
+};
+
+/**
+ * struct perf_pmu_metricgroup - Internal cached metricgroup description.
+ *
+ * Stored in &struct perf_pmu->metricgroups. Entries with @desc == NULL
+ * act as negative cache entries to avoid rescanning layers on repeated lookups.
+ */
+struct perf_pmu_metricgroup {
+	/** @name: Metricgroup name. */
+	char *name;
+	/** @desc: Resolved description string, or NULL if undescribed. */
+	char *desc;
+	/** @from_builtin: True if @desc came from compiled-in jevents tables. */
+	bool from_builtin;
+};
+
 static int pmu_aliases_parse(struct perf_pmu *pmu);
 
 static struct perf_pmu_format *perf_pmu__new_format(struct list_head *list, char *name)
@@ -400,6 +490,43 @@ static inline bool pmu_alias_info_file(const char *name)
 	return pmu_event_file_kind(name, NULL) != PMU_EVENT_FILE_BASE;
 }
 
+static const struct {
+	const char *suffix;
+	size_t len;
+	enum pmu_metric_file_kind kind;
+} pmu_metric_suffixes[] = {
+	{ ".desc",		5,  PMU_METRIC_FILE_DESC },
+	{ ".group",		6,  PMU_METRIC_FILE_GROUP },
+	{ ".compat",		7,  PMU_METRIC_FILE_COMPAT },
+	{ ".no-group",		9,  PMU_METRIC_FILE_NO_GROUP },
+	{ ".aggr-mode",		10, PMU_METRIC_FILE_AGGR_MODE },
+	{ ".long-desc",		10, PMU_METRIC_FILE_LONG_DESC },
+	{ ".threshold",		10, PMU_METRIC_FILE_THRESHOLD },
+	{ ".scale-unit",	11, PMU_METRIC_FILE_SCALE_UNIT },
+	{ ".constraint",	11, PMU_METRIC_FILE_CONSTRAINT },
+	{ ".show-events",	12, PMU_METRIC_FILE_SHOW_EVENTS },
+	{ ".default-group",	14, PMU_METRIC_FILE_DEFAULT_GROUP },
+};
+
+static __maybe_unused enum pmu_metric_file_kind
+pmu_metric_file_kind(const char *name, size_t *base_len)
+{
+	size_t len = strlen(name);
+
+	for (size_t i = 0; i < ARRAY_SIZE(pmu_metric_suffixes); i++) {
+		size_t slen = pmu_metric_suffixes[i].len;
+
+		if (len > slen && !strcasecmp(name + len - slen, pmu_metric_suffixes[i].suffix)) {
+			if (base_len)
+				*base_len = len - slen;
+			return pmu_metric_suffixes[i].kind;
+		}
+	}
+	if (base_len)
+		*base_len = len;
+	return PMU_METRIC_FILE_BASE;
+}
+
 static int perf_pmu__parse_scale_at(int events_dir_fd, const char *event_name,
 				    struct perf_pmu_alias *alias)
 {
@@ -536,7 +663,7 @@ static void perf_pmu__del_aliases(struct perf_pmu *pmu)
 	struct hashmap_entry *entry;
 	size_t bkt;
 
-	if (!pmu->aliases)
+	if (IS_ERR_OR_NULL(pmu->aliases))
 		return;
 
 	hashmap__for_each_entry(pmu->aliases, entry, bkt)
@@ -546,6 +673,87 @@ static void perf_pmu__del_aliases(struct perf_pmu *pmu)
 	pmu->aliases = NULL;
 }
 
+static void perf_pmu_free_metric(struct perf_pmu_metric *metric)
+{
+	if (!metric)
+		return;
+
+	zfree(&metric->pmu);
+	zfree(&metric->metric_name);
+	zfree(&metric->metric_group);
+	zfree(&metric->metric_expr);
+	zfree(&metric->metric_threshold);
+	zfree(&metric->unit);
+	zfree(&metric->compat);
+	zfree(&metric->desc);
+	zfree(&metric->long_desc);
+	zfree(&metric->metricgroup_no_group);
+	zfree(&metric->default_metricgroup_name);
+	free(metric);
+}
+
+static void perf_pmu_free_metricgroup(struct perf_pmu_metricgroup *mg)
+{
+	if (!mg)
+		return;
+
+	zfree(&mg->name);
+	zfree(&mg->desc);
+	free(mg);
+}
+
+static __maybe_unused void
+perf_pmu_metric__to_pmu_metric(const struct perf_pmu_metric *src,
+			       struct pmu_metric *dst)
+{
+	*dst = (struct pmu_metric){
+		.pmu = src->pmu,
+		.metric_name = src->metric_name,
+		.metric_group = src->metric_group,
+		.metric_expr = src->metric_expr,
+		.metric_threshold = src->metric_threshold,
+		.unit = src->unit,
+		.compat = src->compat,
+		.desc = src->desc,
+		.long_desc = src->long_desc,
+		.metricgroup_no_group = src->metricgroup_no_group,
+		.default_metricgroup_name = src->default_metricgroup_name,
+		.aggr_mode = src->aggr_mode,
+		.event_grouping = src->event_grouping,
+		.default_show_events = src->default_show_events,
+	};
+}
+
+static void perf_pmu__del_metrics(struct perf_pmu *pmu)
+{
+	struct hashmap_entry *entry;
+	size_t bkt;
+
+	if (IS_ERR_OR_NULL(pmu->metrics))
+		return;
+
+	hashmap__for_each_entry(pmu->metrics, entry, bkt)
+		perf_pmu_free_metric(entry->pvalue);
+
+	hashmap__free(pmu->metrics);
+	pmu->metrics = NULL;
+}
+
+static void perf_pmu__del_metricgroups(struct perf_pmu *pmu)
+{
+	struct hashmap_entry *entry;
+	size_t bkt;
+
+	if (IS_ERR_OR_NULL(pmu->metricgroups))
+		return;
+
+	hashmap__for_each_entry(pmu->metricgroups, entry, bkt)
+		perf_pmu_free_metricgroup(entry->pvalue);
+
+	hashmap__free(pmu->metricgroups);
+	pmu->metricgroups = NULL;
+}
+
 static int perf_pmu__new_alias(struct perf_pmu *pmu, const char *name,
 			       const char *desc, const char *val, int val_fd,
 			       const struct pmu_event *pe, enum event_source src,
@@ -1354,6 +1562,33 @@ static bool aliases__equal(long key1, long key2, void *ctx __maybe_unused)
 	return strcasecmp((const char *)key1, (const char *)key2) == 0;
 }
 
+static size_t metrics__hash(long key, void *ctx __maybe_unused)
+{
+	return str_hash((const char *)key);
+}
+
+static bool metrics__equal(long key1, long key2, void *ctx __maybe_unused)
+{
+	return strcmp((const char *)key1, (const char *)key2) == 0;
+}
+
+static const struct pmu_metrics_table *perf_pmu__lookup_metrics_table(struct perf_pmu *pmu)
+{
+	const struct pmu_metrics_table *table = NULL;
+	const char *arch = perf_env__arch(NULL);
+	struct perf_cpu cpu = pmu ? perf_cpu_map__min(pmu->cpus) : (struct perf_cpu){ -1 };
+	char *cpuid = get_cpuid_allow_env_override(cpu);
+
+	if (cpuid) {
+		if (arch)
+			table = find_core_metrics_table(arch, cpuid);
+		free(cpuid);
+	}
+	if (!table)
+		table = pmu_metrics_table__find();
+	return table;
+}
+
 int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name)
 {
 	pmu->type = type;
@@ -1365,8 +1600,22 @@ int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name)
 		return -ENOMEM;
 
 	pmu->aliases = hashmap__new(aliases__hash, aliases__equal, /*ctx=*/ NULL);
-	if (!pmu->aliases)
+	if (IS_ERR(pmu->aliases)) {
+		pmu->aliases = NULL;
+		return -ENOMEM;
+	}
+
+	pmu->metrics = hashmap__new(metrics__hash, metrics__equal, /*ctx=*/ NULL);
+	if (IS_ERR(pmu->metrics)) {
+		pmu->metrics = NULL;
+		return -ENOMEM;
+	}
+
+	pmu->metricgroups = hashmap__new(metrics__hash, metrics__equal, /*ctx=*/ NULL);
+	if (IS_ERR(pmu->metricgroups)) {
+		pmu->metricgroups = NULL;
 		return -ENOMEM;
+	}
 
 	return 0;
 }
@@ -1443,6 +1692,7 @@ struct perf_pmu *perf_pmu__lookup(struct list_head *pmus, int dirfd, const char
 	pmu->max_precise = pmu_max_precise(dirfd, pmu);
 	pmu->alias_name = pmu_find_alias_name(pmu, dirfd);
 	pmu->events_table = perf_pmu__find_events_table(pmu);
+	pmu->metrics_table = perf_pmu__lookup_metrics_table(pmu);
 	/*
 	 * Load the sys json events/aliases when loading the PMU as each event
 	 * may have a different compat regular expression. We therefore can't
@@ -1454,8 +1704,10 @@ struct perf_pmu *perf_pmu__lookup(struct list_head *pmus, int dirfd, const char
 
 	perf_pmu__arch_init(pmu);
 
-	if (eager_load)
+	if (eager_load) {
 		pmu_aliases_parse_eager(pmu, dirfd);
+		pmu->eager_sysfs_loaded = true;
+	}
 
 	return pmu;
 }
@@ -1468,19 +1720,16 @@ struct perf_pmu *perf_pmu__create_placeholder_core_pmu(struct list_head *core_pm
 	if (!pmu)
 		return NULL;
 
-	pmu->name = strdup("cpu");
-	if (!pmu->name) {
-		free(pmu);
+	if (perf_pmu__init(pmu, PERF_TYPE_RAW, "cpu") != 0) {
+		perf_pmu__delete(pmu);
 		return NULL;
 	}
 
 	pmu->is_core = true;
-	pmu->type = PERF_TYPE_RAW;
 	pmu->cpus = cpu_map__online();
+	pmu->events_table = perf_pmu__find_events_table(pmu);
+	pmu->metrics_table = perf_pmu__lookup_metrics_table(pmu);
 
-	INIT_LIST_HEAD(&pmu->format);
-	pmu->aliases = hashmap__new(aliases__hash, aliases__equal, /*ctx=*/ NULL);
-	INIT_LIST_HEAD(&pmu->caps);
 	list_add_tail(&pmu->list, core_pmus);
 	return pmu;
 }
@@ -2957,6 +3206,8 @@ void perf_pmu__delete(struct perf_pmu *pmu)
 
 	perf_pmu__del_formats(&pmu->format);
 	perf_pmu__del_aliases(pmu);
+	perf_pmu__del_metrics(pmu);
+	perf_pmu__del_metricgroups(pmu);
 	perf_pmu__del_caps(pmu);
 
 	perf_cpu_map__put(pmu->cpus);
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 2c8916ad073e..2587279fa0ce 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -148,6 +148,18 @@ struct perf_pmu {
 	 * @events_table: The events table for json events in pmu-events.c.
 	 */
 	const struct pmu_events_table *events_table;
+	/**
+	 * @metrics: Hashmap of struct perf_pmu_metric resolved across layers.
+	 */
+	struct hashmap *metrics;
+	/**
+	 * @metricgroups: Hashmap of struct perf_pmu_metricgroup descriptions.
+	 */
+	struct hashmap *metricgroups;
+	/**
+	 * @metrics_table: The metrics table for json metrics in pmu-events.c.
+	 */
+	const struct pmu_metrics_table *metrics_table;
 	/** @sysfs_aliases: Number of sysfs aliases loaded. */
 	uint32_t sysfs_aliases;
 	/** @cpu_json_aliases: Number of json event aliases loaded specific to the CPUID. */
@@ -166,6 +178,12 @@ struct perf_pmu {
 	 * been added?
 	 */
 	bool cpu_aliases_added;
+	/** @aliases_loaded: Have all layered event aliases been enumerated? */
+	bool aliases_loaded;
+	/** @metrics_loaded: Have all layered metrics been enumerated? */
+	bool metrics_loaded;
+	/** @eager_sysfs_loaded: Were sysfs events eagerly loaded from a custom dirfd? */
+	bool eager_sysfs_loaded;
 	/** @caps_initialized: Has the list caps been initialized? */
 	bool caps_initialized;
 	/** @nr_caps: The length of the list caps. */
-- 
2.56.1.915.g69d5ec7298-goog

