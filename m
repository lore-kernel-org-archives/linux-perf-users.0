Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227692;
	b=dJn8AUxBk1FLQ2rcncMfAwg5zvNgkwnKls+89L2XBgnw74/3Tbw6EnUnI8r9fadqGeXS
	 5jvLt5hfGy0hBYujh+Z2hiN9czjYema0lvRtVBXU1FGIRKqNBVlsFGS9dIX/JKILrBhvo
	 pmvR+juC2gkYjketAUlrOedJ7d2TU3tdP/kWWe4KoHrbzF1+Z0rsIflqELmTVarWUXQYL
	 i8QH99xj89jRo5OJmiEMrY/uPUhNss00iRHy7qK4X+GqOEXblohGcnyhGGh7FKFsUKTCp
	 wTNlKnnYwKbkyHmuxU/pV7r1umw+lldlxOOtDRUp89MQY0V4mOvNPvbVw6wZSuF2HbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=onkKrzNZyYL3dsTtLlFp9FVycFGV8LKN7umb/1BgwgQ=;
	b=y+VKxo2RTcDAcDqmSTeBoF/YP6TSVaAPRpLD/CJbAlNWS/ta0t5G6rZwTL84ApBvGE3H
	 ByKhkkok/gg7Izf1Wprw2u/WyLS1J5HUyWvAJii90xIyrVxnS5+UrPGg8g8HADXO9IokZ
	 6Kx+h5YezU/PaLe54yzEaudoTnye2UeGfsf6BdNrUXyKxOrkORbvzwPF0wCnHxK5pu86c
	 NvtCT/AXT1muZmFKilLEifEAL4hvRYoduVPfLcwR6G2MHoeeR3RyQTNoIgyhxYq2Qk1yL
	 rRLpeCFAnvgvK90WNrolJkoNsPvxhRCD/qMiSgw402CUyOGk2Z1XtFnBLzWr3CCxfzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VH6FuYPm;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771BB606A330
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 05:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 771BB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VH6FuYPm
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f81059so1031946c88.1
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 21:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797227692; x=1797832492; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onkKrzNZyYL3dsTtLlFp9FVycFGV8LKN7umb/1BgwgQ=;
        b=VH6FuYPmj+bQaeG25srifmQE5OjVxXwJth/ZH6YpYYafKQ871Pn8kSVYSGUMei9kUE
         4MUn/RoEzkIUyP4kQzMZp/lZ0+/QUjM7pMHKgwJ51FSm+zZ+Qkf3bgEG2q8iJ+FQ5mgE
         YTkRGMIILpoof3WKrHvJN61N8kQeYk22PBUmmVXz28GRg7LOWMQjsVaSQafDyQoqzHNe
         ABk5ggZcxba+YuYWR4017UYUrgOIDk7vzmJ5J/8cTF0EF6zwkw4JaXAYR9fvodugvPvG
         Te9TUltwGuOx596FN+kUoXIa0ue/WH1hEEi1AC/F3uELpPKo/j3LokGDs3OeKYLifMTh
         OOiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227692; x=1797832492;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onkKrzNZyYL3dsTtLlFp9FVycFGV8LKN7umb/1BgwgQ=;
        b=KRt/aRec0ykLG/trORep8r5rCPdztM6FWgYAtsGz7RkVR7Bkhqthg5Zj1Kv6mUp9su
         nH1HOoFDwxHi/Bca1he4Bh1fo46F4K1T+XY6oRokNVgFpd7fS7EWTyzV0IRQc4Y4Oevt
         ZsxnsT4fCtluLZ0TzaYJW87jGA7OfeGF79Ma9RKPxuE1GgyO5UWR20I1G5LuvDs9Gvl8
         RuIzvAbk2c8Xgrhg2/uFtvuZPZXC2VS61+2aSm90p6ntyvJDJTqpe5j4SxKHHlpLcsbX
         gHPOyFjzOR0aDR62qZ8C7BsERHk/VpvhxNzT9jOpJKgKXIzY5i+nbZFBueeF9W0ZXf6z
         q93Q==
X-Forwarded-Encrypted: i=1; AL+hErFCdBTo+/9QOejyNUoJcYnH7uzRlP7Q4l8ZYBwugvkTVKxddEYb2ufsu7lYLtVRQDzbbjmiWOgJPr4ondFLTH6o@vger.kernel.org
X-Gm-Message-State: APuU4Z8dPkqa9tKNPLfPvaU2X2/1zC9K6DlIl3opI7n3pCHNQrAAg0xB
	WJs90DlAXc46/5c0SO0SCKLmsfVBgWcU/1I5sEg169S6OrVu5Y0PbgGzcOUfhfiammCglcuSVHI
	wc1Td9A+yCQ==
