Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618089;
	b=lMsCDpz4qH+W8pjsQexS2cA5Jg6FoGE77EbOdxoBCWboahnSMYRAnsvyXl6wBSOamHgU
	 uY4EVFXblZz15KhBffyCPcjUCqt4PzqlRowJBXiv4iqvjDKrm4NAzqifsORvg5tQm4Qld
	 QKymnDUYwb90Tf6nlYZKLU83ieGUi7F2D0uGW69Jgo33mhwc0Fyc30+Ldwa91K3iIFAMx
	 j6piK6ClboS8Mjq0wMlpJNuNorevPAPbupIl3Cm1e6zQYTlm14ibuQEbQ3Dei5lGN5lz6
	 Xhf2hQ93+oGw5kL3L3oLnL4cVzyJ+1+kAOcxc6/wg+j/D6pNVQYRVM7q0wMF75GbdSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=fzrXI3+KHigM4vGzUWu4iiYjBPySX9uYPzg3jA6BU9I=;
	b=ualjdN+R0RXl+Djq2EapxwG0Eh9DnFsEP7u67KzNNGybqbRmvCy2g18oHBlfcMiBeci0
	 WyV/FfRSojwq7222TErpQrVJFmi77TyTcMB75B/ER69X8h2jNGhrnnJ+01PY2e7rCRk5w
	 Iw+US2kNBqGYdMY3a5O/Ec9WzuXTw7yIKIY8kaPcv4Twn7poiZ/ozdLnXuHpYGQ4mLP/M
	 3D2qupIpqbLEx5+gJVZMiWHNa3ix4guu6QydBsxOKtXTtlJFD8MAnZ+JNAziAnfCKU02g
	 WOHIrRHvRDH/uNegLV+pIgEaFIN/4VTL7c1Uai0rKToazSP/bYMNhDbvN666LiLO2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j2aIi5p3;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8CE606A332
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D8CE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j2aIi5p3
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3846d5f54c1so3244689eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618088; x=1797222888; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzrXI3+KHigM4vGzUWu4iiYjBPySX9uYPzg3jA6BU9I=;
        b=j2aIi5p3aoWDfWr01W2+UIS4QfSTedfAzbQc5yOnu+IlSvFa6vQzDZS6dcmi57fpAJ
         o2LU/5QQc5jA99sEd8Ks9inWfEhOQvVl7MMwF/ekB229x9jiuNpFbs1k5hsmiM2TgIK9
         uCJZeB2/Hd0d4JIBNIZBPkm+SUtxcabgCTqXNTgqh/Y3jFhGursUrgUB3j7gAtHyCYmq
         8zGQwCdNm3zuP/P9/qdDSX3k+FfdDwzdqFfKtnEpMGWHtaxcOvHxylD7TUzQcDfv4tMQ
         uVIOe8oxPxyg3UfJEES5AtGGC+CmNLgubKqMCx+6iOg07i8ubDClfz4wiWuz+q6DT3Ej
         bWpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618088; x=1797222888;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzrXI3+KHigM4vGzUWu4iiYjBPySX9uYPzg3jA6BU9I=;
        b=MQjQO2UXhND5Z8Jap/8gE8ikk6CA3RALSGoxOEljgjZb7mMK2miFsRI4C7Zm/jPWze
         S+K+QSIBCEn7TFU6WhCW6lL7Q9ogvUApXOBCdtZqWH7JHLy3Elf/xVbrmehtH+xnnxfG
         faB8schwfCc2gRxMrxY0933cPlFaGMKTKUWK7L0gY6eAaC9T0EIrBdBrGcrY6ktbLFKP
         BkVCstLlY8OS/mzGIjMWbFujKx0N45N6FXQNVCmuGCihkRldNd5iA9npE2CIqZR04XAd
         oq2Z5HvVnyxf+ghwNzds0IP82anKGsuYsHcTSkqAagQoSyXdQMsIH/R6HrdQFmmZNM24
         Aw0g==
