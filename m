Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227690;
	b=i+fyUICG1GZ2SyAsrEtLYRKFaVZKz9GDTh1cQgo14Vu6861Ud8VcYF5nf3t4/FHhNKAY
	 ubJSUXcIUBmpZtT5bdDAAD93uF9vRQe3ii2/X1BEwGo/UOp9cPOkc+TtciaPLWIHKLBRf
	 hu4Apznw8U4aJmZ5TPXLr1vbSnvMZkt0Urt5S/vhBPF+a6eFSZVO2hTQavLe6jV509z1m
	 RFkYyjAoJp3WSYjIw2CY95toZQEpXmPVpc9WoOTaldYPcPmKqw8n/d47J/3NLeCbJlXCa
	 gWxcZWjF92d07Sfduoi/XqMCB/E+S1P+T5eJDzfcWzvIMD9TuXVXAU3qhABdPEpng9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iCVB0QDk3Ra/A1ZmG2O2D/Ppz7flayVNALMIp19XgDE=;
	b=3sGcSTMJ8Syq+0zKy6+Rrrn33FJavqVSmVFekPNIy2ZGTgLNNOHGxfvNxOagJZltFqsL
	 nB9P33hee+cEd2E1fpH97NNDKMMwqhQhu3/L0Q2T1LwVYgzOJ6moFwmqgCm9ylYSA+mAA
	 hpaY/HaEuL5/xGg95zH8aK3lGHh8DJzS2mVEDHJx4JNxpZ1ITxIKTzjCDKytzyL7Ty7fV
	 H1uX1xbAdC/H3X0j885tBZ044em/Wx5LLRS5FzE0QMleDYOTOZgp6DIoHr+J7PgXg2qyR
	 b9M1jgP5+JVGSDWsOqe1lfVnBVnGrvnf0PopDUxTukzIOwnaFknwKMOiTP5590Ndj7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AWsSuFUc;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE26606A329
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 05:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE26606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AWsSuFUc
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso4381393eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 21:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797227689; x=1797832489; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iCVB0QDk3Ra/A1ZmG2O2D/Ppz7flayVNALMIp19XgDE=;
        b=AWsSuFUcfpWdGdrMaDWG8Fys6bHf3OjlIDUM7ks35hxUMk3DF232LoLO9BU30GFQvv
         yG9XHxuT1+QyIgR3wxr8q0OOKpSF0+7tNJikMi26lU9B2lnXevi0Lkz/jOZ3xXk+fwiy
         DdPWA8kCEpmSrX87RM9EE8v8LLMYnHHEimVlv3wxEkmaGxE0YZWvnGrOLsgtftaMYHK0
         n9UgY7o7ZNKUtfQa8mPr7ah1PwC5Pgt9+ux2vSHlmzG6WHQ99dMhatuj0p2P22qxW/aV
         5cgIcgspKaOF5gNxSRybY5LbDq9m0e8v+HYE17GdO8Rcmpx/A4IHQO8h/euVSRAnCMBa
         B/pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227689; x=1797832489;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iCVB0QDk3Ra/A1ZmG2O2D/Ppz7flayVNALMIp19XgDE=;
        b=LEbdpjr22/tBPkSgoqvTzhlT3asPKh3xw2QyjTWLjOBZN16+k0jrtga4zm9OgqLwtv
         OCMhIhXzXj3nOyErRG+yfnbTDWw0seCnWT1Hu1VZi1E2dw7cG3AOc3sl+XQh6slv5Wfs
         LlhCQp5QZSHLiTlIQlzsseWSky/7/ls5nWylC2igXguLGNS+e6Z3uYdg3YXXK/fzZM12
         PivD/jZTEM0MYmhdKz9w+uWadfz4mKNccLI8UHLbbhl7usXNDcUpqXNzGrvjnpX9CSu4
         7BvBcdFHTw5V2LG+rooVJv5TmJmt/ris4vPL/hjQNxVrq2Yh9zEaaJ9lLj3+wF3YWXgF
         CCeA==
X-Forwarded-Encrypted: i=1; AL+hErFyvdCF9/jUd9Z/yQQKCIaRASAelFTez2+HIkwWzKLpMtv9R8xHfs69BmzlWZ20trymEFZ7qSe2Ab04i1fmNDBn@vger.kernel.org
X-Gm-Message-State: AB4q+uESzUAlb4LubYUkc3F/+FOb9vNJNUebA2S6ocJXEtzQtMVZf4CN
	Jz7Zrbq8udoBJfVeJGR5NMgKHsFMtwR/aGU4de2R11OItPePTio+27PlXI8lJmtABLbqnI4weln
	WydbT1n8VWQ==
