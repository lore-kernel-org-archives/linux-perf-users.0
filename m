Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407645;
	b=mcuZm6aKKeem3RNowV/Odhs822rF7wCxZdZVSoDhM9HXcW4/QMsNpIH9YoaDXQBvLqkL
	 ZCk9jFt/aV9BRbI7M9gS2jv4JXGwYvAUHbc1fkMcdck7uPGGrXPwnCuYBj/gaeqaAfi5Q
	 ptAgCYe3tb2vBVNki6hA4lKo/LgbDo2F6OJ49MvJX1aff01g+GEOLQbBPN30p4b1lQLmq
	 ukWwzAeUAY2GzPlTjGlGoNVFUahdMcSLRCRuMm4r5s3Lg7VVobsLuKMqw2dIvumjhTXt1
	 T3kU8tNeLgI3K9gN8PeL/Dn8pvgRlPOxx2E27P8qSrsJLULKB6D6ylvsnHy/nPLOxqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yx9gkDjFT5P7w9Seyp5Rph46RuW9OFP9buDAkZfLf2Y=;
	b=eG3vBIhXyqpFR2pjVq9WN8nWpkGGXcfDcdbZkhJDyO8xGvqrF703Pj1sSaU2/yuGiX5C
	 xqFaQoWHY/pv7lkjz7O7IVcQBgLuP3xOX3UsmgsX49d+9zh0S4zmJI+QoLPttuQT6wW9s
	 Ko/WDDjOb8P7pMel6JVgTA78gRSWsC0nLww7ftx5cJmgBOJnMV6B1rZ+T12l69gkYoDyI
	 YzzW+1fuvABmVzyXPcmohtjvEtc4sL9k2jy2lP7vCmWFkkO0AFRFVyh8ljifsKjIdaBAO
	 GrYD27qMbmAPtNl2fBZHdcWuFaBS5wfMUpmRr5kbgOAGJnhU1Un9kiPlxUVNlFJqSwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YrDy0Spx;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181B0606A329
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 181B0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YrDy0Spx
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2227323eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407644; x=1798012444; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yx9gkDjFT5P7w9Seyp5Rph46RuW9OFP9buDAkZfLf2Y=;
        b=YrDy0SpxODIbz1tMv3BIdomuVBoYRFXSoeDr9poZjxcls6HqKA21WLdVuz/TeL87Ni
         hC6U+ggY71e4J7zk4C0jCLTGzfVuHF5BqO2rT2bvjVBfasLpwkXhjyYjymbvlZJBcA6P
         wfnwVmhWTq1O44v+kjpdekR04QsRMbggH76wytFl9ay0fsHZuB7S7PFWzqyNQSONaYJ+
         sLYL7qVNKIF1EdfjlFmfgA+Cr+FLhEEKZOQHt+IjH51MeKSA+mNjFXd4ZCliZRV7LVVT
         jjF7wsHd0VmAJIBqCmW4tlOPybng4f/oSLJbQeYAeG9hxBPwyLmLOjErAyET+0cJh3ri
         R/Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407644; x=1798012444;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yx9gkDjFT5P7w9Seyp5Rph46RuW9OFP9buDAkZfLf2Y=;
        b=No+9FP0XakbcMo7xz64goKY4pZ+ufgybSu3rHS5Gx5lYCaRUsFlq/91B1Z3OnCg2Hk
         xn2uuQh7+2ByoobNyEUX5Nt1PuBecwZSP0MNJJ5weGZ8Mbe/zPjdex0UItO29JHfO5bq
         FnYnyzb7Z5GpIN554/ai8d9WwHhVbyo/wzYhzyM/N68Xhfb02v+D6pIxctKOnA+FqEuK
         4Eny/O6sSIHHeJfWsAayyC48DYzNrH62jMoBk3ia5JX4JEGxMdhSN+O4ZTq/lI2WsHxd
         RP5SmsSDFB5SymiU2JgfPJRK+6ebau9Q8J0FUGpKfPSjkBMTwEuUxTIuISvJ18BVm+mQ
         ebKg==
