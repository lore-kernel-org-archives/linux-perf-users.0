Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766688;
	b=ukQH1YbQKlafpm1tdmcLnLneoD4rUdrC90+DzG8IrsYjJayOx1zmdIdL0MIhgpmUF+ip
	 t6TtERDXGg+h4wXq/JoT3J2vaJthcPG36vX8cdwqS6c9d4ZHRDeiCRt5DFeia0IA/qLYk
	 am4cE+9Dbh/+F/iS856fgpjaIhGIYvlfxpmBuX1LFsVzlB3kdrVXfjZZzjd6DUp8/TEbY
	 MRXqALdgpvvDYx0oJK+/+oCCWJOKSbl27mUSuCx2MzVwyah5MfVwvf014DFlNHuXReMSP
	 JeDks0+ypJIA74uAcQwo4C9HH3tLd3iX3m8KkOSF69+xHQWbg1+XaPE6/R1d7uE0wnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1H3WO+MNOIy8AFI21AgsLbe9SJMp92Yxu+EVWnoPXFg=;
	b=U/BrC7wcZmCYZVV3b30iUedIxBfNL2dVsh+XRb3LWhRb09W0/FGIGnFvoIatYloj/NgR
	 rP3pjW73V2u4aM7V3f8yDn5nPVo4yit/0Hpclb1lHlzfo8mpDfAIag44qlo27/s47K+EN
	 CHshHGVbErAoRSwOxQJXT7qAeyZkI4rAYPCxx+cK7zyzaRkkssH91z9r2tHqo/uc0tc2P
	 U3vw24rUM1cFpHO4l1Xpdfw6y0gXRBSKMLewfaFkf+iHPL+49ofLgYQEtsV1GEKLViqtC
	 3uPU3Bej+mi2lsEGXBNCTFb6W11Switgle0jqeiqf8fortIuLeymr9M5QnHs91aqJeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Krc7Uop0;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B396606A330
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 21:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B396606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Krc7Uop0
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-702889d6f22so72251eaf.3
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 13:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766686; x=1797371486; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1H3WO+MNOIy8AFI21AgsLbe9SJMp92Yxu+EVWnoPXFg=;
        b=Krc7Uop0nB/DZ5VbtYoU87Mqzo9ohSVDMCn6DIi0PVECqUxMbeBGBNC8Zy2+X26OOH
         pAg8WuMZ8sLDpjk/besqHOuz5yRvH5HGJBwCCRKrJdB83xY5vOuAFNz+30zXbXijLVc3
         1sVDqWBljML0ra1KGxE3TO6IYZwozLCqfYPe1UUAuXdiuNPGx8j0jSoRof9mBr8aJiVi
         XqeUQbApCrNT682Ni8UgsJkU7s8sYt3If8/pGbw411wz+QnLijslor9WuAIbmjZdWgSs
         FF49Vw8bm2Ci2HTKtw2th+VkYwSGiMEDCvGOrMZK2LeKQ4K75Xm/aKZsIZa/tbnhr++c
         20YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766686; x=1797371486;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1H3WO+MNOIy8AFI21AgsLbe9SJMp92Yxu+EVWnoPXFg=;
        b=RMEbsoCTQZZKTTivAf7LCqosed5rJ+naLwAn13XhO7HXqR37EPGkeI2qmttKAdJMmG
         gKXwV/+TkVIBnlF7W7lXHcqvDduKT2BIlsee+44cODS4a0/CM3xndnmCE2sjSyxWyOBH
         uqzUGRD4nsViwH0xZhHdt9xK8ZEH7nUTTXe0eBSyqYNNGnqpYyAfUnkOIb7VqCavDnCz
         TEjttUUC3ZZZwunpLMh/0gtaVJB8ZFD0LyIGWkNCuLmK0yafjXGOgtgBe5/095XMkL5D
         U61CskxlawiIqfRpQJ4ft9Z81AlnHOySdQh1RIs+dklpXRYkpnXid8kJwkQg7P8fs8Ca
         ZdoA==
X-Forwarded-Encrypted: i=1; AL+hErGX84e42oGhADV4/09YxMwyP3ihwFqdSztbySJ1LBXVjx2gaOYN5MXwI2ANRhx82fWDs2Fova5BnGX8d0WEm3ni@vger.kernel.org
X-Gm-Message-State: APuU4Z9myVP2F3HkAvNI9cl34uWEyvkv/UDpwyDNWGclDaIbOzJQxji9
	obooFixFpI+WQJvRmMk7II5GmKQ88+MyVMQPsqU/Tl4h1FfHxsNPbr5L8JdyhvXabA5S+GDgBoR
	TwRgMCcSVRg==
X-Received: from oobei10.prod.google.com ([2002:a05:6820:c8a:b0:6ec:121e:a0b8])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:80f:b0:71a:e696:71bc
 with SMTP id 006d021491bc7-71c299f0123mr710124eaf.36.1796766686299; Tue, 08
 Dec 2026 13:51:26 -0800 (PST)
Date: Tue,  8 Dec 2026 13:50:39 -0800
In-Reply-To: <20261208215047.2349040-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208215047.2349040-9-irogers@google.com>
Subject: [PATCH v1 08/16] perf metricgroup: Pass struct perf_pmus to metricgroup__for_each_metric()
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

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-script.c    |  4 +++-
 tools/perf/util/metricgroup.c  | 12 +++++++-----
 tools/perf/util/metricgroup.h  | 14 ++++++++++++--
 tools/perf/util/print-events.c |  3 ++-
 4 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 88aaf9cfd132..99f1e6f992d0 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -2528,6 +2528,7 @@ static void perf_sample__fprint_metric(struct thread *thread,
 
 	if (!init_metrics) {
 		/* One time initialization of stat_config and metric data. */
+		struct perf_env *env = evlist__env(evsel->evlist) ?: host_env();
 		struct script_find_metrics_args args = {
 			.evlist = evsel->evlist,
 			.system_wide = perf_thread_map__pid(evsel->core.threads, /*idx=*/0) == -1,
@@ -2546,7 +2547,8 @@ static void perf_sample__fprint_metric(struct thread *thread,
 						  /*needs_sort=*/false);
 		}
 
-		metricgroup__for_each_metric(pmu_metrics_table__find(), script_find_metrics, &args);
+		metricgroup__for_each_metric(perf_env__pmus(env), pmu_metrics_table__find(),
+					     script_find_metrics, &args);
 		init_metrics = true;
 	}
 
diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
index d75a78e18207..97d45b804c30 100644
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
 
@@ -1661,7 +1663,7 @@ bool metricgroup__has_metric_or_groups(struct perf_pmus *pmus, const char *pmu,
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