X-Gm-Message-State: AB4q+uG+oqlTFiEErhtONQwvzreN6+Xc75IorLWGWhCq854QRtUbcVLa
	+z762LYg141+VlDNzcnHmaq28dkAj3Uqp15lB+ubtGZ1H+QzuNYT5ndazQ+EZi8uoWiiHWmpz5A
	IGnYCApUngw==
X-Received: from dyb4.prod.google.com ([2002:a05:693c:6304:b0:386:9fbb:9f3e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:65d0:b0:387:43db:4d5
 with SMTP id 5a478bee46e88-38751fc0860mr9812014eec.2.1796618088002; Sun, 06
 Dec 2026 20:34:48 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:07 -0800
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
Message-ID: <20261207043316.1158103-25-irogers@google.com>
Subject: [PATCH v4 24/32] perf stat: Share events between metrics and command
 line events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The metrics added by -T, --smi-cost, --topdown and the Default metric
groups were parsed into a separate evlist and then added to the events
from the command line, so they didn't share events with them or, for
the Default metric groups, with each other.

Parse them directly into evsel_list so that the evsel matcher of
metricgroup__parse_groups() shares events counting the same thing. Only
mark the newly added events as skippable and keep the evsel indices in
list order after sorting the Default metric events, as required when
writing the group descriptions of a perf.data file. This removes the
copying of the metric events from the separate evlist with
metricgroup__copy_metric_events(), which crashed for "perf stat -T" on
an Alder Lake system.

For example, "perf stat -e duration_time -T" now uses the duration_time
event from the command line for the transaction metrics.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-stat.c     | 72 +++++++++++++++++++++--------------
 tools/perf/util/metricgroup.c |  3 +-
 2 files changed, 45 insertions(+), 30 deletions(-)

diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 4092db8a7f4a..3ccc9f418701 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -1988,6 +1988,15 @@ static int default_evlist_evsel_cmp(void *priv __maybe_unused,
 		      evsel__name((struct evsel *)rhs_leader));
 }
 
+static bool evsel_in_array(const struct evsel *evsel, struct evsel * const *evsels, int nr)
+{
+	for (int i = 0; i < nr; i++) {
+		if (evsels[i] == evsel)
+			return true;
+	}
+	return false;
+}
+
 /*
  * Add default events, if there were no attributes specified or
  * if -d/--detailed, -d -d or -d -d -d is used:
@@ -1997,18 +2006,31 @@ static int add_default_events(void)
 	const char *pmu = parse_events_option_args.pmu_filter ?: "all";
 	struct perf_pmus *pmus = perf_env__pmus(host_env());
 	struct parse_events_error err;
-	struct evlist *evlist = evlist__new();
+	/*
+	 * Add the metrics directly to evsel_list so that they share events
+	 * with the events and metrics already there.
+	 */
+	struct evlist *evlist = evsel_list;
+	int nr_orig_entries = evlist__nr_entries(evlist);
+	struct evsel **orig_evsels = NULL;
 	struct evsel *evsel;
-	int ret = 0;
+	int idx = 0, ret = 0;
 
-	if (!evlist)
-		return -ENOMEM;
+	/* Set attrs if no event is selected and !null_run: */
+	if (stat_config.null_run)
+		return 0;
 
 	parse_events_error__init(&err);
 
-	/* Set attrs if no event is selected and !null_run: */
-	if (stat_config.null_run)
-		goto out;
+	if (nr_orig_entries > 0) {
+		orig_evsels = calloc(nr_orig_entries, sizeof(*orig_evsels));
+		if (!orig_evsels) {
+			ret = -ENOMEM;
+			goto out;
+		}
+		evlist__for_each_entry(evlist, evsel)
+			orig_evsels[idx++] = evsel;
+	}
 
 	if (transaction_run) {
 		/* Handle -T as -M transaction. Once platform specific metrics
@@ -2114,7 +2136,7 @@ static int add_default_events(void)
 	if (!stat_config.topdown_level)
 		stat_config.topdown_level = 1;
 
-	if (!evlist__nr_entries(evlist) && !evlist__nr_entries(evsel_list)) {
+	if (!evlist__nr_entries(evlist)) {
 		/*
 		 * Add Default metrics. To minimize multiplexing, don't request
 		 * threshold computation, but it will be computed if the events
@@ -2125,8 +2147,6 @@ static int add_default_events(void)
 		};
 
 		for (size_t i = 0; i < ARRAY_SIZE(default_metricgroup_names); i++) {
-			struct evlist *metric_evlist;
-
 			if (!metricgroup__has_metric_or_groups(pmus, pmu,
 							       default_metricgroup_names[i]))
 				continue;
@@ -2134,12 +2154,7 @@ static int add_default_events(void)
 			if ((int)i > detailed_run)
 				break;
 
-			metric_evlist = evlist__new();
-			if (!metric_evlist) {
-				ret = -ENOMEM;
-				break;
-			}
-			if (metricgroup__parse_groups(metric_evlist, pmu,
+			if (metricgroup__parse_groups(evlist, pmu,
 						      parse_events_option_args.cputype_filter,
 						      default_metricgroup_names[i],
 							/*metric_no_group=*/false,
@@ -2148,26 +2163,29 @@ static int add_default_events(void)
 							stat_config.user_requested_cpu_list,
 							stat_config.system_wide,
 							stat_config.hardware_aware_grouping) < 0) {
-				evlist__put(metric_evlist);
 				ret = -1;
 				break;
 			}
 