X-Forwarded-Encrypted: i=1; AL+hErHy07XBVhj6Blj313bWzuqaBUPtS2qRc8OrHCbutYd9BDLFChwX0YEGMGDQ9U0D16cLqO80xh26VAxOEU9i5wOs@vger.kernel.org
X-Gm-Message-State: AB4q+uErPZCHKHfvUR0MYdscm3yOeDhlrgV3qJtR5SyOxsCPDoP4Elq8
	4ThMw6r5wOSs4A2A1anxJt5HWUWvB1MmZOPKibZvpdRJbF3kFqg7q+fcf99VrZePabwj6X+UDgs
	pnVb8cN9ZMg==
X-Received: from dybhj29.prod.google.com ([2002:a05:7301:281d:b0:386:b61f:b88e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f68d:b0:38a:4b1b:19e
 with SMTP id 5a478bee46e88-38a542fd011mr2641067eec.24.1797407643907; Tue, 15
 Dec 2026 23:54:03 -0800 (PST)
Date: Tue, 15 Dec 2026 23:52:42 -0800
In-Reply-To: <20261216075243.1039370-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216075243.1039370-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216075243.1039370-9-irogers@google.com>
Subject: [PATCH v3 8/9] perf stat bperf cgroup: Use bpf_iter_num to scale
 beyond 128 events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

bperf_cgroup.bpf.c was capped at BPERF_CGROUP__MAX_EVENTS = 128 because
larger bounded loops hit BPF verifier instruction and state limits.

Add open-coded numeric iterator support (bpf_iter_num_new/next/destroy,
Linux 6.4+) in on_cgrp_switch/trigger_read to raise the cap to 1024 with
an inlined process_event() loop, alongside separate kfunc-free
on_cgrp_switch_legacy/trigger_read_legacy entry points capped at 128
events. Because prev_readings remains a separate PERCPU_ARRAY sized to
num_events, raising the cap to 1024 keeps cpu_state at a single cache
line (64 bytes/CPU) and avoids per-CPU chunk bloat at low event counts
and during startup probes.

Guard iterator compilation with #ifdef bpf_for for LIBBPF_DYNAMIC=1
builds against libbpf 1.0/1.1, and ensure bpf_skel.mak appends a
complete struct bpf_iter_num definition when vmlinux.h comes from a
pre-6.4 kernel (GEN_VMLINUX_H=1) so BTF emits BTF_KIND_STRUCT rather
than BTF_KIND_FWD and kfunc resolution still succeeds when the binary
runs on Linux 6.4+.

Expose bperf_cgroup__max_events() (with a 0 stub when HAVE_BPF_SKEL is
disabled) using a single quiet minimal skeleton load probe so kernels
lacking bpf_iter_num_new in vmlinux BTF, with bpf_jit_enable=0,
CONFIG_BPF_JIT=n, or without arch kfunc JIT support fall back cleanly to
the 128-event cap. Check compile-time bounds in cmd_stat() so probing
only runs when per-cgroup events are in (128, 1024], and select the
kfunc-free legacy programs directly in bperf_load_program() whenever
num_events <= 128 so common <= 128-event runs never need a probe,
fallback reload, or duplicate map allocation on any kernel.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/bpf_skel.mak                     |   4 +
 tools/perf/builtin-stat.c                   |  20 ++-
 tools/perf/util/bpf_counter.h               |   7 ++
 tools/perf/util/bpf_counter_cgroup.c        | 127 +++++++++++++++++++-
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 100 ++++++++++++---
 tools/perf/util/bpf_skel/bperf_cgroup.h     |  22 ++--
 6 files changed, 245 insertions(+), 35 deletions(-)

diff --git a/tools/perf/bpf_skel.mak b/tools/perf/bpf_skel.mak
index d21b84da2e05..fce6fa53e30e 100644
--- a/tools/perf/bpf_skel.mak
+++ b/tools/perf/bpf_skel.mak
@@ -94,6 +94,10 @@ ifeq ($(VMLINUX_H_FILE),)
 else
 	$(Q)cp "$(VMLINUX_H_FILE)" $@
 endif
+	$(Q)if ! grep -q -E 'struct bpf_iter_num \{|#include <linux/bpf\.h>' $@; then \
+		chmod u+w $@ && \
+		printf '\n#ifndef __PERF_BPF_ITER_NUM_H__\n#define __PERF_BPF_ITER_NUM_H__\nstruct bpf_iter_num {\n\tunsigned long long opaque;\n} __attribute__((aligned(8)));\n#endif\n' >> $@; \
+	fi
 
 # Consolidated Pattern rule for $(dir)/bpf_skel/
 $(SKEL_TMP_OUT)/%.bpf.o: $(srctree)/tools/perf/$(dir)/bpf_skel/%.bpf.c $(LIBBPF_HDRS) $(VMLINUX_H) $(OUTPUT)PERF-VERSION-FILE util/bpf_skel/perf_version.h
diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 2647878b8711..2c831be42b03 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -2923,12 +2923,20 @@ int cmd_stat(int argc, const char **argv)
 		}
 	}
 #ifdef HAVE_BPF_SKEL
