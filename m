Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292404;
	b=Vs4ifs5PTb7s7NMBop1YAIcUGYWw7n+EqracB5xZk5UJgN4nA/o1tmEgmBv5EDHJvIjj
	 7ZvgbyblhV8GFaB6UFl+qiO87ZkioSCW8W519gxaNXxcbD7CpyL0hbSWPr6Ckb8Bif9sc
	 HTKUynv8+RytOXkNQPxEKhEWOSIS/RJ3etSVurdNnlHlEDQpRuIn/Dcg+Hdmbn1PGu46j
	 zTMqi8YcNGulma+r2DtZfNKzIBIU/l0c+/HHbF0xwbe9Ssl9xKpoaigKAzYZZAvfEVnRk
	 8tT3PfBxgiyfjJ/8ibrjOz1Xy6O1eBdCBd3Yk6BnTaPRk2XFkrzsslLOCjlY0ptavCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lWDRwYXT9A2yAeoZqxcOjUGZlGYLzQxdUDp+ukCE+yE=;
	b=hNe6cbShqrUAPXvJF5ewEugBKXEro4idOW9tKq02IXW2tPg2+be40Z7JQY70u4f/ZoKq
	 Mdfn3e4x6ZJIpj8RgY1ZzJedOuNtFyxp3m3JdFlkwRYqdR1kMAKW/A224x3edK+IA9ted
	 gm5IGjHQ8jsIzu6IWEjD4PNrVxC/3Z2/vBxDaNLNXfMVvG/w5xF29JR1sjWM3uAu8zZE0
	 P8RWUtTv9Z0mGkSBGZ0U2QcYF1kBuEpjN/xacuEfskmN828BUouh5LOs1vvIqj7KngM5w
	 ZL6lLPjETMqldeYKV+zMyXV06BNcBnkjB+C9EQqwndhkAPogyLXYHZ0ZPMIC3MjgK5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="aFl7Z2y/";
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F552606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F552606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aFl7Z2y/
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b6202bd4a2so476204c88.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292402; x=1797897202; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lWDRwYXT9A2yAeoZqxcOjUGZlGYLzQxdUDp+ukCE+yE=;
        b=aFl7Z2y/+jGozR6V9WbVF9CuHFm26NLtwQs0BEIHSlHHYxavHD3ZXSz/rHo74+0pVd
         sS5tZ4jYLMUqn6MGou6px2xP5AcazVLpc+Afy5eRr9r9U0mntEsm1RG7lGnhrhxBT3nO
         80qBZUEFjil6t5Yax8DBrnuRUHR44gGu7PG0L2lsVgTO4FeQxqUu6sRWOGesOviye/on
         2/mey26LqgwbCCAIzoRV+7ql0tz5Rt5kGWE7Rgi6C0qhuBnMtklBev/4srbYUHEZDH5c
         tJD4YMoLwgbGXNZWTofTd6CzYTsqV7efThHlyOIk982bMFmjeeVwKJ1D8UiQNeyL2YWW
         mZqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292402; x=1797897202;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lWDRwYXT9A2yAeoZqxcOjUGZlGYLzQxdUDp+ukCE+yE=;
        b=zHT7+PuPYx9Bx9hRLr5SbU01j/NBQLhmSIbMTzVqeWTJMa/I1/NwjmX2SExSGTgmWM
         BRdy4x0oPxlqH1V67C9nLmBTpi7kvaUtXNp89WInjnYY6s48UtjR7J6FA9wzDqc0RB3f
         jWeL2N07uv9Ugm0pNMdu4E1SRTIw1KgAAHqOfaOxTWTGSywzDPXvwvIxSLHx4zIF6zmj
         K5wjyjdZHDK+Au8KVSMvgFVb1mZerqOPxES3DnN5q+t3mBm7A7z4DDoAz1XT8P/qCMcd
         COtYyC4igpdQwrxExNccXebX3SvizV2My5DQowUfpmpUMJTk8/zru2hyPQCfZUL5bU3H
         mc+Q==
