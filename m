Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618124;
	b=iKXauy/U9ma5uirc0kjZ5zWpGo0yiqNb6Kiqx1t5lHwNAnoE8429hhwm2HgJLev6a68d
	 glDZxpWwJnq4UJme8f3gFjYD/RY2Pd0uYaP33/yWz3E/JGQkWjV7aV4TuuSR/SEm6Oqme
	 miox+25OaYjcqCed6T7LfS4HJVmEU0hW4D4VPRvBP5eMAPX8rBOd/y1VBszVwIoG8wKVy
	 LWmcnge9ZQOD0q5giLv5uqR2UGUESHneOQwznm/AqK0KEBBzAkOQInRR0l6kcEIfCX4z0
	 SlNqbrn8W09pVgIbs2/yATvKGFNFmXiw1Z0QnGkuYV1ZCOFOwTf02OA3UPOD/zzst3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UCyz6JzB3ZQpDYxye6acSCj9ola+36YSzc2OdGaAh64=;
	b=sG2tzlkliw18aKipoc+obErS/avoBZejBbt8KA3b5P4MPEKQD+VC6r6gktDy71v4VwGt
	 guwouBVGxYNEW5pejH1NC9QRBuMMOFFR2Vvp+6NA2JDkviw74ZhkN5KKlwreLS6aHe18m
	 Njagw51FkKhhmtGLJjJziFJPHYQcj+cdDWR6Yj43csQVrnV1GAOoryKyFgAnbtjPH4DG7
	 Yw3tNwfdzgBn3cQIpAhHqWSa+tF5wxvo0JYtcfSHMXhqyJk6QRGuALFBy1PcYp3iqQE8J
	 kH7ymcMwoAfSlMv5upGXLBWEo0qQZpwmofl+nXjS5cQXz4cUp8DTfvmGcORxczK08jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E4QIp1gO;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04431606A684
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04431606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E4QIp1gO
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3846d5f54c1so3245117eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618123; x=1797222923; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UCyz6JzB3ZQpDYxye6acSCj9ola+36YSzc2OdGaAh64=;
        b=E4QIp1gOKM5n5uO6v7bSQcDCvPbMJX4UF4vPzna0cHMhmZad2sfebVHitq9HaLPHub
         g4/Whdr/hvjeWqpWcb2chLxCIaoQVbNrbVYHNfCjORq8fiOhzCGTASPahNQIzdDIsomJ
         zj5afBcQHW61HrLermyoA+vnf99LbppdQ9RfNGawSNsqH5WCq98URwzrbRe2r538cUab
         Ug/O5WXnHZWDpepY9CVPfmDJSVSayGp+9jDBXr4PCSRophs2RySPWyzgiKfoGZBjFoUi
         lmn1BaUMxeXg0aDyzHIlTQbYwrAkuYpjsyGLSuExmAxsUQPKoYcWlSD8C8zL7IXHJ6pK
         TxMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618123; x=1797222923;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UCyz6JzB3ZQpDYxye6acSCj9ola+36YSzc2OdGaAh64=;
        b=dC6Tik71zCFVKtUmywqUbdcIAIe1bmWQxIMBihIrSheGQKn6z1A2Gmz+LFMUFHmkEP
         2DH4ErcXvGWwKaASgcNiths0kX8hUcQZU9OaOJ9M/XBVw1wwxEccmb4IAnokwgkTKgjg
         bXeU093gLTFOzvK6smrlmlOeCTWd8oqgOkS1CLlIARdJJsIFLtlSs4sS1FnFosjeWE9m
         Uq1ItgVnsiDHnBqui1g9zZOZrtQoGqNwrBtANji41hhhWPVSpsRupBQuPWcVM11MnTu4
         1Wpd97FBgYiJcktVw0ERdlzSxy9qzwqIzD6aWvI1YuUcBeoVXgb50zYXxOSWgvhn/tCO
         HwMw==
X-Gm-Message-State: AB4q+uHpXz6cYxfi99vNvnyXjF4G8USzdOBuq82ISUA9xQu/KRZPzs2l
	AIMLUEtPv7YBowD8ogDQogHuHvom9GiRqorKMHl/YbqMLuucaikfPneG6ZbFeWF11vhm/Nk60+b
	m5AMTBUXO4g==
