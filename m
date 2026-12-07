Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618132;
	b=TsK8y58qpB4adPxQzYnOIvWleVvs5umZdxN09SlGwQzBDDkxpjtr+c2Fet1c2hK8kvH1
	 bvuYM3Eu1g+StfQFcsiew/QHT8T3wvSo6fcm3+rdXBym3KCWfyHvn6p9MH4LTK2rV3Hp2
	 bLHAWsOS798LkofroVfmAVBlfC4Uif8AlXyyMkEXzm3B0QzbkvenzyaXzwIB6lpfiOi1w
	 BJYrKvkX+yNzz/8IfshclKfX2fOWuWOwVvAY86nbeLLAbEYL+JvptRapSCxbgevtXEGVy
	 /bga+CZkNkIjoGj9MktZX2Uf3aM1dYiYFOhnx5MAy/3n5qYC0wYgHRIyuMScQywe3bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=JYv6v1uAZYzIhca/pYE52lNBkIBXC179W2klS66T3cc=;
	b=XIMxIGgDX/yc4ooHeq92z0KahNKxxnkWKzrHujnzldlj+tCEnhjdX+t4vixO23cMm82p
	 +lNGS/D9HGlxnrfrbzvn68iKxN7kmhGiC496cH2mvz/s87drFkInA6jpC8/h8JNVHfBG9
	 x7mOe4wgySXvnjXTU9prVc60DtywgDhqfR2+ewZLbISN8w+heYXqnGVWrW6Knweo8dkDB
	 rwGv/DJR2PXufPd31TFrYp0ULEZMBuyyLTCRziLY8mK2JX93nomuEQehz0OngvxVipsq4
	 VHfrzU+CwDFA080eD9xyGipVjnwmPhA3yy7LnNoCsE66IG4Li1foOEkBRjBD0ZgS2yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="n6+1la/x";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CF7606A321
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40CF7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n6+1la/x
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-387504b29bfso8956439eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:35:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618130; x=1797222930; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYv6v1uAZYzIhca/pYE52lNBkIBXC179W2klS66T3cc=;
        b=n6+1la/xPH/jfLKtGF73XtkeT4hYGeG4N5eGo5nItz9mcEQR1x8v+zWt5S+bdAZDiT
         UfcQzBfYfDtttDm24U1Zi+q4MfKCpx1O8ijh5BVMmg2oC3vDh5+He9e918dbvyH6wdnT
         y0sUZYDNYqhqU4Jjln+6UjLcVBACorhuGHJwkUf5Wc5jWFr/8HCb46FNhfTrEXfV1cSk
         mAL13KKCu9cuklE2CCbRFzimPrhYDSQTmNy48J+1j2tgZ4cI0Jn15ZmQFh7TRyWb+6LP
         PVb0DRJ1DH736UBN3nzyPJdRzITOwn+PWwJND/Rjorvw7X4gSO8nNodViibDFlnxKXMe
         cB7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618130; x=1797222930;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYv6v1uAZYzIhca/pYE52lNBkIBXC179W2klS66T3cc=;
        b=qErs7Dh6JjUY7CphjUClcuNDJjF6rN1a6sBxoEL6Kau1lu01F5RcaaPvtDJx69LnIB
         ueuXN/kkzMQ0w5bKL07KfzhOavbto5KNZwGSfvrZZwTptkdJBpkAD4GpqybROIYEomLy
         Rhn3mFtY68L7/gmODHc4VBDKvk+wxnILZHXbWwoCD0XoBxaFglzShJngDYm5RDAlDx8Z
         k1JZI/2NGK86omGZQLEAieRgXlpT7ybBlWslafesy43n7rMq3NHd5P+iWlAWz26IXvot
         W239+E7n2DmyHIxySnxoqW3SrwMpe1SaooLHA9lxpLIj96E5EoXjgZicmcPeJYb2FYGG
         jgWA==