X-Forwarded-Encrypted: i=1; AL+hErFlvEiH/pfV62+Nanl99/XqZVB/uR4dIfqckJQT59ysTrjWl3bu4I0aVEwxTu9l82LwCTnJIpdM6MTOF8XW2qpH@vger.kernel.org
X-Gm-Message-State: APuU4Z/RusQTA6kMcmHc6HijW4WFH8Cgt692b17Jno3SowkV7MdN7AUH
	TQtAVtHULr/LMfRamH2AfFc+1gijtf/s7qXNEG79HL68ERdaN94VGLG2apR66+ziP6xTVkkzQSI
	ZbG8OGQZCeQ==
X-Received: from dlgu5-n1.prod.google.com ([2002:a05:701a:cc05:10b0:1b6:1ab1:1e33])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:103:b0:1b6:2eff:957
 with SMTP id a92af1059eb24-1b783c3f90cmr262007c88.30.1797292401808; Mon, 14
 Dec 2026 15:53:21 -0800 (PST)
Date: Mon, 14 Dec 2026 15:52:58 -0800
In-Reply-To: <20261214235301.2946772-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214235301.2946772-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214235301.2946772-7-irogers@google.com>
Subject: [PATCH v2 6/9] perf stat bperf cgroup: Decouple cgroup enabled
 runtime and skip inactive event updates
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

On every cgroup switch, bperf_cgroup previously updated
cgrp_readings[cgrp * num_events + idx].enabled for all N events across
every monitored ancestor even when delta_running == 0.

Eliminate inactive-event map updates while preserving exact per-event
enabled/running ratios across switches and live intervals:
- Track per-cgroup enabled runtime and a seqlock in cgrp_runtime,
  updated once per monitored ancestor (O(depth) instead of O(N*depth))
  from a per-CPU reference perf_event read first in the pass (staying in
  perf_clock() with no extra ktime call, automatically excluding CPU
  offline/hotplug and frozen-event gaps, and self-healing if the
  reference event stops advancing).
- Skip cgrp_readings updates for inactive events (delta_run == 0 &&
  delta_cnt == 0), letting them inherit cgrp_runtime.enabled. For active
  events, accumulate signed ena_adj = delta_ena_ev - delta_ena in
  struct bperf_cgroup_val so rt_enabled + ena_adj matches each active
  event's exact perf_event enabled advance without clock-domain skew,
  loop-offset drift, or spurious upscaling when never-multiplexed and
  multiplexed events are co-monitored, and set ena = run for pinned
  events.
- Gate seqlock atomics on a .bss reading flag set only during live
  interval reads (perf stat -I), quiescing CPUs via sync_counters()
  (with an EINTR-safe nanosleep fallback if BPF_PROG_TEST_RUN fails).
  Re-read dirty CPUs per event with acquire barriers, odd-seq backoff,
  and prev_raw_counts restoration on retry exhaustion so torn counts
  are never saved.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_counter_cgroup.c        | 319 +++++++++++++++++++-
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 233 ++++++++++++--
 tools/perf/util/bpf_skel/bperf_cgroup.h     |  26 ++
 3 files changed, 535 insertions(+), 43 deletions(-)

diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index d930ba251728..0e4a8649217a 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -9,6 +9,8 @@
 #include <stdbool.h>
 #include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
+#include <time.h>
 #include <unistd.h>
 #include <sys/file.h>
 #include <sys/time.h>
@@ -150,6 +152,8 @@ static void setup_rodata(struct bperf_cgroup_bpf *sk, int evlist_size)
 		map_size <<= 1;
 	sk->rodata->cgrp_cache_mask = map_size - 1;
 	bpf_map__set_max_entries(sk->maps.cgrp_ancestors, map_size);
+	/* per-cgroup enabled runtime is stored once per cgroup (per-cpu) */
+	bpf_map__set_max_entries(sk->maps.cgrp_runtime, nr_cgroups);
 	/* cgroup result needs all events (per-cpu) */
 	map_size = evlist_size;
 	bpf_map__set_max_entries(sk->maps.cgrp_readings, map_size);
@@ -352,11 +356,17 @@ static int bperf_cgrp__sync_counters(struct evlist *evlist)
 	struct perf_cpu cpu;
 	unsigned int idx;
 	int prog_fd = bpf_program__fd(skel->progs.trigger_read);
