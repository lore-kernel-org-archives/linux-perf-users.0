Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346641;
	b=A/+slsoZoDN95PEO1xKEiPeMKqx579NxibSpTXD27IOjXRJ2laE55/KZneE6+EGb8VcY
	 RwIGd7TpRbX6tqoec2yYxw9/ss6+DhVvvvW6SgBY8z+P0aMtrlqSmmVf+gGLJidv8/Rb5
	 G73mJmUhrzEwzRyOL922GVosrx2Ps6j+QE9VtdSXTCTvIQWii6IbA1DbbN3sKSt7uG9co
	 sfj3Xa1XK/Oh2fdepUIjll0XYFCGjlTRy5P206hofKoT5V46jM9s2pn2NKXosSWuaDGHX
	 DawD5361Bu98upa0yCx14o16l0tsefIU+KsYjqF9wUmxVWr7aWJZKUhdRAeMjlNNzZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+ZQgIcuxyJ86TEG+m3lO3s1V4NtmTi8p3vc4M47kv0k=;
	b=Qa+GbmCwzWkQz9DI0RW5seG/+89SVER30laZnZ+uvigK0vYsk8j17uN3Mix9COA+EFxN
	 ebSC73NW9RF7rjEnuBF2wms4z3P5uXsJnm2jipyqNBecqveRpJnP5GbIqXRCB6z59sBO1
	 Zb7+hjxQGnu42gMuKmD3ZZfQkyz+sVto91/1sI20TtVPKByQgn86BcjyLLJ0rJZVMcpX2
	 kM8VvX3bLV2jkKSnQMTZ2aXkxR5jz9CQZuURjozvXrjU9e79AWk98+44JEKyoJ9r2zufN
	 7ifHM8VK2wZhOQN0esQ80G4OMqISw9u7ic65q8FNg+u0blxCURLaqiJLMnQ7qHtTiXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FrRMGh5n;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18909606A32D
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18909606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FrRMGh5n
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5cd84292dso455017c88.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 17:10:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796346639; x=1796951439; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZQgIcuxyJ86TEG+m3lO3s1V4NtmTi8p3vc4M47kv0k=;
        b=FrRMGh5nY3PBCHHlvFYiPUs5XDnRl9GxbHojQHSBeV/lX5d0BL4a/YLD3kzwo3OdlG
         LmxbbH450BXrnK8T4N2LCzEjErAoqLMc3iFSm4Hj1bFU5RyiwPsVehPhdOFMzF4yLAJk
         gPTnMbU1ttYq2OurEeKUDsXundC/004WC40Phd1nDw9BnxZddz8rKRHhCxzBbK5l7V6Y
         J6az2wbzDZID+iT8mYZTnz7F3kPKDvGTzFSlJmHXe5Yz/ogG+Plmzjh7M9QlntAUZScK
         2CbrJBryIgtp6TLIER/VSFURqlu9l+Q7OwR9j7k3FfnrQmu10EUulHVIlAVlVqcsfyw5
         0PTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346639; x=1796951439;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZQgIcuxyJ86TEG+m3lO3s1V4NtmTi8p3vc4M47kv0k=;
        b=VV8deN5vnHdFQIr1nFPNvCh04BOFcY+NHRSjzJmqPKx9tZ/VsBSOBdLUcU3pdkqtq2
         izjflrnbCiGAzuUBMcyvfWqIjzOaoK7qHtSQpivrrqJApmSHKfAJgPnIVjLCYvxr37qE
         VDVDUSfQv5pXXygIK2pCqwg60aOgsvamDSNxZe/A+Vg2zTEg/3Belh7DcfJ8F1satYmK
         41nYhv54N7lIZRgyLefMbedQ54bmSTXJaV6zelA/J5BAVeNFjLL+S1IrQ3rsBKg17ffI
         gncjdpcES5toD+OaJBN4lkQLgaV658Fjsr2OitnAg3YSElaNHpVGvOpE82ouqasz2yus
         0wzQ==
X-Gm-Message-State: APuU4Z9U0YUl64qVXb39Gb++2OVgZ8pUCzDDGewG6Arp9l0sWJzly5hc
	JiyoI+57kMObgaHmURHBb9i9kxCHi1K5fBEFbUjCKCgPfqf4WcW8GEt32bOO6gbsDW1F+JIxNnz
	wfdxNzDydTg==
X-Received: from dlea12-n1.prod.google.com ([2002:a05:701b:420c:10b0:1a2:fac5:d706])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:286:10b0:1b2:42db:8a5d
 with SMTP id a92af1059eb24-1b5d70c728amr481784c88.3.1796346638723; Thu, 03
 Dec 2026 17:10:38 -0800 (PST)
Date: Thu,  3 Dec 2026 17:10:20 -0800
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
Message-ID: <20261204011029.1946921-4-irogers@google.com>
Subject: [PATCH v3 03/11] perf pmu-layer: Introduce stateless struct pmu_layer
 abstraction and builtin adapter
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Introduce tools/perf/util/pmu-layer.[ch] defining a stateless VTable
abstraction (struct pmu_layer_ops) for resolving and enumerating PMU
events, metrics, and metricgroup descriptions top-down into struct
perf_pmu's owned aliases, metrics, and metricgroups hashmaps, sharing
struct perf_pmu_alias, struct perf_pmu_metric, and struct
perf_pmu_metricgroup privately between pmu.c and pmu-layer.c via
pmu-layer.h rather than exposing them in pmu.h.

Implement the compiled-in block-compressed adapters
(PMU_LAYER_BUILTIN_CPU and PMU_LAYER_BUILTIN_COMMON) wrapping
pmu_events_table, pmu_metrics_table, uncore/system PMU compat tables,
and describe_metricgroup() with "first non-empty attribute wins"
merging semantics.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/empty-pmu-events.c |   21 +-
 tools/perf/pmu-events/jevents.py         |   21 +-
 tools/perf/pmu-events/pmu-events.h       |   14 +
 tools/perf/util/Build                    |    1 +
 tools/perf/util/pmu-layer.c              | 1176 ++++++++++++++++++++++
 tools/perf/util/pmu-layer.h              |  402 ++++++++
 tools/perf/util/pmu.c                    |  234 +----
 7 files changed, 1635 insertions(+), 234 deletions(-)
 create mode 100644 tools/perf/util/pmu-layer.c
 create mode 100644 tools/perf/util/pmu-layer.h

diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-events/empty-pmu-events.c
index 5a4f4dede1f9..e5c39117286e 100644
--- a/tools/perf/pmu-events/empty-pmu-events.c
+++ b/tools/perf/pmu-events/empty-pmu-events.c
@@ -5760,21 +5760,34 @@ static int pmu_metrics_table__find_metric_pmu(const struct pmu_metrics_table *ta
 	return PMU_METRICS__NOT_FOUND;
 }
 
-int pmu_metrics_table__for_each_metric(const struct pmu_metrics_table *table,
-				     pmu_metric_iter_fn fn,
-				     void *data)
+int pmu_metrics_table__for_each_pmu_metric(const struct pmu_metrics_table *table,
+					   struct perf_pmu *pmu,
+					   pmu_metric_iter_fn fn,
+					   void *data)
 {
 	if (!table)
 		return 0;
 	for (size_t i = 0; i < table->num_pmus; i++) {
-		int ret = pmu_metrics_table__for_each_metric_pmu(table, &table->pmus[i], fn, data);
+		const struct pmu_table_entry *table_pmu = &table->pmus[i];
+		int ret;
+
+		if (pmu && !perf_pmu__name_wildcard_match(pmu, table_pmu->pmu_name))
+			continue;
 
+		ret = pmu_metrics_table__for_each_metric_pmu(table, table_pmu, fn, data);
 		if (ret)
 			return ret;
 	}
 	return 0;
 }
 
+int pmu_metrics_table__for_each_metric(const struct pmu_metrics_table *table,
+				     pmu_metric_iter_fn fn,
+				     void *data)
+{
+	return pmu_metrics_table__for_each_pmu_metric(table, /*pmu=*/NULL, fn, data);
+}
+
 int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 				 struct perf_pmu *pmu,
 				 const char *metric,
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 50bfce7d07d4..fdd984c42087 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -1862,21 +1862,34 @@ static int pmu_metrics_table__find_metric_pmu(const struct pmu_metrics_table *ta
 \treturn PMU_METRICS__NOT_FOUND;
 }
 
-int pmu_metrics_table__for_each_metric(const struct pmu_metrics_table *table,
-\t\t\t\t     pmu_metric_iter_fn fn,
-\t\t\t\t     void *data)
+int pmu_metrics_table__for_each_pmu_metric(const struct pmu_metrics_table *table,
+\t\t\t\t\t   struct perf_pmu *pmu,
+\t\t\t\t\t   pmu_metric_iter_fn fn,
+\t\t\t\t\t   void *data)
 {
 \tif (!table)
 \t\treturn 0;
 \tfor (size_t i = 0; i < table->num_pmus; i++) {
-\t\tint ret = pmu_metrics_table__for_each_metric_pmu(table, &table->pmus[i], fn, data);
+\t\tconst struct pmu_table_entry *table_pmu = &table->pmus[i];
+\t\tint ret;
+
+\t\tif (pmu && !perf_pmu__name_wildcard_match(pmu, table_pmu->pmu_name))
+\t\t\tcontinue;
 
+\t\tret = pmu_metrics_table__for_each_metric_pmu(table, table_pmu, fn, data);
 \t\tif (ret)
 \t\t\treturn ret;
 \t}
 \treturn 0;
 }
 
+int pmu_metrics_table__for_each_metric(const struct pmu_metrics_table *table,
+\t\t\t\t     pmu_metric_iter_fn fn,
+\t\t\t\t     void *data)
+{
+\treturn pmu_metrics_table__for_each_pmu_metric(table, /*pmu=*/NULL, fn, data);
+}
+
 int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 \t\t\t\t struct perf_pmu *pmu,
 \t\t\t\t const char *metric,
