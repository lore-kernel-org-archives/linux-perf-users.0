Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407268;
	b=RvdvCMrD3VjSrwEUdA44EBM+pMPIv76Oy+RYNWkejE/1lVprf5JoX9Th0ymrb0L67Px6
	 d9OzVsKj7T8Np5bji1zG+4/uYb7h1U6q2XdEPFiMpziWmQr0BfkKnD5kFfdmMXR09tUHP
	 EtUxPnGNN8sbdtbEQ6Vlt6Q2+FP0kBpwSC7d96pD/hzJvgPTHVOwCAwepCWJ758AnGXBu
	 Khe7PMdEMVj5HYhBxzpS/sYF8eJGk6628D1/qBxjRZAVE0sDiM2GcTDYqz6El6wai/Pxs
	 L2reUC2U+ZCzPd8M/aRinW7j1QFFs6k0h+JEFT6psLxGyP0zS4eKPgOakfwXarcC+5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dzw4v4V6nZz+pnmypOvvIr2Oo6HfS8Jrjqo0DIYFU5U=;
	b=c3QqFGzcrU1pG0Ewoax4Xcq//sMeS+BWbmGSR6exvsQzuMW16OE1yxSZazPoztzOgPFX
	 JYDWFCQwdVVBSjZo2WLL8BlYtFt71hI3m5BoKSDGpfvcAf1/eb7ocJFZ5M1eBvIHq98Q5
	 oIJ+Hq6DJrlOjx9PYbb9/EyosqcVWQstGq5CncditBWWeEuRJrAA/XzJe9j+62+sVW9WN
	 gItTSC4tddWvDNlWUXATDt94ewIP+Edcir5y4mVREJKNxzsFJ9I/YYwGNOGyMI7I+K7No
	 x857P6Hpg+JbYYGOr9h462GVyY0+aAOdSx8SaYbP6exZ1RyM9+RE6yGzGH9tToi1FiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mNgpMaXJ;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D3C606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mNgpMaXJ
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so1751043eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407267; x=1798012067; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzw4v4V6nZz+pnmypOvvIr2Oo6HfS8Jrjqo0DIYFU5U=;
        b=mNgpMaXJXKBNVhvvmnt/qRsK2j6Qo9+nW0XVnxOLQIxp8uwpPASylryQJmw7zZoiI2
         SsEI7wMUoSxazglX3w9jsj+BQPLgD8pc/1UfouxIYiZAo1Hz4U5HTofTXnQXMXHzzDLR
         mpoRx0gkVaxUjCbGwOs16VKXKh0HVSZ2fhr4rLSvJNZcGm7V9pU6O4m+CJfXUax91TXd
         3Za2fEBhIz9U+Gz8MUxsZxqU7DHjQEZnAGXr7YYz4AogZZ0eGMTz2iHiXTBVFDWXmYdp
         Iz+V50WTibm7HO2pAtxYDZMLLMN2P4YCKgC0hLiAhyDe6Fmlpv4dXhcqcAja9K8zlqhl
         UJ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407267; x=1798012067;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dzw4v4V6nZz+pnmypOvvIr2Oo6HfS8Jrjqo0DIYFU5U=;
        b=Zoig2T6fpKtJ/7oNND7DnKp+rJLNtFetpedGZ0n7WonbhZ4SECe0rjeyCJD6QGTF9u
         7pjjrVEmObeluh2Dy/DAUasLn19DbiTiDdAEUBd0stMn0kD6PnRTUmc24vnDDeZyg3Mw
         9x/Ua/T7n095b3cv2P6ZhY3m+jvSQvJIV0NzciYCPXRLyMvewwRc9lDPpAQ3gA2ffLSR
         FzHbgbAJw8mRek/fU2mff9EBvjsOkKLm4tF0enCN3h1nY1UvE/C5dBNke8D4C3xw6AL5
         ZqIcmCSByzolULaoSk6Mrl31YV6RWo0LcXG0pD6t1qd0M5E8rl+eZ8Zkvoup0HmuOx5t
         1AeA==
