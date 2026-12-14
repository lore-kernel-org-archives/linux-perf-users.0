Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292401;
	b=Pl+TbJzpAniZADsf7rfSlcXPxzjWnTRWv3QNEAKQR4fiqreGOTJF7nZlaMc+cosdD2Ix
	 Lklw4ch9BA0AVTtH0Y3SvH9HH2JTId6Du6nEZHKNDXsUAPlcddaW6g9YRp6wz9Kco9RAl
	 D1JLo4iTg/Ij+eNvD2V3PVJfx9Pbyiw+cscfUvRQsUuc4BedNMNZg7sTa5RU6zjWxzKf1
	 Mj6j6dTQrIJE41Mw5N6u+Zf447+fX4MRU7auio/9uH1P3yWksy+5dNDtOpRtWsMyvXqmA
	 7YhBX8tm9G54WYowVGrL4eKcatHE4DG2mGF+qufcCbsnz0HqVxXaqNgFyP0hLXLgrMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GKwOc9rkpDJi2AXztIqykDOmpwsHX750eXJ4ZX0VF48=;
	b=a0mB2gS51NFgB2Nu8FLb5iMmld5eWDfnN2O7cT/MmdaWEXd3tXf1Ihly1NtBiXNLqE7Q
	 A9kJLElHzJq8xsfzi/64kupYv2l8bEMzkjasFMNMdsOZyR3DACr3p/Yy0Sx1yPF/+KqD/
	 UMFYcU2vOM+HRYLSeXt6otGc0fORz1Df1xIV4KlI7Ed9RIW1XnDCHpJ/6b4wWlZFLc6+f
	 MTKon9BiTjpHXg7+zbqSappPdWY9RBx/PwqNKG04Kep8XRcP11tVqAirneRETpIamIdkO
	 T0jMkVoJMnGxXKe9+wnQ+0y6cDOxRx41+sxE6G8am18TwsGiNN00n9Jd6myqOrm0mKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IKTJxRCk;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984AB606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IKTJxRCk
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso296709eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292400; x=1797897200; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GKwOc9rkpDJi2AXztIqykDOmpwsHX750eXJ4ZX0VF48=;
        b=IKTJxRCksTbIJ01klgZ7OFzKUsi/coEYI8SN7ozgJnuAP83YdQV0sEwDO8WDmO2Wxq
         gkzDIA1ZTLJKmsbZzg6izHimlk5s/gtKitlvl1hqKQjLGgNUTyq50NyxJwKbqLps9cVZ
         sXwsrrLGPX/1+FKVtUcjX9TyKbTZAYzNLRKXzJFFny4ajIQQeFqpREPeuMw45D0ZgtJn
         9QtBqu498gr0QM1BvQk2kV/9w+cclaYlWA6Skqw22chXv+SH8pq3Hwog9xpwdcIQIhTC
         gDf0072DyZAZdrwgLQ2RWxlRpbDqte3l31z1COXPAcYO8+NVw0aU1roh8sBaTNmCF7Oh
         7C8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292400; x=1797897200;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKwOc9rkpDJi2AXztIqykDOmpwsHX750eXJ4ZX0VF48=;
        b=HQvyT/VCS5C45TS9VrEkf1Db8rbQnyvdX9cGIoPPru8nTT/0rWEH0lQs1xyf+UcpXy
         ivLqQZ+V8R8KW74u174DD9Z7tHlntdPXDYXW2+6WLc5drom48u53sAkl46f/xJ/UD60G
         v4vK1fVlY3U5I7pMoFNecgmVAKTHf6i42/PvKvN73GZlhB3siOcZxikMgaCfodHrIgcw
         qNHX/tHKD812HD2+hcEq8dwkuNaZiD6fggb3N2Pl9WnMUSSfoRi/PCuNGW+MBg1e1WmC
         eCw9ploDZvcPLiJszlB7KSqEIs2dVS+vuBlB5SEiCIGf2dITAmTUbaeD2hyHAYWqyvWE
         2kug==
X-Forwarded-Encrypted: i=1; AL+hErFdSib0qM14DCzg7eMk1FZP9pI/9ekDSAnfs5v5bTm33FpGWnl/FYffGijCeiMfV4Y+kNz3NfzupjnN7JagqUlR@vger.kernel.org
X-Gm-Message-State: AB4q+uGHR4wUQz/aS30FeCXk5LP+aTZlxc4kJLeedPRG49OfG7EpDHn2
	4tNi5+gc44E1tyIbO7GmvBbbc4duKnNOEQmbEmdEokr56Ga/rn94AtVX+/VDtwqTiJmSFOCsLN4
	kfITXGaO5Bg==