+	int ret = 0;
 
-	perf_cpu_map__for_each_cpu(cpu, idx, evlist__core(evlist)->all_cpus)
-		bperf_trigger_reading(prog_fd, cpu.cpu);
+	perf_cpu_map__for_each_cpu(cpu, idx, evlist__core(evlist)->all_cpus) {
+		int err = bperf_trigger_reading(prog_fd, cpu.cpu);
 
-	return 0;
+		/* Ignore offline CPUs; flag real test_run failures for quiesce. */
+		if (err && err != -ENXIO)
+			ret = err;
+	}
+
+	return ret;
 }
 
 static int bperf_cgrp__enable(struct evsel *evsel)
@@ -366,7 +376,7 @@ static int bperf_cgrp__enable(struct evsel *evsel)
 
 	bperf_cgrp__sync_counters(evsel->evlist);
 
-	skel->bss->enabled = 1;
+	__atomic_store_n(&skel->bss->enabled, 1, __ATOMIC_RELEASE);
 	return 0;
 }
 
@@ -377,7 +387,183 @@ static int bperf_cgrp__disable(struct evsel *evsel)
 
 	bperf_cgrp__sync_counters(evsel->evlist);
 
-	skel->bss->enabled = 0;
+	__atomic_store_n(&skel->bss->enabled, 0, __ATOMIC_RELEASE);
+	return 0;
+}
+
+static void bperf_cgrp__sleep_us(long usec)
+{
+	struct timespec rem = {
+		.tv_sec = usec / 1000000,
+		.tv_nsec = (usec % 1000000) * 1000,
+	};
+
+	while (nanosleep(&rem, &rem) == -1 && errno == EINTR)
+		;
+}
+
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
+static void bperf_cgrp__store_counts(struct evsel *evsel, int cpu_map_idx,
+				     const struct bperf_cgroup_val *val,
+				     __u64 rt_enabled)
+{
+	struct perf_counts_values *counts = perf_counts(evsel->counts,
+							cpu_map_idx, 0);
+	__u64 run = val->running;
+	__u64 ena;
+
+	if (bperf_cgrp__is_pinned(evsel)) {
+		ena = run;
+	} else {
+		if (val->ena_adj >= 0) {
+			ena = rt_enabled + (__u64)val->ena_adj;
+		} else {
+			__u64 neg = (__u64)(-(val->ena_adj + 1)) + 1;
+
+			ena = rt_enabled > neg ? rt_enabled - neg : 0;
+		}
+		if (run > ena)
+			ena = run;
+	}
+
+	counts->val = val->counter;
+	counts->ena = ena;
+	counts->run = run;
+}
+
+static bool bperf_cgrp__rt_consistent(const struct bperf_cgrp_runtime *rt_start,
+				      const struct bperf_cgrp_runtime *rt_end,
+				      int slot)
+{
+	return !(rt_start[slot].seq & 1) &&
+	       rt_start[slot].seq == rt_end[slot].seq &&
+	       rt_start[slot].enabled == rt_end[slot].enabled;
+}
+
+#define BPERF_CGRP_REREAD_MAX_RETRIES	8
+
+/*
+ * Re-read a cgroup's events on CPUs whose cgrp_runtime.seq changed during the
+ * initial pass, refreshing odd-seq runtime snapshots before reading counts and
+ * restoring prev_raw_counts on retry exhaustion so torn counts are never saved.
+ */
+static int bperf_cgrp__reread_dirty(int reading_map_fd, int runtime_map_fd,
+				    struct evsel *cgrp_first, int num_events,
+				    __u32 cgrp_idx, int nr_possible,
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
+			memset(pending, 0, nr_possible * sizeof(*pending));
+			perf_cpu_map__for_each_cpu(cpu, i, ev->core.cpus) {
+				int slot = bperf_cgrp__cpu_slot(cpu);
+
+				if (slot >= 0 && dirty_cpus[slot]) {
+					pending[slot] = true;
+					remaining++;
+				}
+			}
+		}
+
+		for (retry = 0; retry < BPERF_CGRP_REREAD_MAX_RETRIES &&
+		     remaining > 0; retry++) {
+			struct bperf_cgrp_runtime *tmp;
+			bool any_odd = false, any_even = false;
+			int slot, err;
+
+			for (slot = 0; slot < nr_possible; slot++) {
+				if (pending[slot] && (rt_prev[slot].seq & 1)) {
+					any_odd = true;
+					break;
+				}
+			}
+
+			if (any_odd) {
+				err = bpf_map_lookup_elem(runtime_map_fd,
+							  &cgrp_idx, rt_prev);
+				if (err)
+					return err;
+				for (slot = 0; slot < nr_possible; slot++) {
+					if (pending[slot] &&
+					    !(rt_prev[slot].seq & 1)) {
+						any_even = true;
+						break;
+					}
+				}
+				if (!any_even) {
+					bperf_cgrp__sleep_us(20);
+					continue;
+				}
+			}
+
+			__atomic_thread_fence(__ATOMIC_ACQUIRE);
+			err = bpf_map_lookup_elem(reading_map_fd, &idx, values);
+			if (err)
+				return err;
+			__atomic_thread_fence(__ATOMIC_ACQUIRE);
+			err = bpf_map_lookup_elem(runtime_map_fd, &cgrp_idx,
+						  rt_cur);
+			if (err)
+				return err;
+
+			perf_cpu_map__for_each_cpu(cpu, i, ev->core.cpus) {
+				slot = bperf_cgrp__cpu_slot(cpu);
+				if (slot < 0 || !pending[slot])
+					continue;
+				if (!bperf_cgrp__rt_consistent(rt_prev, rt_cur,
+							       slot))
+					continue;
+
+				bperf_cgrp__store_counts(ev, i, &values[slot],
+							 rt_cur[slot].enabled);
+				pending[slot] = false;
+				remaining--;
+			}
+
+			tmp = rt_prev;
+			rt_prev = rt_cur;
+			rt_cur = tmp;
+		}
+
+		if (remaining > 0) {
+			if (!ev->prev_raw_counts)
+				return -EAGAIN;
+			perf_cpu_map__for_each_cpu(cpu, i, ev->core.cpus) {
+				int slot = bperf_cgrp__cpu_slot(cpu);
+
+				if (slot < 0 || !pending[slot])
+					continue;
+				*perf_counts(ev->counts, i, 0) =
+					*perf_counts(ev->prev_raw_counts, i, 0);
+			}
+		}
+
+		if (k + 1 < num_events)
+			ev = evsel__next(ev);
+	}
+
 	return 0;
 }
 