-	if (target.use_bpf && nr_cgroups &&
-	    (evlist__nr_entries(evsel_list) / nr_cgroups) > BPERF_CGROUP__MAX_EVENTS) {
-		pr_warning("Disabling BPF counters due to more events (%d) than the max (%d)\n",
-			   evlist__nr_entries(evsel_list) / nr_cgroups,
-			   BPERF_CGROUP__MAX_EVENTS);
-		target.use_bpf = false;
+	if (target.use_bpf && nr_cgroups) {
+		int events_per_cgrp = evlist__nr_entries(evsel_list) / nr_cgroups;
+
+		if (events_per_cgrp > BPERF_CGROUP__MAX_EVENTS_LEGACY) {
+			int max_events = events_per_cgrp > BPERF_CGROUP__MAX_EVENTS ?
+					 BPERF_CGROUP__MAX_EVENTS :
+					 bperf_cgroup__max_events();
+
+			if (events_per_cgrp > max_events) {
+				pr_warning("Disabling BPF counters due to more events (%d) than the max (%d)\n",
+					   events_per_cgrp, max_events);
+				target.use_bpf = false;
+			}
+		}
 	}
 #endif // HAVE_BPF_SKEL
 	evlist__warn_user_requested_cpus(evsel_list, target.cpu_list);
diff --git a/tools/perf/util/bpf_counter.h b/tools/perf/util/bpf_counter.h
index 658d8e7d507e..4a2653c9b265 100644
--- a/tools/perf/util/bpf_counter.h
+++ b/tools/perf/util/bpf_counter.h
@@ -33,6 +33,8 @@ int bpf_counter__install_pe(struct evsel *evsel, int cpu_map_idx, int fd);
 
 int bperf_trigger_reading(int prog_fd, int cpu);
 void set_max_rlimit(void);
+/* Max events per cgroup supported by bperf_cgroup on the running kernel. */
+int bperf_cgroup__max_events(void);
 
 #else /* HAVE_BPF_SKEL */
 
@@ -70,6 +72,11 @@ static inline int bpf_counter__install_pe(struct evsel *evsel __maybe_unused,
 	return 0;
 }
 
+static inline int bperf_cgroup__max_events(void)
+{
+	return 0;
+}
+
 #endif /* HAVE_BPF_SKEL */
 
 #endif /* __PERF_BPF_COUNTER_H */
diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index dc6d1dca8b9a..6f16417c2a5a 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -190,6 +190,107 @@ static void setup_rodata(struct bperf_cgroup_bpf *sk, struct evlist *evlist)
 	bpf_map__set_max_entries(sk->maps.cgrp_readings, map_size);
 }
 
