Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618122;
	b=IE6lmctWOqGna3iYMnDoVsaDHioZr9neWw44M3TKL6JJcfhtJDMUz2+f2OKn8aht3xeq
	 c/FwN9ogYN6RkgVM58aKtmLfJBNIKHpe+DM7vYtU5pQ9wtzzIqBOtjnWD60iUgF9GlSL4
	 DlDH+YarVXPtBpCL8XAb5n+cVLAvWw/Qa2pktEj5EDoBfWyQO3c+jtLMYVt4D48Ocx2QO
	 K+qP8pFvYzTIsSxXW2wGy7eilh66fLeFolbLATtnbu6APcA3L5jAi3wYnzAqooJEEfQxg
	 yx7YN31O7chl5o5/BzgfPe6EbDvWKuidL9A6XPRPPPfGLGqXnRQChkbMGY55dEdDJmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=pvx7+h3Xu7Fmk0b+g603oH1WIp2cWppFl5PrZz2Berk=;
	b=eQTqEj6IBE3h34k5wn6209GhuOH3l4AdbKKbtcq/wFi5zTHc7YTQ9RG6GsjjfbU+nert
	 C96v7s0M1Oa/odc0wj929M1Uze6RdiokZCwAPY6D0U+J20fmemMk2DwDn6eYy5DwbVEdj
	 P5wpi4jZs2ORnHkpcXf0dTdVzrXdfjJLTkavWuKIcBNlPr+UQ7RVAhzsCzWIfsA8meyJF
	 bihqGnfjZcEpBXkWutLYxPQPSpZL0AmZLlXyI1gux5gATRn4DKxaYBXdbe5ZF/SXlWUCn
	 fIXUJn8I1ESz6bY6+Wf0RpxWZ/Sai5W2ZHgJIHe4V+TSy4CQm4pRISPYQTZtgmOYakA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hUuRo7Vf;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDC8606A33C
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDC8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hUuRo7Vf
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5cd84292dso1009341c88.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618121; x=1797222921; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pvx7+h3Xu7Fmk0b+g603oH1WIp2cWppFl5PrZz2Berk=;
        b=hUuRo7Vfh/7M4uqqh85PpWf0EL7bvrPdH/cj+poUGxs7kwi/FLcjQf1b/gl51q9y5A
         o3NXNvKhS17sdM539R0N1CxgJLnBQnoyGZzCBpCgChWbTvxiGX6CuYGJCVT6dlaCUDGB
         FMq+Jos+3kHmj4o4VWkCcBQhUbnUSBxjDNNJc2bpk48Occ20eOdqYNFYAbN2Sv76ZLYR
         v+1WAKKf7Y5X90KiHgom3UnZnyGvShUnu7ISH/ibWGfSt5/sM2QhPBycK5VHLTDTCR0q
         POPI9RDQzeFaVYYSlwy0RbCqczk/uuOXw101Qwj9aAtC7T6NXIKetyAP3igGGAfjsJeI
         sWLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618121; x=1797222921;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pvx7+h3Xu7Fmk0b+g603oH1WIp2cWppFl5PrZz2Berk=;
        b=dvncBkwJg45tw2v7RlNZ6o5u+6KA8yIcygmW5eRijfqHKw9EtVp4To5np2MEBpecLG
         xryCVZz5WLABEyVPuu6Cw4NinPUxh9LMinh4AeL6vBPkAmkvFuiT0HhQIiTeCVPdENVA
         zUd05XxHEaf5UCiUGanX1vuAQQ1wWTPw7s0wMteMLEVkuAQKCjBhDomAvyifVStsQt0b
         XAjAhtYjw+hb1X8RDScBDuXqYXx6GwWiIo0aATRHQTqcU8PPc5LI+Qmm4fYlZ1blP5S0
         I0YQiQg+On/9dST+BEabPE256Ml2EaYmLW/WO5NXo0WJPQ6ejpQpgdI2BBPr0+opGUCb
         EErg==
