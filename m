Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618117;
	b=i0x7FclXHsP8V3leO3tgkjqPyNSJOvb3VV2dPG/dUjlOkL7H/M+LPaFulUgPF5m43Wq+
	 VsZRBTvA6OGzs/vYr+/2Eet4OFlPr+/SvjZcBU1JAC+Gk9VJbiMVB6BXXvsQvkQ67ZNvJ
	 l9p8bC3yC8cPk5IutP9eSYgnjfGLwQekNbz1kaQnAapZKhTzb2G8WI3hguAAbThbb6RHX
	 y/mTMvYsGsM86oFBiw9OQfZPoVV2+ClAwKvkYaMRGRsXGTO8fX/8LtPJdZYfpK2+RWaY9
	 cN8Y1262E9o6I649tJ/h2bB1C9c4ChUrL8VfZxRc8FHxVRYxy+KRcv1DT/rv9wp/Myw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=A57M181pNYpTU1YXGOIK1dRUxlucRetajq2OwBkq7rY=;
	b=oxc/ycCDoFDdEXAKT1hBlewn+ae8QNw8iuFBuOMo/0U36JMqGJACdgFEw7IRbAibBnoh
	 ybkoJ+8MkxzRbGG7ZpPuYt60/8H7VXXce3fUhhR6RzrDlBIfDF7R9UJ9cQ/RRs9gs7otc
	 X/ub9+LbwG8NCr8gHnll124Z3KXiPF1/8A97bgBtLc7nlblcmbkVLOa0N17tBzrgZ3sU7
	 n9zsP1kIc2IY4e1qdRzDP0vtLPDzJCaliA9BodPODxWULy2rkIjUZBbxwMgdfJUnebSk8
	 9NJ7zRn2IU1wIhooewmxICCcoMbhmUoIV0Lvr8p+/XhrvE6ZpyKzv4+TOGJZZy6MllQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cSMd7bIJ;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F069606A322
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F069606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cSMd7bIJ
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-860e65f42a5so3763036a34.3
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618116; x=1797222916; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A57M181pNYpTU1YXGOIK1dRUxlucRetajq2OwBkq7rY=;
        b=cSMd7bIJLQ5n5uLhFLfd6g8LV3X493diZ0GPXnJqiUlKMDj0u0z4uEjW7EfcfISMwP
         7jDQsTLZmnAHN5rPXkDwcnDLxr3HVSWxthxYWJ4TF/snNIiks3hnAtAIGWtAFZRW0hEM
         PJMfdvA/cLz8ep/P0PydWfvcdJymYdX2gNDScx8pK8kUCvlwjSKkQmi/WYYxnYOgKMxW
         PZTaWZ4e48NynQvytKGsWsvoqZTye/ijrQAJ+CO15k21iKrTFAbvJy1QNKb2lLRrWHdo
         Ds4ab8tB5xNZx8o7Z7X9qtBLHNqpgtRSDIHc3e17SBkKwlpWKggK0aPqD1NuWMko3I+9
         Dgmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618116; x=1797222916;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A57M181pNYpTU1YXGOIK1dRUxlucRetajq2OwBkq7rY=;
        b=GB/6BG53uvgwOKdHSJ76LjJcilQU64q1grV+8dPnyrNLj6WxeW509VyJ3Z8FoHBoFi
         2ZWQ+TNOEVdEQyr7K+qvjKtBfvW9QLZRYs+EinK01qHse4mkLhgmfg4GWqAx5FiZunSL
         VS7ByfTXujWheXSV05XHWICqzokH7PgP/V3YFIG6qNyZtGVPqfq56fguD2UK7t6nCK7Z
         RGKkEgMNMC5JyQJCwNlJNN3m3pXqFkbmBdQeZHtsG5ymQAFd9Qwd0a7B5ssq255QLWnE
         Cl8asBvrfHH0lgwzZvujkke4a/x0UOCrLrDS/c1fyE8oLwdaJ+hOCiUE9cM+aF4tSODy
         J13A==
X-Gm-Message-State: APuU4Z9R3/waa0uzs/7/KmQm14OTLa3RfX00xqOEvWEQNO3dphOpk7jL
	Jr+uPiZUArUjHjdpVaZMvYJy0fKkGFSv2C8seY+KbNK+QrPpqJI0hk1tVsHrP9v9tj5RtA4p0rR
	CHljf9KfBrg==