diff --git a/tools/perf/pmu-events/pmu-events.h b/tools/perf/pmu-events/pmu-events.h
index 3d1b2090f67f..73fb114e94d0 100644
--- a/tools/perf/pmu-events/pmu-events.h
+++ b/tools/perf/pmu-events/pmu-events.h
@@ -113,6 +113,20 @@ int pmu_events_table__find_event(const struct pmu_events_table *table,
 size_t pmu_events_table__num_events(const struct pmu_events_table *table,
 				    struct perf_pmu *pmu);
 
+/**
+ * pmu_metrics_table__for_each_pmu_metric - Iterate metrics matching @pmu in @table.
+ * @table: Compiled-in metrics table to scan (NULL-safe).
+ * @pmu: Optional PMU filter matched via perf_pmu__name_wildcard_match() before
+ *       decompressing metric entries (NULL iterates all PMU buckets in @table).
+ * @fn: Callback invoked for each matching metric.
+ * @data: Opaque caller context passed to @fn.
+ *
+ * Return: 0 on completion, or the first non-zero return value from @fn.
+ */
+int pmu_metrics_table__for_each_pmu_metric(const struct pmu_metrics_table *table,
+					   struct perf_pmu *pmu,
+					   pmu_metric_iter_fn fn,
+					   void *data);
 int pmu_metrics_table__for_each_metric(const struct pmu_metrics_table *table, pmu_metric_iter_fn fn,
 				     void *data);
 const char *pmu_metrics_table__name(const struct pmu_metrics_table *table);
diff --git a/tools/perf/util/Build b/tools/perf/util/Build
index 2c1f880c4c47..ae681b863ea7 100644
--- a/tools/perf/util/Build
+++ b/tools/perf/util/Build
@@ -86,6 +86,7 @@ perf-util-y += thread_map.o
 perf-util-y += parse-events-flex.o
 perf-util-y += parse-events-bison.o
 perf-util-y += pmu.o
+perf-util-y += pmu-layer.o
 perf-util-y += pmus.o
 perf-util-y += pmu-flex.o
 perf-util-y += pmu-bison.o
diff --git a/tools/perf/util/pmu-layer.c b/tools/perf/util/pmu-layer.c
new file mode 100644
index 000000000000..8552291f899a
--- /dev/null
+++ b/tools/perf/util/pmu-layer.c
@@ -0,0 +1,1176 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <errno.h>
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <strings.h>
+#include <linux/compiler.h>
+#include <linux/err.h>
+#include <linux/zalloc.h>
+#include "debug.h"
+#include "hashmap.h"
+#include "pmu.h"
+#include "pmu-layer.h"
+#include "pmu-events/pmu-events.h"
+
+static struct pmu_layer *pmu_layers;
+static size_t nr_pmu_layers;
+static bool pmu_layers_initialized;
+
+static struct perf_pmu_alias *pmu_layer_alloc_alias(const char *name)
+{
+	struct perf_pmu_alias *alias = zalloc(sizeof(*alias));
+
+	if (!alias)
+		return NULL;
+
+	alias->name = strdup(name);
+	if (!alias->name) {
+		free(alias);
+		return NULL;
+	}
+	alias->scale = 1.0;
+	alias->unit[0] = '\0';
+	return alias;
+}
+
+static struct perf_pmu_alias *pmu_layer_get_or_create_alias(struct perf_pmu *pmu,
+							    const char *name)
+{
+	struct perf_pmu_alias *alias = NULL, *old_alias = NULL;
+
+	if (hashmap__find(pmu->aliases, name, &alias))
+		return alias;
+
+	alias = pmu_layer_alloc_alias(name);
+	if (!alias)
+		return NULL;
+
+	if (hashmap__set(pmu->aliases, alias->name, alias,
+			 /*old_key=*/NULL, &old_alias)) {
+		perf_pmu_free_alias(alias);
+		return NULL;
+	}
+	perf_pmu_free_alias(old_alias);
+	return alias;
+}
+
+static struct perf_pmu_metric *pmu_layer_alloc_metric(const char *name)
+{
+	struct perf_pmu_metric *metric = zalloc(sizeof(*metric));
+
+	if (!metric)
+		return NULL;
+
+	metric->metric_name = strdup(name);
+	if (!metric->metric_name) {
+		free(metric);
+		return NULL;
+	}
+	return metric;
+}
+
+static struct perf_pmu_metric *pmu_layer_get_or_create_metric(struct perf_pmu *pmu,
+							      const char *name)
+{
+	struct perf_pmu_metric *metric = NULL, *old_metric = NULL;
+
+	if (hashmap__find(pmu->metrics, name, &metric))
+		return metric;
+
+	metric = pmu_layer_alloc_metric(name);
+	if (!metric)
+		return NULL;
+
+	if (hashmap__set(pmu->metrics, metric->metric_name, metric,
+			 /*old_key=*/NULL, &old_metric)) {
+		perf_pmu_free_metric(metric);
+		return NULL;
+	}
+	perf_pmu_free_metric(old_metric);
+	return metric;
+}
+
+static int pmu_layer_merge_pe(struct perf_pmu_alias *alias,
+			      const struct pmu_event *pe,
+			      bool is_common)
+{
+	int ret = 0;
+
+	if (pe->event) {
+		if (is_common) {
+			if (!alias->legacy_terms) {
+				alias->legacy_terms = strdup(pe->event);
+				if (!alias->legacy_terms)
+					return -ENOMEM;
+			}
+		} else if (!alias->terms) {
+			alias->terms = strdup(pe->event);
+			if (!alias->terms)
+				return -ENOMEM;
+		}
+	}
+
+	if (!alias->desc && pe->desc) {
+		alias->desc = strdup(pe->desc);
+		if (!alias->desc)
+			return -ENOMEM;
+	}
+	if (!alias->long_desc && pe->long_desc) {
+		alias->long_desc = strdup(pe->long_desc);
+		if (!alias->long_desc)
+			return -ENOMEM;
+	}
+	if (!alias->topic && pe->topic) {
+		alias->topic = strdup(pe->topic);
+		if (!alias->topic)
+			return -ENOMEM;
+	}
+	if (!alias->pmu_name && pe->pmu && strcmp(pe->pmu, "default_core")) {
+		alias->pmu_name = strdup(pe->pmu);
+		if (!alias->pmu_name)
+			return -ENOMEM;
+	}
+	if (!alias->compat && pe->compat) {
+		alias->compat = strdup(pe->compat);
+		if (!alias->compat)
+			return -ENOMEM;
+	}
+
+	if (!alias->has_per_pkg && pe->perpkg) {
+		alias->per_pkg = true;
+		alias->has_per_pkg = true;
+	}
+	if (!alias->has_deprecated && pe->deprecated) {
+		alias->deprecated = true;
+		alias->has_deprecated = true;
+	}
+
+	if (pe->unit && (!alias->has_scale || !alias->has_unit)) {
+		char *unit_str = NULL;
+		double sval = 1.0;
+
+		ret = perf_pmu__convert_scale(pe->unit, &unit_str, &sval);
+		if (ret)
+			return ret;
+		if (!alias->has_scale) {
+			alias->scale = sval;
+			alias->has_scale = true;
+		}
+		if (!alias->has_unit && unit_str) {
+			snprintf(alias->unit, sizeof(alias->unit), "%s", unit_str);
+			alias->has_unit = true;
+		}
+	}
+
+	if (!alias->has_retire_lat_mean && pe->retirement_latency_mean) {
+		ret = perf_pmu__convert_scale(pe->retirement_latency_mean, NULL,
+					      &alias->retirement_latency_mean);
+		if (ret)
+			return ret;
+		alias->has_retire_lat_mean = true;
+	}
+	if (!alias->has_retire_lat_min && pe->retirement_latency_min) {
+		ret = perf_pmu__convert_scale(pe->retirement_latency_min, NULL,
+					      &alias->retirement_latency_min);
+		if (ret)
+			return ret;
+		alias->has_retire_lat_min = true;
+	}
+	if (!alias->has_retire_lat_max && pe->retirement_latency_max) {
+		ret = perf_pmu__convert_scale(pe->retirement_latency_max, NULL,
+					      &alias->retirement_latency_max);
+		if (ret)
+			return ret;
+		alias->has_retire_lat_max = true;
+	}
+
+	return 0;
+}
+
+static int pmu_layer_merge_pm(struct perf_pmu_metric *metric,
+			      const struct pmu_metric *pm)
+{
+	if (!metric->pmu && pm->pmu) {
+		metric->pmu = strdup(pm->pmu);
+		if (!metric->pmu)
+			return -ENOMEM;
+	}
+	if (!metric->metric_expr && pm->metric_expr) {
+		metric->metric_expr = strdup(pm->metric_expr);
+		if (!metric->metric_expr)
+			return -ENOMEM;
+	}
+	if (!metric->metric_group && pm->metric_group) {
+		metric->metric_group = strdup(pm->metric_group);
+		if (!metric->metric_group)
+			return -ENOMEM;
+	}
+	if (!metric->metric_threshold && pm->metric_threshold) {
+		metric->metric_threshold = strdup(pm->metric_threshold);
+		if (!metric->metric_threshold)
+			return -ENOMEM;
+	}
+	if (!metric->unit && pm->unit) {
+		metric->unit = strdup(pm->unit);
+		if (!metric->unit)
+			return -ENOMEM;
+	}
+	if (!metric->compat && pm->compat) {
+		metric->compat = strdup(pm->compat);
+		if (!metric->compat)
+			return -ENOMEM;
+	}
+	if (!metric->desc && pm->desc) {
+		metric->desc = strdup(pm->desc);
+		if (!metric->desc)
+			return -ENOMEM;
+	}
+	if (!metric->long_desc && pm->long_desc) {
+		metric->long_desc = strdup(pm->long_desc);
+		if (!metric->long_desc)
+			return -ENOMEM;
+	}
+	if (!metric->metricgroup_no_group && pm->metricgroup_no_group) {
+		metric->metricgroup_no_group = strdup(pm->metricgroup_no_group);
+		if (!metric->metricgroup_no_group)
+			return -ENOMEM;
+	}
+	if (!metric->default_metricgroup_name && pm->default_metricgroup_name) {
+		metric->default_metricgroup_name = strdup(pm->default_metricgroup_name);
+		if (!metric->default_metricgroup_name)
+			return -ENOMEM;
+	}
+	if (!metric->has_aggr_mode && pm->aggr_mode) {
+		metric->aggr_mode = pm->aggr_mode;
+		metric->has_aggr_mode = true;
+	}
+	if (!metric->has_event_grouping && pm->event_grouping != MetricGroupEvents) {
+		metric->event_grouping = pm->event_grouping;
+		metric->has_event_grouping = true;
+	}
+	if (!metric->has_default_show_events && pm->default_show_events) {
+		metric->default_show_events = true;
+		metric->has_default_show_events = true;
+	}
+	return 0;
+}
+
+struct builtin_find_event_ctx {
+	struct perf_pmu *pmu;
+	const char *name;
+	struct perf_pmu_alias *alias;
+	bool is_common;
+};
+
+static int builtin_find_event_cb(const struct pmu_event *pe,
+				 const struct pmu_events_table *table __maybe_unused,
+				 void *vdata)
+{
+	struct builtin_find_event_ctx *ctx = vdata;
+
+	return pmu_layer_merge_pe(ctx->alias, pe, ctx->is_common);
+}
+
+static int builtin_find_sys_event_cb(const struct pmu_event *pe,
+				     const struct pmu_events_table *table __maybe_unused,
+				     void *vdata)
+{
+	struct builtin_find_event_ctx *ctx = vdata;
+	int ret;
+
+	if (!pe->name || !pe->compat || !pe->pmu)
+		return 0;
+	if (strcasecmp(pe->name, ctx->name) != 0)
+		return 0;
+	if (!perf_pmu__name_wildcard_match(ctx->pmu, pe->pmu))
+		return 0;
+	if (!pmu_uncore_identifier_match(pe->compat, ctx->pmu->id))
+		return 0;
+	ret = pmu_layer_merge_pe(ctx->alias, pe, /*is_common=*/false);
+	return ret ? ret : 1;
+}
+
+struct builtin_iter_event_ctx {
+	struct perf_pmu *pmu;
+	bool is_common;
+	bool override_existing;
+};
+
+static int pmu_layer_override_pe(struct perf_pmu_alias *alias,
+				 const struct pmu_event *pe)
+{
+	char *new_terms = NULL, *new_desc = NULL, *new_long_desc = NULL;
+	char *new_topic = NULL, *new_pmu_name = NULL, *new_compat = NULL;
+	char *unit_str = NULL;
+	double new_scale = 1.0, new_rl_mean = 0, new_rl_min = 0, new_rl_max = 0;
+	int ret = 0;
+
+	if (pe->event) {
+		new_terms = strdup(pe->event);
+		if (!new_terms)
+			return -ENOMEM;
+	}
+	if (pe->desc) {
+		new_desc = strdup(pe->desc);
+		if (!new_desc) {
+			ret = -ENOMEM;
+			goto out_err;
+		}
+	}
+	if (pe->long_desc) {
+		new_long_desc = strdup(pe->long_desc);
+		if (!new_long_desc) {
+			ret = -ENOMEM;
+			goto out_err;
+		}
+	}
+	if (pe->topic) {
+		new_topic = strdup(pe->topic);
+		if (!new_topic) {
+			ret = -ENOMEM;
+			goto out_err;
+		}
+	}
+	if (pe->pmu && strcmp(pe->pmu, "default_core")) {
+		new_pmu_name = strdup(pe->pmu);
+		if (!new_pmu_name) {
+			ret = -ENOMEM;
+			goto out_err;
+		}
+	}
+	if (pe->compat) {
+		new_compat = strdup(pe->compat);
+		if (!new_compat) {
+			ret = -ENOMEM;
+			goto out_err;
+		}
+	}
+	if (pe->unit) {
+		ret = perf_pmu__convert_scale(pe->unit, &unit_str, &new_scale);
+		if (ret)
+			goto out_err;
+	}
+	if (pe->retirement_latency_mean) {
+		ret = perf_pmu__convert_scale(pe->retirement_latency_mean, NULL,
+					      &new_rl_mean);
+		if (ret)
+			goto out_err;
+	}
+	if (pe->retirement_latency_min) {
+		ret = perf_pmu__convert_scale(pe->retirement_latency_min, NULL,
+					      &new_rl_min);
+		if (ret)
+			goto out_err;
+	}
+	if (pe->retirement_latency_max) {
+		ret = perf_pmu__convert_scale(pe->retirement_latency_max, NULL,
+					      &new_rl_max);
+		if (ret)
+			goto out_err;
+	}
+
+	if (new_terms) {
+		if (alias->terms_from_legacy && !alias->legacy_terms) {
+			alias->legacy_terms = alias->terms;
+			alias->terms = NULL;
+			alias->terms_from_legacy = false;
+		} else {
+			free(alias->terms);
+		}
+		alias->terms = new_terms;
+	}
+	if (new_desc) {
+		free(alias->desc);
+		alias->desc = new_desc;
+	}
+	if (new_long_desc) {
+		free(alias->long_desc);
+		alias->long_desc = new_long_desc;
+	}
+	if (new_topic) {
+		free(alias->topic);
+		alias->topic = new_topic;
+	}
+	if (new_pmu_name) {
+		free(alias->pmu_name);
+		alias->pmu_name = new_pmu_name;
+	}
+	if (new_compat) {
+		free(alias->compat);
+		alias->compat = new_compat;
+	}
+	if (pe->perpkg) {
+		alias->per_pkg = true;
+		alias->has_per_pkg = true;
+	}
+	if (pe->deprecated) {
+		alias->deprecated = true;
+		alias->has_deprecated = true;
+	}
+	if (pe->unit) {
+		alias->scale = new_scale;
+		alias->has_scale = true;
+		if (unit_str) {
+			snprintf(alias->unit, sizeof(alias->unit), "%s", unit_str);
+			alias->has_unit = true;
+		}
+	}
+	if (pe->retirement_latency_mean) {
+		alias->retirement_latency_mean = new_rl_mean;
+		alias->has_retire_lat_mean = true;
+	}
+	if (pe->retirement_latency_min) {
+		alias->retirement_latency_min = new_rl_min;
+		alias->has_retire_lat_min = true;
+	}
+	if (pe->retirement_latency_max) {
+		alias->retirement_latency_max = new_rl_max;
+		alias->has_retire_lat_max = true;
+	}
+	return 0;
+
+out_err:
+	free(new_terms);
+	free(new_desc);
+	free(new_long_desc);
+	free(new_topic);
+	free(new_pmu_name);
+	free(new_compat);
+	return ret;
+}
+
+static int builtin_for_each_event_cb(const struct pmu_event *pe,
+				     const struct pmu_events_table *table __maybe_unused,
+				     void *vdata)
+{
+	struct builtin_iter_event_ctx *ctx = vdata;
+	struct perf_pmu_alias *alias;
+
+	if (!pe->name)
+		return 0;
+
+	alias = pmu_layer_get_or_create_alias(ctx->pmu, pe->name);
+	if (!alias)
+		return -ENOMEM;
+	if (ctx->override_existing)
+		return pmu_layer_override_pe(alias, pe);
+	if (alias->resolved)
+		return 0;
+
+	return pmu_layer_merge_pe(alias, pe, ctx->is_common);
+}
+
+static int builtin_for_each_sys_event_cb(const struct pmu_event *pe,
+					 const struct pmu_events_table *table __maybe_unused,
+					 void *vdata)
+{
+	struct builtin_iter_event_ctx *ctx = vdata;
+	struct perf_pmu_alias *alias;
+
+	if (!pe->name || !pe->compat || !pe->pmu)
+		return 0;
+	if (!perf_pmu__name_wildcard_match(ctx->pmu, pe->pmu))
+		return 0;
+	if (!pmu_uncore_identifier_match(pe->compat, ctx->pmu->id))
+		return 0;
+
+	alias = pmu_layer_get_or_create_alias(ctx->pmu, pe->name);
+	if (!alias)
+		return -ENOMEM;
+	if (ctx->override_existing)
+		return pmu_layer_override_pe(alias, pe);
+	if (alias->resolved)
+		return 0;
+
+	return pmu_layer_merge_pe(alias, pe, /*is_common=*/false);
+}
+
+struct builtin_find_metric_ctx {
+	struct perf_pmu *pmu;
+	const char *name;
+	struct perf_pmu_metric *metric;
+};
+
+static int builtin_find_metric_cb(const struct pmu_metric *pm,
+				  const struct pmu_metrics_table *table __maybe_unused,
+				  void *vdata)
+{
+	struct builtin_find_metric_ctx *ctx = vdata;
+
+	return pmu_layer_merge_pm(ctx->metric, pm);
+}
+
+static int builtin_find_sys_metric_cb(const struct pmu_metric *pm,
+				      const struct pmu_metrics_table *table __maybe_unused,
+				      void *vdata)
+{
+	struct builtin_find_metric_ctx *ctx = vdata;
+	int ret;
+
+	if (!pm->metric_name || !pm->compat || !pm->pmu)
+		return 0;
+	if (strcmp(pm->metric_name, ctx->name) != 0)
+		return 0;
+	if (!perf_pmu__name_wildcard_match(ctx->pmu, pm->pmu))
+		return 0;
+	if (!pmu_uncore_identifier_match(pm->compat, ctx->pmu->id))
+		return 0;
+	ret = pmu_layer_merge_pm(ctx->metric, pm);
+	return ret ? ret : 1;
+}
+
+static int builtin_for_each_metric_cb(const struct pmu_metric *pm,
+				      const struct pmu_metrics_table *table __maybe_unused,
+				      void *vdata)
+{
+	struct perf_pmu *pmu = vdata;
+	struct perf_pmu_metric *metric;
+
+	if (!pm->metric_name)
+		return 0;
+	if (pm->pmu && !perf_pmu__name_wildcard_match(pmu, pm->pmu))
+		return 0;
+
+	metric = pmu_layer_get_or_create_metric(pmu, pm->metric_name);
+	if (!metric)
+		return -ENOMEM;
+
+	return pmu_layer_merge_pm(metric, pm);
+}
+
+static int builtin_for_each_sys_metric_cb(const struct pmu_metric *pm,
+					  const struct pmu_metrics_table *table __maybe_unused,
+					  void *vdata)
+{
+	struct perf_pmu *pmu = vdata;
+	struct perf_pmu_metric *metric;
+
+	if (!pm->metric_name || !pm->compat || !pm->pmu)
+		return 0;
+	if (!perf_pmu__name_wildcard_match(pmu, pm->pmu))
+		return 0;
+	if (!pmu_uncore_identifier_match(pm->compat, pmu->id))
+		return 0;
+
+	metric = pmu_layer_get_or_create_metric(pmu, pm->metric_name);
+	if (!metric)
+		return -ENOMEM;
+
+	return pmu_layer_merge_pm(metric, pm);
+}
+
+static int builtin_cpu_find_event(const struct pmu_layer *layer __maybe_unused,
+				  struct perf_pmu *pmu, const char *name,
+				  struct perf_pmu_alias *alias)
+{
+	struct builtin_find_event_ctx ctx = {
+		.pmu = pmu,
+		.name = name,
+		.alias = alias,
+		.is_common = false,
+	};
+	bool found = false;
+	int ret;
+
+	if (pmu->events_table) {
+		ret = pmu_events_table__find_event(pmu->events_table, pmu, name,
+						   builtin_find_event_cb, &ctx);
+		if (ret == 0)
+			found = true;
+		else if (ret != PMU_EVENTS__NOT_FOUND)
+			return ret;
+	}
+	if (!found && pmu->id) {
+		ret = pmu_for_each_sys_event(builtin_find_sys_event_cb, &ctx);
+		if (ret < 0)
+			return ret;
+	}
+	return 0;
+}
+
+static int builtin_cpu_for_each_event(const struct pmu_layer *layer __maybe_unused,
+				      struct perf_pmu *pmu)
+{
+	struct builtin_iter_event_ctx ctx = {
+		.pmu = pmu,
+		.is_common = false,
+	};
+	int ret;
+
+	if (pmu->events_table) {
+		ret = pmu_events_table__for_each_event(pmu->events_table, pmu,
+						       builtin_for_each_event_cb, &ctx);
+		if (ret)
+			return ret;
+	}
+	if (pmu->id) {
+		ret = pmu_for_each_sys_event(builtin_for_each_sys_event_cb, &ctx);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+static int builtin_cpu_find_metric(const struct pmu_layer *layer __maybe_unused,
+				   struct perf_pmu *pmu, const char *name,
+				   struct perf_pmu_metric *metric)
+{
+	struct builtin_find_metric_ctx ctx = {
+		.pmu = pmu,
+		.name = name,
+		.metric = metric,
+	};
+	bool found = false;
+	int ret;
+
+	if (pmu->metrics_table) {
+		ret = pmu_metrics_table__find_metric(pmu->metrics_table, pmu, name,
+						     builtin_find_metric_cb, &ctx);
+		if (ret == 0)
+			found = true;
+		else if (ret != PMU_METRICS__NOT_FOUND)
+			return ret;
+	}
+	if (!found && pmu->id) {
+		ret = pmu_for_each_sys_metric(builtin_find_sys_metric_cb, &ctx);
+		if (ret < 0)
+			return ret;
+	}
+	return 0;
+}
+
+static int builtin_cpu_for_each_metric(const struct pmu_layer *layer __maybe_unused,
+				       struct perf_pmu *pmu)
+{
+	int ret;
+
+	if (pmu->metrics_table) {
+		ret = pmu_metrics_table__for_each_pmu_metric(pmu->metrics_table, pmu,
+							     builtin_for_each_metric_cb, pmu);
+		if (ret)
+			return ret;
+	}
+	if (pmu->id) {
+		ret = pmu_for_each_sys_metric(builtin_for_each_sys_metric_cb, pmu);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+struct builtin_sys_mg_ctx {
+	struct perf_pmu *pmu;
+	const char *group;
+	const char *desc;
+	const struct pmu_metrics_table *last_table;
+};
+
+static int builtin_sys_metricgroup_cb(const struct pmu_metric *pm,
+				      const struct pmu_metrics_table *table,
+				      void *vdata)
+{
+	struct builtin_sys_mg_ctx *ctx = vdata;
+	const char *desc;
+
+	if (table == ctx->last_table)
+		return 0;
+	desc = pmu_metrics_table__describe_metricgroup(table, ctx->group);
+	if (!desc) {
+		ctx->last_table = table;
+		return 0;
+	}
+	if (!pm->compat || !pm->pmu)
+		return 0;
+	if (!perf_pmu__name_wildcard_match(ctx->pmu, pm->pmu))
+		return 0;
+	if (!pmu_uncore_identifier_match(pm->compat, ctx->pmu->id))
+		return 0;
+
+	ctx->desc = desc;
+	return 1;
+}
+
+static int builtin_cpu_load_metricgroup(const struct pmu_layer *layer __maybe_unused,
+					struct perf_pmu *pmu,
+					const char *group,
+					struct perf_pmu_metricgroup *mg)
+{
+	const char *desc = NULL;
+
+	if (mg->desc)
+		return 0;
+
+	if (pmu->metrics_table)
+		desc = pmu_metrics_table__describe_metricgroup(pmu->metrics_table,
+							       group);
+	if (!desc && pmu->id) {
+		struct builtin_sys_mg_ctx ctx = {
+			.pmu = pmu,
+			.group = group,
+		};
+
+		pmu_for_each_sys_metric(builtin_sys_metricgroup_cb, &ctx);
+		desc = ctx.desc;
+	}
+	if (!desc)
+		return 0;
+
+	mg->desc = strdup(desc);
+	if (!mg->desc)
+		return -ENOMEM;
+	mg->from_builtin = true;
+	return 0;
+}
+
+static const struct pmu_layer_ops builtin_cpu_layer_ops = {
+	.find_event = builtin_cpu_find_event,
+	.for_each_event = builtin_cpu_for_each_event,
+	.find_metric = builtin_cpu_find_metric,
+	.for_each_metric = builtin_cpu_for_each_metric,
+	.load_metricgroup = builtin_cpu_load_metricgroup,
+};
+
+static int builtin_common_find_event(const struct pmu_layer *layer __maybe_unused,
+				     struct perf_pmu *pmu, const char *name,
+				     struct perf_pmu_alias *alias)
+{
+	const struct pmu_events_table *table;
+	struct builtin_find_event_ctx ctx = {
+		.pmu = pmu,
+		.name = name,
+		.alias = alias,
+		.is_common = true,
+	};
+	int ret;
+
+	if (!pmu->is_core)
+		return 0;
+
+	table = perf_pmu__default_core_events_table();
+	if (!table)
+		return 0;
+
+	ret = pmu_events_table__find_event(table, pmu, name,
+					   builtin_find_event_cb, &ctx);
+	if (ret == PMU_EVENTS__NOT_FOUND)
+		return 0;
+	return ret;
+}
+
+static int builtin_common_for_each_event(const struct pmu_layer *layer __maybe_unused,
+					 struct perf_pmu *pmu)
+{
+	const struct pmu_events_table *table;
+	struct builtin_iter_event_ctx ctx = {
+		.pmu = pmu,
+		.is_common = true,
+	};
+
+	if (!pmu->is_core)
+		return 0;
+
+	table = perf_pmu__default_core_events_table();
+	if (!table)
+		return 0;
+
+	return pmu_events_table__for_each_event(table, pmu,
+						builtin_for_each_event_cb, &ctx);
+}
+
+static int builtin_common_find_metric(const struct pmu_layer *layer __maybe_unused,
+				      struct perf_pmu *pmu, const char *name,
+				      struct perf_pmu_metric *metric)
+{
+	const struct pmu_metrics_table *table;
+	struct builtin_find_metric_ctx ctx = {
+		.pmu = pmu,
+		.name = name,
+		.metric = metric,
+	};
+	int ret;
+
+	if (!pmu->is_core)
+		return 0;
+
+	table = pmu_metrics_table__default();
+	if (!table)
+		return 0;
+
+	ret = pmu_metrics_table__find_metric(table, pmu, name,
+					     builtin_find_metric_cb, &ctx);
+	if (ret == PMU_METRICS__NOT_FOUND)
+		return 0;
+	return ret;
+}
+
+static int builtin_common_for_each_metric(const struct pmu_layer *layer __maybe_unused,
+					  struct perf_pmu *pmu)
+{
+	const struct pmu_metrics_table *table;
+
+	if (!pmu->is_core)
+		return 0;
+
+	table = pmu_metrics_table__default();
+	if (!table)
+		return 0;
+
+	return pmu_metrics_table__for_each_pmu_metric(table, pmu,
+						      builtin_for_each_metric_cb, pmu);
+}
+
+static int builtin_common_load_metricgroup(const struct pmu_layer *layer __maybe_unused,
+					   struct perf_pmu *pmu,
+					   const char *group,
+					   struct perf_pmu_metricgroup *mg)
+{
+	const char *desc;
+
+	if (!pmu->is_core || mg->desc)
+		return 0;
+
+	desc = pmu_metrics_table__describe_metricgroup(pmu_metrics_table__default(),
+						       group);
+	if (!desc)
+		return 0;
+
+	mg->desc = strdup(desc);
+	if (!mg->desc)
+		return -ENOMEM;
+	mg->from_builtin = true;
+	return 0;
+}
+
+static const struct pmu_layer_ops builtin_common_layer_ops = {
+	.find_event = builtin_common_find_event,
+	.for_each_event = builtin_common_for_each_event,
+	.find_metric = builtin_common_find_metric,
+	.for_each_metric = builtin_common_for_each_metric,
+	.load_metricgroup = builtin_common_load_metricgroup,
+};
+
+static int pmu_layers_append(enum pmu_layer_kind kind,
+			     const struct pmu_layer_ops *ops,
+			     const char *root_path)
+{
+	struct pmu_layer *next;
+	char *dup_path = NULL;
+
+	if (root_path) {
+		dup_path = strdup(root_path);
+		if (!dup_path)
+			return -ENOMEM;
+	}
+
+	next = realloc(pmu_layers, (nr_pmu_layers + 1) * sizeof(*pmu_layers));
+	if (!next) {
+		free(dup_path);
+		return -ENOMEM;
+	}
+	pmu_layers = next;
+	pmu_layers[nr_pmu_layers++] = (struct pmu_layer){
+		.kind = kind,
+		.ops = ops,
+		.root_path = dup_path,
+	};
+	return 0;
+}
+
+void pmu_layers__exit(void)
+{
+	for (size_t i = 0; i < nr_pmu_layers; i++)
+		zfree(&pmu_layers[i].root_path);
+	zfree(&pmu_layers);
+	nr_pmu_layers = 0;
+	pmu_layers_initialized = false;
+}
+
+static int pmu_layers_ensure_init(void)
+{
+	int ret;
+
+	if (pmu_layers_initialized)
+		return 0;
+
+	ret = pmu_layers_append(PMU_LAYER_BUILTIN_CPU, &builtin_cpu_layer_ops, NULL);
+	if (ret)
+		goto err;
+
+	ret = pmu_layers_append(PMU_LAYER_BUILTIN_COMMON, &builtin_common_layer_ops, NULL);
+	if (ret)
+		goto err;
+
+	pmu_layers_initialized = true;
+	return 0;
+
+err:
+	pmu_layers__exit();
+	return ret;
+}
+
+static void pmu_layer_finalize_aliases(struct perf_pmu *pmu, bool promote_legacy)
+{
+	struct hashmap_entry *cur, *tmp;
+	size_t bkt;
+
+	hashmap__for_each_entry_safe(pmu->aliases, cur, tmp, bkt) {
+		struct perf_pmu_alias *alias = cur->pvalue;
+
+		if (promote_legacy && !alias->terms && alias->legacy_terms) {
+			alias->terms = alias->legacy_terms;
+			alias->legacy_terms = NULL;
+			alias->terms_from_legacy = true;
+		}
+		if (!alias->terms) {
+			hashmap__delete(pmu->aliases, cur->pkey, NULL, NULL);
+			perf_pmu_free_alias(alias);
+		} else if (promote_legacy) {
+			alias->resolved = true;
+		}
+	}
+}
+
+static void pmu_layer_prune_incomplete_metrics(struct perf_pmu *pmu)
+{
+	struct hashmap_entry *cur, *tmp;
+	size_t bkt;
+
+	hashmap__for_each_entry_safe(pmu->metrics, cur, tmp, bkt) {
+		struct perf_pmu_metric *metric = cur->pvalue;
+
+		if (!metric->metric_expr) {
+			hashmap__delete(pmu->metrics, cur->pkey, NULL, NULL);
+			perf_pmu_free_metric(metric);
+		}
+	}
+}
+
+struct perf_pmu_alias *pmu_layer__find_event(struct perf_pmu *pmu,
+					     const char *name)
+{
+	struct perf_pmu_alias *alias = NULL, *old_alias = NULL;
+
+	if (!pmu || !name || !name[0] || name[0] == '.' ||
+	    pmu_event_file_kind(name, NULL) != PMU_EVENT_FILE_BASE)
+		return NULL;
+
+	if (hashmap__find(pmu->aliases, name, &alias))
+		return alias->terms ? alias : NULL;
+
+	if (pmu->aliases_loaded)
+		return NULL;
+
+	if (pmu_layers_ensure_init())
+		return NULL;
+
+	alias = pmu_layer_alloc_alias(name);
+	if (!alias)
+		return NULL;
+
+	for (size_t i = 0; i < nr_pmu_layers; i++) {
+		const struct pmu_layer *layer = &pmu_layers[i];
+
+		if (!layer->ops->find_event)
+			continue;
+		if (layer->ops->find_event(layer, pmu, name, alias) < 0) {
+			perf_pmu_free_alias(alias);
+			return NULL;
+		}
+	}
+
+	if (!alias->terms && alias->legacy_terms) {
+		alias->terms = alias->legacy_terms;
+		alias->legacy_terms = NULL;
+		alias->terms_from_legacy = true;
+	}
+
+	if (!alias->terms) {
+		perf_pmu_free_alias(alias);
+		return NULL;
+	}
+
+	alias->resolved = true;
+	if (hashmap__set(pmu->aliases, alias->name, alias,
+			 /*old_key=*/NULL, &old_alias)) {
+		perf_pmu_free_alias(alias);
+		return NULL;
+	}
+	perf_pmu_free_alias(old_alias);
+	return alias;
+}
+
+int pmu_layer__load_events(struct perf_pmu *pmu)
+{
+	int ret;
+
+	if (!pmu || pmu->aliases_loaded)
+		return 0;
+
+	ret = pmu_layers_ensure_init();
+	if (ret)
+		return ret;
+
+	/*
+	 * Any single-event entries cached before full enumeration remain in
+	 * pmu->aliases; top-down iteration fills any missing events cleanly.
+	 */
+	for (size_t i = 0; i < nr_pmu_layers; i++) {
+		const struct pmu_layer *layer = &pmu_layers[i];
+
+		if (!layer->ops->for_each_event)
+			continue;
+		ret = layer->ops->for_each_event(layer, pmu);
+		if (ret) {
+			pmu_layer_finalize_aliases(pmu, /*promote_legacy=*/false);
+			return ret;
+		}
+	}
+
+	pmu_layer_finalize_aliases(pmu, /*promote_legacy=*/true);
+	pmu->aliases_loaded = true;
+	return 0;
+}
+
+int pmu_layer__merge_event_table(struct perf_pmu *pmu,
+				 const struct pmu_events_table *table)
+{
+	struct builtin_iter_event_ctx ctx = {
+		.pmu = pmu,
+		.is_common = false,
+		.override_existing = true,
+	};
+	int ret;
+
+	if (!pmu || !table)
+		return 0;
+
+	ret = pmu_events_table__for_each_event(table, pmu,
+					       builtin_for_each_event_cb, &ctx);
+	pmu_layer_finalize_aliases(pmu, /*promote_legacy=*/false);
+	return ret;
+}
+
+
+struct perf_pmu_metric *pmu_layer__find_metric(struct perf_pmu *pmu,
+					       const char *name)
+{
+	struct perf_pmu_metric *metric = NULL, *old_metric = NULL;
+
+	if (!pmu || !name || !name[0] || name[0] == '.' ||
+	    pmu_metric_file_kind(name, NULL) != PMU_METRIC_FILE_BASE)
+		return NULL;
+
+	if (hashmap__find(pmu->metrics, name, &metric))
+		return metric->metric_expr ? metric : NULL;
+
+	if (pmu->metrics_loaded)
+		return NULL;
+
+	if (pmu_layers_ensure_init())
+		return NULL;
+
+	metric = pmu_layer_alloc_metric(name);
+	if (!metric)
+		return NULL;
+
+	for (size_t i = 0; i < nr_pmu_layers; i++) {
+		const struct pmu_layer *layer = &pmu_layers[i];
+
+		if (!layer->ops->find_metric)
+			continue;
+		if (layer->ops->find_metric(layer, pmu, name, metric) < 0) {
+			perf_pmu_free_metric(metric);
+			return NULL;
+		}
+	}
+
+	if (!metric->metric_expr) {
+		perf_pmu_free_metric(metric);
+		return NULL;
+	}
+
+	if (hashmap__set(pmu->metrics, metric->metric_name, metric,
+			 /*old_key=*/NULL, &old_metric)) {
+		perf_pmu_free_metric(metric);
+		return NULL;
+	}
+	perf_pmu_free_metric(old_metric);
+	return metric;
+}
+
+int pmu_layer__load_metrics(struct perf_pmu *pmu)
+{
+	int ret;
+
+	if (!pmu || pmu->metrics_loaded)
+		return 0;
+
+	ret = pmu_layers_ensure_init();
+	if (ret)
+		return ret;
+
+	for (size_t i = 0; i < nr_pmu_layers; i++) {
+		const struct pmu_layer *layer = &pmu_layers[i];
+
+		if (!layer->ops->for_each_metric)
+			continue;
+		ret = layer->ops->for_each_metric(layer, pmu);
+		if (ret) {
+			pmu_layer_prune_incomplete_metrics(pmu);
+			return ret;
+		}
+	}
+
+	pmu_layer_prune_incomplete_metrics(pmu);
+	pmu->metrics_loaded = true;
+	return 0;
+}
+
+const char *pmu_layer__describe_metricgroup(struct perf_pmu *pmu,
+					    const char *group)
+{
+	struct perf_pmu_metricgroup *mg = NULL, *old_mg = NULL;
+
+	if (!pmu || !group || !group[0] || group[0] == '.')
+		return NULL;
+
+	if (hashmap__find(pmu->metricgroups, group, &mg))
+		return mg->desc;
+
+	if (pmu_layers_ensure_init())
+		return NULL;
+
+	mg = zalloc(sizeof(*mg));
+	if (!mg)
+		return NULL;
+
+	mg->name = strdup(group);
+	if (!mg->name) {
+		free(mg);
+		return NULL;
+	}
+
+	for (size_t i = 0; i < nr_pmu_layers; i++) {
+		const struct pmu_layer *layer = &pmu_layers[i];
+
+		if (!layer->ops->load_metricgroup)
+			continue;
+		if (layer->ops->load_metricgroup(layer, pmu, group, mg) < 0) {
+			perf_pmu_free_metricgroup(mg);
+			return NULL;
+		}
+		if (mg->desc)
+			break;
+	}
+
+	if (hashmap__set(pmu->metricgroups, mg->name, mg,
+			 /*old_key=*/NULL, &old_mg)) {
+		perf_pmu_free_metricgroup(mg);
+		return NULL;
+	}
+	perf_pmu_free_metricgroup(old_mg);
+	return mg->desc;
+}
diff --git a/tools/perf/util/pmu-layer.h b/tools/perf/util/pmu-layer.h
new file mode 100644
index 000000000000..7d88fceeede4
--- /dev/null
+++ b/tools/perf/util/pmu-layer.h
@@ -0,0 +1,402 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __PMU_LAYER_H
+#define __PMU_LAYER_H
+
+#include <stdbool.h>
+#include <stddef.h>
+#include "pmu-events/pmu-events.h"
+
+#define UNIT_MAX_LEN 31 /* max length for event unit name */
+
+struct perf_pmu;
+struct pmu_layer;
+
+/**
+ * enum pmu_event_file_kind - Kind of file found in a PMU events/ directory.
+ * @PMU_EVENT_FILE_BASE: Base event file containing event config terms.
+ * @PMU_EVENT_FILE_UNIT: Kernel sysfs ".unit" sidecar with unit string.
+ * @PMU_EVENT_FILE_SCALE: Kernel sysfs ".scale" sidecar with scale factor.
+ * @PMU_EVENT_FILE_PER_PKG: Boolean ".per-pkg" sidecar (0/1).
+ * @PMU_EVENT_FILE_SNAPSHOT: Boolean ".snapshot" sidecar (0/1).
+ * @PMU_EVENT_FILE_SCALE_UNIT: Combined ".scale-unit" sidecar (e.g. "1e-6Joules").
+ * @PMU_EVENT_FILE_DESC: Brief event description (".desc").
+ * @PMU_EVENT_FILE_LONG_DESC: Extended event description (".long-desc").
+ * @PMU_EVENT_FILE_TOPIC: Event topic grouping (".topic").
+ * @PMU_EVENT_FILE_COMPAT: Uncore/system PMU identifier match pattern (".compat").
+ * @PMU_EVENT_FILE_DEPRECATED: Boolean deprecation flag (".deprecated").
+ * @PMU_EVENT_FILE_LEGACY_TERMS: Fallback legacy encoding terms (".legacy-terms").
+ * @PMU_EVENT_FILE_RETIRE_LAT_MEAN: Mean retirement latency sidecar (".retire-lat-mean").
+ * @PMU_EVENT_FILE_RETIRE_LAT_MIN: Minimum retirement latency sidecar (".retire-lat-min").
+ * @PMU_EVENT_FILE_RETIRE_LAT_MAX: Maximum retirement latency sidecar (".retire-lat-max").
+ */
+enum pmu_event_file_kind {
+	PMU_EVENT_FILE_BASE,
+	PMU_EVENT_FILE_UNIT,
+	PMU_EVENT_FILE_SCALE,
+	PMU_EVENT_FILE_PER_PKG,
+	PMU_EVENT_FILE_SNAPSHOT,
+	PMU_EVENT_FILE_SCALE_UNIT,
+	PMU_EVENT_FILE_DESC,
+	PMU_EVENT_FILE_LONG_DESC,
+	PMU_EVENT_FILE_TOPIC,
+	PMU_EVENT_FILE_COMPAT,
+	PMU_EVENT_FILE_DEPRECATED,
+	PMU_EVENT_FILE_LEGACY_TERMS,
+	PMU_EVENT_FILE_RETIRE_LAT_MEAN,
+	PMU_EVENT_FILE_RETIRE_LAT_MIN,
+	PMU_EVENT_FILE_RETIRE_LAT_MAX,
+};
+
+/**
+ * struct perf_pmu_alias - Internal resolved PMU event alias entry.
+ *
+ * Cached on &struct perf_pmu->aliases and populated top-down across the
+ * layered PMU stack with "first non-empty attribute wins" merge semantics.
+ * Shared privately between util/pmu.c and util/pmu-layer.c.
+ */
+struct perf_pmu_alias {
+	/** @name: Canonical name of the event (e.g. "mem-loads"). */
+	char *name;
+	/** @desc: Optional short description of the event. */
+	char *desc;
+	/** @long_desc: Optional longer description of the event. */
+	char *long_desc;
+	/** @topic: Optional topic category used by 'perf list'. */
+	char *topic;
+	/** @terms: Event encoding terms parsed by parse-events (e.g. "event=0x3c"). */
+	char *terms;
+	/**
+	 * @legacy_terms: Optional fallback legacy encoding terms from common
+	 * JSON or a ".legacy-terms" sidecar.
+	 */
+	char *legacy_terms;
+	/**
+	 * @pmu_name: Source PMU name recorded with the event, which may omit
+	 * numeric instance suffixes (e.g. "uncore_imc" for "uncore_imc_0").
+	 */
+	char *pmu_name;
+	/** @compat: Optional uncore/system PMU identifier match pattern. */
+	char *compat;
+	/** @unit: Units string for scaling counter values (e.g. "Joules"). */
+	char unit[UNIT_MAX_LEN + 1];
+	/** @scale: Multiplicative scale factor applied to raw counter values. */
+	double scale;
+	/** @retirement_latency_mean: Unsampled mean retirement latency, if set. */
+	double retirement_latency_mean;
+	/** @retirement_latency_min: Unsampled minimum retirement latency, if set. */
+	double retirement_latency_min;
+	/** @retirement_latency_max: Unsampled maximum retirement latency, if set. */
+	double retirement_latency_max;
+	/** @per_pkg: True if the event counts per-package rather than per-CPU. */
+	bool per_pkg;
+	/** @snapshot: True if the event is a point-in-time snapshot counter. */
+	bool snapshot;
+	/** @deprecated: True if the event is marked deprecated. */
+	bool deprecated;
+	/**
+	 * @legacy_deprecated_checked: True once legacy event availability has
+	 * been probed against the kernel PMU.
+	 */
+	bool legacy_deprecated_checked;
+	/** @from_sysfs: True if a kernel sysfs event file contributed to this alias. */
+	bool from_sysfs;
+	/** @info_loaded: True once sysfs sidecars (unit/scale/per-pkg/snapshot) were read. */
+	bool info_loaded;
+	/** @resolved: True once all PMU layers have been merged into this alias. */
+	bool resolved;
+	/** @terms_from_legacy: True if @terms was promoted from @legacy_terms. */
+	bool terms_from_legacy;
+	/** @has_scale: True if @scale was explicitly populated by a layer. */
+	bool has_scale;
+	/** @has_unit: True if @unit was explicitly populated by a layer. */
+	bool has_unit;
+	/** @has_per_pkg: True if @per_pkg was explicitly populated by a layer. */
+	bool has_per_pkg;
+	/** @has_snapshot: True if @snapshot was explicitly populated by a layer. */
+	bool has_snapshot;
+	/** @has_deprecated: True if @deprecated was explicitly populated by a layer. */
+	bool has_deprecated;
+	/** @has_retire_lat_mean: True if @retirement_latency_mean was set by a layer. */
+	bool has_retire_lat_mean;
+	/** @has_retire_lat_min: True if @retirement_latency_min was set by a layer. */
+	bool has_retire_lat_min;
+	/** @has_retire_lat_max: True if @retirement_latency_max was set by a layer. */
+	bool has_retire_lat_max;
+};
+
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
+ * layered PMU stack. Exported to callers outside pmu.c/pmu-layer.c via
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
+/**
+ * enum pmu_layer_kind - Priority tier of a PMU metadata layer.
+ * @PMU_LAYER_USER_DIR: User directory from colon-separated pmu-events.dir (highest).
+ * @PMU_LAYER_BUILTIN_CPU: Compiled-in CPUID- and sys-matched jevents tables.
+ * @PMU_LAYER_SYSFS: Kernel sysfs /sys/bus/event_source/devices/<pmu>/events/.
+ * @PMU_LAYER_BUILTIN_COMMON: Compiled-in default_core / common fallback tables (lowest).
+ */
+enum pmu_layer_kind {
+	PMU_LAYER_USER_DIR,
+	PMU_LAYER_BUILTIN_CPU,
+	PMU_LAYER_SYSFS,
+	PMU_LAYER_BUILTIN_COMMON,
+};
+
+/**
+ * struct pmu_layer_ops - Stateless backend operations for a PMU layer.
+ *
+ * Layers are queried in priority order from highest to lowest and merge
+ * missing fields into the caller-supplied @alias, @metric, or @mg without
+ * overwriting attributes already populated by higher-priority layers.
+ */
+struct pmu_layer_ops {
+	/**
+	 * @find_event: Probe a single event @name on @pmu and fill unset fields
+	 * in @alias. Returns 0 on success (found or not found), or a negative
+	 * errno on fatal error (such as -ENOMEM).
+	 */
+	int (*find_event)(const struct pmu_layer *layer, struct perf_pmu *pmu,
+			  const char *name, struct perf_pmu_alias *alias);
+	/**
+	 * @for_each_event: Enumerate all events provided by @layer for @pmu
+	 * into @pmu->aliases. Returns 0 on success or a negative errno.
+	 */
+	int (*for_each_event)(const struct pmu_layer *layer,
+			      struct perf_pmu *pmu);
+
+	/**
+	 * @find_metric: Probe a single metric @name on @pmu and fill unset
+	 * fields in @metric. Returns 0 on success or a negative errno.
+	 */
+	int (*find_metric)(const struct pmu_layer *layer, struct perf_pmu *pmu,
+			   const char *name, struct perf_pmu_metric *metric);
+	/**
+	 * @for_each_metric: Enumerate all metrics provided by @layer for @pmu
+	 * into @pmu->metrics. Returns 0 on success or a negative errno.
+	 */
+	int (*for_each_metric)(const struct pmu_layer *layer,
+			       struct perf_pmu *pmu);
+
+	/**
+	 * @load_metricgroup: Populate @mg->desc for metricgroup @group on @pmu
+	 * if not already set. Returns 0 on success or a negative errno.
+	 */
+	int (*load_metricgroup)(const struct pmu_layer *layer,
+				struct perf_pmu *pmu,
+				const char *group,
+				struct perf_pmu_metricgroup *mg);
+};
+
+/**
+ * struct pmu_layer - Single configured layer in the global PMU layer stack.
+ */
+struct pmu_layer {
+	/** @kind: Priority tier of this layer. */
+	enum pmu_layer_kind kind;
+	/** @ops: Backend vtable implementing lookups and enumeration. */
+	const struct pmu_layer_ops *ops;
+	/** @root_path: Root directory path for %PMU_LAYER_USER_DIR, else NULL. */
+	char *root_path;
+};
+
+/**
+ * pmu_layers__exit - Tear down the global PMU layer stack and free paths.
+ */
+void pmu_layers__exit(void);
+
+/**
+ * pmu_event_file_kind - Classify a filename inside a PMU events/ directory.
+ * @name: Filename (without directory prefix) to inspect.
+ * @base_len: Optional output set to the byte length of the event base name
+ *            before any recognized sidecar suffix.
+ *
+ * Return: The matching &enum pmu_event_file_kind (%PMU_EVENT_FILE_BASE if no
+ * recognized sidecar suffix is present).
+ */
+enum pmu_event_file_kind pmu_event_file_kind(const char *name, size_t *base_len);
+
+/**
+ * pmu_metric_file_kind - Classify a filename inside a PMU metrics/ directory.
+ * @name: Filename (without directory prefix) to inspect.
+ * @base_len: Optional output set to the byte length of the metric base name
+ *            before any recognized sidecar suffix.
+ *
+ * Return: The matching &enum pmu_metric_file_kind (%PMU_METRIC_FILE_BASE if no
+ * recognized sidecar suffix is present).
+ */
+enum pmu_metric_file_kind pmu_metric_file_kind(const char *name, size_t *base_len);
+
+/**
+ * perf_pmu_free_alias - Free a &struct perf_pmu_alias and its owned strings.
+ * @alias: Alias to free (NULL-safe).
+ */
+void perf_pmu_free_alias(struct perf_pmu_alias *alias);
+
+/**
+ * perf_pmu_free_metric - Free a &struct perf_pmu_metric and its owned strings.
+ * @metric: Metric to free (NULL-safe).
+ */
+void perf_pmu_free_metric(struct perf_pmu_metric *metric);
+
+/**
+ * perf_pmu_free_metricgroup - Free a &struct perf_pmu_metricgroup and its strings.
+ * @mg: Metricgroup entry to free (NULL-safe).
+ */
+void perf_pmu_free_metricgroup(struct perf_pmu_metricgroup *mg);
+
+/**
+ * perf_pmu_metric__to_pmu_metric - Populate a public &struct pmu_metric view.
+ * @src: Internal owned &struct perf_pmu_metric cached on a PMU.
+ * @dst: Output &struct pmu_metric whose pointers borrow strings owned by @src.
+ */
+void perf_pmu_metric__to_pmu_metric(const struct perf_pmu_metric *src,
+				    struct pmu_metric *dst);
+
+/**
+ * pmu_layer__find_event - Resolve a single event lazily across all PMU layers.
+ * @pmu: Target PMU whose @aliases cache is consulted and updated.
+ * @name: Event name to look up.
+ *
+ * Probes user overlay directories, compiled-in CPU/sys tables, kernel sysfs
+ * (without scanning sysfs/events/ with readdir()), and compiled-in common
+ * fallback tables in priority order, caching the resolved alias on @pmu.
+ *
+ * Return: Pointer to the cached &struct perf_pmu_alias owned by @pmu, or NULL
+ * if the event was not found or allocation failed.
+ */
+struct perf_pmu_alias *pmu_layer__find_event(struct perf_pmu *pmu,
+					     const char *name);
+
+/**
+ * pmu_layer__load_events - Enumerate all events across all PMU layers for @pmu.
+ * @pmu: Target PMU to populate.
+ *
+ * Return: 0 on success, or a negative errno on error.
+ */
+int pmu_layer__load_events(struct perf_pmu *pmu);
+
+/**
+ * pmu_layer__merge_event_table - Merge an explicit events table into @pmu.
+ * @pmu: Target PMU whose aliases are created or overridden.
+ * @table: Compiled-in &struct pmu_events_table to merge (NULL-safe no-op).
+ *
+ * Return: 0 on success, or a negative errno on error.
+ */
+int pmu_layer__merge_event_table(struct perf_pmu *pmu,
+				 const struct pmu_events_table *table);
+
+/**
+ * pmu_layer__find_metric - Resolve a single metric lazily across all PMU layers.
+ * @pmu: Target PMU whose @metrics cache is consulted and updated.
+ * @name: Metric name to look up.
+ *
+ * Return: Pointer to the cached &struct perf_pmu_metric owned by @pmu, or NULL
+ * if not found or on error.
+ */
+struct perf_pmu_metric *pmu_layer__find_metric(struct perf_pmu *pmu,
+					       const char *name);
+
+/**
+ * pmu_layer__load_metrics - Enumerate all metrics across all PMU layers for @pmu.
+ * @pmu: Target PMU to populate.
+ *
+ * Return: 0 on success, or a negative errno on error.
+ */
+int pmu_layer__load_metrics(struct perf_pmu *pmu);
+
+/**
+ * pmu_layer__describe_metricgroup - Look up a metricgroup description on @pmu.
+ * @pmu: Target PMU whose @metricgroups cache is consulted and updated.
+ * @group: Metricgroup name to describe.
+ *
+ * Return: Cached description string owned by @pmu, or NULL if undescribed.
+ */
+const char *pmu_layer__describe_metricgroup(struct perf_pmu *pmu,
+					    const char *group);
+
+#endif /* __PMU_LAYER_H */
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 261eaf75b01f..6af8cdd17a22 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -26,6 +26,7 @@
 #include "debug.h"
 #include "evsel.h"
 #include "pmu.h"
+#include "pmu-layer.h"
 #include "drm_pmu.h"
 #include "hwmon_pmu.h"
 #include "pmus.h"
@@ -43,8 +44,6 @@
 #include "util/evsel_config.h"
 #include <regex.h>
 
-#define UNIT_MAX_LEN	31 /* max length for event unit name */
-
 enum event_source {
 	/* An event loaded from /sys/bus/event_source/devices/<pmu>/events. */
 	EVENT_SRC_SYSFS,
@@ -57,221 +56,6 @@ enum event_source {
 	EVENT_SRC_SYS_JSON,
 };
 
-/**
- * enum pmu_event_file_kind - Kind of file found in a PMU events/ directory.
- * @PMU_EVENT_FILE_BASE: Base event file containing event config terms.
- * @PMU_EVENT_FILE_UNIT: Kernel sysfs ".unit" sidecar with unit string.
- * @PMU_EVENT_FILE_SCALE: Kernel sysfs ".scale" sidecar with scale factor.
- * @PMU_EVENT_FILE_PER_PKG: Boolean ".per-pkg" sidecar (0/1).
- * @PMU_EVENT_FILE_SNAPSHOT: Boolean ".snapshot" sidecar (0/1).
- * @PMU_EVENT_FILE_SCALE_UNIT: Combined ".scale-unit" sidecar (e.g. "1e-6Joules").
- * @PMU_EVENT_FILE_DESC: Brief event description (".desc").
- * @PMU_EVENT_FILE_LONG_DESC: Extended event description (".long-desc").
- * @PMU_EVENT_FILE_TOPIC: Event topic grouping (".topic").
- * @PMU_EVENT_FILE_COMPAT: Uncore/system PMU identifier match pattern (".compat").
- * @PMU_EVENT_FILE_DEPRECATED: Boolean deprecation flag (".deprecated").
- * @PMU_EVENT_FILE_LEGACY_TERMS: Fallback legacy encoding terms (".legacy-terms").
- * @PMU_EVENT_FILE_RETIRE_LAT_MEAN: Mean retirement latency sidecar (".retire-lat-mean").
- * @PMU_EVENT_FILE_RETIRE_LAT_MIN: Minimum retirement latency sidecar (".retire-lat-min").
- * @PMU_EVENT_FILE_RETIRE_LAT_MAX: Maximum retirement latency sidecar (".retire-lat-max").
- */
-enum pmu_event_file_kind {
-	PMU_EVENT_FILE_BASE,
-	PMU_EVENT_FILE_UNIT,
-	PMU_EVENT_FILE_SCALE,
-	PMU_EVENT_FILE_PER_PKG,
-	PMU_EVENT_FILE_SNAPSHOT,
-	PMU_EVENT_FILE_SCALE_UNIT,
-	PMU_EVENT_FILE_DESC,
-	PMU_EVENT_FILE_LONG_DESC,
-	PMU_EVENT_FILE_TOPIC,
-	PMU_EVENT_FILE_COMPAT,
-	PMU_EVENT_FILE_DEPRECATED,
-	PMU_EVENT_FILE_LEGACY_TERMS,
-	PMU_EVENT_FILE_RETIRE_LAT_MEAN,
-	PMU_EVENT_FILE_RETIRE_LAT_MIN,
-	PMU_EVENT_FILE_RETIRE_LAT_MAX,
-};
-
-/**
- * struct perf_pmu_alias - An event either read from sysfs, a directory
- * overlay, or builtin in pmu-events.c, created by parsing the pmu-events json
- * files.
- */
-struct perf_pmu_alias {
-	/** @name: Name of the event like "mem-loads". */
-	char *name;
-	/** @desc: Optional short description of the event. */
-	char *desc;
-	/** @long_desc: Optional long description. */
-	char *long_desc;
-	/**
-	 * @topic: Optional topic such as cache or pipeline, particularly for
-	 * json events.
-	 */
-	char *topic;
-	/** @terms: Owned copy of the event terms. */
-	char *terms;
-	/**
-	 * @legacy_terms: If the event aliases a legacy event, holds a copy
-	 * of the legacy event string.
-	 */
-	char *legacy_terms;
-	/**
-	 * @pmu_name: The name copied from the json struct pmu_event. This can
-	 * differ from the PMU name as it won't have suffixes.
-	 */
-	char *pmu_name;
-	/** @compat: Optional uncore/system PMU identifier match pattern. */
-	char *compat;
-	/** @unit: Units for the event, such as bytes or cache lines. */
-	char unit[UNIT_MAX_LEN + 1];
-	/** @scale: Value to scale read counter values by. */
-	double scale;
-	/** @retirement_latency_mean: Value to be given for unsampled retirement latency mean. */
-	double retirement_latency_mean;
-	/** @retirement_latency_min: Value to be given for unsampled retirement latency min. */
-	double retirement_latency_min;
-	/** @retirement_latency_max: Value to be given for unsampled retirement latency max. */
-	double retirement_latency_max;
-	/**
-	 * @per_pkg: Does the file
-	 * <sysfs>/bus/event_source/devices/<pmu_name>/events/<name>.per-pkg or
-	 * equivalent json value exist and have the value 1.
-	 */
-	bool per_pkg;
-	/**
-	 * @snapshot: Does the file
-	 * <sysfs>/bus/event_source/devices/<pmu_name>/events/<name>.snapshot
-	 * exist and have the value 1.
-	 */
-	bool snapshot;
-	/**
-	 * @deprecated: Is the event hidden and so not shown in perf list by
-	 * default.
-	 */
-	bool deprecated;
-	/**
-	 * @legacy_deprecated_checked: Legacy events may not be supported by the
-	 * PMU and need to be checked. If they aren't supported they are marked
-	 * deprecated.
-	 */
-	bool legacy_deprecated_checked;
-	/** @from_sysfs: Was the alias from sysfs or a json event? */
-	bool from_sysfs;
-	/** @info_loaded: Have the scale, unit and other values been read from disk? */
-	bool info_loaded;
-	/** @resolved: Fully resolved across all PMU layers. */
-	bool resolved;
-	/** @terms_from_legacy: @terms was promoted from @legacy_terms. */
-	bool terms_from_legacy;
-	/** @has_scale: Has scale been explicitly set by a layer? */
-	bool has_scale;
-	/** @has_unit: Has unit been explicitly set by a layer? */
-	bool has_unit;
-	/** @has_per_pkg: Has per_pkg been explicitly set by a layer? */
-	bool has_per_pkg;
-	/** @has_snapshot: Has snapshot been explicitly set by a layer? */
-	bool has_snapshot;
-	/** @has_deprecated: Has deprecated been explicitly set by a layer? */
-	bool has_deprecated;
-	/** @has_retire_lat_mean: Has retirement_latency_mean been explicitly set? */
-	bool has_retire_lat_mean;
-	/** @has_retire_lat_min: Has retirement_latency_min been explicitly set? */
-	bool has_retire_lat_min;
-	/** @has_retire_lat_max: Has retirement_latency_max been explicitly set? */
-	bool has_retire_lat_max;
-};
-
-/**
- * enum pmu_metric_file_kind - Kind of file found in a PMU metrics/ directory.
- * @PMU_METRIC_FILE_BASE: Base metric file containing the metric expression.
- * @PMU_METRIC_FILE_SCALE_UNIT: Scale and unit string (".scale-unit").
- * @PMU_METRIC_FILE_DESC: Brief metric description (".desc").
- * @PMU_METRIC_FILE_LONG_DESC: Extended metric description (".long-desc").
- * @PMU_METRIC_FILE_GROUP: Semicolon-separated metricgroup names (".group").
- * @PMU_METRIC_FILE_NO_GROUP: Metricgroups that disable event grouping (".no-group").
- * @PMU_METRIC_FILE_DEFAULT_GROUP: Default metricgroup display name (".default-group").
- * @PMU_METRIC_FILE_THRESHOLD: Threshold expression (".threshold").
- * @PMU_METRIC_FILE_COMPAT: Uncore/system PMU identifier match pattern (".compat").
- * @PMU_METRIC_FILE_AGGR_MODE: Aggregation mode class (".aggr-mode").
- * @PMU_METRIC_FILE_CONSTRAINT: Event grouping constraint (".constraint").
- * @PMU_METRIC_FILE_SHOW_EVENTS: Boolean default-show-events flag (".show-events").
- */
-enum pmu_metric_file_kind {
-	PMU_METRIC_FILE_BASE,
-	PMU_METRIC_FILE_SCALE_UNIT,
-	PMU_METRIC_FILE_DESC,
-	PMU_METRIC_FILE_LONG_DESC,
-	PMU_METRIC_FILE_GROUP,
-	PMU_METRIC_FILE_NO_GROUP,
-	PMU_METRIC_FILE_DEFAULT_GROUP,
-	PMU_METRIC_FILE_THRESHOLD,
-	PMU_METRIC_FILE_COMPAT,
-	PMU_METRIC_FILE_AGGR_MODE,
-	PMU_METRIC_FILE_CONSTRAINT,
-	PMU_METRIC_FILE_SHOW_EVENTS,
-};
-
-/**
- * struct perf_pmu_metric - Internal resolved PMU metric entry.
- *
- * Cached on &struct perf_pmu->metrics and populated top-down across the
- * layered PMU stack. Exported to callers outside pmu.c via
- * perf_pmu_metric__to_pmu_metric() into &struct pmu_metric.
- */
-struct perf_pmu_metric {
-	/** @pmu: Target PMU name for the metric (or NULL / "default_core"). */
-	char *pmu;
-	/** @metric_name: Canonical metric name. */
-	char *metric_name;
-	/** @metric_group: Optional semicolon-separated metricgroup list. */
-	char *metric_group;
-	/** @metric_expr: Metric formula expression string. */
-	char *metric_expr;
-	/** @metric_threshold: Optional threshold formula expression string. */
-	char *metric_threshold;
-	/** @unit: Optional scale and unit string (e.g. "100%"). */
-	char *unit;
-	/** @compat: Optional uncore/system PMU identifier match pattern. */
-	char *compat;
-	/** @desc: Optional brief description of the metric. */
-	char *desc;
-	/** @long_desc: Optional longer description of the metric. */
-	char *long_desc;
-	/** @metricgroup_no_group: Metricgroups where events should not be grouped. */
-	char *metricgroup_no_group;
-	/** @default_metricgroup_name: Display name when printed as a default group. */
-	char *default_metricgroup_name;
-	/** @aggr_mode: Aggregation mode class (PerChip / PerCore). */
-	enum aggr_mode_class aggr_mode;
-	/** @event_grouping: Event grouping constraint for this metric. */
-	enum metric_event_groups event_grouping;
-	/** @default_show_events: True if constituent events are printed by default. */
-	bool default_show_events;
-	/** @has_aggr_mode: True if @aggr_mode was explicitly set by a layer. */
-	bool has_aggr_mode;
-	/** @has_event_grouping: True if @event_grouping was explicitly set by a layer. */
-	bool has_event_grouping;
-	/** @has_default_show_events: True if @default_show_events was set by a layer. */
-	bool has_default_show_events;
-};
-
-/**
- * struct perf_pmu_metricgroup - Internal cached metricgroup description.
- *
- * Stored in &struct perf_pmu->metricgroups. Entries with @desc == NULL
- * act as negative cache entries to avoid rescanning layers on repeated lookups.
- */
-struct perf_pmu_metricgroup {
-	/** @name: Metricgroup name. */
-	char *name;
-	/** @desc: Resolved description string, or NULL if undescribed. */
-	char *desc;
-	/** @from_builtin: True if @desc came from compiled-in jevents tables. */
-	bool from_builtin;
-};
-
 static int pmu_aliases_parse(struct perf_pmu *pmu);
 
 static struct perf_pmu_format *perf_pmu__new_format(struct list_head *list, char *name)
@@ -467,7 +251,7 @@ static const struct {
 	{ ".retire-lat-mean",	16, PMU_EVENT_FILE_RETIRE_LAT_MEAN },
 };
 
-static enum pmu_event_file_kind pmu_event_file_kind(const char *name, size_t *base_len)
+enum pmu_event_file_kind pmu_event_file_kind(const char *name, size_t *base_len)
 {
 	size_t len = strlen(name);
 
@@ -508,8 +292,7 @@ static const struct {
 	{ ".default-group",	14, PMU_METRIC_FILE_DEFAULT_GROUP },
 };
 
-static __maybe_unused enum pmu_metric_file_kind
-pmu_metric_file_kind(const char *name, size_t *base_len)
+enum pmu_metric_file_kind pmu_metric_file_kind(const char *name, size_t *base_len)
 {
 	size_t len = strlen(name);
 
@@ -642,7 +425,7 @@ static void read_alias_info_at(int events_dir_fd, struct perf_pmu_alias *alias)
 }
 
 /* Delete an alias entry. */
-static void perf_pmu_free_alias(struct perf_pmu_alias *alias)
+void perf_pmu_free_alias(struct perf_pmu_alias *alias)
 {
 	if (!alias)
 		return;
@@ -673,7 +456,7 @@ static void perf_pmu__del_aliases(struct perf_pmu *pmu)
 	pmu->aliases = NULL;
 }
 
-static void perf_pmu_free_metric(struct perf_pmu_metric *metric)
+void perf_pmu_free_metric(struct perf_pmu_metric *metric)
 {
 	if (!metric)
 		return;
@@ -692,7 +475,7 @@ static void perf_pmu_free_metric(struct perf_pmu_metric *metric)
 	free(metric);
 }
 
-static void perf_pmu_free_metricgroup(struct perf_pmu_metricgroup *mg)
+void perf_pmu_free_metricgroup(struct perf_pmu_metricgroup *mg)
 {
 	if (!mg)
 		return;
@@ -702,9 +485,8 @@ static void perf_pmu_free_metricgroup(struct perf_pmu_metricgroup *mg)
 	free(mg);
 }
 
-static __maybe_unused void
-perf_pmu_metric__to_pmu_metric(const struct perf_pmu_metric *src,
-			       struct pmu_metric *dst)
+void perf_pmu_metric__to_pmu_metric(const struct perf_pmu_metric *src,
+				    struct pmu_metric *dst)
 {
 	*dst = (struct pmu_metric){
 		.pmu = src->pmu,
-- 
2.56.1.915.g69d5ec7298-goog