X-Received: from dlgu32-n1.prod.google.com ([2002:a05:701a:cc20:10b0:1b6:1308:286d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4c:10b0:1b5:d170:665b
 with SMTP id a92af1059eb24-1b621be18fdmr4160666c88.40.1797227691279; Sun, 13
 Dec 2026 21:54:51 -0800 (PST)
Date: Sun, 13 Dec 2026 21:54:27 -0800
In-Reply-To: <20261214055428.1575757-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214055428.1575757-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214055428.1575757-6-irogers@google.com>
Subject: [PATCH v1 5/6] perf stat bperf cgroup: Use bpf_for() to scale beyond
 128 events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

bperf_cgroup.bpf.c was capped at BPERF_CGROUP__MAX_EVENTS = 128 because
larger bounded loops hit BPF verifier instruction and state limits.

Use open-coded numeric iterators (bpf_for / bpf_iter_num_new, Linux
6.4+) when available via bpf_ksym_exists(), raising the cap to 1024
with an inlined process_event() loop while falling back to the legacy
128-event loop on older kernels where libbpf poisons the unreachable
kfunc calls.

Expose bperf_cgroup__max_events() (probing vmlinux BTF for
bpf_iter_num_new, with a 0 stub when HAVE_BPF_SKEL is disabled) for
builtin-stat.c and test_max_events_program_load(), leaving test maps at
minimal sizes to avoid large transient per-CPU allocations.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-stat.c                   | 19 ++++++------
 tools/perf/util/bpf_counter.h               |  7 +++++
 tools/perf/util/bpf_counter_cgroup.c        | 34 +++++++++++++++++++--
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 30 +++++++++++++-----
 tools/perf/util/bpf_skel/bperf_cgroup.h     | 20 +++++++-----
 5 files changed, 82 insertions(+), 28 deletions(-)

diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 2647878b8711..90fbb2f6cdc5 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -97,10 +97,6 @@
 #include <perf/evlist.h>
 #include <internal/threadmap.h>
 
-#ifdef HAVE_BPF_SKEL
-#include "util/bpf_skel/bperf_cgroup.h"
-#endif
-
 #define DEFAULT_SEPARATOR	" "
 #define FREEZE_ON_SMI_PATH	"bus/event_source/devices/cpu/freeze_on_smi"
 
@@ -2923,12 +2919,15 @@ int cmd_stat(int argc, const char **argv)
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
+		int max_events = bperf_cgroup__max_events();
+
+		if ((evlist__nr_entries(evsel_list) / nr_cgroups) > max_events) {
+			pr_warning("Disabling BPF counters due to more events (%d) than the max (%d)\n",
+				   evlist__nr_entries(evsel_list) / nr_cgroups,
+				   max_events);
+			target.use_bpf = false;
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
index 106e5998c56d..6af99f527387 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -15,6 +15,7 @@
 #include <linux/perf_event.h>
 #include <api/fs/fs.h>
 #include <bpf/bpf.h>
+#include <bpf/btf.h>
 #include <perf/bpf_perf.h>
 
 #include "affinity.h"
@@ -75,6 +76,26 @@ static void setup_rodata(struct bperf_cgroup_bpf *sk, int evlist_size)
 	bpf_map__set_max_entries(sk->maps.cgrp_readings, map_size);
 }
 
+int bperf_cgroup__max_events(void)
+{
+	static int max_events;
+
+	if (!max_events) {
+		struct btf *btf = btf__load_vmlinux_btf();
+
+		if (!IS_ERR_OR_NULL(btf) &&
+		    btf__find_by_name_kind(btf, "bpf_iter_num_new",
+					   BTF_KIND_FUNC) > 0)
+			max_events = BPERF_CGROUP__MAX_EVENTS;
+		else
+			max_events = BPERF_CGROUP__MAX_EVENTS_LEGACY;
+
+		if (!IS_ERR_OR_NULL(btf))
+			btf__free(btf);
+	}
+	return max_events;
+}
+
 static void test_max_events_program_load(void)
 {
 #ifndef NDEBUG
@@ -82,19 +103,26 @@ static void test_max_events_program_load(void)
 	 * Test that the program verifies with the maximum number of events. If
 	 * this test fails unfortunately perf needs recompiling with a lower
 	 * BPERF_CGROUP__MAX_EVENTS to avoid BPF verifier issues.
+	 *
+	 * Verification depends only on rodata->num_events and use_cgroup_v2, so
+	 * leave per-CPU/hash maps at minimal max_entries to avoid large
+	 * transient per-CPU allocations when nr_cgroups is high.
 	 */
-	int err, max_events = BPERF_CGROUP__MAX_EVENTS * nr_cgroups;
+	int max_per_cgrp = bperf_cgroup__max_events();
+	int err;
 	struct bperf_cgroup_bpf *test_skel = bperf_cgroup_bpf__open();
 
 	if (!test_skel) {
 		pr_err("Failed to open cgroup skeleton\n");
 		return;
 	}
-	setup_rodata(test_skel, max_events);
+	test_skel->rodata->num_events = max_per_cgrp;
+	if (cgroup_is_v2("perf_event") > 0)
+		test_skel->rodata->use_cgroup_v2 = 1;
 	err = bperf_cgroup_bpf__load(test_skel);
 	if (err) {
 		pr_err("Failed to load cgroup skeleton with max events %d.\n",
-			BPERF_CGROUP__MAX_EVENTS);
+		       max_per_cgrp);
 	}
 	bperf_cgroup_bpf__destroy(test_skel);
 #endif
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
index fdf255946ce3..00f187618422 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
@@ -441,7 +441,7 @@ __noinline int bperf_process_event_legacy(__u64 base, __u64 idx,
 	struct bperf_cpu_state *state;
 	__u32 zero = 0, cgrp_cnt;
 
-	if (idx >= BPERF_CGROUP__MAX_EVENTS)
+	if (idx >= BPERF_CGROUP__MAX_EVENTS_LEGACY)
 		return 0;
 
 	state = bpf_map_lookup_elem(&cpu_state, &zero);
@@ -458,7 +458,6 @@ __noinline int bperf_process_event_legacy(__u64 base, __u64 idx,
 
 static __always_inline int bperf_cgroup_count(void)
 {
-	register __u32 idx = 0;  /* to have it in a register to pass BPF verifier */
 	__u32 zero = 0;
 	__u32 cpu = bpf_get_smp_processor_id();
 	__u32 base = cpu * num_events;
@@ -478,7 +477,6 @@ static __always_inline int bperf_cgroup_count(void)
 	}
 
 	delta_ena = bperf_cgroup_delta_ena(state);
-	state->anc.cnt = cgrp_cnt;
 
 	/* Snapshot once so begin/end seqlock increments always stay paired. */
 	seqlock = cgrp_cnt && reading;
@@ -487,12 +485,28 @@ static __always_inline int bperf_cgroup_count(void)
 	if (seqlock)
 		begin_cgrp_runtime(state, cgrp_cnt);
 
-	for ( ; idx < BPERF_CGROUP__MAX_EVENTS; idx++) {
-		barrier_var(idx);
-		if (idx == num_events)
-			break;
+	if (bpf_ksym_exists(bpf_iter_num_new)) {
+		int i;
+
+		bpf_for(i, 0, num_events) {
+			if ((__u32)i >= BPERF_CGROUP__MAX_EVENTS)
+				break;
 
-		bperf_process_event_legacy(base, idx, delta_ena);
+			process_event(state, cgrp_cnt, base, (__u32)i,
+				      delta_ena);
+		}
+	} else {
+		__u32 idx;
+
+		state->anc.cnt = cgrp_cnt;
+
+		for (idx = 0; idx < BPERF_CGROUP__MAX_EVENTS_LEGACY; idx++) {
+			barrier_var(idx);
+			if (idx == num_events)
+				break;
+
+			bperf_process_event_legacy(base, idx, delta_ena);
+		}
 	}
 
 	if (cgrp_cnt)
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.h b/tools/perf/util/bpf_skel/bperf_cgroup.h
index e39ed916a5dc..03f3c3225e51 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.h
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.h
@@ -3,14 +3,20 @@
 #ifndef __BPERF_CGROUP_H
 #define __BPERF_CGROUP_H
 
-// These constants impact code size of bperf_cgroup.bpf.c that may result in BPF
-// verifier issues. They are exposed to control the size and also to disable BPF
-// counters when the number of user events is too large.
+/*
+ * These constants bound the per-CPU state map size and loop bounds in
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
 
 /**
  * struct bperf_cgrp_ancestors - Cached monitored ancestor cgroups for a leaf.
-- 
2.56.1.987.g2ec0ab4260-goog