X-Received: from oajo34-n2.prod.google.com ([2002:a05:6870:42a2:20b0:4b0:22af:a8bf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:b90:b0:4a7:4c93:75a1
 with SMTP id 586e51a60fabf-4e3d85a3801mr7275627fac.62.1796618116037; Sun, 06
 Dec 2026 20:35:16 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:12 -0800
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
Message-ID: <20261207043316.1158103-30-irogers@google.com>
Subject: [PATCH v4 29/32] perf metricgroup: Add metricgroup__add_recorded_metrics()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add metricgroup__add_matching_metric_groups() and
metricgroup__add_recorded_metrics() to parse metrics or metricgroups
requested on a recorded perf stat command line (or the Default
metricgroups when no events or metrics were explicitly specified) and
match them against the recorded events in the evlist.

When reporting commands such as 'perf stat report' or 'perf script'
inspect a perf.data file recorded by 'perf stat record', this allows
reconstructing the exact metrics requested at record time (including -M,
--transaction, --smi-cost, --topdown, -d, --cputype, and --pmu-filter)
or optionally adding all matching JSON metrics when --all-metrics is
enabled.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/metricgroup.c | 568 +++++++++++++++++++++++++++++++++-
 tools/perf/util/metricgroup.h |  62 ++++
 2 files changed, 617 insertions(+), 13 deletions(-)

diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
index bc4edadac7d1..5293e724e7a7 100644
--- a/tools/perf/util/metricgroup.c
+++ b/tools/perf/util/metricgroup.c
@@ -23,6 +23,7 @@
 #include "expr.h"
 #include "rblist.h"
 #include <stdint.h>
+#include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
 #include <strings.h>
@@ -1916,25 +1917,38 @@ static bool metric_events__contains(struct rblist *metric_events, const struct m
 	return false;
 }
 
+static void evsel_matcher__mark_default(struct evsel_matcher *matcher, struct evsel *metric_evsel)
+{
+	struct counter_key key;
+	bool fake = metric_evsel->pmu && perf_pmu__is_fake(metric_evsel->pmu);
+
+	evsel_matcher__key(matcher, metric_evsel, &key);
+	for (size_t i = 0; i < matcher->nr_entries; i++) {
+		struct evsel_matcher_entry *entry = &matcher->entries[i];
+		struct evsel *pos = entry->evsel;
+
+		if (!counter_key__equal(&key, &entry->key, matcher->mode))
+			continue;
+		if ((key.formatless_config || entry->key.formatless_config) &&
+		    !evsel_base_names_match(metric_evsel, pos))
+			continue;
+		if ((fake || (pos->pmu && perf_pmu__is_fake(pos->pmu))) &&
+		    !evsel__shares_metric_id(metric_evsel, pos))
+			continue;
+		pos->default_metricgroup = true;
+		if (metric_evsel->default_show_events)
+			pos->default_show_events = true;
+	}
+	counter_key__exit(&key);
+}
+
 static int add_matching_metric_evlist(struct find_matching_metrics_args *args,
 				      struct evlist *metric_evlist,
 				      bool default_metricgroup)
 {
 	struct evlist *data_evlist = args->evlist;
 	struct evsel *metric_evsel;
-
-	if (default_metricgroup) {
-		evlist__for_each_entry(metric_evlist, metric_evsel) {
-			if (metric_evsel->default_show_events) {
-				struct evsel *data_evsel =
-					evsel_matcher__find(&args->matcher, metric_evsel,
-							    /*leader=*/NULL);
-
-				if (data_evsel)
-					data_evsel->default_show_events = true;
-			}
-		}
-	}
+	bool any_matched = false;
 
 	/*
 	 * Metric expressions are associated with a metric leader event and
@@ -1977,6 +1991,7 @@ static int add_matching_metric_evlist(struct find_matching_metrics_args *args,
 								 pos->pmu, data_evsel);
 				if (!copy)
 					continue;
+				any_matched = true;
 				if (metric_events__contains(evlist__metric_events(data_evlist),
 							    copy)) {
 					metric_expr__delete(copy);
@@ -1997,6 +2012,17 @@ static int add_matching_metric_evlist(struct find_matching_metrics_args *args,
 			}
 		}
 	}
+
+	if (default_metricgroup && any_matched) {
+		/*
+		 * Mark all recorded events counting the same thing as a Default
+		 * metric event, including duplicates across groups, so
+		 * perf_stat__skip_metric_event() hides unused duplicates while
+		 * leaving unrelated events visible.
+		 */
+		evlist__for_each_entry(metric_evlist, metric_evsel)
+			evsel_matcher__mark_default(&args->matcher, metric_evsel);
+	}
 	return 0;
 }
 
@@ -2176,6 +2202,522 @@ int metricgroup__add_matching_metrics(struct evlist *evlist, bool system_wide)
 	return ret;
 }
 