X-Received: from dycuf14.prod.google.com ([2002:a05:7300:10e:b0:37b:806f:5de2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:dc14:b0:386:d917:8d8a
 with SMTP id 5a478bee46e88-3875219719emr13274233eec.27.1796618122933; Sun, 06
 Dec 2026 20:35:22 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:14 -0800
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
Message-ID: <20261207043316.1158103-32-irogers@google.com>
Subject: [PATCH v4 31/32] perf script: Display metrics for perf stat record data
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

perf script displays the counts of each stat round read from a perf stat
record perf.data file. Also display, after each round, the metrics
requested on the perf stat record command line (or all matching metrics
when --all-metrics or stat.all-metrics=true is used), computed from the
counts aggregated across CPUs and threads, for example:

  $ perf stat record -M insn_per_cycle -a sleep 1
  $ perf script
  CPU THREAD         VAL         ENA         RUN        TIME EVENT
  ...
  cpu_atom/cpu-cycles/  metric:      0.7 instructions  insn_per_cycle
  cpu_core/cpu-cycles/  metric:      1.3 instructions  insn_per_cycle

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Documentation/perf-script.txt |   6 ++
 tools/perf/builtin-script.c              | 125 ++++++++++++++++++++++-
 2 files changed, 128 insertions(+), 3 deletions(-)

diff --git a/tools/perf/Documentation/perf-script.txt b/tools/perf/Documentation/perf-script.txt
index 844167017521..ff7a759509af 100644
--- a/tools/perf/Documentation/perf-script.txt
+++ b/tools/perf/Documentation/perf-script.txt
@@ -477,6 +477,12 @@ include::itrace.txt[]
 	default behavior.  If you want to see separate CALLCHAIN_DEFERRED
 	records for some reason, use --no-merge-callchains explicitly.
 
+--all-metrics::
+	Display all metrics that match the recorded stat events in the perf data
+	file, rather than only the metrics requested on the 'perf stat record'
+	command line. Default setting can be changed with
+	"perf config stat.all-metrics=true".
+
 :GMEXAMPLECMD: script
 :GMEXAMPLESUBCMD:
 include::guest-files.txt[]
diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 00f5bf9077d8..f3b5af488dad 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -2334,8 +2334,13 @@ static void script_print_metric(struct perf_stat_config *config __maybe_unused,
 
 	if (!fmt)
 		return;
-	perf_sample__fprintf_start(NULL, mctx->sample, mctx->thread, mctx->evsel,
-				   PERF_RECORD_SAMPLE, mctx->fp);
+	if (mctx->sample) {
+		perf_sample__fprintf_start(NULL, mctx->sample, mctx->thread, mctx->evsel,
+					   PERF_RECORD_SAMPLE, mctx->fp);
+	} else {
+		/* Metric computed from the counts of a perf stat record round. */
+		fputs(evsel__name(mctx->evsel), mctx->fp);
+	}
 	fputs("\tmetric: ", mctx->fp);
 	if (color)
 		color_fprintf(mctx->fp, color, fmt, val);
@@ -3788,26 +3793,130 @@ static void script__setup_sample_type(struct perf_script *script)
 	}
 }
 
+/*
+ * Set up the computation of metrics whose events were all recorded by perf stat
+ * record. Counts are aggregated globally for the metrics.
+ */
+static bool script_stat_metrics_init(struct evlist *evlist)
+{
+	struct perf_thread_map *threads = evlist__core(evlist)->threads;
+	struct evsel *counter;
+	bool need_aggr = false;
+
+	evlist__for_each_entry(evlist, counter) {
+		if (!counter->stats)
+			return false;
+	}
+	/* Metrics may use system_wide, such as for #target_cpu. */
+	stat_config.system_wide = !threads || perf_thread_map__nr(threads) < 1 ||
+				  perf_thread_map__pid(threads, /*idx=*/0) == -1;
+	metricgroup__add_recorded_metrics(evlist, /*metrics=*/NULL,
+					  /*pmu_filter=*/NULL,
+					  /*cputype_filter=*/false,
+					  stat_config.metric_no_group,
+					  stat_config.metric_no_merge,
+					  stat_config.metric_no_threshold,
+					  stat_config.all_metrics,
+					  stat_config.system_wide,
+					  /*default_metricgroup=*/false,
+					  /*metric_only=*/NULL);
+
+	if (rblist__empty(evlist__metric_events(evlist)))
+		return false;
+
+	if (!stat_config.aggr_map) {
+		stat_config.aggr_get_id = script_aggr_cpu_id_get;
+		stat_config.aggr_map =
+			cpu_aggr_map__new(evlist__core(evlist)->user_requested_cpus,
+					  aggr_cpu_id__global, /*data=*/NULL,
+					  /*needs_sort=*/false);
+		if (!stat_config.aggr_map)
+			return false;
+	}
+	/*
+	 * The aggregated stats may already have been allocated, with the
+	 * aggr_map, for metrics computed from samples. Check every evsel in
+	 * case an earlier partial allocation failed partway through.
+	 */
+	evlist__for_each_entry(evlist, counter) {
+		if (!counter->stats->aggr) {
+			need_aggr = true;
+			break;
+		}
+	}
+	if (need_aggr) {
+		evlist__for_each_entry(evlist, counter) {
+			zfree(&counter->stats->aggr);
+			counter->stats->nr_aggr = 0;
+		}
+		if (evlist__alloc_aggr_stats(evlist, stat_config.aggr_map->nr)) {
+			evlist__for_each_entry(evlist, counter) {
+				zfree(&counter->stats->aggr);
+				counter->stats->nr_aggr = 0;
+			}
+			return false;
+		}
+	}
+
+	if (!stat_config.output)
+		stat_config.output = stdout;
+	stat_config.aggr_mode = AGGR_GLOBAL;
+	return true;
+}
+
+static void script_print_stat_metrics(struct evlist *evlist)
+{
+	struct evsel *counter;
+	int aggr_idx;
+
+	evlist__for_each_entry(evlist, counter) {
+		struct perf_stat_output_ctx ctx = {
+			.print_metric = script_print_metric,
+			.new_line = script_new_line,
+			.ctx = &(struct metric_ctx) {
+				.evsel = counter,
+				.fp = stdout,
+			},
+			.force_header = false,
+		};
+
+		cpu_aggr_map__for_each_idx(aggr_idx, stat_config.aggr_map)
+			perf_stat__print_shadow_stats(&stat_config, counter, aggr_idx, &ctx);
+	}
+}
+
 static int process_stat_round_event(const struct perf_tool *tool __maybe_unused,
 				    struct perf_session *session,
 				    union perf_event *event)
 {
 	struct perf_record_stat_round *round = &event->stat_round;
 	struct evsel *counter;
+	static int show_metrics = -1;
+
+	if (show_metrics < 0)
+		show_metrics = script_stat_metrics_init(session->evlist) ? 1 : 0;
+
+	if (show_metrics)
+		evlist__reset_aggr_stats(session->evlist);
 
 	evlist__for_each_entry(session->evlist, counter) {
 		perf_stat_process_counter(&stat_config, counter);
 		process_stat(counter, round->time);
 	}
 
+	if (show_metrics)
+		script_print_stat_metrics(session->evlist);
+
 	process_stat_interval(round->time);
 	return 0;
 }
 
 static int process_stat_config_event(const struct perf_tool *tool __maybe_unused,
-				     struct perf_session *session __maybe_unused,
+				     struct perf_session *session,
 				     union perf_event *event)
 {
+	struct evsel *counter;
+
 	perf_event__read_stat_config(&stat_config, &event->stat_config);
 
 	/*
@@ -3816,6 +3925,13 @@ static int process_stat_config_event(const struct perf_tool *tool __maybe_unused
 	 */
 	stat_config.aggr_mode = AGGR_NONE;
 
+	/*
+	 * Mark counters unsupported until a PERF_RECORD_STAT event is
+	 * processed for them by perf_event__process_stat_event().
+	 */
+	evlist__for_each_entry(session->evlist, counter)
+		counter->supported = false;
+
 	return 0;
 }
 
@@ -4201,6 +4317,8 @@ int cmd_script(int argc, const char **argv)
 		    "Enable LBR callgraph stitching approach"),
 	OPT_BOOLEAN('\0', "merge-callchains", &merge_deferred_callchains,
 		    "Enable merge deferred user callchains"),
+	OPT_BOOLEAN(0, "all-metrics", &stat_config.all_metrics,
+		    "Display all metrics matching recorded stat events"),
 	OPTS_EVSWITCH(&script.evswitch),
 	OPT_END()
 	};
@@ -4572,6 +4690,7 @@ int cmd_script(int argc, const char **argv)
 
 	zstd_fini(&(session->zstd_data));
 	evlist__free_stats(session->evlist);
+	zfree(&stat_config.aggr_map);
 	perf_session__delete(session);
 	perf_script__exit(&script);
 
-- 
2.56.1.915.g69d5ec7298-goog

