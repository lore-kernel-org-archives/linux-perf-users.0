Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618064;
	b=pM9ZK3QFQDiDs1ACPpu5gVvfu7wKfbpGxTnSJHVGJ4QOqS295QDDGzKo0dh/c7rwdZ3l
	 GPSJVGcE1V2Jkj3VUJM0HWGcc+H/ugGTD0GRmeTLFmIyi+gDMjEzqMYQGJnXzkHohIuAV
	 wCpRYM8/UQjoqvGjnmiri495/30/HSrmqY8YxofP/VZTsLP4UCkH6OEIKrfXbBekJcZs3
	 RSuI7SmJtCFAfNmnezyg6VlCcWEfhOa9HO08u6Y3qv2GbQpGl8AYeiZM4EPeJrq/BG/Tf
	 4/vn0wPUIgA84x5TnFJaSv00kyGjmD4hBfisEJBa+RNf0MwwRPRVckkdu9LkRerPRkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=N6Ek/dvw5zjdITpcchzSLt6EDKR2mp1nalIEw0EFQ+s=;
	b=yXj2Ks7FAKI+P+v/cOZXfHOvAgszG9VxPcPffukTPv54dgt6hh8dAvGNi3sDG9ig+VZ0
	 N/iuTEL7SBn4jlv0d53ENAAutqpOS4KET5pXe2PkE5A8E2OVQ8PeKHJ0nyynsPbFnkC/g
	 DnxyrDBue1X3VmqzGRAUbjJwfOGTENvvQzL0+DfaI3naJbF8SoJTiWlRCg+TSgzXO1QxC
	 j4sqHOD75NhggWD5jydCQgNVquYdzs4h6Cz0+z6vmWO8IWv6Maoay/izfLZb2K1ezfpCM
	 /gFtb6a0UHmFPh+8sXtuBXW8hrO9snGQJtJf4jZRcnMB09Pzb3EJI5VsCptj5DgTWEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NA9KW2wo;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA01606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NA9KW2wo
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so5740329c88.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618063; x=1797222863; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N6Ek/dvw5zjdITpcchzSLt6EDKR2mp1nalIEw0EFQ+s=;
        b=NA9KW2woNvpCz6GcPFbTgCpdQqXBRHiDLyXrTD6hkDeVwkdHHxAjBuhDFakZPcXbL6
         mAGSH0Yaz8DCqfXatg0vGH7VOZVjHsJhNBGoZgTyAevllQNE6AgWG9YDmDblihC5RX8a
         p8J6mR5/Fa9+t4R/7Oi9KxvxTgJhStDrkDcyXqklm2eKKXQMDnHA847QyUbYBEq8Iclf
         tKZYp6faODyPe4QXggNzkbiGnjC/tIRQiTFl7mbbgZlWQgo2iH+v9oaZVjkRiwPQCxXK
         kKixIL4F6CTx3YMD3cTtOWMQDzRBlPppNTHEJYwTOEHKER+S3hILWkXE1G89kIzAEhXa
         faEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618063; x=1797222863;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N6Ek/dvw5zjdITpcchzSLt6EDKR2mp1nalIEw0EFQ+s=;
        b=QrgLMUnpGPSX1k7jznSb2Stu1qApiQkDOlZOSUeqKU7vAJwLjdmo1H7GSh/YfehQQy
         T3K0KhJn4jFMGcyMsYGBacSadZga89o5hKgOiNykGZ4Pghoa8NYN1c+YaY9/LUktf0tZ
         r0KYac+Fh3UnoyppwE9Rz/m1tMAsYJzOUcaqkahe1IUpp4wIHCXsx5wQNpX//oDUwThK
         Bql+aN+rU2++1DpyYffFkpGukvn8+aFXj2CaaXmBpJ8TRQYUUtGXJeTquAmhDxEkzi0x
         XzdesaI7r+xy1U3cu7nBok2Ok4q5e5h0TA9ZhpLzSj/xlG2BoqTc1n4cy+qtI0W4vGLS
         ogXA==