X-Gm-Message-State: AB4q+uFHmigcDuY9nMifhmBsae5ENtwIT9cosdQVZRkRH+lZRNKnVFHl
	eFRDDKjmHfUjSLjUj/EPSLWJSkmkDz/NmpjIDlj8d0JdCt4i3aU6Gl1THmDXsNyyP57zjgy1O0I
	o8yG7rNWGGg==
X-Received: from dyxx27-n1.prod.google.com ([2002:a05:693c:829b:10b0:387:16a9:be02])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:d806:b0:386:a0cc:b97d
 with SMTP id 5a478bee46e88-38751fc5a8amr9545858eec.4.1796618130175; Sun, 06
 Dec 2026 20:35:30 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:15 -0800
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
Message-ID: <20261207043316.1158103-33-irogers@google.com>
Subject: [PATCH v4 32/32] perf test: Add stat record metrics test
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Test that metrics measured by perf stat record are displayed by perf
stat report and perf script, that HEADER_PMU_FORMATS is recorded in the
perf.data header, and that events recorded with -e only display matching
JSON metrics in perf stat report and perf script when --all-metrics,
stat.all-metrics=true, or -M is used.

Also add cross-architecture recorded metric unit tests in
tests/parse-metric.c verifying:
 - arm64 Neoverse-N2 frontend_bound and ipc matching and evaluation on
   any host using HEADER_PMU_FORMATS, #slots from PMU caps, and
   strcmp_cpuid_str() against raw-named recorded events, as well as
   legacy-to-raw name inference for insn_per_cycle;
 - backward-compatible name matching for older perf.data files lacking
   HEADER_PMU_FORMATS;
 - perf_env topology and CPU literal evaluation in expr__parse().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/parse-metric.c | 407 ++++++++++++++++++++++++++++++++
 tools/perf/tests/shell/stat.sh  | 153 ++++++++++++
 2 files changed, 560 insertions(+)

diff --git a/tools/perf/tests/parse-metric.c b/tools/perf/tests/parse-metric.c
index 6f91e64a4123..3f66bea23c39 100644
--- a/tools/perf/tests/parse-metric.c
+++ b/tools/perf/tests/parse-metric.c
@@ -2,13 +2,17 @@
 #include <linux/compiler.h>
 #include <elf.h>
 #include <errno.h>
+#include <math.h>
+#include <stdlib.h>
 #include <string.h>
 #include <perf/cpumap.h>
 #include <perf/evlist.h>
 #include "metricgroup.h"
 #include "tests.h"
 #include "pmu-events/pmu-events.h"
+#include "env.h"
 #include "evlist.h"
+#include "evsel.h"
 #include "rblist.h"
 #include "debug.h"
 #include "expr.h"
@@ -292,6 +296,404 @@ static int test_metric_group(void)
 	return 0;
 }
 
