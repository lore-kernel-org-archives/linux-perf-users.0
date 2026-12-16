Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407642;
	b=pB8hQkJC9poMdjg8z14x06ZO9t7tee03hT0GdQm++5jqpqZMcIbXdVs627b70N8FI/an
	 tziPfcAw82yHeD/hXFvA+d1VdqDIZ6jeoVPxj3jdkamnNojF62W9n/cGLWTJP0Th72IeU
	 5mrzT09bRdOSaVdgeoy5i6wWjJRTzIdY/z/8VIwQA1lBy4c4CUxuCCRhsw2sHFayjrCln
	 f+Q8T6qFLVgn1XXLAx3ggkT4fX8N//MwndMHsb4tWBLhFuHa0R7KPqamV0zkRr1mh6W9k
	 ODijoV9r5UB0Rxc6m7elF4tz54rZSHjX08sqcw0Gobv/nWd2zSTH0JgFBAdrIqlYogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MsN4ekA+SCaQA1/WWV61C/hPQQi5M5Ky3LYJRhAtNIs=;
	b=VjZw0LyWIjh8ZyiwrMuizIYQa5MTqg0QQCBjgkCsM5TW4GJMuWfFFJT360qAYI91j6Iz
	 txPVqF7r0K4UVu/WbSGZIG8zwxEWotIAjTcmyBFhOfDv4uCbpCJXeyzcZZPFofov0P/6f
	 HSKRBVoTkqg95G0mCq4T6Pxo1SuFqBW/V9w9wpTwxHaTgnD074X3dkzaPUbGs5aosHn2D
	 mg5kcQcjxiIYZKku00j+eWVNiNd4gCYoEu02h39gb4Mg6njMnaHTUdvtVFYQdLr2tkD2z
	 5adHFd6m/Kqqyj0NFXa6QEGTgXeyxZ63UfMIkGEbtHGw7M0aZDAgwb6hbTUVDL2uQiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MFj3Ma2p;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521E8606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 521E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MFj3Ma2p
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862b2e1885cso1910256a34.3
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407641; x=1798012441; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsN4ekA+SCaQA1/WWV61C/hPQQi5M5Ky3LYJRhAtNIs=;
        b=MFj3Ma2pgS5xdUN8i6+Ti/no44IjN2rfZwaiY7fsiQmLqZqWIiQ0/XGykTdf/yBFnt
         Srw44Vnfz01PmX9hWdB+it/KuDFiYqH1IvnEILeccB3AasOasDR0jvd9dxIWimB0cYOx
         Z1uMhZ27tdl7yGoKzQJx4BIIM6ZNFCJCRL3dblykyBLEqDw2JtNPTE+urq6+YrWT2Pau
         pFTMDRZrrGa2P8ItQbSeTPtw6RBvghg6SUDncDmjFcFxabvDoMTrvGTeJWL27m6U/uOA
         K8VaNek7bSpNkK0CiBfKw+N9BDilaaOiL0U8w0FfBXPwgXpsXlJdYrEj5wIQvMtfe0nm
         aZZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407641; x=1798012441;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MsN4ekA+SCaQA1/WWV61C/hPQQi5M5Ky3LYJRhAtNIs=;
        b=0CPgZWrfRX7dEFEuSMUPUylmEX7koIke6qndTWUZQ2D+Alb1sgVsz1O9ZT3pqRsrkw
         iz5Z5rwTQVVChC1y2VLi9IMxZf1MFjOSSJeB01IvCLtOc60X2LXrOw9qjnVgp6G1Q6mK
         /HHVPmgJNDO7GLDxRmIGPoM1trPzqP3K3f7RoW7q9DJHmcKGXk2RaFMNo/qW2Uy81hVu
         7Ha8vwtM7aN96E3GXtQ+cJ5UIJXUrQSPJ43UH9viqvL/4rW1WEqLfUTJt64zvK8iOjMf
         jeDwYK/n0HFhdfHXagk8cfAoMGf9VRF421msHrUHQQxTjLWaTaXCyYQpEQWb5mJwCQ47
         UcKw==
X-Forwarded-Encrypted: i=1; AL+hErHzUfnIeRKBId1ZFtjd8Lw66vuZ+1XBqMHsBnMjnXWHZC2gKfXOwx8H3HcboXPb2bci+6O3dQH/2i+O2iZ1SigE@vger.kernel.org
X-Gm-Message-State: AB4q+uFrhIAkunGP+pW70AyoWzG1z/R9+jjRV8NdUcFMDMnmpQ/pcT/H
	6ymX2clB61enEQJt+ZITxmPX19fhm0KkR5h7HQgy+L/aognnpK82Mkip3i/U+00zBgqSVREodOr
	YIOmanll4WQ==