+static bool bperf_use_iter;
+
+static void bperf_cgrp__select_progs(struct bperf_cgroup_bpf *sk, bool use_iter)
+{
+	bpf_program__set_autoload(sk->progs.on_cgrp_switch, use_iter);
+	bpf_program__set_autoload(sk->progs.trigger_read, use_iter);
+	bpf_program__set_autoload(sk->progs.on_cgrp_switch_legacy, !use_iter);
+	bpf_program__set_autoload(sk->progs.trigger_read_legacy, !use_iter);
+}
+
+static struct bpf_program *
+bperf_cgrp__on_switch_prog(struct bperf_cgroup_bpf *sk)
+{
+	return bperf_use_iter ? sk->progs.on_cgrp_switch :
+				sk->progs.on_cgrp_switch_legacy;
+}
+
+static struct bpf_program *
+bperf_cgrp__trigger_prog(struct bperf_cgroup_bpf *sk)
+{
+	return bperf_use_iter ? sk->progs.trigger_read :
+				sk->progs.trigger_read_legacy;
+}
+
+/* Kernel-internal errno 524 returned by verifier when kfuncs lack JIT. */
+#define BPERF_BPF_KFUNC_UNSUPP 524
+
+/*
+ * Probe whether bpf_iter_num kfuncs are usable at runtime (requires libbpf
+ * >= 1.2 at build time, Linux 6.4+ vmlinux BTF, BPF JIT enabled, and arch
+ * kfunc JIT support). A single minimal load probe catches missing
+ * bpf_iter_num_new in vmlinux BTF, bpf_jit_enable=0, and architectures where
+ * bpf_add_kfunc_call() rejects kfuncs with -ENOTSUPP.
+ */
+static bool bperf_cgrp__probe_iter(void)
+{
+	struct bperf_cgroup_bpf *probe_skel = NULL;
+	libbpf_print_fn_t prev_print;
+	bool ok = false;
+	int err;
+
+	set_max_rlimit();
+
+	prev_print = libbpf_set_print(NULL);
+	probe_skel = bperf_cgroup_bpf__open();
+	if (!probe_skel)
+		goto out;
+
+	if (!probe_skel->rodata->has_bpf_iter_num) {
+		pr_debug("bperf_cgroup: built without bpf_iter_num support\n");
+		goto out;
+	}
+
+	probe_skel->rodata->num_events = 1;
+	if (cgroup_is_v2("perf_event") > 0)
+		probe_skel->rodata->use_cgroup_v2 = 1;
+
+	bpf_program__set_autoload(probe_skel->progs.on_cgrp_switch, true);
+	bpf_program__set_autoload(probe_skel->progs.trigger_read, false);
+	bpf_program__set_autoload(probe_skel->progs.on_cgrp_switch_legacy,
+				  false);
+	bpf_program__set_autoload(probe_skel->progs.trigger_read_legacy, false);
+
+	err = bperf_cgroup_bpf__load(probe_skel);
+	if (err == 0) {
+		ok = true;
+	} else if (err == -EPERM) {
+		/*
+		 * Unprivileged caller: report iterator cap so cmd_stat() does
+		 * not print a misleading 128-event limit warning and lets the
+		 * main BPF load surface the permission failure.
+		 */
+		pr_debug("bperf_cgroup: bpf_iter_num probe hit permission error (%d)\n",
+			 err);
+		ok = true;
+	} else if (err == -BPERF_BPF_KFUNC_UNSUPP || err == -EOPNOTSUPP) {
+		pr_debug("bperf_cgroup: kernel does not support bpf_iter_num kfuncs (%d)\n",
+			 err);
+	} else {
+		pr_debug("bperf_cgroup: bpf_iter_num probe load failed (%d)\n",
+			 err);
+	}
+
+out:
+	bperf_cgroup_bpf__destroy(probe_skel);
+	libbpf_set_print(prev_print);
+	return ok;
+}
+
+int bperf_cgroup__max_events(void)
+{
+	static int max_events;
+
+	if (!max_events) {
+		max_events = bperf_cgrp__probe_iter() ?
+			     BPERF_CGROUP__MAX_EVENTS :
+			     BPERF_CGROUP__MAX_EVENTS_LEGACY;
+	}
+	return max_events;
+}
+
 static void test_max_events_program_load(void)
 {
 #ifndef NDEBUG
@@ -202,6 +303,8 @@ static void test_max_events_program_load(void)
 	 * leave per-CPU/hash maps at minimal max_entries to avoid large
 	 * transient per-CPU allocations when nr_cgroups is high.
 	 */
+	int max_per_cgrp = bperf_use_iter ? BPERF_CGROUP__MAX_EVENTS :
+					    BPERF_CGROUP__MAX_EVENTS_LEGACY;
 	int err;
 	struct bperf_cgroup_bpf *test_skel = bperf_cgroup_bpf__open();
 
@@ -209,13 +312,14 @@ static void test_max_events_program_load(void)
 		pr_err("Failed to open cgroup skeleton\n");
 		return;
 	}