X-Forwarded-Encrypted: i=1; AL+hErH+13k0SeBAtU2xf451xkUTdY8GZCKMy/JzwhNb8Vcc0zTSicqXLmvufwzryg8G2xZqS/xoz++mKAA9e0tXEltr@vger.kernel.org
X-Gm-Message-State: AB4q+uGiUTFOR4NHVPV1okgWWg8PtwFKF4n+VtYmFyFiQLj3feh8ZAKV
	aX4pNvhcln7InGeHl1CjeTQ65QTU+KdyZL0F/6WRpw+o04mvOPENcTObtZwkDImsHxeAOqLXMVH
	44Gn0/rnFXQ==
X-Received: from dycnn11.prod.google.com ([2002:a05:7301:140b:b0:381:e4bb:7fb7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8192:b0:36e:aa5c:7851
 with SMTP id 5a478bee46e88-38a577dbe0amr1753786eec.27.1797407266797; Tue, 15
 Dec 2026 23:47:46 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:57 -0800
In-Reply-To: <20261216074458.971558-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216074458.971558-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216074458.971558-17-irogers@google.com>
Subject: [PATCH 16/16] perf tests parse-metric: Test metric display with
 split-CPU events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	Chun-Tse Shao <ctshao@google.com>, Perry Taylor <perry.taylor@intel.com>, 
	Dapeng Mi <dapeng1.mi@intel.com>, Sandipan Das <sandipan.das@amd.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add test_metric_split_cpus_display() to the "Parse and process metrics"
test using a synthetic per-CPU aggregation callback and online core-PMU
CPUs to verify that evlist__print_counters() in non---metric-only
per-CPU aggregation mode does not skip a representative counter whose
attached metric references a constituent event on another CPU, and does
not set print_free_counters_hint.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/parse-metric.c | 220 ++++++++++++++++++++++++++++++++
 1 file changed, 220 insertions(+)

diff --git a/tools/perf/tests/parse-metric.c b/tools/perf/tests/parse-metric.c
index 872d9a7aa72f..1b36c4fd22aa 100644
--- a/tools/perf/tests/parse-metric.c
+++ b/tools/perf/tests/parse-metric.c
@@ -1,10 +1,19 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/compiler.h>
+#include <linux/zalloc.h>
 #include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
 #include <string.h>
 #include <perf/cpumap.h>
 #include <perf/evlist.h>
+#include <perf/threadmap.h>
+#include "cpumap.h"
+#include "evsel.h"
 #include "metricgroup.h"
+#include "parse-events.h"
+#include "pmu.h"
+#include "target.h"
 #include "tests.h"
 #include "pmu-events/pmu-events.h"
 #include "evlist.h"
@@ -291,6 +300,216 @@ static int test_metric_group(void)
 	return 0;
 }
 
+/**
+ * test_aggr_cpu_id() - Build a synthetic per-CPU aggregation ID.
+ * @cpu: CPU number to populate in the returned aggregation ID.
+ * @data: Unused callback context.
+ *
+ * Avoids reading sysfs topology so the test remains independent of platform
+ * physical_package_id availability.
+ *
+ * Return: An empty &struct aggr_cpu_id with only @cpu populated.
+ */
+static struct aggr_cpu_id test_aggr_cpu_id(struct perf_cpu cpu, void *data __maybe_unused)
+{
+	struct aggr_cpu_id id = aggr_cpu_id__empty();
+
+	id.cpu = cpu;
+	return id;
+}
+
+/**
+ * test_aggr_get_cpu() - &struct perf_stat_config.aggr_get_id wrapper for tests.
+ * @config: Perf stat configuration (unused).
+ * @cpu: CPU number to convert to an aggregation ID.
+ *
+ * Return: Synthetic &struct aggr_cpu_id from test_aggr_cpu_id().
+ */
+static struct aggr_cpu_id test_aggr_get_cpu(struct perf_stat_config *config __maybe_unused,
+					    struct perf_cpu cpu)
+{
+	return test_aggr_cpu_id(cpu, /*data=*/NULL);
+}
+
+/**
+ * test_metric_split_cpus_display() - Verify non-metric-only split-CPU display.
+ *
+ * Verifies that when a metric combines events scoped to different CPUs/sockets
+ * and is attached to one event as its display evsel, non---metric-only output
+ * still prints the metric for the other event's CPU instead of skipping it as
+ * a zero counter, without triggering print_free_counters_hint.
+ *
+ * Return: %0 on success (or if fewer than two CPUs exist), or %-1 on failure.
+ */
+static int test_metric_split_cpus_display(void)
+{
+	struct perf_pmu *core_pmu = perf_pmus__find_core_pmu();
+	struct perf_cpu_map *online = NULL, *pmu_cpus = NULL, *two_cpus = NULL;
+	struct perf_thread_map *threads = NULL;
+	struct perf_cpu cpu0, cpu1;
+	struct evlist *evlist = NULL;
+	struct evsel *ev0, *ev1;
+	struct evsel **metric_events = NULL;
+	struct metric_event *me;
+	struct metric_expr *mexp = NULL;
+	struct stats walltime_stats = {};
+	struct perf_stat_config config = {
+		.aggr_mode = AGGR_NONE,
+		.aggr_get_id = test_aggr_get_cpu,
+		.system_wide = true,
+		.run_count = 1,
+		.walltime_nsecs_stats = &walltime_stats,
+	};
+	struct target target = {
+		.system_wide = true,
+	};
+	struct parse_events_error err;
+	char buf[256], expected0[64], expected1[64];
+	char *out_buf = NULL;
+	size_t out_size = 0;
+	FILE *fp = NULL;
+	int ret = -1;
+
+	if (!core_pmu)
+		return 0;
+
+	online = cpu_map__online();
+	pmu_cpus = perf_cpu_map__is_empty(core_pmu->cpus)
+		   ? perf_cpu_map__get(online)
+		   : perf_cpu_map__intersect(core_pmu->cpus, online);
+	if (perf_cpu_map__nr(pmu_cpus) < 2) {
+		ret = 0;
+		goto out;
+	}
+
+	cpu0 = perf_cpu_map__cpu(pmu_cpus, 0);
+	cpu1 = perf_cpu_map__cpu(pmu_cpus, 1);
+
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+
+	snprintf(buf, sizeof(buf), "%s/cycles,cpu=%d/,%s/instructions,cpu=%d/",
+		 core_pmu->name, cpu0.cpu, core_pmu->name, cpu1.cpu);
+	parse_events_error__init(&err);
+	if (parse_events(evlist, buf, &err)) {
+		parse_events_error__exit(&err);
+		goto out;
+	}
+	parse_events_error__exit(&err);
+
+	if (evlist__nr_entries(evlist) != 2)
+		goto out;
+	ev0 = evlist__first(evlist);
+	ev1 = evsel__next(ev0);
+
+	snprintf(buf, sizeof(buf), "%d,%d", cpu0.cpu, cpu1.cpu);
+	two_cpus = perf_cpu_map__new(buf);
+	threads = perf_thread_map__new_dummy();
+	if (!two_cpus || !threads)
+		goto out;
+	perf_evlist__set_maps(evlist__core(evlist), /*cpus=*/NULL, threads);
+
+	config.aggr_map = cpu_aggr_map__new(two_cpus, test_aggr_cpu_id, /*data=*/NULL,
+					    /*needs_sort=*/false);
+	if (!config.aggr_map || config.aggr_map->nr != 2)
+		goto out;
+
+	if (evlist__alloc_stats(&config, evlist, /*alloc_raw=*/true))
+		goto out;
+
+	/* ev0 only counted on aggr index 0 (cpu0); ev1 only on index 1 (cpu1). */
+	ev0->supported = true;
+	ev0->stats->aggr[0].counts.val = 100;
+	ev0->stats->aggr[0].counts.ena = 100;
+	ev0->stats->aggr[0].counts.run = 100;
+	ev0->stats->aggr[0].nr = 1;
+	ev0->stats->aggr[1].counts.val = 0;
+	ev0->stats->aggr[1].counts.ena = 0;
+	ev0->stats->aggr[1].counts.run = 0;
+	ev0->stats->aggr[1].nr = 0;
+
+	ev1->supported = true;
+	ev1->stats->aggr[0].counts.val = 0;
+	ev1->stats->aggr[0].counts.ena = 0;
+	ev1->stats->aggr[0].counts.run = 0;
+	ev1->stats->aggr[0].nr = 0;
+	ev1->stats->aggr[1].counts.val = 200;
+	ev1->stats->aggr[1].counts.ena = 100;
+	ev1->stats->aggr[1].counts.run = 100;
+	ev1->stats->aggr[1].nr = 1;
+
+	/* Attach a metric referencing both ev0 and ev1 to ev0. */
+	me = metricgroup__lookup(evlist__metric_events(evlist), ev0, /*create=*/true);
+	if (!me)
+		goto out;
+	mexp = zalloc(sizeof(*mexp));
+	metric_events = calloc(3, sizeof(*metric_events));
+	if (!mexp || !metric_events) {
+		free(mexp);
+		free(metric_events);
+		goto out;
+	}
+	metric_events[0] = ev0;
+	metric_events[1] = ev1;
+	mexp->metric_name = strdup("test_split_metric");
+	if (!mexp->metric_name) {
+		free(mexp);
+		free(metric_events);
+		goto out;
+	}
+	mexp->metric_expr = "42";
+	mexp->metric_events = metric_events;
+	list_add_tail(&mexp->nd, &me->head);
+
+	fp = open_memstream(&out_buf, &out_size);
+	if (!fp)
+		goto out;
+	config.output = fp;
+
+	evlist__print_counters(evlist, &config, &target, /*ts=*/NULL, /*argc=*/0, /*argv=*/NULL);
+	fclose(fp);
+	fp = NULL;
+
+	snprintf(expected0, sizeof(expected0), "CPU%d", cpu0.cpu);
+	snprintf(expected1, sizeof(expected1), "CPU%d", cpu1.cpu);
+	if (!out_buf || !strstr(out_buf, expected0) || !strstr(out_buf, expected1)) {
+		pr_debug("Missing expected CPU output in:\n%s\n", out_buf ?: "(null)");
+		goto out;
+	}
+	/* Verify the metric name was printed for both CPUs (at least twice). */
+	{
+		const char *first = strstr(out_buf, "test_split_metric");
+		const char *second = first ? strstr(first + 1, "test_split_metric") : NULL;
+
+		if (!first || !second) {
+			pr_debug("Expected test_split_metric on both CPUs in:\n%s\n", out_buf);
+			goto out;
+		}
+	}
+
+	if (config.print_free_counters_hint) {
+		pr_debug("Unexpected free counters hint for split-CPU metric\n");
+		goto out;
+	}
+
+	ret = 0;
+out:
+	if (fp)
+		fclose(fp);
+	free(out_buf);
+	free(config.aggr_map);
+	if (evlist) {
+		evlist__free_stats(evlist);
+		evlist__put(evlist);
+	}
+	perf_thread_map__put(threads);
+	perf_cpu_map__put(two_cpus);
+	perf_cpu_map__put(pmu_cpus);
+	perf_cpu_map__put(online);
+	return ret;
+}
+
 static int test__parse_metric(struct test_suite *test __maybe_unused, int subtest __maybe_unused)
 {
 	TEST_ASSERT_VAL("IPC failed", test_ipc() == 0);
@@ -300,6 +519,7 @@ static int test__parse_metric(struct test_suite *test __maybe_unused, int subtes
 	TEST_ASSERT_VAL("Memory bandwidth", test_memory_bandwidth() == 0);
 	TEST_ASSERT_VAL("cache_miss_cycles failed", test_cache_miss_cycles() == 0);
 	TEST_ASSERT_VAL("test metric group", test_metric_group() == 0);
+	TEST_ASSERT_VAL("split CPUs display failed", test_metric_split_cpus_display() == 0);
 	return 0;
 }
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

