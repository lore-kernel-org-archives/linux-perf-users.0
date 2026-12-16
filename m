Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407637;
	b=5mWkciTPFlbxDD/v6HSpYpqji1JstZMrdvpVVTD/r8qwNH/TzAvpalTSF1gw8Qdl7GrS
	 4xgNO4LEBNc3Qg/mlUxXXSORF9TGSUW5jLW4nkL8xIzqhAdu/hovAzZZOMqyi76OqNXt5
	 w5zgN+t9l5je/OhKSWb3sibZEXqhVKr7ndPo4QU591HvfI1XUptaCxRi9Qo0VGe52Kj82
	 eitaRjBpz4RjFSP6KBM54AGayGap+XaVuKKyQHJ8do6F6lY82O+UZefFW0BxEJXXzUkvr
	 in0w/BXy4zFGpJM/fScv16WKxy04okvSNvVeNiQ1Es+Ysrcve7/t0ikwJL/O7FaUcNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=E4+Jv4B0JyDaGAEtnEQS8ecZbVOY/A3JdgUJmWS6ejQ=;
	b=eUlu3PKapFfB9mzO5H02dU77HQL2W5ee7LAQ1jjXPsoZCzD8ErZZvvJKnTiG9seIc9EG
	 ZdfgL9rWTRtPC3ZeuHAqDTvEpprkDbL6rGGVz/RvzCBWJ2SU2SDVxsSALEYkR7naicA3A
	 OzxoizdGLUVgva1m/xGu1Iz8xatKm2So+I4f0oCfvvK0aWphA6JxRbFPWeU0nuETJt/MV
	 M+Dcl2CFSMHR8df8sVKrELb0RNToc7bAvggk7zZb/FYvpR8Bvv967N7rE4Qt2D7bAxHXY
	 gjJc+PNvhSiTh8HrGBGBgMqfcxlromQzl2VurJLn5OCuKEaaCrodjlHLQiNKRR/tozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RyKHRb6s;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864DE606A32D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RyKHRb6s
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso1676017a12.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407636; x=1798012436; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4+Jv4B0JyDaGAEtnEQS8ecZbVOY/A3JdgUJmWS6ejQ=;
        b=RyKHRb6sizOf249hWu4Sn0l5M5k9mbQiSbZmEMV1gtCqgJxu1i3c6VhFD9K9zZs3Ag
         ikkKh/ddO9bGSFGNY7o+vkbPn/BuVTfg+i5dlNiYgjHYJAUUEw5kdPb/D/qcnUpoTro1
         m4zB3se7iR6tq7IQ5uiQHYV0PrjlXFQ6WUWVZ2EjmRMsNOLsBL8ZJ5F2DYPPY/IGaaPt
         p8d7aTSICjHgwDXd3ymSlNLArCvwyfgcXOV1IM88CZRK0FAmhSdIuu76YFgN4ZZeaYvr
         3ynhirSolI+jr/geUTMMdQ/iy6BNbGV6AC0QXDzt9wwm8YAxS/Yua7MQb/0jJZfks+A7
         aPCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407636; x=1798012436;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E4+Jv4B0JyDaGAEtnEQS8ecZbVOY/A3JdgUJmWS6ejQ=;
        b=qGY8fKt1Ztbq3PE16F3fdpgWzZJQQcUUafZhRewTrSecHfDK+TDqosxD2k3XxSu3Yv
         7hvcW9A7oFX7PYyu0AOE+E41efYDjHQL9NpzMad0JEYkXNw+0EEF3i5y+3pzFQIFYbo/
         xSuw+h+Uzx2wqrPcJLyaJI+BGEIxZGfGdGalyjfqwn3OLxD8Wr4uon9M9iVgruVX/9iI
         PJybDOZjdSC61ESKIxCQBXtSzGBqcvbUhhLN9w1nnZbmD87I2GsHCLGsmYHU5TXUtjR3
         HIyznd3z0Ua0v0alqISYJNsiI6GQiZKsnZM+6WBBqfMvMW83FpxvUGmcCvSIS+r1L4mM
         K2kA==
X-Forwarded-Encrypted: i=1; AL+hErHfd87K3fAxL4WQD3JjTbw/na3ZxMeD1jw4yDkTrncRAZOmIzVRdrkJmnLFczO8DGxWIG+ohDBtzHsklxgGOTwL@vger.kernel.org
X-Gm-Message-State: AB4q+uEdrGXhjWCdEF+XNzC76R+Mv+U7RQDLaQfZK2BcOR0Jd89OhxTn
	+C/3njifqz4YYM54833+x8lNa+IJbcJ3P2RL4zDLjKmO+pZD18Qm3k/H3BSZbc5dwmthhgDMOiJ
	wd8kDpIGbQw==
X-Received: from pgac1.prod.google.com ([2002:a05:6a02:2941:b0:ce1:49c7:bfcb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:4306:b0:414:2f28:b381
 with SMTP id adf61e73a8af0-428304f0260mr2168670637.12.1797407635750; Tue, 15
 Dec 2026 23:53:55 -0800 (PST)
Date: Tue, 15 Dec 2026 23:52:39 -0800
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
Message-ID: <20261216075243.1039370-6-irogers@google.com>
Subject: [PATCH v3 5/9] perf stat bperf cgroup: Move per-CPU ancestor scratch
 into cpu_state and outline legacy event loop
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously, bperf_cgroup kept the ancestor scratch array on the BPF
stack and inlined the full per-event aggregation loop inside
bperf_cgroup_count().

Move the ancestor scratch buffer into a small single-entry cpu_state
PERCPU_ARRAY looked up once per switch, keeping prev_readings as its own
PERCPU_ARRAY sized dynamically to num_events so per-CPU footprint scales
with the active event count. Outline the 128-event loop body into a
global bperf_process_event_legacy() subprog taking cpu_state so both
clang and bpf-gcc stay well within BPF verifier limits.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 138 ++++++++++++++------
 1 file changed, 95 insertions(+), 43 deletions(-)

diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
index 5f8363311191..8140c0e8c882 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
@@ -42,8 +42,25 @@ struct {
 	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
 	__uint(key_size, sizeof(__u32));
 	__uint(value_size, sizeof(struct bpf_perf_event_value));
+	__uint(max_entries, 1);
 } prev_readings SEC(".maps");
 
+/**
+ * struct bperf_cpu_state - Per-CPU scratch state for cgroup switches.
+ * @anc: Monitored ancestor cgroups for the current cgroup switch.
+ */
+struct bperf_cpu_state {
+	struct bperf_cgrp_ancestors anc;
+};
+
+/* per-cpu scratch state (single entry) */
+struct {
+	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
+	__uint(key_size, sizeof(__u32));
+	__uint(value_size, sizeof(struct bperf_cpu_state));
+	__uint(max_entries, 1);
+} cpu_state SEC(".maps");
+
 // aggregated event values for each cgroup (per-cpu)
 // will be read from the user-space
 struct {
@@ -296,65 +313,100 @@ static __noinline __u32 get_cgroup_ancestors(struct bperf_cgrp_ancestors *out,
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
+	/* this is per-cpu array for diff */
+	key = idx;
+	prev_val = bpf_map_lookup_elem(&prev_readings, &key);
+	if (!prev_val)
+		return;
+
+	/* read from global perf_event array */
+	err = bpf_perf_event_read_value(&events, base + idx, &val, sizeof(val));
+	if (err)
+		return;
+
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
2.98.0.rc1.278.g4ba0cf19fe-goog