X-Gm-Message-State: APuU4Z+kF/6EqA2cS/l1mKbOGmCtry5OMvZ9voUKjL2o6mULn7ya+hNh
	X2WURgASi0jGJJTxwpl72EKCoUsdHpb+t+yIlnKnw0ClMRxpG/5CARP5iMI6wquokyN0rQlL24G
	KpVXJjsRaEw==
X-Received: from dlgx6-n1.prod.google.com ([2002:a05:701a:ccc6:10b0:161:df69:3983])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4542:10b0:1b3:a8fc:6306
 with SMTP id a92af1059eb24-1b5ced52ac2mr10835530c88.6.1796618120863; Sun, 06
 Dec 2026 20:35:20 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:13 -0800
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
Message-ID: <20261207043316.1158103-31-irogers@google.com>
Subject: [PATCH v4 30/32] perf stat report: Display metrics for recorded events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

perf stat report displays the recorded counts but not the metrics that
perf stat record displayed, as metrics aren't recorded in the perf.data
file. Inspect the recorded command line in struct perf_env and display
the metrics requested on the perf stat record command line (or the
default metrics when no events or metrics were explicitly specified),
for example:

  $ perf stat record -M insn_per_cycle -a sleep 1
  $ perf stat report
  ...
    784,599,279  cpu_atom/cpu-cycles/   # 0.7 instructions  insn_per_cycle
    586,070,692  cpu_atom/instructions/
    776,737,361  cpu_core/cpu-cycles/   # 1.3 instructions  insn_per_cycle
  1,011,699,468  cpu_core/instructions/

    1.004467030 seconds time elapsed

Also add --all-metrics (and the stat.all-metrics config option) to
display all metrics whose events were recorded in the perf.data file,
as well as -M/--metrics and --metric-only options to perf stat report.
Set stat_config.system_wide from the recorded thread map as metrics
such as CPUs_utilized depend upon it.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Documentation/perf-config.txt |  7 ++
 tools/perf/Documentation/perf-stat.txt   |  5 ++
 tools/perf/builtin-stat.c                | 86 +++++++++++++++++++++---
 tools/perf/util/config.c                 |  3 +
 tools/perf/util/stat.h                   |  1 +
 5 files changed, 93 insertions(+), 9 deletions(-)

diff --git a/tools/perf/Documentation/perf-config.txt b/tools/perf/Documentation/perf-config.txt
index 6cff6f26af8d..906e59c7e9d5 100644
--- a/tools/perf/Documentation/perf-config.txt
+++ b/tools/perf/Documentation/perf-config.txt
@@ -713,6 +713,13 @@ stat.*::
 		(boolean) Change the default for "--big-num". To make
 		"--no-big-num" the default, set "stat.big-num=false".
 
+	stat.all-metrics::
+		(boolean) Change the default for "--all-metrics" in
+		"perf stat report" and "perf script". When true, all metrics
+		whose events were recorded in the data file are displayed rather
+		than only the metrics requested on the "perf stat record"
+		command line.
+
 intel-pt.*::
 
 	intel-pt.cache-divisor::
diff --git a/tools/perf/Documentation/perf-stat.txt b/tools/perf/Documentation/perf-stat.txt
index 8ea17da89976..7258ec280770 100644
--- a/tools/perf/Documentation/perf-stat.txt
+++ b/tools/perf/Documentation/perf-stat.txt
@@ -426,6 +426,11 @@ information at the boundary of the level 3 cache in the system.
 --per-core::
 Aggregate counts per physical processor for system-wide mode measurements.
 
+--all-metrics::
+Display all metrics that match the recorded events in the perf data file,
+rather than only the metrics requested on the 'perf stat record' command line.
+Default setting can be changed with "perf config stat.all-metrics=true".
+
 -M::
 --metrics::
 Print metrics or metricgroups specified in a comma separated list.
diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 3ccc9f418701..89827e9a44ec 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -2259,6 +2259,30 @@ static int process_stat_round_event(const struct perf_tool *tool __maybe_unused,
 	struct perf_env *env = perf_session__env(session);
 	const char **argv = env->cmdline_argv;
 	int argc = env->nr_cmdline;
+	static bool metrics_added;
+
+	if (!metrics_added) {
+		struct perf_thread_map *threads = evlist__core(session->evlist)->threads;
+		bool system_wide = !threads || perf_thread_map__nr(threads) < 1 ||
+				   perf_thread_map__pid(threads, /*idx=*/0) == -1;
+
+		/* Metrics may use system_wide, such as for #target_cpu. */
+		stat_config.system_wide = system_wide;
+		metricgroup__add_recorded_metrics(session->evlist, metrics,
+						  parse_events_option_args.pmu_filter,
+						  parse_events_option_args.cputype_filter,
+						  stat_config.metric_no_group,
+						  stat_config.metric_no_merge,
+						  stat_config.metric_no_threshold,
+						  stat_config.all_metrics,
+						  system_wide,
+						  /*default_metricgroup=*/true,
+						  (force_metric_only ||
+						   stat_config.aggr_mode == AGGR_THREAD)
+						  ? NULL : &stat_config.metric_only);
+		zfree(&metrics);
+		metrics_added = true;
+	}
 
 	process_counters();
 
@@ -2291,6 +2315,11 @@ int process_stat_config_event(const struct perf_tool *tool,
 		stat_config.aggr_mode = st->aggr_mode;
 	}
 
+	if (stat_config.metric_only && stat_config.aggr_mode == AGGR_THREAD) {
+		fprintf(stderr, "--metric-only is not supported with --per-thread\n");
+		return -1;
+	}
+
 	if (perf_stat.data.is_pipe)
 		perf_stat_init_aggr_mode();
 	else
@@ -2309,6 +2338,8 @@ int process_stat_config_event(const struct perf_tool *tool,
 
 static int set_maps(struct perf_stat *st)
 {
+	struct evsel *counter;
+
 	if (!st->cpus || !st->threads)
 		return 0;
 
@@ -2320,6 +2351,9 @@ static int set_maps(struct perf_stat *st)
 	if (evlist__alloc_stats(&stat_config, evsel_list, /*alloc_raw=*/true))
 		return -ENOMEM;
 
+	evlist__for_each_entry(evsel_list, counter)
+		counter->supported = false;
+
 	st->maps_allocated = true;
 	return 0;
 }
@@ -2376,9 +2410,9 @@ static struct perf_stat perf_stat = {
 
 static int __cmd_report(int argc, const char **argv)
 {
-	struct perf_session *session;
+	struct perf_session *session = NULL;
 	struct opt_aggr_mode opt_mode = {};
-	const struct option options[] = {
+	struct option options[] = {
 	OPT_STRING('i', "input", &input_name, "file", "input file name"),
 	OPT_BOOLEAN(0, "per-thread", &opt_mode.thread, "aggregate counts per thread"),
 	OPT_BOOLEAN(0, "per-socket", &opt_mode.socket,
@@ -2394,17 +2428,40 @@ static int __cmd_report(int argc, const char **argv)
 	OPT_BOOLEAN(0, "per-node", &opt_mode.node, "aggregate counts per numa node"),
 	OPT_BOOLEAN('A', "no-aggr", &opt_mode.no_aggr,
 		    "disable aggregation across CPUs or PMUs"),
+	OPT_CALLBACK('M', "metrics", &evsel_list, "metric/metric group list",
+		     "display specified metrics or metric groups (separated by ,)",
+		     append_metric_groups),
+	OPT_BOOLEAN(0, "all-metrics", &stat_config.all_metrics,
+		    "display all metrics matching recorded events"),
+	OPT_CALLBACK_NOOPT(0, "metric-only", &stat_config.metric_only, NULL,
+			   "Only print computed metrics. No raw values",
+			   enable_metric_only),
 	OPT_END()
 	};
 	struct stat st;
 	int ret;
 
+	set_option_flag(options, 'M', "metrics", PARSE_OPT_NONEG);
 	argc = parse_options(argc, argv, options, stat_report_usage, 0);
 
 	perf_stat.aggr_mode = opt_aggr_mode_to_aggr_mode(&opt_mode);
 	if (perf_stat.aggr_mode == AGGR_GLOBAL)
 		perf_stat.aggr_mode = AGGR_UNSET; /* No option found so leave unset. */
 
+	if (stat_config.metric_only && perf_stat.aggr_mode == AGGR_THREAD) {
+		fprintf(stderr, "--metric-only is not supported with --per-thread\n");
+		ret = -1;
+		goto out;
+	}
+
+	if (stat_config.csv_output || (stat_config.metric_only && stat_config.json_output)) {
+		/*
+		 * Current CSV and metric-only JSON output doesn't display the
+		 * metric threshold so don't compute it.
+		 */
+		stat_config.metric_no_threshold = true;
+	}
+
 	if (!input_name || !strlen(input_name)) {
 		if (!fstat(STDIN_FILENO, &st) && S_ISFIFO(st.st_mode))
 			input_name = "-";
@@ -2425,8 +2482,11 @@ static int __cmd_report(int argc, const char **argv)
 	perf_stat.tool.stat_round	= process_stat_round_event;
 
 	session = perf_session__new(&perf_stat.data, &perf_stat.tool);
-	if (IS_ERR(session))
-		return PTR_ERR(session);
+	if (IS_ERR(session)) {
+		ret = PTR_ERR(session);
+		session = NULL;
+		goto out;
+	}
 
 	perf_stat.session  = session;
 	stat_config.output = stderr;
@@ -2434,11 +2494,17 @@ static int __cmd_report(int argc, const char **argv)
 	evsel_list         = session->evlist;
 
 	ret = perf_session__process_events(session);
-	if (ret)
-		return ret;
-
-	perf_session__delete(session);
-	return 0;
+out:
+	if (session) {
+		perf_session__delete(session);
+		evsel_list = NULL;
+	} else {
+		evlist__put(evsel_list);
+		evsel_list = NULL;
+	}
+	/* Freed when processing the first stat round, if there was one. */
+	zfree(&metrics);
+	return ret;
 }
 
 static void setup_system_wide(int forks)
@@ -2616,6 +2682,8 @@ int cmd_stat(int argc, const char **argv)
 		OPT_CALLBACK('M', "metrics", &evsel_list, "metric/metric group list",
 			"monitor specified metrics or metric groups (separated by ,)",
 			append_metric_groups),
+		OPT_BOOLEAN(0, "all-metrics", &stat_config.all_metrics,
+			"display all metrics matching recorded events (report only)"),
 		OPT_BOOLEAN_FLAG(0, "all-kernel", &stat_config.all_kernel,
 				"Configure all used events to run in kernel space.",
 				PARSE_OPT_EXCLUSIVE),
diff --git a/tools/perf/util/config.c b/tools/perf/util/config.c
index 0e6b77a0a5e7..a42629ed9e00 100644
--- a/tools/perf/util/config.c
+++ b/tools/perf/util/config.c
@@ -533,6 +533,9 @@ static int perf_stat_config(const char *var, const char *value)
 	if (!strcmp(var, "stat.bpf-counter-events"))
 		evsel__bpf_counter_events = strdup(value);
 
+	if (!strcmp(var, "stat.all-metrics"))
+		stat_config.all_metrics = perf_config_bool(var, value);
+
 	/* Add other config variables here. */
 	return 0;
 }
diff --git a/tools/perf/util/stat.h b/tools/perf/util/stat.h
index 797660de4207..ce0602893e94 100644
--- a/tools/perf/util/stat.h
+++ b/tools/perf/util/stat.h
@@ -82,6 +82,7 @@ struct perf_stat_config {
 	bool			 metric_no_group;
 	bool			 metric_no_merge;
 	bool			 metric_no_threshold;
+	bool			 all_metrics;
 	bool			 hardware_aware_grouping;
 	bool			 stop_read_counter;
 	bool			 iostat_run;
-- 
2.56.1.915.g69d5ec7298-goog