+static struct evsel *add_recorded_evsel(struct evlist *evlist, __u32 type,
+					__u64 config, const char *name,
+					struct perf_cpu_map *cpus)
+{
+	struct perf_event_attr attr = {
+		.type = type,
+		.size = sizeof(attr),
+		.config = config,
+		.exclude_guest = 1,
+	};
+	struct evsel *evsel = evsel__new(&attr);
+
+	if (!evsel)
+		return NULL;
+
+	evsel->name = strdup(name);
+	if (!evsel->name) {
+		evsel__put(evsel);
+		return NULL;
+	}
+	evsel->core.cpus = perf_cpu_map__get(cpus);
+	evsel->core.pmu_cpus = perf_cpu_map__get(cpus);
+	evsel->supported = true;
+	evlist__add(evlist, evsel);
+	return evsel;
+}
+
+static bool has_metric(struct evlist *evlist, const char *name)
+{
+	struct metric_expr *mexp;
+	struct metric_event *me;
+	struct evsel *evsel;
+
+	evlist__for_each_entry(evlist, evsel) {
+		me = metricgroup__lookup(evlist__metric_events(evlist), evsel, false);
+		if (!me)
+			continue;
+		list_for_each_entry(mexp, &me->head, nd) {
+			if (!strcmp(mexp->metric_name, name))
+				return true;
+		}
+	}
+	return false;
+}
+
+static int init_arm64_n2_env(struct perf_env *env, bool with_formats)
+{
+	static const char arm64_mappings[] = "8:armv8_pmuv3_0";
+
+	perf_env__init(env);
+	env->arch = strdup("aarch64");
+	env->cpuid = strdup("0x00000000410fd490");
+	env->nr_cpus_avail = 4;
+	env->nr_cpus_online = 4;
+	env->pmu_mappings = malloc(sizeof(arm64_mappings));
+	env->pmu_caps = calloc(1, sizeof(*env->pmu_caps));
+	if (!env->arch || !env->cpuid || !env->pmu_mappings || !env->pmu_caps)
+		return -ENOMEM;
+
+	env->nr_pmu_mappings = 1;
+	memcpy(env->pmu_mappings, arm64_mappings, sizeof(arm64_mappings));
+
+	env->nr_pmus_with_caps = 1;
+	env->pmu_caps[0].pmu_name = strdup("armv8_pmuv3_0");
+	env->pmu_caps[0].caps = calloc(1, sizeof(char *));
+	if (!env->pmu_caps[0].pmu_name || !env->pmu_caps[0].caps)
+		return -ENOMEM;
+	env->pmu_caps[0].nr_caps = 1;
+	env->pmu_caps[0].caps[0] = strdup("slots=5");
+	if (!env->pmu_caps[0].caps[0])
+		return -ENOMEM;
+
+	if (with_formats) {
+		env->pmu_formats = calloc(1, sizeof(*env->pmu_formats));
+		if (!env->pmu_formats)
+			return -ENOMEM;
+		env->nr_pmus_with_formats = 1;
+		env->pmu_formats[0].pmu_name = strdup("armv8_pmuv3_0");
+		env->pmu_formats[0].formats = calloc(1, sizeof(char *));
+		if (!env->pmu_formats[0].pmu_name || !env->pmu_formats[0].formats)
+			return -ENOMEM;
+		env->pmu_formats[0].nr_formats = 1;
+		env->pmu_formats[0].formats[0] = strdup("event=config:0-15");
+		if (!env->pmu_formats[0].formats[0])
+			return -ENOMEM;
+	}
+	return 0;
+}
+
+/*
+ * Verify cross-architecture recorded metric lookup and evaluation using arm64
+ * Neoverse-N2's frontend_bound (which exercises perf_env__metrics_table(),
+ * HEADER_PMU_FORMATS, #slots from PMU caps, and strcmp_cpuid_str()) and ipc
+ * against raw-named recorded events.
+ */
+static int test_cross_arch_arm64_with_formats(void)
+{
+	struct perf_env env;
+	struct perf_cpu_map *cpus = NULL;
+	struct evlist *evlist = NULL;
+	struct value vals[] = {
+		{ .event = "r08", .val = 2500 }, /* INST_RETIRED */
+		{ .event = "r10", .val = 50 },   /* BR_MIS_PRED */
+		{ .event = "r11", .val = 1000 }, /* CPU_CYCLES */
+		{ .event = "r3e", .val = 2000 }, /* STALL_SLOT_FRONTEND */
+		{ .event = NULL, },
+	};
+	double ipc, frontend;
+	int ret = -1;
+
+	if (!find_core_metrics_table(EM_AARCH64, "0x00000000410fd490"))
+		return 0;
+
+	if (init_arm64_n2_env(&env, /*with_formats=*/true))
+		goto out;
+
+	cpus = perf_cpu_map__new("0-3");
+	evlist = evlist__new();
+	if (!cpus || !evlist)
+		goto out;
+
+	evlist__set_env(evlist, &env);
+	perf_evlist__set_maps(evlist__core(evlist), cpus, NULL);
+
+	if (!add_recorded_evsel(evlist, 8, 0x08, "r08", cpus) ||
+	    !add_recorded_evsel(evlist, 8, 0x10, "r10", cpus) ||
+	    !add_recorded_evsel(evlist, 8, 0x11, "r11", cpus) ||
+	    !add_recorded_evsel(evlist, 8, 0x3e, "r3e", cpus))
+		goto out;
+
+	if (evlist__alloc_stats(/*config=*/NULL, evlist, /*alloc_raw=*/false))
+		goto out;
+	load_runtime_stat(evlist, vals);
+
+	metricgroup__add_recorded_metrics(evlist, "frontend_bound,ipc",
+					  /*pmu_filter=*/NULL,
+					  /*cputype_filter=*/false,
+					  /*metric_no_group=*/false,
+					  /*metric_no_merge=*/false,
+					  /*metric_no_threshold=*/true,
+					  /*all_metrics=*/false,
+					  /*system_wide=*/false,
+					  /*default_metricgroup=*/false,
+					  /*metric_only=*/NULL);
+
+	if (!has_metric(evlist, "ipc") || !has_metric(evlist, "frontend_bound")) {
+		pr_err("Cross-arch arm64 metrics not matched with HEADER_PMU_FORMATS\n");
+		goto out;
+	}
+
+	ipc = compute_single(evlist, "ipc");
+	if (!(fabs(ipc - 2.5) <= 1e-6)) {
+		pr_err("Cross-arch arm64 ipc wrong: got %f expected 2.5\n", ipc);
+		goto out;
+	}
+
+	/*
+	 * For Neoverse-N2 r0p0 (0x410fd490), strcmp_cpuid_str(0x410fd490) == 1
+	 * selects the (STALL_SLOT_FRONTEND - CPU_CYCLES) branch:
+	 * 100 * (((2000 - 1000) / (1000 * 5)) - (50 / 1000)) = 15.0.
+	 */
+	frontend = compute_single(evlist, "frontend_bound");
+	if (!(fabs(frontend - 15.0) <= 1e-6)) {
+		pr_err("Cross-arch arm64 frontend_bound wrong: got %f expected 15.0\n",
+		       frontend);
+		goto out;
+	}
+
+	/* Also verify --all-metrics / perf script discovery path. */
+	evlist__free_stats(evlist);
+	evlist__put(evlist);
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+	evlist__set_env(evlist, &env);
+	perf_evlist__set_maps(evlist__core(evlist), cpus, NULL);
+	if (!add_recorded_evsel(evlist, 8, 0x08, "r08", cpus) ||
+	    !add_recorded_evsel(evlist, 8, 0x10, "r10", cpus) ||
+	    !add_recorded_evsel(evlist, 8, 0x11, "r11", cpus) ||
+	    !add_recorded_evsel(evlist, 8, 0x3e, "r3e", cpus))
+		goto out;
+	if (evlist__alloc_stats(/*config=*/NULL, evlist, /*alloc_raw=*/false))
+		goto out;
+	load_runtime_stat(evlist, vals);
+
+	if (metricgroup__add_matching_metrics(evlist, /*system_wide=*/false) ||
+	    !has_metric(evlist, "ipc") || !has_metric(evlist, "frontend_bound")) {
+		pr_err("Cross-arch arm64 add_matching_metrics failed\n");
+		goto out;
+	}
+
+	/*
+	 * Verify legacy-to-raw name inference across architectures (e.g. a
+	 * common metric referencing cpu-cycles/instructions matched against
+	 * recorded sysfs-encoded PMU events when the host lacks that PMU).
+	 */
+	evlist__free_stats(evlist);
+	evlist__put(evlist);
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+	evlist__set_env(evlist, &env);
+	perf_evlist__set_maps(evlist__core(evlist), cpus, NULL);
+	if (!add_recorded_evsel(evlist, 8, 0x08, "armv8_pmuv3_0/instructions/u", cpus) ||
+	    !add_recorded_evsel(evlist, 8, 0x11, "armv8_pmuv3_0/cpu-cycles/u", cpus))
+		goto out;
+	if (evlist__alloc_stats(/*config=*/NULL, evlist, /*alloc_raw=*/false))
+		goto out;
+	{
+		struct value legacy_vals[] = {
+			{ .event = "armv8_pmuv3_0/instructions/u", .val = 2000 },
+			{ .event = "armv8_pmuv3_0/cpu-cycles/u",   .val = 1000 },
+			{ .event = NULL, },
+		};
+
+		load_runtime_stat(evlist, legacy_vals);
+	}
+	metricgroup__add_recorded_metrics(evlist, "insn_per_cycle",
+					  /*pmu_filter=*/NULL,
+					  /*cputype_filter=*/false,
+					  /*metric_no_group=*/false,
+					  /*metric_no_merge=*/false,
+					  /*metric_no_threshold=*/true,
+					  /*all_metrics=*/false,
+					  /*system_wide=*/false,
+					  /*default_metricgroup=*/false,
+					  /*metric_only=*/NULL);
+	if (!has_metric(evlist, "insn_per_cycle") ||
+	    !(fabs(compute_single(evlist, "insn_per_cycle") - 2.0) <= 1e-6)) {
+		pr_err("Cross-arch legacy-to-raw insn_per_cycle matching failed\n");
+		goto out;
+	}
+
+	ret = 0;
+out:
+	if (evlist) {
+		evlist__free_stats(evlist);
+		evlist__put(evlist);
+	}
+	perf_cpu_map__put(cpus);
+	perf_env__exit(&env);
+	return ret;
+}
+
+/*
+ * Verify backward-compatible name matching for older perf.data files that lack
+ * HEADER_PMU_FORMATS.
+ */
+static int test_cross_arch_arm64_formatless(void)
+{
+	struct perf_env env;
+	struct perf_cpu_map *cpus = NULL;
+	struct evlist *evlist = NULL;
+	struct value vals[] = {
+		{ .event = "armv8_pmuv3_0/inst_retired/u", .val = 3000 },
+		{ .event = "armv8_pmuv3_0/cpu_cycles/u",   .val = 1000 },
+		{ .event = "armv8_pmuv3_0/br_mis_pred/u",  .val = 500 },
+		{ .event = NULL, },
+	};
+	double ipc;
+	int ret = -1;
+
+	if (!find_core_metrics_table(EM_AARCH64, "0x00000000410fd490"))
+		return 0;
+
+	if (init_arm64_n2_env(&env, /*with_formats=*/false))
+		goto out;
+
+	cpus = perf_cpu_map__new("0-3");
+	evlist = evlist__new();
+	if (!cpus || !evlist)
+		goto out;
+
+	evlist__set_env(evlist, &env);
+	perf_evlist__set_maps(evlist__core(evlist), cpus, NULL);
+
+	if (!add_recorded_evsel(evlist, 8, 0x08, "armv8_pmuv3_0/inst_retired/u", cpus) ||
+	    !add_recorded_evsel(evlist, 8, 0x11, "armv8_pmuv3_0/cpu_cycles/u", cpus) ||
+	    !add_recorded_evsel(evlist, 8, 0x10, "armv8_pmuv3_0/br_mis_pred/u", cpus))
+		goto out;
+
+	if (evlist__alloc_stats(/*config=*/NULL, evlist, /*alloc_raw=*/false))
+		goto out;
+	load_runtime_stat(evlist, vals);
+
+	metricgroup__add_recorded_metrics(evlist, "ipc,frontend_bound",
+					  /*pmu_filter=*/NULL,
+					  /*cputype_filter=*/false,
+					  /*metric_no_group=*/false,
+					  /*metric_no_merge=*/false,
+					  /*metric_no_threshold=*/true,
+					  /*all_metrics=*/false,
+					  /*system_wide=*/false,
+					  /*default_metricgroup=*/false,
+					  /*metric_only=*/NULL);
+
+	if (!has_metric(evlist, "ipc")) {
+		pr_err("Formatless cross-arch arm64 ipc not matched\n");
+		goto out;
+	}
+	if (has_metric(evlist, "frontend_bound")) {
+		pr_err("Formatless cross-arch arm64 frontend_bound falsely matched\n");
+		goto out;
+	}
+
+	ipc = compute_single(evlist, "ipc");
+	if (!(fabs(ipc - 3.0) <= 1e-6)) {
+		pr_err("Formatless cross-arch arm64 ipc wrong: got %f expected 3.0\n", ipc);
+		goto out;
+	}
+
+	ret = 0;
+out:
+	if (evlist) {
+		evlist__free_stats(evlist);
+		evlist__put(evlist);
+	}
+	perf_cpu_map__put(cpus);
+	perf_env__exit(&env);
+	return ret;
+}
+
+static int test_env_expr_literals(void)
+{
+	static const char pkgs[] = "0-3\0004-7";
+	static const char cores[] = "0,4\0001,5\0002,6\0003,7";
+	struct perf_env env, minimal_offline;
+	struct expr_parse_ctx *ctx = NULL;
+	double val;
+	int ret = -1;
+
+	perf_env__init(&env);
+	perf_env__init(&minimal_offline);
+	minimal_offline.offline = true;
+	env.arch = strdup("x86_64");
+	env.nr_cpus_avail = 8;
+	env.nr_cpus_online = 6;
+	env.sibling_cores = malloc(sizeof(pkgs));
+	env.sibling_threads = malloc(sizeof(cores));
+	if (!env.arch || !env.sibling_cores || !env.sibling_threads)
+		goto out;
+	env.nr_sibling_cores = 2;
+	memcpy(env.sibling_cores, pkgs, sizeof(pkgs));
+	env.nr_sibling_threads = 4;
+	memcpy(env.sibling_threads, cores, sizeof(cores));
+	env.nr_sibling_dies = 2;
+
+	ctx = expr__ctx_new();
+	if (!ctx)
+		goto out;
+	ctx->sctx.env = &env;
+	ctx->sctx.system_wide = true;
+
+	if (expr__parse(&val, ctx, "#num_packages") || val != 2.0 ||
+	    expr__parse(&val, ctx, "#num_dies") || val != 2.0 ||
+	    expr__parse(&val, ctx, "#num_cores") || val != 4.0 ||
+	    expr__parse(&val, ctx, "#num_cpus") || val != 8.0 ||
+	    expr__parse(&val, ctx, "#num_cpus_online") || val != 6.0 ||
+	    expr__parse(&val, ctx, "#smt_on") || val != 1.0 ||
+	    expr__parse(&val, ctx, "#has_pmem") || val != 0.0 ||
+	    expr__parse(&val, ctx, "#system_tsc_freq") || val != 0.0) {
+		pr_err("perf_env expr literal evaluation failed\n");
+		goto out;
+	}
+
+	ctx->sctx.user_requested_cpu_list = strdup("0,4");
+	if (!ctx->sctx.user_requested_cpu_list ||
+	    expr__parse(&val, ctx, "#core_wide") || val != 1.0) {
+		pr_err("perf_env #core_wide full core failed\n");
+		goto out;
+	}
+	free(ctx->sctx.user_requested_cpu_list);
+	ctx->sctx.user_requested_cpu_list = strdup("0");
+	if (!ctx->sctx.user_requested_cpu_list ||
+	    expr__parse(&val, ctx, "#core_wide") || val != 0.0) {
+		pr_err("perf_env #core_wide half core failed\n");
+		goto out;
+	}
+
+	/*
+	 * An offline env with no headers must not fall back to the live host
+	 * for topology literals or strcmp_cpuid_str().
+	 */
+	ctx->sctx.env = &minimal_offline;
+	if (!expr__parse(&val, ctx, "#num_cpus") ||
+	    expr__parse(&val, ctx, "strcmp_cpuid_str(0x410fd490)") || !isnan(val)) {
+		pr_err("minimal offline perf_env fell back to live host\n");
+		goto out;
+	}
+
+	ret = 0;
+out:
+	expr__ctx_free(ctx);
+	perf_env__exit(&minimal_offline);
+	perf_env__exit(&env);
+	return ret;
+}
+
 static int test__parse_metric(struct test_suite *test __maybe_unused, int subtest __maybe_unused)
 {
 	TEST_ASSERT_VAL("IPC failed", test_ipc() == 0);
@@ -301,6 +703,11 @@ static int test__parse_metric(struct test_suite *test __maybe_unused, int subtes
 	TEST_ASSERT_VAL("Memory bandwidth", test_memory_bandwidth() == 0);
 	TEST_ASSERT_VAL("cache_miss_cycles failed", test_cache_miss_cycles() == 0);
 	TEST_ASSERT_VAL("test metric group", test_metric_group() == 0);
+	TEST_ASSERT_VAL("cross-arch arm64 with formats",
+			test_cross_arch_arm64_with_formats() == 0);
+	TEST_ASSERT_VAL("cross-arch arm64 formatless",
+			test_cross_arch_arm64_formatless() == 0);
+	TEST_ASSERT_VAL("perf_env expr literals", test_env_expr_literals() == 0);
 	return 0;
 }
 
diff --git a/tools/perf/tests/shell/stat.sh b/tools/perf/tests/shell/stat.sh
index 7cd9999fd526..5a7ce3bc0cc5 100755
--- a/tools/perf/tests/shell/stat.sh
+++ b/tools/perf/tests/shell/stat.sh
@@ -6,9 +6,25 @@ set -e
 
 err=0
 stat_output=$(mktemp /tmp/perf-stat-test-output.XXXXX)
+stat_data=""
+stat_config=""
+
+stat_record_metrics_cleanup() {
+  if [ -n "${stat_data}" ]
+  then
+    rm -f "${stat_data}" "${stat_data}.old"
+    stat_data=""
+  fi
+  if [ -n "${stat_config}" ]
+  then
+    rm -f "${stat_config}"
+    stat_config=""
+  fi
+}
 
 cleanup() {
   rm -f "${stat_output}"
+  stat_record_metrics_cleanup
   trap - EXIT TERM INT
 }
 
@@ -99,6 +115,142 @@ test_stat_record_script() {
   echo "stat record and script test [Success]"
 }
 
+test_stat_record_metrics() {
+  echo "stat record metrics test"
+  if ! PERF_CONFIG=/dev/null perf stat -M insn_per_cycle true 2>&1 | \
+    grep -E -q "[0-9]+.*[[:space:]]+insn_per_cycle"
+  then
+    echo "stat record metrics test [Skipped insn_per_cycle metric unsupported]"
+    return
+  fi
+  stat_data=$(mktemp /tmp/perf-stat-test-data.XXXXX)
+  if ! PERF_CONFIG=/dev/null perf stat record -o "${stat_data}" \
+    -M insn_per_cycle true > /dev/null 2>&1
+  then
+    echo "stat record metrics test [Failed record]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  if ! PERF_CONFIG=/dev/null perf report -i "${stat_data}" --header-only -I 2>&1 | \
+    grep -q "pmu formats:"
+  then
+    echo "stat record metrics test [Failed missing HEADER_PMU_FORMATS]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  if ! PERF_CONFIG=/dev/null perf stat report -i "${stat_data}" 2>&1 | \
+    grep -E -q "#.*insn_per_cycle"
+  then
+    echo "stat record metrics test [Failed missing metric in perf stat report]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  if ! PERF_CONFIG=/dev/null perf script -i "${stat_data}" 2>&1 | \
+    grep -E -q "metric:.*insn_per_cycle"
+  then
+    echo "stat record metrics test [Failed missing metric in perf script]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  if ! PERF_CONFIG=/dev/null perf stat record -o "${stat_data}" \
+    -e instructions,cycles true > /dev/null 2>&1
+  then
+    echo "stat record metrics test [Failed record with events]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  if PERF_CONFIG=/dev/null perf stat report -i "${stat_data}" 2>&1 | \
+    grep -E -q "#.*insn_per_cycle"
+  then
+    echo "stat record metrics test [Failed unexpected metric in perf stat report]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  if ! PERF_CONFIG=/dev/null perf stat report --all-metrics -i "${stat_data}" 2>&1 | \
+    grep -E -q "#.*insn_per_cycle"
+  then
+    echo "stat record metrics test [Failed missing metric in perf stat report --all-metrics]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  if PERF_CONFIG=/dev/null perf script -i "${stat_data}" 2>&1 | \
+    grep -E -q "metric:.*insn_per_cycle"
+  then
+    echo "stat record metrics test [Failed unexpected metric in perf script]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  if ! PERF_CONFIG=/dev/null perf script --all-metrics -i "${stat_data}" 2>&1 | \
+    grep -E -q "metric:.*insn_per_cycle"
+  then
+    echo "stat record metrics test [Failed missing metric in perf script --all-metrics]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  stat_config=$(mktemp /tmp/perf-stat-test-config.XXXXX)
+  printf "[stat]\nall-metrics = true\n" > "${stat_config}"
+  if ! PERF_CONFIG="${stat_config}" perf stat report -i "${stat_data}" 2>&1 | \
+    grep -E -q "#.*insn_per_cycle"
+  then
+    echo "stat record metrics test [Failed stat report stat.all-metrics=true]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  if ! PERF_CONFIG="${stat_config}" perf script -i "${stat_data}" 2>&1 | \
+    grep -E -q "metric:.*insn_per_cycle"
+  then
+    echo "stat record metrics test [Failed perf script stat.all-metrics=true]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  rm -f "${stat_config}"
+  stat_config=""
+  if ! PERF_CONFIG=/dev/null perf stat report -M insn_per_cycle -i "${stat_data}" 2>&1 | \
+    grep -E -q "#.*insn_per_cycle"
+  then
+    echo "stat record metrics test [Failed missing metric in perf stat report -M insn_per_cycle]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  if ! PERF_CONFIG=/dev/null perf stat record -o "${stat_data}" true > /dev/null 2>&1
+  then
+    echo "stat record metrics test [Failed default record]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  if ! PERF_CONFIG=/dev/null perf stat report -i "${stat_data}" 2>&1 | \
+    grep -E -q "#.*insn_per_cycle"
+  then
+    echo "stat record metrics test [Failed missing default metric in perf stat report]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  if ! PERF_CONFIG=/dev/null perf script -i "${stat_data}" 2>&1 | \
+    grep -E -q "metric:.*insn_per_cycle"
+  then
+    echo "stat record metrics test [Failed missing default metric in perf script]"
+    stat_record_metrics_cleanup
+    err=1
+    return
+  fi
+  stat_record_metrics_cleanup
+  echo "stat record metrics test [Success]"
+}
+
 test_stat_repeat_weak_groups() {
   echo "stat repeat weak groups test"
   if ! perf stat -e '{cycles,cycles,cycles,cycles,cycles,cycles,cycles,cycles,cycles,cycles}' \
@@ -608,6 +760,7 @@ test_null_stat
 test_offline_cpu_stat
 test_stat_record_report
 test_stat_record_script
+test_stat_record_metrics
 test_stat_repeat_weak_groups
 test_topdown_groups
 test_topdown_weak_groups
-- 
2.56.1.915.g69d5ec7298-goog