X-Gm-Message-State: APuU4Z/bMJT87Dac5OEoseZ+WzcIBgh/u7yc8Alms0sc2SZIcx3+eOlG
	d635ZicL3Z7d2tAwmirqNQ98z2XHR7+lyo6F9twLQ9HLjZ7UUv6GhnICbE2UuSC1dM114RT/m5G
	FXs4REA1HHg==
X-Received: from dlbvv17.prod.google.com ([2002:a05:7022:5f11:b0:1a7:2bf1:46cc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:220b:b0:144:fa57:c617
 with SMTP id a92af1059eb24-1b5d710fcdemr8980368c88.34.1796618062610; Sun, 06
 Dec 2026 20:34:22 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:01 -0800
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
Message-ID: <20261207043316.1158103-19-irogers@google.com>
Subject: [PATCH v4 18/32] perf metricgroup: Pass struct perf_pmus to metricgroup__for_each_metric()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

metricgroup__sys_event_iter() matched system metrics against uncore
PMUs using the live host's PMUs, so when processing a perf.data file
from another machine system metrics were matched against the wrong PMU
topology. Add a struct perf_pmus * argument to
metricgroup__for_each_metric() and use it to match the metric's compat
identifier. Callers pass the PMUs of the environment they are working
on.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-script.c    |  4 +++-
 tools/perf/util/metricgroup.c  | 12 +++++++-----
 tools/perf/util/metricgroup.h  | 14 ++++++++++++--
 tools/perf/util/print-events.c |  3 ++-
 4 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index c34013432a15..eafe348fa3d2 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -2523,6 +2523,7 @@ static void perf_sample__fprint_metric(struct thread *thread,
 
 	if (!init_metrics) {
 		/* One time initialization of stat_config and metric data. */
+		struct perf_env *env = evlist__env(evsel->evlist) ?: host_env();
 		struct script_find_metrics_args args = {
 			.evlist = evsel->evlist,
 			.system_wide = perf_thread_map__pid(evsel->core.threads, /*idx=*/0) == -1,
@@ -2541,7 +2542,8 @@ static void perf_sample__fprint_metric(struct thread *thread,
 						  /*needs_sort=*/false);
 		}
 
-		metricgroup__for_each_metric(pmu_metrics_table__find(), script_find_metrics, &args);
+		metricgroup__for_each_metric(perf_env__pmus(env), pmu_metrics_table__find(),
+					     script_find_metrics, &args);
 		init_metrics = true;
 	}
 
diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
index b6a43423f089..3c0ce6e8a0ea 100644
--- a/tools/perf/util/metricgroup.c
+++ b/tools/perf/util/metricgroup.c
@@ -406,6 +406,7 @@ static bool match_pm_metric_or_groups(struct perf_pmus *pmus, const struct pmu_m
 }
 
 struct metricgroup_iter_data {
+	struct perf_pmus *pmus;
 	pmu_metric_iter_fn fn;
 	void *data;
 };
@@ -421,14 +422,15 @@ static int metricgroup__sys_event_iter(const struct pmu_metric *pm,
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
@@ -1125,7 +1127,7 @@ static int metricgroup__add_metric(struct perf_pmus *pmus, const char *pmu,
 	 * Iterate over all metrics seeing if metric matches either the
 	 * name or group. When it does add the metric to the list.
 	 */
-	ret = metricgroup__for_each_metric(table, metricgroup__add_metric_callback, &data);
+	ret = metricgroup__for_each_metric(pmus, table, metricgroup__add_metric_callback, &data);
 	if (!ret && !data.has_match)
 		ret = -ENOENT;
 
@@ -1663,7 +1665,7 @@ bool metricgroup__has_metric_or_groups(struct perf_pmus *pmus, const char *pmu,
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
2.56.1.915.g69d5ec7298-goog