@@ -385,9 +571,14 @@ static int bperf_cgrp__read(struct evsel *evsel)
 {
 	struct evlist *evlist = evsel->evlist;
 	int nr_possible;
+	int num_events = evlist__nr_entries(evlist) / nr_cgroups;
 	struct perf_counts_values *counts;
-	struct bpf_perf_event_value *values;
-	int reading_map_fd, err = 0;
+	struct bperf_cgroup_val *values = NULL;
+	struct bperf_cgrp_runtime *rt_start = NULL, *rt_end = NULL;
+	bool *dirty_cpus = NULL, *pending = NULL;
+	struct evsel *cgrp_first = NULL;
+	bool live, reading_set = false;
+	int reading_map_fd, runtime_map_fd, err = 0;
 
 	if (evsel->core.idx)
 		return 0;
@@ -397,19 +588,61 @@ static int bperf_cgrp__read(struct evsel *evsel)
 	if (!bperf_possible_cpus || nr_possible <= 0)
 		return -EINVAL;
 
-	bperf_cgrp__sync_counters(evsel->evlist);
+	live = __atomic_load_n(&skel->bss->enabled, __ATOMIC_ACQUIRE) != 0;
 
 	values = calloc(nr_possible, sizeof(*values));
-	if (values == NULL)
-		return -ENOMEM;
+	rt_start = calloc(nr_possible, sizeof(*rt_start));
+	if (live) {
+		rt_end = calloc(nr_possible, sizeof(*rt_end));
+		dirty_cpus = calloc(nr_possible, sizeof(*dirty_cpus));
+		pending = calloc(nr_possible, sizeof(*pending));
+	}
+	if (!values || !rt_start ||
+	    (live && (!rt_end || !dirty_cpus || !pending))) {
+		err = -ENOMEM;
+		goto out;
+	}
+
+	/*
+	 * In interval mode (perf stat -I), enabled remains non-zero during
+	 * bperf_cgrp__read(). Signal on_cgrp_switch() to bracket cgroup
+	 * updates with cgrp_runtime.seq atomics before syncing all CPUs;
+	 * bperf_cgrp__sync_counters() runs trigger_read on every CPU once so
+	 * any prior unlocked switch has completed without repeating per-CPU
+	 * IPIs for every cgroup. If BPF_PROG_TEST_RUN fails (e.g.
+	 * CONFIG_NET=n), wait briefly for in-flight IRQ-disabled switches to
+	 * complete before reading maps.
+	 */
+	if (live) {
+		__atomic_store_n(&skel->bss->reading, 1, __ATOMIC_RELEASE);
+		reading_set = true;
+	}
+
+	if (bperf_cgrp__sync_counters(evsel->evlist))
+		bperf_cgrp__sleep_us(2000);
 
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
+			if (live)
+				__atomic_thread_fence(__ATOMIC_ACQUIRE);
+		}
+
 		err = bpf_map_lookup_elem(reading_map_fd, &idx, values);
 		if (err) {
 			pr_err("bpf map lookup failed: idx=%u, event=%s, cgrp=%s\n",
@@ -418,19 +651,75 @@ static int bperf_cgrp__read(struct evsel *evsel)
 		}
 
 		perf_cpu_map__for_each_cpu(cpu, i, evsel->core.cpus) {
-			int slot = bperf_cgrp__cpu_slot(cpu);
+			int slot;
+
+			if (!evsel->supported) {
+				counts = perf_counts(evsel->counts, i, 0);
+				counts->val = 0;
+				counts->ena = 0;
+				counts->run = 0;
+				continue;
+			}
 
+			slot = bperf_cgrp__cpu_slot(cpu);
 			if (slot < 0)
 				continue;
 
-			counts = perf_counts(evsel->counts, i, 0);
-			counts->val = values[slot].counter;
-			counts->ena = values[slot].enabled;
-			counts->run = values[slot].running;
+			bperf_cgrp__store_counts(evsel, i, &values[slot],
+						 rt_start[slot].enabled);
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
+			int slot;
+
+			__atomic_thread_fence(__ATOMIC_ACQUIRE);
+			err = bpf_map_lookup_elem(runtime_map_fd, &cgrp_idx,
+						  rt_end);
+			if (err) {
+				pr_err("bpf runtime lookup failed: cgrp_idx=%u, cgrp=%s\n",
+				       cgrp_idx, evsel->cgrp->name);
+				goto out;
+			}
+
+			for (slot = 0; slot < nr_possible; slot++) {
+				dirty_cpus[slot] = !bperf_cgrp__rt_consistent(rt_start,
+									      rt_end,
+									      slot);
+				if (dirty_cpus[slot])
+					any_dirty = true;
+			}
+
+			if (any_dirty) {
+				err = bperf_cgrp__reread_dirty(reading_map_fd,
+							       runtime_map_fd,
+							       cgrp_first,
+							       num_events,
+							       cgrp_idx,
+							       nr_possible,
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
+	if (reading_set)
+		__atomic_store_n(&skel->bss->reading, 0, __ATOMIC_RELEASE);
+	free(pending);
+	free(dirty_cpus);
+	free(rt_end);
+	free(rt_start);
 	free(values);
 	return err;
 }
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
index c22af4ec71ed..a0438f9861fd 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
@@ -39,10 +39,20 @@ struct {
 
 /**
  * struct bperf_cpu_state - Per-CPU scratch and previous counter snapshots.
- * @anc:  Monitored ancestor cgroups for the current cgroup switch.
- * @prev: Last observed perf_event values per event index (for delta calc).
+ * @ref_idx: Event index used as this CPU's reference enabled-time clock.
+ * @seeded:  Non-zero once at least one valid event has seeded @prev and
+ *           @ref_idx on this CPU.
+ * @ref_ok:  Non-zero if @ref_idx produced a positive enabled delta in the
+ *           current pass (otherwise healed to the first advancing event).
+ * @pad:     Reserved alignment padding.
+ * @anc:     Monitored ancestor cgroups for the current cgroup switch.
+ * @prev:    Last observed perf_event values per event index.
  */
 struct bperf_cpu_state {
+	__u32 ref_idx;
+	__u8 seeded;
+	__u8 ref_ok;
+	__u16 pad;
 	struct bperf_cgrp_ancestors anc;
 	struct bpf_perf_event_value prev[BPERF_CGROUP__MAX_EVENTS];
 };
@@ -55,12 +65,20 @@ struct {
 	__uint(max_entries, 1);
 } cpu_state SEC(".maps");
 
+/* per-cgroup enabled runtime and seqlock (updated O(depth) per switch) */
+struct {
+	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
+	__uint(key_size, sizeof(__u32));
+	__uint(value_size, sizeof(struct bperf_cgrp_runtime));
+	__uint(max_entries, 1);
+} cgrp_runtime SEC(".maps");
+
 // aggregated event values for each cgroup (per-cpu)
 // will be read from the user-space
 struct {
 	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
 	__uint(key_size, sizeof(__u32));
-	__uint(value_size, sizeof(struct bpf_perf_event_value));
+	__uint(value_size, sizeof(struct bperf_cgroup_val));
 } cgrp_readings SEC(".maps");
 
 /* new kernel cgroup definition */
@@ -80,6 +98,7 @@ const volatile __u32 cgrp_cache_mask;
 const volatile int use_cgroup_v2 = 0;
 
 int enabled = 0;
+int reading;
 int perf_subsys_id = -1;
 
 /* Keep out-of-line so compilers do not hoist CO-RE relocations out of loops. */
@@ -307,47 +326,152 @@ static __noinline __u32 get_cgroup_ancestors(struct bperf_cgrp_ancestors *out,
 	}
 }
 
+/*
+ * Open a per-cgroup seqlock write section before updating cgrp_readings when
+ * userspace is actively reading during interval mode (reading != 0).
+ */
 static __always_inline void
-process_event(struct bperf_cpu_state *state, __u32 cgrp_cnt,
-	      __u32 base, __u32 idx)
+begin_cgrp_runtime(struct bperf_cpu_state *state, __u32 cgrp_cnt)
 {
-	struct bpf_perf_event_value val, delta, *prev_val, *cgrp_val;
-	__u32 c, key, cgrp;
-	long err;
+	__u32 c;
 
-	if (idx >= BPERF_CGROUP__MAX_EVENTS)
-		return;
+	for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
+		struct bperf_cgrp_runtime *rt;
+		__u32 cgrp;
 
-	/* read from global perf_event array */
-	err = bpf_perf_event_read_value(&events, base + idx, &val, sizeof(val));
-	if (err)
+		barrier_var(c);
+		if (c >= cgrp_cnt)
+			break;
+
+		cgrp = state->anc.idx[c];
+		rt = bpf_map_lookup_elem(&cgrp_runtime, &cgrp);
+		if (rt) {
+			/* Full barrier orders seq (odd) before cgrp_readings */
+			__u64 seq = __sync_fetch_and_add(&rt->seq, 1);
+
+			barrier_var(seq);
+		}
+	}
+}
+
+/*
+ * Accumulate enabled runtime once per monitored ancestor (O(depth)) and close
+ * the seqlock write section if begin_cgrp_runtime() opened it.
+ */
+static __always_inline void
+end_cgrp_runtime(struct bperf_cpu_state *state, __u32 cgrp_cnt,
+		 __u64 d_ena, bool seqlock)
+{
+	__u32 c;
+
+	for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
+		struct bperf_cgrp_runtime *rt;
+		__u32 cgrp;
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
+static __always_inline void
+process_event_val(struct bperf_cpu_state *state, __u32 cgrp_cnt,
+		  __u32 idx, __u64 delta_ena,
+		  const struct bpf_perf_event_value *val)
+{
+	struct bpf_perf_event_value *prev_val;
+	__u64 delta_cnt, delta_run, delta_ena_ev;
+	__u32 c;
+
+	barrier_var(idx);
+	if (idx >= BPERF_CGROUP__MAX_EVENTS)
 		return;
 
 	prev_val = &state->prev[idx];
+	delta_ena_ev = val->enabled > prev_val->enabled ?
+		       val->enabled - prev_val->enabled : 0;
+	prev_val->enabled = val->enabled;
+
+	if (!state->seeded) {
+		state->ref_idx = idx;
+		state->seeded = 1;
+		state->ref_ok = delta_ena_ev > 0;
+	} else if (!state->ref_ok && delta_ena_ev) {
+		state->ref_idx = idx;
+		state->ref_ok = 1;
+	}
+
+	delta_cnt = val->counter - prev_val->counter;
+	delta_run = val->running - prev_val->running;
+
+	if (delta_run == 0 && delta_cnt == 0) {
+		/*
+		 * Inactive events skip cgrp_readings updates and inherit
+		 * cgrp_runtime.enabled. On coarse clocks where a tick fell
+		 * between ref_idx and idx on the previous pass, adjust ena_adj
+		 * once for an active never-multiplexed event whose enabled time
+		 * stayed unchanged so ena == running remains exact.
+		 */
+		if (delta_ena_ev || !delta_ena || !val->enabled ||
+		    val->running != val->enabled)
+			return;
+	}
+
 	if (cgrp_cnt) {
-		delta.counter = val.counter - prev_val->counter;
-		delta.enabled = val.enabled - prev_val->enabled;
-		delta.running = val.running - prev_val->running;
+		__s64 ena_adj = (__s64)delta_ena_ev - (__s64)delta_ena;
 
 		for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
+			__u32 key;
+			struct bperf_cgroup_val *cgrp_val;
+
 			barrier_var(c);
 			if (c >= cgrp_cnt)
 				break;
 
-			cgrp = state->anc.idx[c];
-
-			/* aggregate the result by cgroup */
-			key = cgrp * num_events + idx;
+			key = state->anc.idx[c] * num_events + idx;
 			cgrp_val = bpf_map_lookup_elem(&cgrp_readings, &key);
 			if (cgrp_val) {
-				cgrp_val->counter += delta.counter;
-				cgrp_val->enabled += delta.enabled;
-				cgrp_val->running += delta.running;
+				cgrp_val->counter += delta_cnt;
+				cgrp_val->running += delta_run;
+				if (ena_adj)
+					cgrp_val->ena_adj += ena_adj;
 			}
 		}
 	}
 
-	*prev_val = val;
+	prev_val->counter = val->counter;
+	prev_val->running = val->running;
+}
+
+static __always_inline void
+process_event(struct bperf_cpu_state *state, __u32 cgrp_cnt,
+	      __u32 base, __u32 idx, __u64 delta_ena)
+{
+	struct bpf_perf_event_value val;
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
+	process_event_val(state, cgrp_cnt, idx, delta_ena, &val);
 }
 
 /*
@@ -355,7 +479,8 @@ process_event(struct bperf_cpu_state *state, __u32 cgrp_cnt,
  * loop stays within the BPF verifier instruction limit under clang and bpf-gcc.
  */
 __noinline int bperf_process_event_legacy(struct bperf_cpu_state *state,
-					  __u64 base, __u64 idx)
+					  __u64 base, __u64 idx,
+					  __u64 delta_ena)
 {
 	__u32 cgrp_cnt;
 
@@ -366,7 +491,7 @@ __noinline int bperf_process_event_legacy(struct bperf_cpu_state *state,
 	if (cgrp_cnt > BPERF_CGROUP__MAX_LEVELS)
 		cgrp_cnt = BPERF_CGROUP__MAX_LEVELS;
 
-	process_event(state, cgrp_cnt, (__u32)base, (__u32)idx);
+	process_event(state, cgrp_cnt, (__u32)base, (__u32)idx, delta_ena);
 	return 0;
 }
 
@@ -377,26 +502,78 @@ static __always_inline int bperf_cgroup_count(bool allow_insert)
 	__u32 cpu = bpf_get_smp_processor_id();
 	__u32 base = cpu * num_events;
 	struct bperf_cpu_state *state;
+	struct bpf_perf_event_value ref_val;
 	__u32 cgrp_cnt = 0;
+	__u32 ref_idx = BPERF_CGROUP__MAX_EVENTS;
+	__u64 delta_ena = 0;
+	bool have_ref = false;
+	bool seqlock;
 
 	state = bpf_map_lookup_elem(&cpu_state, &zero);
 	if (!state)
 		return 0;
 
-	if (enabled) {
+	if (enabled && state->seeded) {
 		cgrp_cnt = get_cgroup_ancestors(&state->anc, allow_insert);
 		if (cgrp_cnt > BPERF_CGROUP__MAX_LEVELS)
 			cgrp_cnt = BPERF_CGROUP__MAX_LEVELS;
 	}
+
+	/*
+	 * Read this CPU's reference perf_event first to obtain the shared
+	 * enabled-time delta in perf_clock() without an extra ktime call,
+	 * automatically excluding CPU offline/hotplug and frozen-event gaps.
+	 */
+	if (state->seeded) {
+		__u32 ridx = state->ref_idx;
+
+		barrier_var(ridx);
+		if (ridx < BPERF_CGROUP__MAX_EVENTS && ridx < num_events) {
+			__u64 prev_ena = state->prev[ridx].enabled;
+
+			if (!bpf_perf_event_read_value(&events, base + ridx,
+						       &ref_val,
+						       sizeof(ref_val))) {
+				delta_ena = ref_val.enabled > prev_ena ?
+					    ref_val.enabled - prev_ena : 0;
+				ref_idx = ridx;
+				have_ref = true;
+				state->ref_ok = delta_ena > 0;
+			} else {
+				state->ref_ok = 0;
+			}
+		} else {
+			state->ref_ok = 0;
+		}
+	} else {
+		state->ref_ok = 0;
+	}
+
 	state->anc.cnt = cgrp_cnt;
 
+	/* Snapshot once so begin/end seqlock increments always stay paired. */
+	seqlock = cgrp_cnt && reading;
+	barrier_var(seqlock);
+
+	if (seqlock)
+		begin_cgrp_runtime(state, cgrp_cnt);
+
+	if (have_ref)
+		process_event_val(state, cgrp_cnt, ref_idx, delta_ena,
+				  &ref_val);
+
 	for ( ; idx < BPERF_CGROUP__MAX_EVENTS; idx++) {
 		barrier_var(idx);
 		if (idx == num_events)
 			break;
+		if (idx == ref_idx)
+			continue;
 
-		bperf_process_event_legacy(state, base, idx);
+		bperf_process_event_legacy(state, base, idx, delta_ena);
 	}
+
+	if (cgrp_cnt)
+		end_cgrp_runtime(state, cgrp_cnt, delta_ena, seqlock);
 	return 0;
 }
 
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.h b/tools/perf/util/bpf_skel/bperf_cgroup.h
index 34c8bd3d2a4b..1d2b1a8e133a 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.h
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.h
@@ -44,4 +44,30 @@ struct bperf_cgrp_cache_set {
 	__u32 pad;
 };
 
+/**
+ * struct bperf_cgroup_val - Per-cgroup per-event counter reading.
+ * @counter: Accumulated event counter value for this (cgroup, event, cpu).
+ * @running: Accumulated event running time in nanoseconds.
+ * @ena_adj: Signed delta between this event's enabled time and the shared
+ *           cgrp_runtime.enabled on active switches (0 on inactive switches),
+ *           keeping per-event enabled time exact without touching inactive
+ *           events in cgrp_readings.
+ */
+struct bperf_cgroup_val {
+	__u64 counter;
+	__u64 running;
+	__s64 ena_adj;
+};
+
+/**
+ * struct bperf_cgrp_runtime - Per-cgroup enabled runtime and reader seqlock.
+ * @enabled: Accumulated cgroup enabled time in nanoseconds on this CPU.
+ * @seq:     Seqlock counter (odd while a switch is updating this cgroup's
+ *           events during a live interval read; even when quiescent).
+ */
+struct bperf_cgrp_runtime {
+	__u64 enabled;
+	__u64 seq;
+};
+
 #endif /* __BPERF_CGROUP_H */
-- 
2.56.1.987.g2ec0ab4260-goog