-			evlist__for_each_entry(metric_evlist, evsel)
+			/* evsel_list was empty so all the events are for the Default metrics. */
+			evlist__for_each_entry(evlist, evsel)
 				evsel->default_metricgroup = true;
-
-			evlist__splice_list_tail(evlist, &evlist__core(metric_evlist)->entries);
-			metricgroup__copy_metric_events(evlist, /*cgrp=*/NULL,
-							evlist__metric_events(evlist),
-							evlist__metric_events(metric_evlist));
-			evlist__put(metric_evlist);
 		}
 		list_sort(/*priv=*/NULL, &evlist__core(evlist)->entries, default_evlist_evsel_cmp);
+		/* Keep the indices in list order, as required by the perf.data header. */
+		idx = 0;
+		evlist__for_each_entry(evlist, evsel) {
+			evsel->core.idx = idx++;
+			evsel->tracking = !evsel->core.idx;
+		}
 
 	}
 out:
 	if (!ret) {
 		evlist__for_each_entry(evlist, evsel) {
+			/* Only events added here, not those from the command line. */
+			if (evsel_in_array(evsel, orig_evsels, nr_orig_entries))
+				continue;
 			/*
 			 * Make at least one event non-skippable so fatal errors are visible.
 			 * 'cycles' always used to be default and non-skippable, so use that.
@@ -2176,12 +2194,8 @@ static int add_default_events(void)
 				evsel->skippable = true;
 		}
 	}
+	free(orig_evsels);
 	parse_events_error__exit(&err);
-	evlist__splice_list_tail(evsel_list, &evlist__core(evlist)->entries);
-	metricgroup__copy_metric_events(evsel_list, /*cgrp=*/NULL,
-					evlist__metric_events(evsel_list),
-					evlist__metric_events(evlist));
-	evlist__put(evlist);
 	return ret;
 }
 
diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
index 853f48548f44..0ea1bf866e82 100644
--- a/tools/perf/util/metricgroup.c
+++ b/tools/perf/util/metricgroup.c
@@ -3018,7 +3018,8 @@ static int parse_groups(struct evlist *perf_evlist,
 		m->metric_events = NULL;
 		expr->runtime = m->pctx->sctx.runtime;
 		expr->default_metricgroup_name = m->default_metricgroup_name;
-		me->is_default = is_default;
+		if (is_default)
+			me->is_default = true;
 		list_add(&expr->nd, &me->head);
 	}
 
-- 
2.56.1.915.g69d5ec7298-goog