X-Received: from dlar27.prod.google.com ([2002:a05:701b:21db:b0:1b5:f910:ce1a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7481:b0:386:8d2:929b
 with SMTP id 5a478bee46e88-38a40b08baemr396466eec.23.1797292399534; Mon, 14
 Dec 2026 15:53:19 -0800 (PST)
Date: Mon, 14 Dec 2026 15:52:57 -0800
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
Message-ID: <20261214235301.2946772-6-irogers@google.com>
Subject: [PATCH v2 5/9] perf stat bperf cgroup: Consolidate per-CPU prev
 readings and ancestor scratch into cpu_state
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously, bperf_cgroup performed a separate prev_readings PERCPU_ARRAY
lookup on every event inside the context-switch loop and kept the
ancestor scratch array on the BPF stack.

Consolidate the ancestor scratch buffer and prev[] array into a
single-entry cpu_state PERCPU_ARRAY looked up once per switch, and move
the legacy 128-event loop body into a global bperf_process_event_legacy()
subprog taking cpu_state directly so both clang and bpf-gcc stay well
within BPF verifier limits.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_counter_cgroup.c        |   3 -
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 133 +++++++++++++-------
 2 files changed, 87 insertions(+), 49 deletions(-)

diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index 7132c4c0b5d1..d930ba251728 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -150,9 +150,6 @@ static void setup_rodata(struct bperf_cgroup_bpf *sk, int evlist_size)
 		map_size <<= 1;
 	sk->rodata->cgrp_cache_mask = map_size - 1;
 	bpf_map__set_max_entries(sk->maps.cgrp_ancestors, map_size);
-	/* previous result is saved in a per-cpu array */
-	map_size = evlist_size / nr_cgroups;
-	bpf_map__set_max_entries(sk->maps.prev_readings, map_size);
 	/* cgroup result needs all events (per-cpu) */
 	map_size = evlist_size;
 	bpf_map__set_max_entries(sk->maps.cgrp_readings, map_size);
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
index 5f8363311191..c22af4ec71ed 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
@@ -37,12 +37,23 @@ struct {
 	__uint(max_entries, 1);
 } cgrp_ancestors SEC(".maps");
 
-// per-cpu event snapshots to calculate delta
+/**
+ * struct bperf_cpu_state - Per-CPU scratch and previous counter snapshots.
+ * @anc:  Monitored ancestor cgroups for the current cgroup switch.
+ * @prev: Last observed perf_event values per event index (for delta calc).
+ */
+struct bperf_cpu_state {
+	struct bperf_cgrp_ancestors anc;
+	struct bpf_perf_event_value prev[BPERF_CGROUP__MAX_EVENTS];
+};
+
+/* per-cpu scratch state and previous event readings (single entry) */
 struct {
 	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
 	__uint(key_size, sizeof(__u32));
-	__uint(value_size, sizeof(struct bpf_perf_event_value));
-} prev_readings SEC(".maps");
+	__uint(value_size, sizeof(struct bperf_cpu_state));
+	__uint(max_entries, 1);
+} cpu_state SEC(".maps");
 
 // aggregated event values for each cgroup (per-cpu)
 // will be read from the user-space
@@ -296,65 +307,95 @@ static __noinline __u32 get_cgroup_ancestors(struct bperf_cgrp_ancestors *out,
 	}
 }
 
+static __always_inline void
+process_event(struct bperf_cpu_state *state, __u32 cgrp_cnt,
+	      __u32 base, __u32 idx)
+{
+	struct bpf_perf_event_value val, delta, *prev_val, *cgrp_val;
+	__u32 c, key, cgrp;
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
+	if (cgrp_cnt) {
+		delta.counter = val.counter - prev_val->counter;
+		delta.enabled = val.enabled - prev_val->enabled;
+		delta.running = val.running - prev_val->running;
+
+		for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
+			barrier_var(c);
+			if (c >= cgrp_cnt)
+				break;
+
+			cgrp = state->anc.idx[c];
+
+			/* aggregate the result by cgroup */
+			key = cgrp * num_events + idx;
+			cgrp_val = bpf_map_lookup_elem(&cgrp_readings, &key);
+			if (cgrp_val) {
+				cgrp_val->counter += delta.counter;
+				cgrp_val->enabled += delta.enabled;
+				cgrp_val->running += delta.running;
+			}
+		}
+	}
+
+	*prev_val = val;
+}
+
+/*
+ * Global BPF subprog wrapper kept out-of-line so the legacy 128-event bounded
+ * loop stays within the BPF verifier instruction limit under clang and bpf-gcc.
+ */
+__noinline int bperf_process_event_legacy(struct bperf_cpu_state *state,
+					  __u64 base, __u64 idx)
+{
+	__u32 cgrp_cnt;
+
+	if (!state || idx >= BPERF_CGROUP__MAX_EVENTS)
+		return 0;
+
+	cgrp_cnt = state->anc.cnt;
+	if (cgrp_cnt > BPERF_CGROUP__MAX_LEVELS)
+		cgrp_cnt = BPERF_CGROUP__MAX_LEVELS;
+
+	process_event(state, cgrp_cnt, (__u32)base, (__u32)idx);
+	return 0;
+}
+
 static __always_inline int bperf_cgroup_count(bool allow_insert)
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
+
+	state = bpf_map_lookup_elem(&cpu_state, &zero);
+	if (!state)
+		return 0;
 
 	if (enabled) {
-		cgrp_cnt = get_cgroup_ancestors(&anc, allow_insert);
+		cgrp_cnt = get_cgroup_ancestors(&state->anc, allow_insert);
 		if (cgrp_cnt > BPERF_CGROUP__MAX_LEVELS)
 			cgrp_cnt = BPERF_CGROUP__MAX_LEVELS;
 	}
+	state->anc.cnt = cgrp_cnt;
 
 	for ( ; idx < BPERF_CGROUP__MAX_EVENTS; idx++) {
+		barrier_var(idx);
 		if (idx == num_events)
 			break;
 
-		/* XXX: do not pass idx directly (for verifier) */
-		key = idx;
-		/* this is per-cpu array for diff */
-		prev_val = bpf_map_lookup_elem(&prev_readings, &key);
-		if (!prev_val)
-			continue;
-
-		/* read from global perf_event array */
-		key = base + idx;
-		err = bpf_perf_event_read_value(&events, key, &val, sizeof(val));
-		if (err)
-			continue;
-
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
-
-		*prev_val = val;
+		bperf_process_event_legacy(state, base, idx);
 	}
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

