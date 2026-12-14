Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292406;
	b=FF1lv3vnZjTdpA+ZUxyWL2WoPAKIG13AnbLMBipLMIdmwhEXoKQSGXYme2/QPhpQGl4c
	 SPCNY0+owCc2lKzMjVjMVGlKJ6Rqw+ffhAYkUuaPKUxXA0GEIXm8XeM09reQEilWER8HC
	 ham0tpqwboK9PsViWrMF3nX+VHuZvEhB0eBl6NI3u4gT0ZkLdN9AhVAuTqyZ+lJWJRF8M
	 jMdkmlxnMjluLiMWlOWRVytZ16B+RbLQNmdPxW4TgRhyzzSbwEVc1TjmCkgAyngusToUk
	 8yFE8yXX6qGvC+WEox6zw/NYfd2F/z/Wb4gAS1VClZFw+RwMlz0rzoeQeyp5xWqO7kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=eX/5j1xanCYO3GDJRoXKYqGUhFliQfSLvQPBNkx8zUo=;
	b=yZqSSbCSXJH/fAAzUZzX3f1NUOy6pq/eReyeUq9EMfGkkwY4DEZehSZrgrDWvHsejhOd
	 RTorKIdqi2oNVnr7V7bU+NrJBB1DydXzxUvI9D4Q7KaGooMrTHTPmhj7BpPErmA5P/DSx
	 H8FJBloPXZz8OtKzKUWR3gAc5nqwkQF4tF2VnLomRrsYgxiXx3x8o5AiFImMibbSFZ8sH
	 7N7DBKjaPoX6TKe8vASFY64ifylHr2/wyzFDLVj+Y6fCBOahl1QPMcudtLR+O0pruK/Fi
	 G4kwzvcpLjBE/TauQxbVzsGZO9NWVtOHyxWIuF4x7WfP2sr5wxcgKubwwNA8bK9alHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NHZj3qEP;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FD7606A32C
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FD7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NHZj3qEP
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5727b04b81eso119654b6e.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292405; x=1797897205; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eX/5j1xanCYO3GDJRoXKYqGUhFliQfSLvQPBNkx8zUo=;
        b=NHZj3qEPnn9GWRbaeI7/bJgWzK1/+Hv2Hs75F45V4lg9RwbwPtcyXer2QFTzqsB6so
         9E0GA8jQewoZqFu+DbX45RyLjKXWsIK/r8B72MDTFLr0TrEHYuUQ2awhp14Bv3PPiHrq
         QxyTXtJ+XkWDbZXlOTLbIiTwcJjYPCgxWqTyQSeAw/xKS58YK670bIa3jna49X1GzM0c
         N66T+e0hUIZ7samByJ7jeCE3szxn6m/Yxks+gqDJ7IwTRwFPGi73l4d7Jtrli+CvMRhy
         XTr8tVC/zO/PqVafeVuYRVVrS/YjniKWZbq+IumhrWv7qWjDpHHcChSZ1xfLGI6te+7M
         UsiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292405; x=1797897205;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eX/5j1xanCYO3GDJRoXKYqGUhFliQfSLvQPBNkx8zUo=;
        b=MIitWjLFNg4ZHKpHfWW1oE5mRpmx/D/qVUbse4KJ/HUDhelyKu5NlLBeNwjF6D43Qa
         knw9skT/CDUiD3wKegO7PK2Y4G94Fc1TXhCgQbuJosbMIA4SHPaQnoT+KWU0hTqDCUTB
         swEI8scTHn7qA6JRDv8kvxj2ndMemykeXe1Kuskq4x0Di8cKBs+s9cmKLqvEgtRHHvdV
         IUYJ2K5VXIL0nd3WApbKGle2TGgn+argNejYd4NFdB872b/sUAZWjMnlNjPKJzx2oRdS
         u+yezM53IGEClSrWY1FNdw2PPtk7OgqkvElqCIhp/i8V7tEPOdCloDJV0WtOm73OXfkm
         vrQw==