-	test_skel->rodata->num_events = BPERF_CGROUP__MAX_EVENTS;
+	test_skel->rodata->num_events = max_per_cgrp;
 	if (cgroup_is_v2("perf_event") > 0)
 		test_skel->rodata->use_cgroup_v2 = 1;
+	bperf_cgrp__select_progs(test_skel, bperf_use_iter);
 	err = bperf_cgroup_bpf__load(test_skel);
 	if (err) {
 		pr_err("Failed to load cgroup skeleton with max events %d.\n",
-			BPERF_CGROUP__MAX_EVENTS);
+		       max_per_cgrp);
 	}
 	bperf_cgroup_bpf__destroy(test_skel);
 #endif
@@ -280,7 +384,13 @@ static int bperf_load_program(struct evlist *evlist)
 	if (err)
 		return err;
 
-	test_max_events_program_load();
+	/*
+	 * Use the kfunc-free legacy programs whenever num_events fits within
+	 * BPERF_CGROUP__MAX_EVENTS_LEGACY so <= 128 events never require a
+	 * kfunc probe or fallback reload on any kernel; only use bpf_iter_num
+	 * programs for > 128 events (already probed by cmd_stat()).
+	 */
+	bperf_use_iter = num_events > BPERF_CGROUP__MAX_EVENTS_LEGACY;
 
 	skel = bperf_cgroup_bpf__open();
 	if (!skel) {
@@ -289,13 +399,18 @@ static int bperf_load_program(struct evlist *evlist)
 		goto out;
 	}
 	setup_rodata(skel, evlist);
+	bperf_cgrp__select_progs(skel, bperf_use_iter);
 
 	err = bperf_cgroup_bpf__load(skel);
 	if (err) {
 		pr_err("Failed to load cgroup skeleton\n");
+		bperf_cgroup_bpf__destroy(skel);
+		skel = NULL;
 		goto out;
 	}
 
+	test_max_events_program_load();
+
 	/*
 	 * Populate global perf events and cgrp_idx before attaching
 	 * on_cgrp_switch so early context switches see initialized maps.
@@ -370,7 +485,7 @@ static int bperf_load_program(struct evlist *evlist)
 	}
 
 	perf_cpu_map__for_each_cpu(cpu, i, evlist__core(evlist)->all_cpus) {
-		link = bpf_program__attach_perf_event(skel->progs.on_cgrp_switch,
+		link = bpf_program__attach_perf_event(bperf_cgrp__on_switch_prog(skel),
 						      FD(cgrp_switch, i));
 		if (IS_ERR(link)) {
 			pr_err("Failed to attach cgroup program\n");
@@ -383,7 +498,7 @@ static int bperf_load_program(struct evlist *evlist)
 	 * bperf uses BPF_PROG_TEST_RUN to get accurate reading. Check
 	 * whether the kernel support it
 	 */