X-Received: from dysr25-n1.prod.google.com ([2002:a05:693c:88d9:10b0:387:4e93:f418])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1691:b0:389:cc60:a569
 with SMTP id 5a478bee46e88-389f623a442mr7070632eec.3.1797227688834; Sun, 13
 Dec 2026 21:54:48 -0800 (PST)
Date: Sun, 13 Dec 2026 21:54:26 -0800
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
Message-ID: <20261214055428.1575757-5-irogers@google.com>
Subject: [PATCH v1 4/6] perf stat bperf cgroup: Decouple cgroup enabled
 runtime and skip inactive event updates
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

On every cgroup switch, bperf_cgroup previously updated
cgrp_readings[cgrp * num_events + idx].enabled for all N events across
every monitored ancestor even when delta_running == 0, and did a
separate prev_readings PERCPU_ARRAY lookup per event.

Eliminate inactive-event work and shrink per-CPU map traffic:
- Consolidate per-CPU timestamp, ancestor snapshot, and prev[] into a
  single-entry cpu_state PERCPU_ARRAY.
- Track per-cgroup enabled runtime and a seqlock in cgrp_runtime,
  updated once per monitored ancestor (O(depth) instead of O(N*depth))
  from a single bpf_ktime_get_ns() sample per switch. Gate seqlock
  atomics on a .bss reading flag set only during live interval reads
  (perf stat -I) to avoid atomic overhead on normal runs while keeping
  interval snapshots consistent via bounded dirty-CPU re-reads.
- Shrink cgrp_readings entries to 16-byte { counter, running } and skip
  updates whenever delta_running == 0 && delta_cnt == 0.
- Accumulate delta_ena into running for active never-multiplexed events
  so run == ena stays exact, set ena = run for pinned events/groups
  (never multiplexed), and clamp ena >= run for flexible events.
- Keep the legacy 128-event loop body in a global
  bperf_process_event_legacy() subprog so clang and bpf-gcc both stay
  within the BPF verifier instruction limit.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_counter_cgroup.c        | 229 ++++++++++++++++-
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 261 ++++++++++++++++----
 tools/perf/util/bpf_skel/bperf_cgroup.h     |  36 +++
 3 files changed, 467 insertions(+), 59 deletions(-)

diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index 93936e5cc8d5..106e5998c56d 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -6,6 +6,7 @@
 #include <assert.h>
 #include <errno.h>
 #include <limits.h>
+#include <string.h>
 #include <unistd.h>
 #include <sys/file.h>
 #include <sys/time.h>
@@ -67,9 +68,8 @@ static void setup_rodata(struct bperf_cgroup_bpf *sk, int evlist_size)
 		map_size <<= 1;
 	sk->rodata->cgrp_cache_mask = map_size - 1;
 	bpf_map__set_max_entries(sk->maps.cgrp_ancestors, map_size);
-	/* previous result is saved in a per-cpu array */
-	map_size = evlist_size / nr_cgroups;
-	bpf_map__set_max_entries(sk->maps.prev_readings, map_size);
+	/* per-cgroup enabled runtime is stored once per cgroup (per-cpu) */
+	bpf_map__set_max_entries(sk->maps.cgrp_runtime, nr_cgroups);
 	/* cgroup result needs all events (per-cpu) */
 	map_size = evlist_size;
 	bpf_map__set_max_entries(sk->maps.cgrp_readings, map_size);
@@ -294,30 +294,175 @@ static int bperf_cgrp__disable(struct evsel *evsel)
 	return 0;
 }
 
