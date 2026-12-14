Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292096;
	b=5R70dYc2bQbRm/OcCRrAR8RecaW3rzQKA26k+xlkR+lYJcFNCIRO6998pRZ45RmBwAul
	 lFat0jsXP4jszoAI75Sg1r6/SxjGXUPtXqhX7Afm0SDxrHo0mYU2n0PNcv9SHgz36qfPT
	 OvCeJN6QwtKdLi3MrNxKC8fqsAzWrU+2HdG9VCKMlBOGXGOsZctcYWtQQRIYWYjyPsXrR
	 8LCh5dU9Lsro0fbAPEizshtxhAV/WelWFFOM5y20gKIzyjGsazm4dVb3oKVP088VkBfxz
	 RA+etNX1cQnYiesSnLWpH7d5hNLsvAhvyKlag9fcllypmBb8o/KnzSBTuZYpz8N4dMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=j8fkotVCU92LeVg8bZhCmBO7b8Wtzrl4GqXkao0uxCE=;
	b=p39EE7Xi+906npE9ve2iizCPMdFit6IDi2mK7+caMGUL5FS3FH1ZQRBLa6k3etb0jLk8
	 QGgfEVNbR/FHLtVXZ4fnWZThDZAmYqTOvu9jwNshBsTwq07dk/qlB+11XsX1/ln12vLFR
	 7nPJkBGu+SqueU1mmlgHHaveETu+2TXMtSH/5/8genzY6RcHLy8SiOAdOJsSg9yIVnDkf
	 wC/wNMQ39Nnyhg5SNnkMwGWUsncLNl27I2wcvY9zebwot8aFbpVjZeEOmTb+fdjnbLDOJ
	 NtXWUcPDW5DzIHS0vPZYkq2pVmtGqTlMCKY0lPcTfZ7whVG37NI0D1Sz5fBvWfGFQdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IdQ+c9oZ;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA34F606A686
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA34F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IdQ+c9oZ
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso286984eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292095; x=1797896895; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j8fkotVCU92LeVg8bZhCmBO7b8Wtzrl4GqXkao0uxCE=;
        b=IdQ+c9oZDXyeMRa1haalnlQ9g905AjdaDvJmDAaqyiROvxVVmO0JeOlVG3MdMCoj3J
         Ej4CmhYAtXoqUEKTvoV8wfsAT4esqpMu011vMl28g5WLd04XZU6+S+28n0QllL8xBwo4
         q8TLWLlSq07JxJTt3bMokVOKkq+Dz8slDybJyPpCPb2x9oCfStGR+YJLCcPPSQvyvQn4
         rc1+f08aRH5M89nLTT+PUObZyqlTM/evSaYRaqfNdZAbJwQm7B3evxqa+HFC7CVLDDHg
         PaldwCOwRbXnth9QaXYppwKrwro8UB1E/q3qdBXXTHVYd/eWdQEkcxN4DcmdtxifX2Ed
         y9NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292095; x=1797896895;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j8fkotVCU92LeVg8bZhCmBO7b8Wtzrl4GqXkao0uxCE=;
        b=ZsSHTrQlolYQG1zPZRGB9s4UcU1l7lroN3y3eVCEiq08ZW2h/5juEZp4efl5QA67D5
         vie2EpVyZnozspUXvp/K2UaTK7nVqTH2DNO/tuAz3299Fkp9kBdYp+f+8IVcp+5Nbi7z
         o1EPHhEY7PI3WHlAiqliAe4gGhuJhA1WebOLTu7gZr1m2Z7tuch4uIJ8kFxdh0LCTkU2
         hVKDc6aga0RDjplyNLZ8Ksm8fanOWxgy5Vj3waQgzb47fBYlTEgkT/ItGmI47G6PoqyH
         rKA71hLyLBT/RmbEqXMBlZI813T23aHK3oOJD8xc37QQf/7M+DZ1mf/sGRugZa8w+8Ba
         1j2A==