-	prog_fd = bpf_program__fd(skel->progs.trigger_read);
+	prog_fd = bpf_program__fd(bperf_cgrp__trigger_prog(skel));
 	err = bperf_trigger_reading(prog_fd, 0);
 	if (err) {
 		pr_warning("The kernel does not support test_run for raw_tp BPF programs.\n"
@@ -431,7 +546,7 @@ static int bperf_cgrp__sync_counters(struct evlist *evlist)
 {
 	struct perf_cpu cpu;
 	unsigned int idx;
-	int prog_fd = bpf_program__fd(skel->progs.trigger_read);
+	int prog_fd = bpf_program__fd(bperf_cgrp__trigger_prog(skel));
 	int ret = 0;
 
 	perf_cpu_map__for_each_cpu(cpu, idx, evlist__core(evlist)->all_cpus) {
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
index 7c1e63d19eb9..3915a65c01ca 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
@@ -116,6 +116,12 @@ const volatile int use_cgroup_v2 = 0;
 /* Bitmask of pinned events and pinned group siblings (set before load). */
 const volatile __u64 pinned_mask[BPERF_CGROUP__MASK_WORDS];
 
+#ifdef bpf_for
+const int has_bpf_iter_num SEC(".rodata") = 1;
+#else
+const int has_bpf_iter_num SEC(".rodata") = 0;
+#endif
+
 int enabled __aligned(64);
 int perf_subsys_id = -1;
 /*
@@ -604,7 +610,7 @@ __noinline int bperf_process_event_legacy(struct bperf_cpu_state *state,
 {
 	__u32 cgrp_cnt;
 
-	if (!state || idx >= BPERF_CGROUP__MAX_EVENTS)
+	if (!state || idx >= BPERF_CGROUP__MAX_EVENTS_LEGACY)
 		return 0;
 
 	cgrp_cnt = state->anc.cnt;
@@ -615,9 +621,51 @@ __noinline int bperf_process_event_legacy(struct bperf_cpu_state *state,
 	return 0;
 }
 
-static __always_inline int bperf_cgroup_count(bool allow_insert)
+static __always_inline void
+bperf_cgroup_loop_legacy(struct bperf_cpu_state *state, __u32 cgrp_cnt,
+			 __u32 base, __u32 skip_idx)
+{
+	__u32 idx;
+
+	state->anc.cnt = cgrp_cnt;
+
+	for (idx = 0; idx < BPERF_CGROUP__MAX_EVENTS_LEGACY; idx++) {
+		barrier_var(idx);
+		if (idx == num_events)
+			break;
+		if (idx == skip_idx)
+			continue;
+
+		bperf_process_event_legacy(state, base, idx);
+	}
+}
+
+#ifdef bpf_for
+static __always_inline void
+bperf_cgroup_loop_iter(struct bperf_cpu_state *state, __u32 cgrp_cnt,
+		       __u32 base, __u32 skip_idx)
+{
+	struct bpf_iter_num it;
+	int *p;
+
+	bpf_iter_num_new(&it, 0, num_events);
+	while ((p = bpf_iter_num_next(&it)) != NULL) {
+		__u32 idx = *p;
+
+		barrier_var(idx);
+		if (idx >= BPERF_CGROUP__MAX_EVENTS)
+			break;
+		if (idx == skip_idx)
+			continue;
+
+		process_event(state, cgrp_cnt, base, idx);
+	}
+	bpf_iter_num_destroy(&it);
+}
+#endif
+
+static __always_inline int bperf_cgroup_count(bool allow_insert, bool use_iter)
 {
-	register __u32 idx = 0;  /* to have it in a register to pass BPF verifier */
 	__u32 zero = 0;
 	__u32 cpu = bpf_get_smp_processor_id();
 	__u32 base = cpu * num_events;
@@ -637,7 +685,6 @@ static __always_inline int bperf_cgroup_count(bool allow_insert)
 		if (cgrp_cnt > BPERF_CGROUP__MAX_LEVELS)
 			cgrp_cnt = BPERF_CGROUP__MAX_LEVELS;
 	}
-	state->anc.cnt = cgrp_cnt;
 	state->delta_ena = 0;
 	state->ref_ok = 0;
 
@@ -679,15 +726,14 @@ static __always_inline int bperf_cgroup_count(bool allow_insert)
 	if (have_ref)
 		process_event_val(state, cgrp_cnt, ref_idx, &ref_val);
 
-	for ( ; idx < BPERF_CGROUP__MAX_EVENTS; idx++) {
-		barrier_var(idx);
-		if (idx == num_events)
-			break;
-		if (idx == ref_idx)
-			continue;
-
-		bperf_process_event_legacy(state, base, idx);
-	}
+#ifdef bpf_for
+	if (use_iter)
+		bperf_cgroup_loop_iter(state, cgrp_cnt, base, ref_idx);
+	else
+		bperf_cgroup_loop_legacy(state, cgrp_cnt, base, ref_idx);
+#else
+	bperf_cgroup_loop_legacy(state, cgrp_cnt, base, ref_idx);
+#endif
 
 	if (cgrp_cnt && (state->delta_ena || do_seq))
 		end_cgrp_runtime(state, cgrp_cnt, state->delta_ena, do_seq);
@@ -698,13 +744,37 @@ static __always_inline int bperf_cgroup_count(bool allow_insert)
 SEC("perf_event")
 int BPF_PROG(on_cgrp_switch)
 {
-	return bperf_cgroup_count(true);
+#ifdef bpf_for
+	return bperf_cgroup_count(true, true);
+#else
+	return 0;
+#endif
 }
 
 SEC("raw_tp/sched_switch")
 int BPF_PROG(trigger_read)
 {
-	return bperf_cgroup_count(false);
+#ifdef bpf_for
+	return bperf_cgroup_count(false, true);
+#else
+	return 0;
+#endif
+}
+
+/*
+ * Legacy kfunc-free entry points used on pre-6.4 kernels or when BPF JIT /
+ * kfunc calls are unavailable (e.g. bpf_jit_enable=0, 32-bit ARM/MIPS).
+ */
+SEC("perf_event")
+int BPF_PROG(on_cgrp_switch_legacy)
+{
+	return bperf_cgroup_count(true, false);
+}
+
+SEC("raw_tp/sched_switch")
+int BPF_PROG(trigger_read_legacy)
+{
+	return bperf_cgroup_count(false, false);
 }
 
 char LICENSE[] SEC("license") = "Dual BSD/GPL";
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.h b/tools/perf/util/bpf_skel/bperf_cgroup.h
index d500077e9188..a975012810b7 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.h
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.h
@@ -3,16 +3,22 @@
 #ifndef __BPERF_CGROUP_H
 #define __BPERF_CGROUP_H
 
-// These constants impact code size of bperf_cgroup.bpf.c that may result in BPF
-// verifier issues. They are exposed to control the size and also to disable BPF
-// counters when the number of user events is too large.
+/*
+ * These constants bound the loop bounds and per-event bitmaps in
+ * bperf_cgroup.bpf.c. Kernels with open-coded BPF numeric iterators
+ * (bpf_iter_num_new, Linux 6.4+) verify up to BPERF_CGROUP__MAX_EVENTS in
+ * O(1) verifier states; older kernels fall back to a bounded loop capped at
+ * BPERF_CGROUP__MAX_EVENTS_LEGACY.
+ */
 
-// max cgroup hierarchy level: arbitrary
-#define BPERF_CGROUP__MAX_LEVELS  10
-// max events per cgroup: arbitrary
-#define BPERF_CGROUP__MAX_EVENTS  128
+/* max cgroup hierarchy level: arbitrary */
+#define BPERF_CGROUP__MAX_LEVELS        10
+/* max events per cgroup when bpf_iter_num_new is available */
+#define BPERF_CGROUP__MAX_EVENTS        1024
+/* max events per cgroup on older kernels using the bounded loop fallback */
+#define BPERF_CGROUP__MAX_EVENTS_LEGACY 128
 /* 64-bit words needed for per-event bitmaps */
-#define BPERF_CGROUP__MASK_WORDS  ((BPERF_CGROUP__MAX_EVENTS + 63) / 64)
+#define BPERF_CGROUP__MASK_WORDS        ((BPERF_CGROUP__MAX_EVENTS + 63) / 64)
 
 /**
  * struct bperf_cgrp_ancestors - Cached monitored ancestor cgroups for a leaf.
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

