Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618004;
	b=k30CT7CUKZn+fVp87F/hYM8gwz4tZNfuy85q2ASKcJcK+n4B5dwW94RKuqMT1A79Zrkk
	 Ds/QCmcAQsdw6CnZbjkiRJOauqjSrHtcZ9itjHcnCl8J/xucTwt2IzuDDfeHriXVCcw4v
	 kzGw4nl9YXciGsufMXdnVonuZz0Vak0pcAcERhAJRFYuvVD8xQsPwJijHN15o0o5XZbT4
	 HUg17nHv2k3mMI188RqvJPLKS+Gt2dyjcRLutKnUCIMexmUDHXuGLCuul8vuRGLhEvdSi
	 HnGIa+afwv+YuM0cojweneWvI3nXQ7jPiXRbCQq85+xE0TghhfGtlCliovzP4FUnFmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4ROxYPXqWXcqj+/7ssP9Qioi0YLYKaqyqy4tj8H3aks=;
	b=Y1E6Gu+R8orAxPYev6CueW8Y6W2wdRfUS5F875sT8JjRhGp6piYVq2/0U6dbvby0/a5o
	 +ZQaPCk72QNswakK5N1HJEXLUN4CUxvWEJRdO9hyNQSESg04D1MZXN9b5On7A/07VoTXF
	 Xi09CaW55pkt3czGoDhWD7/lDN4JHx/8foDw0D3kNEDIdszXns/byN8lStSTOUXANSGY0
	 a5kUAwHpoVWOMEkgEFOPgEBYw/ZQNEJIx8LyZnbIdKtDZ3u17PLEfxHcHY1HEBoV4pwxN
	 Oc7PP8wmWOmMMDjC2X2BzbPOijyWAD8nGl71VO+5w7KbOT4ppwlsqtmcW3SsTqw3eZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AEz0Dmoh;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26DF606A685
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26DF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AEz0Dmoh
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5727b04b81eso1475705b6e.3
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618003; x=1797222803; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ROxYPXqWXcqj+/7ssP9Qioi0YLYKaqyqy4tj8H3aks=;
        b=AEz0Dmohs1QTIKnzi8dEpw+xDAY54rKrux5wnsHfbH3M4MjrZvJZCXCVbPcDB6ZhkZ
         pacrRlaND0cNcjQHN5jSUcBUDmVrlhaOiw4bI513i+KEB3fWh3CHAxZlDhewIaOCvHJ1
         +GEexysJM0UV+F+lFtCRFDUD7v43HzOxbZ/vveK2GH95lGzQRQBzDujjGvHFFy4YJnVk
         dlrXy5tzTzz2qqrakGphNqS8dnMaoKWrlpHhnqe/ITQLhDFh56nedlstJZgWkyl0Gsab
         yNtJpWP14vgWQI9pBcDu4OSPNVJDTHgwL+CibxtUpwom2FowJV8HHGn9cSePLow4Tx4J
         0Z8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618003; x=1797222803;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ROxYPXqWXcqj+/7ssP9Qioi0YLYKaqyqy4tj8H3aks=;
        b=0wxhHJ4lG4xSOpCTj1NUuKwQXgNSqI5RiOm1WoNjdltU7zDP4qyW3hQp6PikNRI1l0
         lD+ehTIRungAIgsx5BBo/xrKZjy5H6Y1dIIRvWDFfxnozlRKkMAR28XXB2Qmqag3/jT4
         jHt4gS1qeLqFdVVh2wE5bX+KfepJBV6OVklFTj0/OgcbB5xJqIdwX7wJELct3YN3BTct
         rv5D/8tpoO978mh/fX8f4qU/f62tyGXXQxU27ULuKciZywau7jQlPJqoxGw952Bh/y3r
         mkYXpNIhIDtU0Z6brDRv5iw+kDSdTywK2eIoxr9eAHNSDzQJn+zTrw/DEJ6EqaTJMGkD
         jB1Q==
X-Gm-Message-State: APuU4Z+Q4Z4zfuR91WWg1cC/nbRO1Apbns6X8B29StTrgTJbd9zY/lhm
	L0TChvf7I/8Izk9PEMbOxaLnGJa1RAIc2R23qr07+de8tkuzF6RHu0OGavgDuS2UCEKpUduE8Zt
	xaTrHOOS7QA==