X-Forwarded-Encrypted: i=1; AL+hErHnrIRsbRX3BbKQqDWU1Q289PFsgysHt2WJP0fYOCyTjIWftOswuuyCxirxxR3wYxVJX1TVXuMuHFZd/DCNUOyz@vger.kernel.org
X-Gm-Message-State: AB4q+uHNntVUlS4DO5B8uFzti/CgEOUWe8NaqZ1SG3Q3mwwm3RFpC7wr
	cRoMgWIeBms0TasylJaH4h6qBNgHyb5hxkDlCo54KU9s2gNS7NQ3LQ8dBVghj3YmaxrzX1ETV5W
	qCWb2NSrsSw==
X-Received: from dlbbo35.prod.google.com ([2002:a05:7022:43a3:b0:1b5:b49b:ce13])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8b85:b0:389:ef33:6483
 with SMTP id 5a478bee46e88-38a40b215fbmr389213eec.26.1797292094533; Mon, 14
 Dec 2026 15:48:14 -0800 (PST)
Date: Mon, 14 Dec 2026 15:47:39 -0800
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
Message-ID: <20261214234747.2858617-9-irogers@google.com>
Subject: [PATCH v4 08/16] perf metricgroup: Pass struct perf_pmus to metricgroup__for_each_metric()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

metricgroup__sys_event_iter() matched system metrics against uncore
PMUs using the live host's PMUs, so when processing a perf.data file
from another machine system metrics were matched against the wrong PMU
topology. Add a struct perf_pmus * argument to
metricgroup__for_each_metric() and use it to match the metric's compat
identifier. Callers pass the PMUs of the environment they are working
on.