+/*
+ * Pinned events and their group siblings are never multiplexed: they are either
+ * active (running == enabled) or frozen in PERF_EVENT_STATE_ERROR. Pairing them
+ * with shared cgrp_runtime.enabled would spuriously scale counts after an error.
+ */
+static bool bperf_cgrp__is_pinned(const struct evsel *evsel)
+{
+	const struct evsel *leader = evsel__leader(evsel);
+
+	return evsel->core.attr.pinned || (leader && leader->core.attr.pinned);
+}
+
+static bool bperf_cgrp__rt_consistent(const struct bperf_cgrp_runtime *rt_start,
+				      const struct bperf_cgrp_runtime *rt_end,
+				      int cpu)
+{
+	return !(rt_start[cpu].seq & 1) &&
+	       rt_start[cpu].seq == rt_end[cpu].seq &&
+	       rt_start[cpu].enabled == rt_end[cpu].enabled;
+}
+
+#define BPERF_CGRP_REREAD_MAX_RETRIES 4
+
+/*
+ * Re-read a cgroup's events on CPUs whose cgrp_runtime.seq changed during the
+ * initial pass, reusing the prior runtime snapshot across events and retries to
+ * keep the live seqlock window short.
+ */
+static int bperf_cgrp__reread_dirty(int reading_map_fd, int runtime_map_fd,
+				    struct evsel *cgrp_first, int num_events,
+				    __u32 cgrp_idx, int total_cpus,
+				    struct bperf_cgroup_val *values,
+				    struct bperf_cgrp_runtime *rt_prev,
+				    struct bperf_cgrp_runtime *rt_cur,
+				    const bool *dirty_cpus, bool *pending)
+{
+	struct evsel *ev = cgrp_first;
+	int k;
+
+	for (k = 0; k < num_events; k++) {
+		__u32 idx = ev->core.idx;
+		unsigned int i;
+		struct perf_cpu cpu;
+		int remaining = 0, retry;
+
+		if (ev->supported) {
+			memset(pending, 0, total_cpus * sizeof(*pending));
+			perf_cpu_map__for_each_cpu(cpu, i, ev->core.cpus) {
+				if (dirty_cpus[cpu.cpu]) {
+					pending[cpu.cpu] = true;
+					remaining++;
+				}
+			}
+		}
+
+		for (retry = 0; retry < BPERF_CGRP_REREAD_MAX_RETRIES &&
+		     remaining > 0; retry++) {
+			struct bperf_cgrp_runtime *tmp;
+			int err;
+
+			err = bpf_map_lookup_elem(reading_map_fd, &idx, values);
+			if (err)
+				return err;
+			err = bpf_map_lookup_elem(runtime_map_fd, &cgrp_idx,
+						  rt_cur);
+			if (err)
+				return err;
+
+			perf_cpu_map__for_each_cpu(cpu, i, ev->core.cpus) {
+				struct perf_counts_values *counts;
+				__u64 ena, run;
+
+				if (!pending[cpu.cpu])
+					continue;
+				if (!bperf_cgrp__rt_consistent(rt_prev, rt_cur,
+							       cpu.cpu))
+					continue;
+
+				counts = perf_counts(ev->counts, i, 0);
+				run = values[cpu.cpu].running;
+				if (bperf_cgrp__is_pinned(ev)) {
+					ena = run;
+				} else {
+					ena = rt_cur[cpu.cpu].enabled;
+					if (run > ena)
+						ena = run;
+				}
+
+				counts->val = values[cpu.cpu].counter;
+				counts->ena = ena;
+				counts->run = run;
+				pending[cpu.cpu] = false;
+				remaining--;
+			}
+
+			tmp = rt_prev;
+			rt_prev = rt_cur;
+			rt_cur = tmp;
+		}
+
+		if (k + 1 < num_events)
+			ev = evsel__next(ev);
+	}
+
+	return 0;
+}
+
 static int bperf_cgrp__read(struct evsel *evsel)
 {
 	struct evlist *evlist = evsel->evlist;
 	int total_cpus = cpu__max_cpu().cpu;
+	int num_events = evlist__nr_entries(evlist) / nr_cgroups;
 	struct perf_counts_values *counts;
-	struct bpf_perf_event_value *values;
-	int reading_map_fd, err = 0;
+	struct bperf_cgroup_val *values = NULL;
+	struct bperf_cgrp_runtime *rt_start = NULL, *rt_end = NULL;
+	bool *dirty_cpus = NULL, *pending = NULL;
+	struct evsel *cgrp_first = NULL;
+	bool live;
+	int reading_map_fd, runtime_map_fd, err = 0;
 
 	if (evsel->core.idx)
 		return 0;
 
+	/*
+	 * In interval mode (perf stat -I), enabled remains non-zero during
+	 * bperf_cgrp__read(). Signal on_cgrp_switch() to bracket cgroup
+	 * updates with cgrp_runtime.seq atomics before syncing all CPUs;
+	 * bperf_cgrp__sync_counters() runs trigger_read on every CPU, so any
+	 * prior unlocked switch has completed before we begin reading maps.
+	 */
+	live = skel->bss->enabled != 0;
+	if (live)
+		__atomic_store_n(&skel->bss->reading, 1, __ATOMIC_RELEASE);
+
 	bperf_cgrp__sync_counters(evsel->evlist);
 
 	values = calloc(total_cpus, sizeof(*values));
-	if (values == NULL)
-		return -ENOMEM;
+	rt_start = calloc(total_cpus, sizeof(*rt_start));
+	if (live) {
+		rt_end = calloc(total_cpus, sizeof(*rt_end));
+		dirty_cpus = calloc(total_cpus, sizeof(*dirty_cpus));
+		pending = calloc(total_cpus, sizeof(*pending));
+	}
+	if (!values || !rt_start ||
+	    (live && (!rt_end || !dirty_cpus || !pending))) {
+		err = -ENOMEM;
+		goto out;
+	}
 
 	reading_map_fd = bpf_map__fd(skel->maps.cgrp_readings);
+	runtime_map_fd = bpf_map__fd(skel->maps.cgrp_runtime);
 
 	evlist__for_each_entry(evlist, evsel) {
 		__u32 idx = evsel->core.idx;
+		__u32 cgrp_idx = idx / num_events;
 		unsigned int i;
 		struct perf_cpu cpu;
 
+		if (idx % num_events == 0) {
+			cgrp_first = evsel;
+			err = bpf_map_lookup_elem(runtime_map_fd, &cgrp_idx,
+						  rt_start);
+			if (err) {
+				pr_err("bpf runtime lookup failed: cgrp_idx=%u, cgrp=%s\n",
+				       cgrp_idx, evsel->cgrp->name);
+				goto out;
+			}
+		}
+
 		err = bpf_map_lookup_elem(reading_map_fd, &idx, values);
 		if (err) {
 			pr_err("bpf map lookup failed: idx=%u, event=%s, cgrp=%s\n",
@@ -326,14 +471,80 @@ static int bperf_cgrp__read(struct evsel *evsel)
 		}
 
 		perf_cpu_map__for_each_cpu(cpu, i, evsel->core.cpus) {
+			__u64 ena, run;
+
 			counts = perf_counts(evsel->counts, i, 0);
+			if (!evsel->supported) {
+				counts->val = 0;
+				counts->ena = 0;
+				counts->run = 0;
+				continue;
+			}
+
+			run = values[cpu.cpu].running;
+			if (bperf_cgrp__is_pinned(evsel)) {
+				ena = run;
+			} else {
+				ena = rt_start[cpu.cpu].enabled;
+				if (run > ena)
+					ena = run;
+			}
+
 			counts->val = values[cpu.cpu].counter;
-			counts->ena = values[cpu.cpu].enabled;
-			counts->run = values[cpu.cpu].running;
+			counts->ena = ena;
+			counts->run = run;
+		}
+
+		/*
+		 * Verify runtime seq stayed even and unchanged across this
+		 * cgroup's event reads. In interval mode (perf stat -I),
+		 * on_cgrp_switch() can race on active CPUs; re-read only those
+		 * CPUs per event with a tight seqlock check.
+		 */
+		if (live && (idx + 1) % num_events == 0) {
+			bool any_dirty = false;
+			int c;
+
+			err = bpf_map_lookup_elem(runtime_map_fd, &cgrp_idx,
+						  rt_end);
+			if (err) {
+				pr_err("bpf runtime lookup failed: cgrp_idx=%u, cgrp=%s\n",
+				       cgrp_idx, evsel->cgrp->name);
+				goto out;
+			}
+
+			for (c = 0; c < total_cpus; c++) {
+				dirty_cpus[c] = !bperf_cgrp__rt_consistent(rt_start,
+									   rt_end,
+									   c);
+				if (dirty_cpus[c])
+					any_dirty = true;
+			}
+
+			if (any_dirty) {
+				err = bperf_cgrp__reread_dirty(reading_map_fd,
+							       runtime_map_fd,
+							       cgrp_first,
+							       num_events,
+							       cgrp_idx,
+							       total_cpus,
+							       values, rt_end,
+							       rt_start,
+							       dirty_cpus,
+							       pending);
+				if (err)
+					goto out;
+			}
 		}
 	}
 
 out:
+	if (live)
+		__atomic_store_n(&skel->bss->reading, 0, __ATOMIC_RELEASE);
+	free(pending);
+	free(dirty_cpus);
+	free(rt_end);
+	free(rt_start);
 	free(values);
 	return err;
 }
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
index 6d2ef9cc9f43..fdf255946ce3 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
@@ -37,19 +37,36 @@ struct {
 	__uint(max_entries, 1);
 } cgrp_ancestors SEC(".maps");
 
-// per-cpu event snapshots to calculate delta
+/* consolidated per-cpu timestamp, ancestor snapshot, and prev event values */
 struct {
 	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
 	__uint(key_size, sizeof(__u32));
-	__uint(value_size, sizeof(struct bpf_perf_event_value));
-} prev_readings SEC(".maps");
+	__uint(value_size, sizeof(struct bperf_cpu_state));
+	__uint(max_entries, 1);
+} cpu_state SEC(".maps");
+
+/*
+ * Decoupled per-cgroup wall-clock enabled runtime and seqlock (per-cpu).
+ * Updated once per monitored ancestor cgroup per switch, avoiding O(N)
+ * enabled-time updates for multiplexed-out events while allowing userspace
+ * interval reads (perf stat -I) to detect concurrent switch updates.
+ */
+struct {
+	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
+	__uint(key_size, sizeof(__u32));
+	__uint(value_size, sizeof(struct bperf_cgrp_runtime));
+	__uint(max_entries, 1);
+} cgrp_runtime SEC(".maps");
 