X-Received: from oixq6-n2.prod.google.com ([2002:a05:6809:246:20b0:567:ffa4:ced0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:23ce:b0:55b:f88d:6e8b
 with SMTP id 5614622812f47-57f205d2b8emr8507447b6e.13.1796618002486; Sun, 06
 Dec 2026 20:33:22 -0800 (PST)
Date: Sun,  6 Dec 2026 20:32:45 -0800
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
Message-ID: <20261207043316.1158103-3-irogers@google.com>
Subject: [PATCH v4 02/32] perf script: Fix metrics computed from samples
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

perf script -F metric computes metrics from the sum of sample periods of
the events, but the computed values were wrong and the output was
garbled:

 - perf_stat_process_counter() replaces each count with its delta from
   the previous raw count. As counts were left as deltas, the next sample
   computed negative deltas for the counts of all CPUs and threads other
   than the sample's. Restore the counts to the running totals after
   processing.

 - Metrics for all events were displayed after every sample. Only display
   the metrics associated with the sampled event.

 - The new_line callback started a metric line that the next metric
   started again. Each metric starts its own line, so make it a no-op.

 - The metric value was written to stdout rather than the event's output
   file.

For example, with whitespace reduced:

  $ perf record -e '{cpu_core/instructions/,cpu_core/cycles/}:S' -a sleep 1
  $ perf script -F comm,cpu,event,period,metric

Before:

  perf [001]  2206 cpu_core/cycles/:
  perf [001] metric: 42972.00 tma_info_inst_mix_instructions
  perf [001] metric: perf [001] metric: 1.20 tma_info_thread_cpi
  perf [001] metric: perf [001] metric: 0.83 tma_info_thread_ipc
  perf [001] metric: 51762.00 tma_info_thread_clks
  perf [001]   804 cpu_core/instructions/:
  perf [001] metric: 18446744073709549568.00 tma_info_inst_mix_instructions

After:

  perf [001]  2206 cpu_core/cycles/:
  perf [001] metric: 67668.00 tma_info_thread_clks
  perf [001]   804 cpu_core/instructions/:
  perf [001] metric: 46758.00 tma_info_inst_mix_instructions
  perf [001] metric:     1.45 tma_info_thread_cpi
  perf [001] metric:     0.69 tma_info_thread_ipc

Before, the cpu_core/cycles/ sample is followed by the metrics of both
events, such as tma_info_inst_mix_instructions that only uses the
instructions event, rather than just tma_info_thread_clks. The CPI and
IPC lines repeat the "perf [001] metric:" prefix as script_new_line()
started a line that script_print_metric() started again. The following
cpu_core/instructions/ sample shows tma_info_inst_mix_instructions as
18446744073709549568, a negative delta, as the counts of the other CPUs
were left as deltas by the previous sample. The same deltas made the
before tma_info_thread_clks value of 51762 too small.

After, each sample is followed only by the metrics of the sampled event,
one per line, and the metric values are computed from the running totals
of the sample periods of all CPUs.

Fixes: 4bd1bef8bba2 ("perf script: Allow computing 'perf stat' style metrics")
Fixes: 3622990efaab ("perf script: Change metric format to use json metrics")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-script.c | 29 +++++++++++++----------------
 tools/perf/util/stat.c      |  2 +-
 tools/perf/util/stat.h      |  1 +
 3 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 88aaf9cfd132..81de08fd7eec 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -2340,18 +2340,14 @@ static void script_print_metric(struct perf_stat_config *config __maybe_unused,
 	if (color)
 		color_fprintf(mctx->fp, color, fmt, val);
 	else
-		printf(fmt, val);
+		fprintf(mctx->fp, fmt, val);
 	fprintf(mctx->fp, " %s\n", unit);
 }
 
 static void script_new_line(struct perf_stat_config *config __maybe_unused,
-			    void *ctx)
+			    void *ctx __maybe_unused)
 {
-	struct metric_ctx *mctx = ctx;
-
-	perf_sample__fprintf_start(NULL, mctx->sample, mctx->thread, mctx->evsel,
-				   PERF_RECORD_SAMPLE, mctx->fp);
-	fputs("\tmetric: ", mctx->fp);
+	/* Each metric is printed on its own line by script_print_metric(). */
 }
 
 struct script_find_metrics_args {
@@ -2524,7 +2520,6 @@ static void perf_sample__fprint_metric(struct thread *thread,
 	};
 	struct perf_counts_values *count, *old_count;
 	int cpu_map_idx, thread_map_idx, aggr_idx;
-	struct evsel *pos;
 
 	if (!init_metrics) {
 		/* One time initialization of stat_config and metric data. */
@@ -2593,14 +2588,16 @@ static void perf_sample__fprint_metric(struct thread *thread,
 	/* Update the aggregated stats. */
 	perf_stat_process_counter(&stat_config, evsel);
 
-	/* Display all metrics. */
-	evlist__for_each_entry(evsel->evlist, pos) {
-		cpu_aggr_map__for_each_idx(aggr_idx, stat_config.aggr_map) {
-			perf_stat__print_shadow_stats(&stat_config, pos,
-						aggr_idx,
-						&ctx);
-		}
-	}
+	/*
+	 * Processing the counter replaced the counts with deltas from the
+	 * previous raw counts. Restore the running totals so that only the
+	 * next sample's period is added to the aggregated stats.
+	 */
+	evsel__copy_prev_raw_counts(evsel);
+
+	/* Display the metrics associated with the sampled event. */
+	cpu_aggr_map__for_each_idx(aggr_idx, stat_config.aggr_map)
+		perf_stat__print_shadow_stats(&stat_config, evsel, aggr_idx, &ctx);
 }
 
 static bool show_event(struct perf_sample *sample,
diff --git a/tools/perf/util/stat.c b/tools/perf/util/stat.c
index 2f3dce698d1f..4f4e60f42eb0 100644
--- a/tools/perf/util/stat.c
+++ b/tools/perf/util/stat.c
@@ -248,7 +248,7 @@ void evlist__reset_prev_raw_counts(struct evlist *evlist)
 		evsel__reset_prev_raw_counts(evsel);
 }
 
-static void evsel__copy_prev_raw_counts(struct evsel *evsel)
+void evsel__copy_prev_raw_counts(struct evsel *evsel)
 {
 	int nthreads = perf_thread_map__nr(evsel->core.threads);
 
diff --git a/tools/perf/util/stat.h b/tools/perf/util/stat.h
index e3598037a6aa..797660de4207 100644
--- a/tools/perf/util/stat.h
+++ b/tools/perf/util/stat.h
@@ -177,6 +177,7 @@ int evlist__alloc_stats(struct perf_stat_config *config,
 void evlist__free_stats(struct evlist *evlist);
 void evlist__reset_stats(struct evlist *evlist);
 void evlist__reset_prev_raw_counts(struct evlist *evlist);
+void evsel__copy_prev_raw_counts(struct evsel *evsel);
 void evlist__copy_prev_raw_counts(struct evlist *evlist);
 void evlist__save_aggr_prev_raw_counts(struct evlist *evlist);
 
-- 
2.56.1.915.g69d5ec7298-goog