Also propagate evlist__session() onto the temporary evlists created by
script_find_metrics() and parse_ids() so metric group parsing, event
parsing, and metric event setup all stay on the session's environment
rather than falling back to host_env(), and check whether @pmu is a
core PMU in setup_metric_events() via perf_pmus__scan_core(pmus, ...)
instead of querying live host sysfs via is_pmu_core().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-script.c    | 12 ++++++++--
 tools/perf/util/metricgroup.c  | 43 ++++++++++++++++++++++++----------
 tools/perf/util/metricgroup.h  | 14 +++++++++--
 tools/perf/util/print-events.c |  3 ++-
 4 files changed, 55 insertions(+), 17 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 88aaf9cfd132..2a9a12a87881 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -2390,7 +2390,13 @@ static int script_find_metrics(const struct pmu_metric *pm,
 	struct evlist *script_evlist = args->evlist;
 	struct evlist *metric_evlist = evlist__new();
 	struct evsel *metric_evsel;
-	int ret = metricgroup__parse_groups(metric_evlist,
+	int ret;
+
+	if (!metric_evlist)
+		return -ENOMEM;
+
+	evlist__set_session(metric_evlist, evlist__session(script_evlist));
+	ret = metricgroup__parse_groups(metric_evlist,
 					/*pmu=*/"all",
 					/*cputype_filter=*/false,
 					pm->metric_name,
@@ -2528,6 +2534,7 @@ static void perf_sample__fprint_metric(struct thread *thread,
 
 	if (!init_metrics) {
 		/* One time initialization of stat_config and metric data. */
+		struct perf_env *env = evlist__env(evsel->evlist) ?: host_env();
 		struct script_find_metrics_args args = {
 			.evlist = evsel->evlist,
 			.system_wide = perf_thread_map__pid(evsel->core.threads, /*idx=*/0) == -1,
@@ -2546,7 +2553,8 @@ static void perf_sample__fprint_metric(struct thread *thread,
 						  /*needs_sort=*/false);
 		}
 
-		metricgroup__for_each_metric(pmu_metrics_table__find(), script_find_metrics, &args);
+		metricgroup__for_each_metric(perf_env__pmus(env), pmu_metrics_table__find(),
+					     script_find_metrics, &args);
 		init_metrics = true;
 	}
 
diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
index d75a78e18207..335ad3bec628 100644
--- a/tools/perf/util/metricgroup.c
+++ b/tools/perf/util/metricgroup.c
@@ -298,9 +298,20 @@ static int setup_metric_events(const char *pmu, struct hashmap *ids,
 	struct evsel *ev;
 	size_t ids_size, matched_events, i;
 	struct perf_pmus *pmus = perf_env__pmus(evlist__env(metric_evlist) ?: host_env());
-	bool all_pmus = !strcmp(pmu, "all") || !strcmp(pmu, "default_core") ||
-			perf_pmus__num_core_pmus(pmus) == 1 ||
-			!is_pmu_core(pmu);
+	const char *core_pmu_name = NULL;
+
+	if (strcmp(pmu, "all") && strcmp(pmu, "default_core") &&
+	    perf_pmus__num_core_pmus(pmus) > 1) {
+		struct perf_pmu *core_pmu = NULL;
+
+		while ((core_pmu = perf_pmus__scan_core(pmus, core_pmu)) != NULL) {
+			if (!strcmp(core_pmu->name, pmu) ||
+			    (core_pmu->alias_name && !strcmp(core_pmu->alias_name, pmu))) {
+				core_pmu_name = core_pmu->name;
+				break;
+			}
+		}
+	}
 
 	*out_metric_events = NULL;
 	ids_size = hashmap__size(ids);
@@ -314,8 +325,8 @@ static int setup_metric_events(const char *pmu, struct hashmap *ids,
 		struct expr_id_data *val_ptr;
 
 		/* Don't match events for the wrong hybrid PMU. */
-		if (!all_pmus && ev->pmu && evsel__is_hybrid(ev) &&
-		    strcmp(ev->pmu->name, pmu))
+		if (core_pmu_name && ev->pmu && evsel__is_hybrid(ev) &&
+		    strcmp(ev->pmu->name, core_pmu_name))
 			continue;
 		/*
 		 * Check for duplicate events with the same name. For
@@ -406,6 +417,7 @@ static bool match_pm_metric_or_groups(struct perf_pmus *pmus, const struct pmu_m
 }
 
 struct metricgroup_iter_data {
+	struct perf_pmus *pmus;
 	pmu_metric_iter_fn fn;
 	void *data;
 };
@@ -421,14 +433,15 @@ static int metricgroup__sys_event_iter(const struct pmu_metric *pm,
 		return 0;
 
 	/* Only process with the iterator if there is a a PMU that matches the ID. */
-	pmu = perf_pmus__scan_for_uncore_id(perf_env__pmus(host_env()), pmu, pm->compat);
+	pmu = perf_pmus__scan_for_uncore_id(d->pmus, pmu, pm->compat);
 	return pmu ? d->fn(pm, table, d->data) : 0;
 }
 
-int metricgroup__for_each_metric(const struct pmu_metrics_table *table, pmu_metric_iter_fn fn,
-				 void *data)
+int metricgroup__for_each_metric(struct perf_pmus *pmus, const struct pmu_metrics_table *table,
+				 pmu_metric_iter_fn fn, void *data)
 {
 	struct metricgroup_iter_data sys_data = {
+		.pmus = pmus,
 		.fn = fn,
 		.data = data,
 	};
@@ -1125,7 +1138,7 @@ static int metricgroup__add_metric(struct perf_pmus *pmus, const char *pmu,
 	 * Iterate over all metrics seeing if metric matches either the
 	 * name or group. When it does add the metric to the list.
 	 */
-	ret = metricgroup__for_each_metric(table, metricgroup__add_metric_callback, &data);
+	ret = metricgroup__for_each_metric(pmus, table, metricgroup__add_metric_callback, &data);
 	if (!ret && !data.has_match)
 		ret = -ENOENT;
 
@@ -1287,6 +1300,7 @@ static int build_combined_expr_ctx(const struct list_head *metric_list,
  *             evlist. The encoded metric_ids are decoded.
  * @metric_no_merge: is metric sharing explicitly disabled.
  * @fake_pmu: use a fake PMU when testing metrics not supported by the current CPU.
+ * @session: optional perf session whose environment is used for parsing.
  * @ids: the event identifiers parsed from a metric.
  * @modifier: any modifiers added to the events.
  * @group_events: should events be placed in a weak group.
@@ -1295,6 +1309,7 @@ static int build_combined_expr_ctx(const struct list_head *metric_list,
  * @out_evlist: the created list of events.
  */
 static int parse_ids(bool metric_no_merge, bool fake_pmu,
+		     struct perf_session *session,
 		     struct expr_parse_ctx *ids, const char *modifier,
 		     bool group_events, const bool tool_events[TOOL_PMU__EVENT_MAX],
 		     struct evlist **out_evlist,
@@ -1351,6 +1366,7 @@ static int parse_ids(bool metric_no_merge, bool fake_pmu,
 		ret = -ENOMEM;
 		goto err_out;
 	}
+	evlist__set_session(parsed_evlist, session);
 	pr_debug("Parsing metric events '%s'\n", events.buf);
 	parse_events_error__init(&parse_error);
 	ret = __parse_events(parsed_evlist, events.buf, filter_pmu,
@@ -1456,7 +1472,8 @@ static int parse_groups(struct evlist *perf_evlist,
 		ret = build_combined_expr_ctx(&metric_list, &combined);
 
 		if (!ret && combined && hashmap__size(combined->ids)) {
-			ret = parse_ids(metric_no_merge, fake_pmu, combined,
+			ret = parse_ids(metric_no_merge, fake_pmu,
+					evlist__session(perf_evlist), combined,
 					/*modifier=*/NULL,
 					/*group_events=*/false,
 					tool_events,
@@ -1516,7 +1533,9 @@ static int parse_groups(struct evlist *perf_evlist,
 			}
 		}
 		if (!metric_evlist) {
-			ret = parse_ids(metric_no_merge, fake_pmu, m->pctx, m->modifier,
+			ret = parse_ids(metric_no_merge, fake_pmu,
+					evlist__session(perf_evlist),
+					m->pctx, m->modifier,
 					m->group_events, tool_events, &m->evlist,
 					(pmu && strcmp(pmu, "all") == 0) ? NULL : pmu,
 					cputype_filter);
@@ -1661,7 +1680,7 @@ bool metricgroup__has_metric_or_groups(struct perf_pmus *pmus, const char *pmu,
 		.metric_or_groups = metric_or_groups,
 	};
 
-	return metricgroup__for_each_metric(table,
+	return metricgroup__for_each_metric(pmus, table,
 					    metricgroup__has_metric_or_groups_callback,
 					    &data)
 		? true : false;
diff --git a/tools/perf/util/metricgroup.h b/tools/perf/util/metricgroup.h
index bc5d3d21f405..2cc28b3eb983 100644
--- a/tools/perf/util/metricgroup.h
+++ b/tools/perf/util/metricgroup.h
@@ -85,8 +85,18 @@ int metricgroup__parse_groups_test(struct evlist *evlist,
 				   const char *str,
 				   bool cputype_filter);
 
-int metricgroup__for_each_metric(const struct pmu_metrics_table *table, pmu_metric_iter_fn fn,
-				 void *data);
+/**
+ * metricgroup__for_each_metric() - Iterate over metrics in @table and system
+ *                                  metrics matching @pmus.
+ * @pmus: The PMUs used to match system metric compat identifiers.
+ * @table: Optional CPU metrics table to iterate over.
+ * @fn: Callback invoked for each metric.
+ * @data: User data passed to @fn.
+ *
+ * Return: 0 on success or the non-zero return value from @fn.
+ */
+int metricgroup__for_each_metric(struct perf_pmus *pmus, const struct pmu_metrics_table *table,
+				 pmu_metric_iter_fn fn, void *data);
 bool metricgroup__has_metric_or_groups(struct perf_pmus *pmus, const char *pmu,
 				       const char *metric_or_groups);
 unsigned int metricgroups__topdown_max_level(void);
diff --git a/tools/perf/util/print-events.c b/tools/perf/util/print-events.c
index fe48efe9aefb..6145367d2184 100644
--- a/tools/perf/util/print-events.c
+++ b/tools/perf/util/print-events.c
@@ -297,7 +297,8 @@ void metricgroup__print(const struct print_callbacks *print_cb, void *print_stat
 	groups.node_cmp = mep_cmp;
 	groups.node_delete = mep_delete;
 
-	metricgroup__for_each_metric(table, metricgroup__add_to_mep_groups_callback, &groups);
+	metricgroup__for_each_metric(perf_env__pmus(host_env()), table,
+				     metricgroup__add_to_mep_groups_callback, &groups);
 
 	for (node = rb_first_cached(&groups.entries); node; node = next) {
 		struct mep *me = container_of(node, struct mep, nd);
-- 
2.56.1.987.g2ec0ab4260-goog