-// aggregated event values for each cgroup (per-cpu)
-// will be read from the user-space
+/*
+ * Aggregated (counter, running) values for each (cgroup, event) (per-cpu).
+ * Read from user-space and paired with cgrp_runtime for multiplexing scaling.
+ */
 struct {
 	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
 	__uint(key_size, sizeof(__u32));
-	__uint(value_size, sizeof(struct bpf_perf_event_value));
+	__uint(value_size, sizeof(struct bperf_cgroup_val));
+	__uint(max_entries, 1);
 } cgrp_readings SEC(".maps");
 
 /* new kernel cgroup definition */
@@ -69,6 +86,7 @@ const volatile __u32 cgrp_cache_mask;
 const volatile int use_cgroup_v2 = 0;
 
 int enabled = 0;
+int reading;
 int perf_subsys_id = -1;
 
 /* Keep out-of-line so compilers do not hoist CO-RE relocations out of loops. */
@@ -276,66 +294,209 @@ static __noinline __u32 get_cgroup_ancestors(struct bperf_cgrp_ancestors *out)
 	}
 }
 
+/*
+ * Mark monitored ancestors' cgrp_runtime.seq odd before updating cgrp_readings
+ * so live userspace interval reads (perf stat -I) detect concurrent switches.
+ */
+static __always_inline void
+begin_cgrp_runtime(struct bperf_cpu_state *state, __u32 cgrp_cnt)
+{
+	__u32 c;
+
+	for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
+		__u32 cgrp;
+		struct bperf_cgrp_runtime *rt;
+
+		barrier_var(c);
+		if (c >= cgrp_cnt)
+			break;
+
+		cgrp = state->anc.idx[c];
+		rt = bpf_map_lookup_elem(&cgrp_runtime, &cgrp);
+		if (rt) {
+			/* Full barrier orders seq (odd) before reading updates */
+			__u64 seq = __sync_fetch_and_add(&rt->seq, 1);
+
+			barrier_var(seq);
+		}
+	}
+}
+
+/*
+ * Accumulate enabled runtime once per monitored ancestor and (when seqlock is
+ * active) advance cgrp_runtime.seq back to even to publish consistent totals.
+ */
+static __always_inline void
+end_cgrp_runtime(struct bperf_cpu_state *state, __u32 cgrp_cnt,
+		 __u64 d_ena, bool seqlock)
+{
+	__u32 c;
+
+	if (!seqlock && !d_ena)
+		return;
+
+	for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
+		__u32 cgrp;
+		struct bperf_cgrp_runtime *rt;
+
+		barrier_var(c);
+		if (c >= cgrp_cnt)
+			break;
+
+		cgrp = state->anc.idx[c];
+		rt = bpf_map_lookup_elem(&cgrp_runtime, &cgrp);
+		if (rt) {
+			if (d_ena)
+				rt->enabled += d_ena;
+			if (seqlock) {
+				/* Full barrier orders updates before seq (even) */
+				__u64 seq = __sync_fetch_and_add(&rt->seq, 1);
+
+				barrier_var(seq);
+			}
+		}
+	}
+}
+
+/*
+ * Compute elapsed monotonic time since the previous call on this CPU.
+ * Reserve 0 as the unseeded sentinel so the first call seeds prev_now only.
+ */
+static __always_inline __u64
+bperf_cgroup_delta_ena(struct bperf_cpu_state *state)
+{
+	__u64 now = bpf_ktime_get_ns();
+	__u64 prev_now = state->prev_now;
+
+	if (!now)
+		now = 1;
+	state->prev_now = now;
+	return (prev_now && now > prev_now) ? now - prev_now : 0;
+}
+
+static __always_inline void
+process_event(struct bperf_cpu_state *state, __u32 cgrp_cnt,
+	      __u32 base, __u32 idx, __u64 delta_ena)
+{
+	struct bpf_perf_event_value val;
+	struct bperf_cgroup_val *prev_val;
+	__u64 delta_cnt, delta_run;
+	__u32 c;
+	long err;
+
+	if (idx >= BPERF_CGROUP__MAX_EVENTS)
+		return;
+
+	/* read from global perf_event array */
+	err = bpf_perf_event_read_value(&events, base + idx, &val, sizeof(val));
+	if (err)
+		return;
+
+	prev_val = &state->prev[idx];
+	delta_cnt = val.counter - prev_val->counter;
+	delta_run = val.running - prev_val->running;
+
+	if (delta_run == 0 && delta_cnt == 0)
+		return;
+
+	if (cgrp_cnt) {
+		/*
+		 * For active never-multiplexed events (delta_run > 0 and
+		 * running == enabled), use the shared delta_ena when available
+		 * so run == ena stays exact despite microsecond loop-offset
+		 * skew across separate reads.
+		 */
+		__u64 accum_run = (delta_ena && delta_run &&
+				   val.running == val.enabled) ?
+				  delta_ena : delta_run;
+
+		for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
+			__u32 key;
+			struct bperf_cgroup_val *cgrp_val;
+
+			barrier_var(c);
+			if (c >= cgrp_cnt)
+				break;
+
+			key = state->anc.idx[c] * num_events + idx;
+			cgrp_val = bpf_map_lookup_elem(&cgrp_readings, &key);
+			if (cgrp_val) {
+				cgrp_val->counter += delta_cnt;
+				cgrp_val->running += accum_run;
+			}
+		}
+	}
+
+	prev_val->counter = val.counter;
+	prev_val->running = val.running;
+}
+
+/*
+ * Global BPF subprog wrapper kept out-of-line so the legacy 128-event bounded
+ * loop stays within the BPF verifier instruction limit under clang and bpf-gcc.
+ */
+__noinline int bperf_process_event_legacy(__u64 base, __u64 idx,
+					  __u64 delta_ena)
+{
+	struct bperf_cpu_state *state;
+	__u32 zero = 0, cgrp_cnt;
+
+	if (idx >= BPERF_CGROUP__MAX_EVENTS)
+		return 0;
+
+	state = bpf_map_lookup_elem(&cpu_state, &zero);
+	if (!state)
+		return 0;
+
+	cgrp_cnt = state->anc.cnt;
+	if (cgrp_cnt > BPERF_CGROUP__MAX_LEVELS)
+		cgrp_cnt = BPERF_CGROUP__MAX_LEVELS;
+
+	process_event(state, cgrp_cnt, (__u32)base, (__u32)idx, delta_ena);
+	return 0;
+}
+
 static __always_inline int bperf_cgroup_count(void)
 {
 	register __u32 idx = 0;  /* to have it in a register to pass BPF verifier */
-	register __u32 c = 0;
-	struct bpf_perf_event_value val, delta, *prev_val, *cgrp_val;
+	__u32 zero = 0;
 	__u32 cpu = bpf_get_smp_processor_id();
 	__u32 base = cpu * num_events;
-	struct bperf_cgrp_ancestors anc = {};
+	struct bperf_cpu_state *state;
 	__u32 cgrp_cnt = 0;
-	__u32 key, cgrp;
-	long err;
+	__u64 delta_ena;
+	bool seqlock;
+
+	state = bpf_map_lookup_elem(&cpu_state, &zero);
+	if (!state)
+		return 0;
 
-	if (enabled) {
-		cgrp_cnt = get_cgroup_ancestors(&anc);
+	if (enabled && state->prev_now) {
+		cgrp_cnt = get_cgroup_ancestors(&state->anc);
 		if (cgrp_cnt > BPERF_CGROUP__MAX_LEVELS)
 			cgrp_cnt = BPERF_CGROUP__MAX_LEVELS;
 	}
 
-	for ( ; idx < BPERF_CGROUP__MAX_EVENTS; idx++) {
-		if (idx == num_events)
-			break;
+	delta_ena = bperf_cgroup_delta_ena(state);
+	state->anc.cnt = cgrp_cnt;
 
-		/* XXX: do not pass idx directly (for verifier) */
-		key = idx;
-		/* this is per-cpu array for diff */
-		prev_val = bpf_map_lookup_elem(&prev_readings, &key);
-		if (!prev_val)
-			continue;
+	/* Snapshot once so begin/end seqlock increments always stay paired. */
+	seqlock = cgrp_cnt && reading;
+	barrier_var(seqlock);
 
-		/* read from global perf_event array */
-		key = base + idx;
-		err = bpf_perf_event_read_value(&events, key, &val, sizeof(val));
-		if (err)
-			continue;
+	if (seqlock)
+		begin_cgrp_runtime(state, cgrp_cnt);
 
-		if (enabled && cgrp_cnt > 0) {
-			delta.counter = val.counter - prev_val->counter;
-			delta.enabled = val.enabled - prev_val->enabled;
-			delta.running = val.running - prev_val->running;
-
-			for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
-				barrier_var(c);
-				if (c >= cgrp_cnt)
-					break;
-
-				cgrp = anc.idx[c];
-
-				/* aggregate the result by cgroup */
-				key = cgrp * num_events + idx;
-				cgrp_val = bpf_map_lookup_elem(&cgrp_readings, &key);
-				if (cgrp_val) {
-					cgrp_val->counter += delta.counter;
-					cgrp_val->enabled += delta.enabled;
-					cgrp_val->running += delta.running;
-				}
-			}
-		}
+	for ( ; idx < BPERF_CGROUP__MAX_EVENTS; idx++) {
+		barrier_var(idx);
+		if (idx == num_events)
+			break;
 
-		*prev_val = val;
+		bperf_process_event_legacy(base, idx, delta_ena);
 	}
+
+	if (cgrp_cnt)
+		end_cgrp_runtime(state, cgrp_cnt, delta_ena, seqlock);
 	return 0;
 }
 
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.h b/tools/perf/util/bpf_skel/bperf_cgroup.h
index 34c8bd3d2a4b..e39ed916a5dc 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.h
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.h
@@ -44,4 +44,40 @@ struct bperf_cgrp_cache_set {
 	__u32 pad;
 };
 
+/**
+ * struct bperf_cgrp_runtime - Per-cgroup wall-clock enabled runtime and seq.
+ * @enabled: Cumulative time (ns) this cgroup was enabled on this CPU.
+ * @seq:     Seqlock counter (odd while a cgroup switch is updating readings
+ *           for this cgroup on this CPU, even once runtime + readings match).
+ */
+struct bperf_cgrp_runtime {
+	__u64 enabled;
+	__u64 seq;
+};
+
+/**
+ * struct bperf_cgroup_val - Aggregated counter and running time for one event.
+ * @counter: Cumulative event count.
+ * @running: Cumulative time (ns) the event was actively scheduled on a PMU.
+ */
+struct bperf_cgroup_val {
+	__u64 counter;
+	__u64 running;
+};
+
+/**
+ * struct bperf_cpu_state - Consolidated per-CPU state for bperf_cgroup.
+ * @prev_now: Previous per-CPU monotonic timestamp (ns) used to compute each
+ *            interval's delta_ena for cgrp_runtime, or 0 until this CPU's
+ *            initial baseline snapshot has been seeded.
+ * @anc: Per-CPU snapshot of the current cgroup's monitored ancestor indices.
+ * @prev: Last observed (counter, running) snapshot per event index, used to
+ *        compute per-interval deltas on each cgroup switch.
+ */
+struct bperf_cpu_state {
+	__u64 prev_now;
+	struct bperf_cgrp_ancestors anc;
+	struct bperf_cgroup_val prev[BPERF_CGROUP__MAX_EVENTS];
+};
+
 #endif /* __BPERF_CGROUP_H */
-- 
2.56.1.987.g2ec0ab4260-goog