X-Forwarded-Encrypted: i=1; AL+hErG/GFhgtFuyJfzcOiFekWPjncbmkhrw/Ctvnk0O7fGOYIMRnJXnJFHpsJXC58GWc7p8iTECX8G0C/XDxEEB5Sx0@vger.kernel.org
X-Gm-Message-State: APuU4Z+J3gh9sl5INj39XS1aVv+ADay0LkZDA5bU2BAjo83ZwdD2vPB0
	eucZL3AgAM8oBAWf9zsZ/7t9JLnyXE24gHt2mdhsPm1rPAFeKOTOjm7bBJ24lG02ZV5qSAekSEc
	UwjMg6GSI/w==
X-Received: from oibdq2.prod.google.com ([2002:a05:6808:4282:b0:580:417a:8c27])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:2205:b0:577:2888:47b2
 with SMTP id 5614622812f47-57fedbb08c1mr8861487b6e.22.1797292404757; Mon, 14
 Dec 2026 15:53:24 -0800 (PST)
Date: Mon, 14 Dec 2026 15:52:59 -0800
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
Message-ID: <20261214235301.2946772-8-irogers@google.com>
Subject: [PATCH v2 7/9] perf stat bperf cgroup: Use BPF_F_CPU for per-CPU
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
 tools/perf/util/bpf_counter_cgroup.c | 140 ++++++++++++++++++++++++++-
 1 file changed, 136 insertions(+), 4 deletions(-)

diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index 0e4a8649217a..92729c7c6b22 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -451,7 +451,124 @@ static bool bperf_cgrp__rt_consistent(const struct bperf_cgrp_runtime *rt_start,
 	       rt_start[slot].enabled == rt_end[slot].enabled;
 }
 
-#define BPERF_CGRP_REREAD_MAX_RETRIES	8
+#define BPERF_CGRP_REREAD_MAX_RETRIES		8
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
+					   struct evsel *cgrp_first,
+					   int num_events, __u32 cgrp_idx,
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
+		struct evsel *ev = cgrp_first;
+		int k;
+
+		if (!dirty_cpus[slot])
+			continue;
+
+		cpu = perf_cpu_map__cpu(bperf_possible_cpus, slot);
+		flags = BPF_F_CPU | ((__u64)(__u32)cpu.cpu << 32);
+
+		for (k = 0; k < num_events; k++) {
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
+						bperf_cgrp__sleep_us(20);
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
+			if (k + 1 < num_events)
+				ev = evsel__next(ev);
+		}
+	}
+
+	return 0;
+}
 
 /*
  * Re-read a cgroup's events on CPUs whose cgrp_runtime.seq changed during the
@@ -461,6 +578,7 @@ static bool bperf_cgrp__rt_consistent(const struct bperf_cgrp_runtime *rt_start,
 static int bperf_cgrp__reread_dirty(int reading_map_fd, int runtime_map_fd,
 				    struct evsel *cgrp_first, int num_events,
 				    __u32 cgrp_idx, int nr_possible,
+				    int nr_dirty,
 				    struct bperf_cgroup_val *values,
 				    struct bperf_cgrp_runtime *rt_prev,
 				    struct bperf_cgrp_runtime *rt_cur,
@@ -469,6 +587,19 @@ static int bperf_cgrp__reread_dirty(int reading_map_fd, int runtime_map_fd,
 	struct evsel *ev = cgrp_first;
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
+						       cgrp_first, num_events,
+						       cgrp_idx, nr_possible,
+						       rt_prev, dirty_cpus);
+
 	for (k = 0; k < num_events; k++) {
 		__u32 idx = ev->core.idx;
 		unsigned int i;
@@ -676,7 +807,7 @@ static int bperf_cgrp__read(struct evsel *evsel)
 		 * CPUs per event with a tight seqlock check.
 		 */
 		if (live && (idx + 1) % num_events == 0) {
-			bool any_dirty = false;
+			int nr_dirty = 0;
 			int slot;
 
 			__atomic_thread_fence(__ATOMIC_ACQUIRE);
@@ -693,16 +824,17 @@ static int bperf_cgrp__read(struct evsel *evsel)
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
 							       cgrp_first,
 							       num_events,
 							       cgrp_idx,
 							       nr_possible,
+							       nr_dirty,
 							       values, rt_end,
 							       rt_start,
 							       dirty_cpus,
-- 
2.56.1.987.g2ec0ab4260-goog