+int metricgroup__add_matching_metric_groups(struct evlist *evlist,
+					    const char *pmu,
+					    bool cputype_filter,
+					    const char *str,
+					    bool metric_no_group,
+					    bool metric_no_merge,
+					    bool metric_no_threshold,
+					    bool system_wide,
+					    bool default_metricgroup)
+{
+	struct find_matching_metrics_args args;
+	struct evlist *metric_evlist = NULL;
+	int ret;
+
+	ret = find_matching_metrics_args__init(&args, evlist, system_wide,
+					       /*match_grouping=*/!metric_no_group);
+	if (ret)
+		goto out;
+
+	metric_evlist = evlist__new();
+	if (!metric_evlist) {
+		ret = -ENOMEM;
+		goto out;
+	}
+	evlist__set_session(metric_evlist, evlist__session(evlist));
+	evlist__set_env(metric_evlist, evlist__env(evlist));
+
+	ret = metricgroup__parse_groups(metric_evlist,
+					pmu ?: "all",
+					cputype_filter,
+					str,
+					metric_no_group,
+					metric_no_merge,
+					metric_no_threshold,
+					/*user_requested_cpu_list=*/NULL,
+					system_wide,
+					/*hardware_aware_grouping=*/false);
+	if (!ret) {
+		ret = add_matching_metric_evlist(&args, metric_evlist,
+						 default_metricgroup);
+	}
+
+out:
+	evlist__put(metric_evlist);
+	find_matching_metrics_args__exit(&args);
+	return ret;
+}
+
+enum recorded_stat_opt {
+	REC_STAT_OPT_IGNORE,
+	REC_STAT_OPT_METRICS,
+	REC_STAT_OPT_TRANSACTION,
+	REC_STAT_OPT_SMI_COST,
+	REC_STAT_OPT_TOPDOWN,
+	REC_STAT_OPT_TD_LEVEL,
+	REC_STAT_OPT_DETAILED,
+	REC_STAT_OPT_NULL,
+	REC_STAT_OPT_JSON_OUTPUT,
+	REC_STAT_OPT_FIELD_SEPARATOR,
+	REC_STAT_OPT_METRIC_ONLY,
+	REC_STAT_OPT_METRIC_NO_GROUP,
+	REC_STAT_OPT_METRIC_NO_MERGE,
+	REC_STAT_OPT_METRIC_NO_THRESHOLD,
+	REC_STAT_OPT_CPUTYPE,
+	REC_STAT_OPT_PMU_FILTER,
+	REC_STAT_OPT_EVENT,
+	REC_STAT_OPT_IOSTAT,
+};
+
+struct recorded_stat_long_opt {
+	const char *name;
+	enum recorded_stat_opt id;
+	bool takes_arg;
+	bool no_neg;
+};
+
+/*
+ * Mirrors stat_options[] in builtin-stat.c so HEADER_CMDLINE scanning accepts
+ * unambiguous long-option prefix abbreviations and --no-* negations matching
+ * parse_options() without calling exit() on untrusted perf.data input.
+ */
+static const struct recorded_stat_long_opt recorded_stat_long_opts[] = {
+	{ "transaction",         REC_STAT_OPT_TRANSACTION,         false, false },
+	{ "event",               REC_STAT_OPT_EVENT,               true,  true  },
+	{ "filter",              REC_STAT_OPT_IGNORE,              true,  false },
+	{ "no-inherit",          REC_STAT_OPT_IGNORE,              false, false },
+	{ "pid",                 REC_STAT_OPT_IGNORE,              true,  false },
+	{ "tid",                 REC_STAT_OPT_IGNORE,              true,  false },
+	{ "bpf-prog",            REC_STAT_OPT_IGNORE,              true,  false },
+	{ "bpf-counters",        REC_STAT_OPT_IGNORE,              false, false },
+	{ "bpf-attr-map",        REC_STAT_OPT_IGNORE,              true,  false },
+	{ "all-cpus",            REC_STAT_OPT_IGNORE,              false, false },
+	{ "scale",               REC_STAT_OPT_IGNORE,              false, false },
+	{ "verbose",             REC_STAT_OPT_IGNORE,              false, false },
+	{ "repeat",              REC_STAT_OPT_IGNORE,              true,  false },
+	{ "table",               REC_STAT_OPT_IGNORE,              false, false },
+	{ "null",                REC_STAT_OPT_NULL,                false, false },
+	{ "hide-zero-events",    REC_STAT_OPT_IGNORE,              false, false },
+	{ "detailed",            REC_STAT_OPT_DETAILED,            false, false },
+	{ "sync",                REC_STAT_OPT_IGNORE,              false, false },
+	{ "big-num",             REC_STAT_OPT_IGNORE,              false, false },
+	{ "cpu",                 REC_STAT_OPT_IGNORE,              true,  false },
+	{ "no-aggr",             REC_STAT_OPT_IGNORE,              false, false },
+	{ "no-merge",            REC_STAT_OPT_IGNORE,              false, false },
+	{ "hybrid-merge",        REC_STAT_OPT_IGNORE,              false, false },
+	{ "field-separator",     REC_STAT_OPT_FIELD_SEPARATOR,     true,  false },
+	{ "json-output",         REC_STAT_OPT_JSON_OUTPUT,         false, false },
+	{ "cgroup",              REC_STAT_OPT_IGNORE,              true,  true  },
+	{ "for-each-cgroup",     REC_STAT_OPT_IGNORE,              true,  false },
+	{ "output",              REC_STAT_OPT_IGNORE,              true,  false },
+	{ "append",              REC_STAT_OPT_IGNORE,              false, false },
+	{ "log-fd",              REC_STAT_OPT_IGNORE,              true,  false },
+	{ "pre",                 REC_STAT_OPT_IGNORE,              true,  false },
+	{ "post",                REC_STAT_OPT_IGNORE,              true,  false },
+	{ "interval-print",      REC_STAT_OPT_IGNORE,              true,  false },
+	{ "interval-count",      REC_STAT_OPT_IGNORE,              true,  false },
+	{ "interval-clear",      REC_STAT_OPT_IGNORE,              false, false },
+	{ "timeout",             REC_STAT_OPT_IGNORE,              true,  false },
+	{ "per-socket",          REC_STAT_OPT_IGNORE,              false, false },
+	{ "per-die",             REC_STAT_OPT_IGNORE,              false, false },
+	{ "per-cluster",         REC_STAT_OPT_IGNORE,              false, false },
+	{ "per-cache",           REC_STAT_OPT_IGNORE,              false, false },
+	{ "per-core",            REC_STAT_OPT_IGNORE,              false, false },
+	{ "per-thread",          REC_STAT_OPT_IGNORE,              false, false },
+	{ "per-node",            REC_STAT_OPT_IGNORE,              false, false },
+	{ "delay",               REC_STAT_OPT_IGNORE,              true,  false },
+	{ "metric-only",         REC_STAT_OPT_METRIC_ONLY,         false, false },
+	{ "metric-no-group",     REC_STAT_OPT_METRIC_NO_GROUP,     false, false },
+	{ "metric-no-merge",     REC_STAT_OPT_METRIC_NO_MERGE,     false, false },
+	{ "metric-no-threshold", REC_STAT_OPT_METRIC_NO_THRESHOLD, false, false },
+	{ "topdown",             REC_STAT_OPT_TOPDOWN,             false, false },
+	{ "record-tpebs",        REC_STAT_OPT_IGNORE,              false, false },
+	{ "tpebs-mode",          REC_STAT_OPT_IGNORE,              true,  false },
+	{ "td-level",            REC_STAT_OPT_TD_LEVEL,            true,  false },
+	{ "smi-cost",            REC_STAT_OPT_SMI_COST,            false, false },
+	{ "metrics",             REC_STAT_OPT_METRICS,             true,  true  },
+	{ "all-metrics",         REC_STAT_OPT_IGNORE,              false, false },
+	{ "all-kernel",          REC_STAT_OPT_IGNORE,              false, false },
+	{ "all-user",            REC_STAT_OPT_IGNORE,              false, false },
+	{ "percore-show-thread", REC_STAT_OPT_IGNORE,              false, false },
+	{ "summary",             REC_STAT_OPT_IGNORE,              false, false },
+	{ "no-csv-summary",      REC_STAT_OPT_IGNORE,              false, false },
+	{ "quiet",               REC_STAT_OPT_IGNORE,              false, false },
+	{ "affinity",            REC_STAT_OPT_IGNORE,              false, false },
+	{ "cputype",             REC_STAT_OPT_CPUTYPE,             true,  false },
+	{ "pmu-filter",          REC_STAT_OPT_PMU_FILTER,          true,  false },
+	{ "pfm-events",          REC_STAT_OPT_EVENT,               true,  false },
+	{ "control",             REC_STAT_OPT_IGNORE,              true,  false },
+	{ "iostat",              REC_STAT_OPT_IOSTAT,              false, false },
+};
+
+static const struct recorded_stat_long_opt *
+match_recorded_stat_long_opt(const char *arg, const char **opt_val, bool *unset)
+{
+	const char *opt_name = arg + 2;
+	const char *eq = strchr(opt_name, '=');
+	size_t name_len = eq ? (size_t)(eq - opt_name) : strlen(opt_name);
+	const struct recorded_stat_long_opt *abbrev = NULL;
+	bool abbrev_unset = false;
+	bool ambiguous = false;
+
+	*opt_val = eq ? eq + 1 : NULL;
+	*unset = false;
+
+	if (!name_len)
+		return NULL;
+
+	for (size_t i = 0; i < ARRAY_SIZE(recorded_stat_long_opts); i++) {
+		const struct recorded_stat_long_opt *opt = &recorded_stat_long_opts[i];
+		size_t long_len = strlen(opt->name);
+
+		if (long_len == name_len && !strncmp(opt->name, opt_name, name_len))
+			return opt;
+
+		if (!eq && !opt->no_neg && strstarts(opt->name, "no-")) {
+			const char *pos = opt->name + 3;
+			size_t pos_len = long_len - 3;
+
+			if (pos_len == name_len && !strncmp(pos, opt_name, name_len)) {
+				*unset = true;
+				return opt;
+			}
+			if (name_len < pos_len && !strncmp(pos, opt_name, name_len)) {
+				if (abbrev)
+					ambiguous = true;
+				abbrev = opt;
+				abbrev_unset = true;
+				continue;
+			}
+		}
+
+		if (name_len < long_len && !strncmp(opt->name, opt_name, name_len)) {
+			if (abbrev)
+				ambiguous = true;
+			abbrev = opt;
+			abbrev_unset = false;
+			continue;
+		}
+
+		if (!eq && !opt->no_neg && name_len > 3 && !strncmp(opt_name, "no-", 3)) {
+			const char *neg_name = opt_name + 3;
+			size_t neg_len = name_len - 3;
+
+			if (long_len == neg_len && !strncmp(opt->name, neg_name, neg_len)) {
+				*unset = true;
+				return opt;
+			}
+			if (neg_len < long_len && !strncmp(opt->name, neg_name, neg_len)) {
+				if (abbrev)
+					ambiguous = true;
+				abbrev = opt;
+				abbrev_unset = true;
+			}
+		}
+	}
+
+	if (ambiguous || !abbrev)
+		return NULL;
+
+	*unset = abbrev_unset;
+	return abbrev;
+}
+
+static void append_recorded_metric_str(struct strbuf *rec_metrics, const char *m_arg)
+{
+	if (!m_arg || !m_arg[0])
+		return;
+	if (rec_metrics->len)
+		strbuf_addch(rec_metrics, ',');
+	strbuf_addstr(rec_metrics, m_arg);
+}
+
+void metricgroup__add_recorded_metrics(struct evlist *evlist,
+				       const char *metrics,
+				       const char *pmu_filter,
+				       bool cputype_filter,
+				       bool metric_no_group,
+				       bool metric_no_merge,
+				       bool metric_no_threshold,
+				       bool all_metrics,
+				       bool system_wide,
+				       bool default_metricgroup,
+				       bool *metric_only)
+{
+	struct perf_env *env = evlist__env(evlist) ?: host_env();
+	struct perf_pmus *pmus = perf_env__pmus(env);
+	const char **argv = env->cmdline_argv;
+	int argc = env->nr_cmdline;
+	struct strbuf rec_metrics = STRBUF_INIT;
+	const char *rec_pmu_filter = NULL;
+	bool rec_cputype_filter = false;
+	bool rec_transaction = false, rec_smi = false, rec_topdown = false;
+	bool rec_null = false, has_events = false, had_rec_metrics = false;
+	bool rec_metric_only = false, rec_force_metric_only = false;
+	bool rec_csv = false, rec_json = false;
+	bool rec_no_group = metric_no_group;
+	bool rec_no_merge = metric_no_merge;
+	bool rec_no_threshold = metric_no_threshold;
+	bool seen_record = false;
+	unsigned int rec_td_level = 0;
+	int rec_detailed = 0;
+
+	if (metrics) {
+		metricgroup__add_matching_metric_groups(evlist, pmu_filter,
+							cputype_filter, metrics,
+							metric_no_group,
+							metric_no_merge,
+							metric_no_threshold,
+							system_wide,
+							/*default_metricgroup=*/false);
+		if (all_metrics)
+			metricgroup__add_matching_metrics(evlist, system_wide);
+		return;
+	}
+
+	if (!argv || argc < 2 || strcmp(argv[1], "stat")) {
+		if (all_metrics)
+			metricgroup__add_matching_metrics(evlist, system_wide);
+		return;
+	}
+
+	/*
+	 * Scan recorded HEADER_CMDLINE directly rather than calling
+	 * parse_options(), which calls exit() on unknown or invalid options
+	 * from other perf versions or untrusted perf.data files.
+	 */
+	for (int i = 2; i < argc && argv[i]; i++) {
+		const struct recorded_stat_long_opt *opt;
+		const char *arg = argv[i];
+		const char *opt_val = NULL;
+		bool unset = false;
+
+		if (!strcmp(arg, "--"))
+			break;
+
+		if (arg[0] != '-') {
+			if (!seen_record && strlen(arg) > 2 && strstarts("record", arg)) {
+				seen_record = true;
+				continue;
+			}
+			break;
+		}
+
+		if (arg[1] != '-') {
+			for (const char *p = arg + 1; *p; p++) {
+				if (*p == 'd') {
+					rec_detailed++;
+				} else if (*p == 'T') {
+					rec_transaction = true;
+				} else if (*p == 'n') {
+					rec_null = true;
+				} else if (*p == 'j') {
+					rec_json = true;
+				} else if (*p == 'x') {
+					rec_csv = true;
+					if (!p[1])
+						i++;
+					break;
+				} else if (*p == 'e') {
+					has_events = true;
+					if (!p[1])
+						i++;
+					break;
+				} else if (*p == 'M') {
+					const char *m_arg = p[1] ? p + 1 : NULL;
+
+					if (!m_arg && i + 1 < argc)
+						m_arg = argv[++i];
+					append_recorded_metric_str(&rec_metrics, m_arg);
+					break;
+				} else if (strchr("ptbrCGoID", *p)) {
+					if (!p[1])
+						i++;
+					break;
+				}
+			}
+			continue;
+		}
+
+		opt = match_recorded_stat_long_opt(arg, &opt_val, &unset);
+		if (!opt)
+			continue;
+
+		if (opt->takes_arg && !unset && !opt_val && i + 1 < argc)
+			opt_val = argv[++i];
+
+		switch (opt->id) {
+		case REC_STAT_OPT_METRICS:
+			append_recorded_metric_str(&rec_metrics, opt_val);
+			break;
+		case REC_STAT_OPT_TRANSACTION:
+			rec_transaction = !unset;
+			break;
+		case REC_STAT_OPT_SMI_COST:
+			rec_smi = !unset;
+			break;
+		case REC_STAT_OPT_TOPDOWN:
+			rec_topdown = !unset;
+			break;
+		case REC_STAT_OPT_TD_LEVEL:
+			if (unset) {
+				rec_td_level = 0;
+			} else if (opt_val && isdigit((unsigned char)*opt_val)) {
+				char *endptr = NULL;
+				unsigned long val;
+
+				errno = 0;
+				val = strtoul(opt_val, &endptr, 10);
+				if (!errno && endptr && *endptr == '\0' && val <= 9)
+					rec_td_level = (unsigned int)val;
+			}
+			break;
+		case REC_STAT_OPT_DETAILED:
+			rec_detailed = unset ? 0 : rec_detailed + 1;
+			break;
+		case REC_STAT_OPT_NULL:
+			rec_null = !unset;
+			break;
+		case REC_STAT_OPT_JSON_OUTPUT:
+			rec_json = !unset;
+			break;
+		case REC_STAT_OPT_FIELD_SEPARATOR:
+			rec_csv = !unset;
+			break;
+		case REC_STAT_OPT_METRIC_ONLY:
+			rec_metric_only = !unset;
+			rec_force_metric_only = true;
+			break;
+		case REC_STAT_OPT_METRIC_NO_GROUP:
+			rec_no_group = !unset;
+			break;
+		case REC_STAT_OPT_METRIC_NO_MERGE:
+			rec_no_merge = !unset;
+			break;
+		case REC_STAT_OPT_METRIC_NO_THRESHOLD:
+			rec_no_threshold = !unset;
+			break;
+		case REC_STAT_OPT_CPUTYPE:
+			if (!unset && opt_val) {
+				const struct perf_pmu *pmu =
+					perf_pmus__pmu_for_pmu_filter(pmus, opt_val);
+
+				rec_pmu_filter = pmu ? pmu->name : opt_val;
+				rec_cputype_filter = true;
+			}
+			break;
+		case REC_STAT_OPT_PMU_FILTER:
+			if (!unset) {
+				rec_pmu_filter = opt_val;
+				rec_cputype_filter = false;
+			}
+			break;
+		case REC_STAT_OPT_EVENT:
+		case REC_STAT_OPT_IOSTAT:
+			if (!unset)
+				has_events = true;
+			break;
+		case REC_STAT_OPT_IGNORE:
+		default:
+			break;
+		}
+	}
+
+	if (!pmu_filter && rec_pmu_filter) {
+		pmu_filter = rec_pmu_filter;
+		cputype_filter = rec_cputype_filter;
+	}
+
+	if (rec_force_metric_only && metric_only)
+		*metric_only = rec_metric_only;
+
+	if (rec_csv || (rec_metric_only && rec_json))
+		rec_no_threshold = true;
+
+	if (rec_metrics.len) {
+		had_rec_metrics = true;
+		metricgroup__add_matching_metric_groups(evlist, pmu_filter,
+							cputype_filter, rec_metrics.buf,
+							rec_no_group, rec_no_merge,
+							rec_no_threshold, system_wide,
+							/*default_metricgroup=*/false);
+	}
+	strbuf_release(&rec_metrics);
+
+	if (rec_null)
+		goto out_all_metrics;
+
+	if (rec_transaction) {
+		if (!all_metrics) {
+			metricgroup__add_matching_metric_groups(evlist, pmu_filter,
+								cputype_filter, "transaction",
+								rec_no_group, rec_no_merge,
+								rec_no_threshold, system_wide,
+								/*default_metricgroup=*/false);
+		}
+	} else if (rec_smi) {
+		if (metric_only && !rec_force_metric_only && !all_metrics)
+			*metric_only = true;
+		if (!all_metrics) {
+			metricgroup__add_matching_metric_groups(evlist, pmu_filter,
+								cputype_filter, "smi",
+								rec_no_group, rec_no_merge,
+								rec_no_threshold, system_wide,
+								/*default_metricgroup=*/false);
+		}
+	} else if (rec_topdown) {
+		char str[] = "TopdownL1";
+
+		if (metric_only && !rec_force_metric_only && !all_metrics)
+			*metric_only = true;
+		if (!rec_td_level || rec_td_level > 9)
+			rec_td_level = 1;
+		str[8] = rec_td_level + '0';
+		if (!all_metrics) {
+			metricgroup__add_matching_metric_groups(evlist, pmu_filter,
+								cputype_filter, str,
+								/*metric_no_group=*/false,
+								/*metric_no_merge=*/false,
+								/*metric_no_threshold=*/true,
+								system_wide,
+								/*default_metricgroup=*/false);
+		}
+	} else if (!has_events && !had_rec_metrics) {
+		static const char * const default_names[] = {
+			"Default", "Default2", "Default3", "Default4",
+		};
+		struct evsel *evsel;
+
+		if (default_metricgroup) {
+			evlist__for_each_entry(evlist, evsel) {
+				if (!evsel__match(evsel, HARDWARE, HW_CPU_CYCLES))
+					evsel->skippable = true;
+			}
+		}
+		for (size_t i = 0; !all_metrics && i < ARRAY_SIZE(default_names); i++) {
+			if ((int)i > rec_detailed)
+				break;
+			if (!metricgroup__has_metric_or_groups(pmus, pmu_filter ?: "all",
+							       default_names[i]))
+				continue;
+			metricgroup__add_matching_metric_groups(evlist, pmu_filter,
+								cputype_filter,
+								default_names[i],
+								/*metric_no_group=*/false,
+								/*metric_no_merge=*/false,
+								/*metric_no_threshold=*/true,
+								system_wide,
+								default_metricgroup);
+		}
+	}
+
+out_all_metrics:
+	if (all_metrics)
+		metricgroup__add_matching_metrics(evlist, system_wide);
+}
+
 static int append_metric_id_cb(const char *metric_id, void *data)
 {
 	struct strbuf *sb = data;
diff --git a/tools/perf/util/metricgroup.h b/tools/perf/util/metricgroup.h
index 25398eafd6e2..20fb4ee3cacc 100644
--- a/tools/perf/util/metricgroup.h
+++ b/tools/perf/util/metricgroup.h
@@ -112,6 +112,68 @@ int metricgroup__for_each_metric(struct perf_pmus *pmus, const struct pmu_metric
  * Return: 0 on success or a negative error code.
  */
 int metricgroup__add_matching_metrics(struct evlist *evlist, bool system_wide);
+/**
+ * metricgroup__add_matching_metric_groups() - Parse @str and attach metrics
+ *                                             whose events match @evlist.
+ * @evlist: The recorded evlist to attach matching metric expressions to.
+ * @pmu: PMU filter name or "all".
+ * @cputype_filter: Was @pmu specified via --cputype?
+ * @str: Metric or metricgroup names to parse.
+ * @metric_no_group: Do not group metric events.
+ * @metric_no_merge: Do not merge shared metric events.
+ * @metric_no_threshold: Ignore metric threshold expressions.
+ * @system_wide: Were the events recorded system-wide?
+ * @default_metricgroup: Mark matched events with Default metricgroup display flags.
+ *
+ * Return: 0 on success or a negative error code.
+ */
+int metricgroup__add_matching_metric_groups(struct evlist *evlist,
+					    const char *pmu,
+					    bool cputype_filter,
+					    const char *str,
+					    bool metric_no_group,
+					    bool metric_no_merge,
+					    bool metric_no_threshold,
+					    bool system_wide,
+					    bool default_metricgroup);
+/**
+ * metricgroup__add_recorded_metrics() - Add metrics for a recorded perf.data
+ *                                       evlist.
+ * @evlist: The recorded evlist to attach metrics to.
+ * @metrics: Explicit metric names requested by the reporting command, or NULL
+ *           to inspect the recorded perf stat command line in perf_env.
+ * @pmu_filter: Optional PMU filter string.
+ * @cputype_filter: Was @pmu_filter specified via --cputype?
+ * @metric_no_group: Default metric_no_group setting.
+ * @metric_no_merge: Default metric_no_merge setting.
+ * @metric_no_threshold: Default metric_no_threshold setting.
+ * @all_metrics: Also add all JSON metrics whose events match @evlist.
+ * @system_wide: Were the events recorded system-wide?
+ * @default_metricgroup: Enable Default metricgroup header/skip display flags.
+ * @metric_only: Optional pointer updated if the recorded command line forced
+ *               --metric-only or --no-metric-only.
+ */
+void metricgroup__add_recorded_metrics(struct evlist *evlist,
+				       const char *metrics,
+				       const char *pmu_filter,
+				       bool cputype_filter,
+				       bool metric_no_group,
+				       bool metric_no_merge,
+				       bool metric_no_threshold,
+				       bool all_metrics,
+				       bool system_wide,
+				       bool default_metricgroup,
+				       bool *metric_only);
+/**
+ * metricgroup__has_metric_or_groups() - Check if a metric or metricgroup
+ *                                       named @metric_or_groups exists.
+ * @pmus: The PMUs to search.
+ * @pmu: PMU filter name or "all".
+ * @metric_or_groups: A metric or metricgroup name.
+ *
+ * Return: true if a metric on @pmu is named @metric_or_groups or is in the
+ * metricgroup @metric_or_groups.
+ */
 bool metricgroup__has_metric_or_groups(struct perf_pmus *pmus, const char *pmu,
 				       const char *metric_or_groups);
 unsigned int metricgroups__topdown_max_level(void);
-- 
2.56.1.915.g69d5ec7298-goog