X-Received: from otdz28.prod.google.com ([2002:a05:6830:6e5c:b0:864:298e:c58e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:2e12:b0:862:bda5:b874
 with SMTP id 46e09a7af769-8661cc1bc8emr1091065a34.10.1797407641012; Tue, 15
 Dec 2026 23:54:01 -0800 (PST)
Date: Tue, 15 Dec 2026 23:52:41 -0800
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
Message-ID: <20261216075243.1039370-8-irogers@google.com>
Subject: [PATCH v3 7/9] perf stat bperf cgroup: Use BPF_F_CPU for per-CPU
 dirty re-reads in interval mode
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

When bperf_cgrp__read() retries dirty CPUs during live interval mode
(perf stat -I), full-map bpf_map_lookup_elem() copies values for every
possible CPU on each retry.

Probe for BPF_F_CPU support (Linux 7.0+) via bpf_map_lookup_elem_flags()
and use a per-CPU re-read path when a single CPU is dirty on a multi-CPU
host, or when up to 4 CPUs are dirty on high-CPU systems
(nr_possible >= nr_dirty * 16), avoiding extra bpf() syscall overhead on
small-to-medium hosts while reducing per-CPU copy traffic on large
servers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_counter_cgroup.c | 143 ++++++++++++++++++++++++++-
 1 file changed, 138 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index 882c60909469..dc6d1dca8b9a 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -530,8 +530,125 @@ static bool bperf_cgrp__rt_consistent(const struct bperf_cgrp_runtime *rt_start,
 	       rt_start[slot].enabled == rt_end[slot].enabled;
 }
 
-#define BPERF_CGRP_REREAD_MAX_RETRIES	8
-#define BPERF_CGRP_SEQ_BATCH		16
+#define BPERF_CGRP_REREAD_MAX_RETRIES		8
+#define BPERF_CGRP_SEQ_BATCH			16
+#define BPERF_CGRP_PERCPU_REREAD_THRESHOLD	4
+#define BPERF_CGRP_PERCPU_MIN_RATIO		16
+
+static bool bperf_cgrp__has_bpf_f_cpu(int runtime_map_fd, int probe_cpu)
+{
+	static int supported = -1;
+
+	if (supported < 0) {
+		struct bperf_cgrp_runtime rt;
+		__u64 flags = BPF_F_CPU | ((__u64)(__u32)probe_cpu << 32);
+		__u32 key = 0;
+
+		if (bpf_map_lookup_elem_flags(runtime_map_fd, &key, &rt,
+					      flags) == 0)
+			supported = 1;
+		else
+			supported = 0;
+	}
+	return supported == 1;
+}
+
+/*
+ * Per-CPU dirty re-read using BPF_F_CPU (Linux 7.0+) when only a single CPU
+ * (or a small fraction of a high-CPU host) is dirty, copying single-CPU
+ * entries for those logical CPUs instead of all CPUs.
+ */
+static int bperf_cgrp__reread_dirty_percpu(int reading_map_fd,
+					   int runtime_map_fd,
+					   struct evsel *batch_first,
+					   int batch_events, __u32 cgrp_idx,
+					   int nr_possible,
+					   const struct bperf_cgrp_runtime *rt_end,
+					   const bool *dirty_cpus)
+{
+	int slot;
+
+	for (slot = 0; slot < nr_possible; slot++) {
+		struct perf_cpu cpu;
+		__u64 flags;
+		struct bperf_cgrp_runtime rt0 = rt_end[slot], rt1;
+		struct evsel *ev = batch_first;
+		int k;
+
+		if (!dirty_cpus[slot])
+			continue;
+
+		cpu = perf_cpu_map__cpu(bperf_possible_cpus, slot);
+		flags = BPF_F_CPU | ((__u64)(__u32)cpu.cpu << 32);
+
+		for (k = 0; k < batch_events; k++) {
+			__u32 idx = ev->core.idx;
+			int cpu_map_idx = perf_cpu_map__idx(ev->core.cpus, cpu);
+			bool ok = false;
+			int retry;
+
+			if (!ev->supported || cpu_map_idx < 0)
+				goto next_ev;
+
+			for (retry = 0; retry < BPERF_CGRP_REREAD_MAX_RETRIES;
+			     retry++) {
+				struct bperf_cgroup_val val;
+				int err;
+
+				if (rt0.seq & 1) {
+					err = bpf_map_lookup_elem_flags(runtime_map_fd,
+									&cgrp_idx,
+									&rt0,
+									flags);
+					if (err)
+						return err;
+					if (rt0.seq & 1) {
+						bperf_cgrp__reread_backoff(retry);
+						continue;
+					}
+				}
+
+				__atomic_thread_fence(__ATOMIC_ACQUIRE);
+				err = bpf_map_lookup_elem_flags(reading_map_fd,
+								&idx, &val,
+								flags);
+				if (err)
+					return err;
+				__atomic_thread_fence(__ATOMIC_ACQUIRE);
+				err = bpf_map_lookup_elem_flags(runtime_map_fd,
+								&cgrp_idx, &rt1,
+								flags);
+				if (err)
+					return err;
+
+				if (rt0.seq == rt1.seq &&
+				    rt0.enabled == rt1.enabled) {
+					bperf_cgrp__store_counts(ev,
+								 cpu_map_idx,
+								 &val,
+								 rt1.enabled);
+					ok = true;
+					break;
+				}
+				rt0 = rt1;
+			}
+
+			if (!ok) {
+				if (ev->prev_raw_counts)
+					*perf_counts(ev->counts, cpu_map_idx, 0) =
+						*perf_counts(ev->prev_raw_counts,
+							     cpu_map_idx, 0);
+				else
+					return -EAGAIN;
+			}
+next_ev:
+			if (k + 1 < batch_events)
+				ev = evsel__next(ev);
+		}
+	}
+
+	return 0;
+}
 
 /*
  * Re-read a batch of events on CPUs whose cgrp_runtime.seq changed during the
@@ -541,6 +658,7 @@ static bool bperf_cgrp__rt_consistent(const struct bperf_cgrp_runtime *rt_start,
 static int bperf_cgrp__reread_dirty(int reading_map_fd, int runtime_map_fd,
 				    struct evsel *batch_first, int batch_events,
 				    __u32 cgrp_idx, int nr_possible,
+				    int nr_dirty,
 				    struct bperf_cgroup_val *values,
 				    struct bperf_cgrp_runtime *rt_prev,
 				    struct bperf_cgrp_runtime *rt_cur,
@@ -549,6 +667,20 @@ static int bperf_cgrp__reread_dirty(int reading_map_fd, int runtime_map_fd,
 	struct evsel *ev = batch_first;
 	int k;
 
+	if (nr_possible > 1 &&
+	    (nr_dirty == 1 ||
+	     (nr_dirty <= BPERF_CGRP_PERCPU_REREAD_THRESHOLD &&
+	      nr_possible >= nr_dirty * BPERF_CGRP_PERCPU_MIN_RATIO)) &&
+	    bperf_cgrp__has_bpf_f_cpu(runtime_map_fd,
+				      perf_cpu_map__cpu(bperf_possible_cpus,
+							0).cpu))
+		return bperf_cgrp__reread_dirty_percpu(reading_map_fd,
+						       runtime_map_fd,
+						       batch_first,
+						       batch_events, cgrp_idx,
+						       nr_possible, rt_prev,
+						       dirty_cpus);
+
 	for (k = 0; k < batch_events; k++) {
 		__u32 idx = ev->core.idx;
 		unsigned int i;
@@ -766,7 +898,7 @@ static int bperf_cgrp__read(struct evsel *evsel)
 		 */
 		if (live && (batch_count == BPERF_CGRP_SEQ_BATCH ||
 			     ev_in_cgrp + 1 == num_events)) {
-			bool any_dirty = false;
+			int nr_dirty = 0;
 			int slot;
 
 			__atomic_thread_fence(__ATOMIC_ACQUIRE);
@@ -783,16 +915,17 @@ static int bperf_cgrp__read(struct evsel *evsel)
 									      rt_end,
 									      slot);
 				if (dirty_cpus[slot])
-					any_dirty = true;
+					nr_dirty++;
 			}
 
-			if (any_dirty) {
+			if (nr_dirty > 0) {
 				err = bperf_cgrp__reread_dirty(reading_map_fd,
 							       runtime_map_fd,
 							       batch_first,
 							       batch_count,
 							       cgrp_idx,
 							       nr_possible,
+							       nr_dirty,
 							       values, rt_end,
 							       rt_start,
 							       dirty_cpus,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

