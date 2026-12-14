Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292397;
	b=RR6DGD5yyMfkBcjo/hOz6LsLlERLBB8O6o6g1oQyS8w5ogrvJnVAgHebdJ6xilE+A5Up
	 yzAfKEnPGvJarOR8ur3/CcjR94iSkvDBo44BjRxl8k7JvuR0Du4DQXFtXnr2Hp1xXd1sX
	 OPLtYo8FX49lFPwRIdMiKukoe727K/M/eyosAvjRXSFcDfLKmJMKKgx7rEYFzPzMWTm5o
	 y8WXnrLd1oTvjIAml28OiEvh9r2n6ru3sxw8nqzCV5pwAqllIsW6VFgx6nmddaceRqOfM
	 VLvMnN4+fOFZB4fixYB9bNPO2ptoN3+QVe5h33KA0fuinGe1rLubrwRvJUyIZAIfZdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CcSV8C7x9lqiy9prSF/DzX9AMX5xmrTMMWX3nlkQa5w=;
	b=Kv8JUyRTKRiHb2eXs+/6O6fOUT7huEIX5zQxzIhgFJsEUKlTGPQTyytaUCwxlXPQyZoM
	 6GmbrdoWc/gjrQdyPRbpSiL4qD4KuCYE8PpHq4zFgyn9xIefkhBeSMj+nBDT6Ty5QWRdC
	 cMo2720Dz3bZXlrcvFBSFR2ggOKgUwpTDYFToIWw7tpbP6ojfiwuKiUypX8J9+QCfWRNE
	 Bq5jxW04hmFzWIo+6lw+SdgF82U77Chfj/YttVSOFAbpcqZpNVSZLhPxRktVOm7wqfaO4
	 oxndGknlDpTVy6anNncr3O+hvuom63b/KE/HSOLqwi4/Wz76WZCtAhQRB8Zayb9XwOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DoWoLKpR;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE60606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE60606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DoWoLKpR
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c734afb8deso213836b6e.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292395; x=1797897195; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CcSV8C7x9lqiy9prSF/DzX9AMX5xmrTMMWX3nlkQa5w=;
        b=DoWoLKpRReZ6Y+Y+0r4SgwXNEalKw6PnZFVgNiwQSmc92S2wUZFkdQfg63P/htaNCA
         WTQ/vvF+t0FF4WZMlJjfXQgSdAjzVu02aJo/7KMtH8scIhYguISQ7UzpM8iaS+EEQNvb
         +Sc1ccK2ygb9uBdhEpPwPW1EHNyBZCsbuH1UrcGbDPIxU6SUprYNl9WkWe0/ti/reR0C
         3Sc/aY7bbQtPfd0V597H748/gPM2feq7eXe8Gw0lSsYBgBGVIKLBbfByXtT1+lZdn5ot
         KgdZEA1jJGuz78M3udiWPw/QN8CYl7gpoJM1Cuc4qHXhNGn4mRlERs8VjzsQEt6k6Ok4
         FdCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292395; x=1797897195;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CcSV8C7x9lqiy9prSF/DzX9AMX5xmrTMMWX3nlkQa5w=;
        b=1On3zgOPr+3tdka/EqLqfh0rIGqUgq1xvxwHiEUOaRkMRTvECTl7D/qyQ2WOvP2Z/G
         YJu6H6f4BkGw/5bOLBvRfZXytUn39GRM9D4vFXE68OA1YePslRzRNl5aiQBUd0q7GtYJ
         8kkrgtQHBKyaKc0xEsotldgekGiaLMqmuRyNCNQrJT0ip6DH35+D/Pv7tBClJI6E9qVM
         YbBDNQk2qOM9WIRf6ZSAFmyjcsdd0yrxPFM1He8Cb0za0VzedKvX6cim1SnJPchRaxn+
         zpZZjpTytuWq8bC07lJ11LNS14gdQ5O8az1cBXR7vdTe5wRby+y8YGQ6Ab8Ewr1KmGM2
         MeMA==
X-Forwarded-Encrypted: i=1; AL+hErHplFuT34t51mGkCbco50BPRh/QBLRGgT4c0odvRmieJpIpZVRq8FMVUEgHf1X9KcMGUJz1Vkt8evdo6FpH9WiS@vger.kernel.org
X-Gm-Message-State: APuU4Z96laAbhS9pJu1x3HYHHQsbgwnMxewpAkYdZxluG55V/5kq/SIE
	U1Ljg+m85p5jYK5xkrgM8Ut+6dvC9ABo2EPcvnl/YDMiam+IMsQ008nijb0NtMKadFJgaXt8uDh
	NclTt4SPVuQ==
X-Received: from oibmo24-n1.prod.google.com ([2002:a05:6809:718:10b0:57f:dd4a:e981])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:538f:b0:578:c3ab:6abc
 with SMTP id 5614622812f47-57fedc23103mr9043889b6e.32.1797292395233; Mon, 14
 Dec 2026 15:53:15 -0800 (PST)
Date: Mon, 14 Dec 2026 15:52:55 -0800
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
Message-ID: <20261214235301.2946772-4-irogers@google.com>
Subject: [PATCH v2 3/9] perf stat bperf cgroup: Cache leaf-to-ancestor cgroup
 mappings per CPU
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

On every cgroup switch, bperf_cgroup previously walked up to
BPERF_CGROUP__MAX_LEVELS ancestors and performed a cgrp_idx hash lookup
per level.

Because a cgroup's parent chain is immutable and cgrp_idx is populated
before attaching on_cgrp_switch, add a per-CPU 2-way set-associative
PERCPU_ARRAY cache (cgrp_ancestors, 256..2048 sets holding 512..4096
leaf cgroups per CPU) mapping leaf cgroup IDs to their monitored
ancestor indices. On cache hits, one leaf-ID lookup and one per-CPU
array lookup replace the ancestor walk and hash lookups.

Using a strictly per-CPU array avoids cross-CPU locking and LRU
eviction races because on_cgrp_switch (IRQs disabled in
prepare_task_switch()) and trigger_read (preempt disabled or hardirq
IPI) never nest on the same CPU. Keep using
bpf_get_current_ancestor_cgroup_id() on cgroup v2 misses for
lockdown=confidentiality compatibility, checking leaf_id at each level
and only inserting into cgrp_ancestors from IRQ-disabled
on_cgrp_switch() (where perf_cgroup_attach()'s synchronous IPI under
cgroup_mutex prevents A->B->A task migration). Keep
get_cgroup_v1_ancestor_id() __noinline to prevent CO-RE hoisting, and
mark bperf_cgroup_count() __always_inline for the bpf-gcc verifier.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_counter_cgroup.c        |   9 +
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 252 ++++++++++++++++----
 tools/perf/util/bpf_skel/bperf_cgroup.h     |  32 +++
 3 files changed, 245 insertions(+), 48 deletions(-)

diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index 79ae64adb466..93936e5cc8d5 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -58,6 +58,15 @@ static void setup_rodata(struct bperf_cgroup_bpf *sk, int evlist_size)
 	map_size = total_cpus * evlist_size / nr_cgroups;
 	bpf_map__set_max_entries(sk->maps.events, map_size);
 	bpf_map__set_max_entries(sk->maps.cgrp_idx, nr_cgroups);
+	/*
+	 * Per-CPU 2-way set-associative cache from leaf cgroup id to
+	 * monitored ancestor indices (512..4096 leaf cgroups per CPU).
+	 */
+	map_size = 256;
+	while (map_size < 2048 && map_size < nr_cgroups)
+		map_size <<= 1;
+	sk->rodata->cgrp_cache_mask = map_size - 1;
+	bpf_map__set_max_entries(sk->maps.cgrp_ancestors, map_size);
 	/* previous result is saved in a per-cpu array */
 	map_size = evlist_size / nr_cgroups;
 	bpf_map__set_max_entries(sk->maps.prev_readings, map_size);
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
index db1593c27e80..5f8363311191 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
@@ -1,8 +1,8 @@
 // SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
 // Copyright (c) 2021 Facebook
 // Copyright (c) 2021 Google
-#include "bperf_cgroup.h"
 #include "vmlinux.h"
+#include "bperf_cgroup.h"
 #include <bpf/bpf_helpers.h>
 #include <bpf/bpf_tracing.h>
 #include <bpf/bpf_core_read.h>
@@ -29,6 +29,14 @@ struct {
 	__uint(max_entries, 1);
 } cgrp_idx SEC(".maps");
 
+/* per-cpu 2-way set-associative cache from leaf cgroup id to ancestors */
+struct {
+	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
+	__uint(key_size, sizeof(__u32));
+	__uint(value_size, sizeof(struct bperf_cgrp_cache_set));
+	__uint(max_entries, 1);
+} cgrp_ancestors SEC(".maps");
+
 // per-cpu event snapshots to calculate delta
 struct {
 	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
@@ -57,12 +65,14 @@ struct cgroup___old {
 } __attribute__((preserve_access_index));
 
 const volatile __u32 num_events = 1;
+const volatile __u32 cgrp_cache_mask;
 const volatile int use_cgroup_v2 = 0;
 
 int enabled = 0;
 int perf_subsys_id = -1;
 
-static inline __u64 get_cgroup_v1_ancestor_id(struct cgroup *cgrp, int level)
+/* Keep out-of-line so compilers do not hoist CO-RE relocations out of loops. */
+static __noinline __u64 get_cgroup_v1_ancestor_id(struct cgroup *cgrp, int level)
 {
 	/* recast pointer to capture new type for compiler */
 	struct cgroup___new *cgrp_new = (void *)cgrp;
@@ -77,33 +87,21 @@ static inline __u64 get_cgroup_v1_ancestor_id(struct cgroup *cgrp, int level)
 	}
 }
 
-static inline int get_cgroup_v1_idx(__u32 *cgrps, int size)
+static __always_inline __u32 get_cgroup_v1_idx(struct cgroup *cgrp, int level,
+					       __u32 *cgrps, __u32 size)
 {
-	struct task_struct *p = (void *)bpf_get_current_task();
-	struct cgroup *cgrp;
-	register int i = 0;
+	register __u32 i = 0;
 	__u32 *elem;
-	int level;
-	int cnt;
-
-	if (perf_subsys_id == -1) {
-#if __has_builtin(__builtin_preserve_enum_value)
-		perf_subsys_id = bpf_core_enum_value(enum cgroup_subsys_id,
-						     perf_event_cgrp_id);
-#else
-		perf_subsys_id = perf_event_cgrp_id;
-#endif
-	}
-	cgrp = BPF_CORE_READ(p, cgroups, subsys[perf_subsys_id], cgroup);
-	level = BPF_CORE_READ(cgrp, level);
+	__u32 cnt;
 
 	for (cnt = 0; i < BPERF_CGROUP__MAX_LEVELS; i++) {
 		__u64 cgrp_id;
 
-		if (i > level)
+		barrier_var(i);
+		if ((int)i > level)
 			break;
 
-		// convert cgroup-id to a map index
+		/* convert cgroup-id to a map index */
 		cgrp_id = get_cgroup_v1_ancestor_id(cgrp, i);
 		elem = bpf_map_lookup_elem(&cgrp_idx, &cgrp_id);
 		if (!elem)
@@ -117,55 +115,212 @@ static inline int get_cgroup_v1_idx(__u32 *cgrps, int size)
 	return cnt;
 }
 
-static inline int get_cgroup_v2_idx(__u32 *cgrps, int size)
+static __always_inline __u32 get_cgroup_v2_idx(__u32 *cgrps, __u32 size,
+					       __u64 leaf_id, bool *consistent)
 {
-	register int i = 0;
+	register __u32 i = 0;
+	__u64 mismatch = 0;
 	__u32 *elem;
-	int cnt;
+	__u32 cnt;
 
 	for (cnt = 0; i < BPERF_CGROUP__MAX_LEVELS; i++) {
-		__u64 cgrp_id = bpf_get_current_ancestor_cgroup_id(i);
+		__u64 cgrp_id;
 
-		if (cgrp_id == 0)
+		barrier_var(i);
+		cgrp_id = bpf_get_current_ancestor_cgroup_id(i);
+		mismatch |= bpf_get_current_cgroup_id() ^ leaf_id;
+		if (cgrp_id == 0) {
+			/* Reached end without matching leaf_id: task migrated. */
+			mismatch |= 1;
 			break;
+		}
 
-		// convert cgroup-id to a map index
+		/* convert cgroup-id to a map index */
 		elem = bpf_map_lookup_elem(&cgrp_idx, &cgrp_id);
-		if (!elem)
-			continue;
+		if (elem) {
+			cgrps[cnt++] = *elem;
+			if (cnt == size)
+				break;
+		}
 
-		cgrps[cnt++] = *elem;
-		if (cnt == size)
+		if (cgrp_id == leaf_id)
 			break;
 	}
 
+	*consistent = (mismatch == 0);
 	return cnt;
 }
 
-static int bperf_cgroup_count(void)
+/* Map leaf cgroup ID to a per-CPU 2-way cache set via 64-bit Fibonacci hash. */
+static __always_inline struct bperf_cgrp_cache_set *
+lookup_cgrp_cache_set(__u64 leaf_id)
 {
-	register __u32 idx = 0;  // to have it in a register to pass BPF verifier
-	register int c = 0;
+	__u32 slot = (__u32)((leaf_id * 0x9e3779b97f4a7c15ULL) >> 32) &
+		     cgrp_cache_mask;
+
+	return bpf_map_lookup_elem(&cgrp_ancestors, &slot);
+}
+
+static __always_inline bool
+cgrp_cache_lookup(struct bperf_cgrp_cache_set *set, __u64 leaf_id,
+		  struct bperf_cgrp_ancestors *out, __u32 *cnt_out)
+{
+	__u32 cnt;
+
+	if (!set)
+		return false;
+
+	if (set->way[0].leaf_id == leaf_id) {
+		*out = set->way[0].anc;
+		set->victim = 1;
+	} else if (set->way[1].leaf_id == leaf_id) {
+		*out = set->way[1].anc;
+		set->victim = 0;
+	} else {
+		return false;
+	}
+
+	cnt = out->cnt;
+	*cnt_out = cnt > BPERF_CGROUP__MAX_LEVELS ?
+		   BPERF_CGROUP__MAX_LEVELS : cnt;
+	return true;
+}
+
+static __always_inline void
+cgrp_cache_insert(struct bperf_cgrp_cache_set *set, __u64 leaf_id,
+		  const struct bperf_cgrp_ancestors *anc)
+{
+	struct bperf_cgrp_cache_entry *entry;
+
+	if (!set)
+		return;
+
+	if (set->victim & 1) {
+		entry = &set->way[1];
+		set->victim = 0;
+	} else {
+		entry = &set->way[0];
+		set->victim = 1;
+	}
+	entry->leaf_id = leaf_id;
+	entry->anc = *anc;
+}
+
+/*
+ * Return monitored ancestor cgroup indices for the current task's leaf cgroup.
+ * Safe without locking because on_cgrp_switch (IRQs disabled) and trigger_read
+ * (preempt disabled / hardirq IPI) never nest on the same CPU.
+ *
+ * Only on_cgrp_switch (allow_insert == true) inserts into cgrp_ancestors on
+ * misses: it runs with IRQs disabled, which blocks perf_cgroup_attach()'s
+ * synchronous IPI under cgroup_mutex so a concurrent task migration cannot
+ * complete A->B and start B->A (ABA) during the walk. trigger_read runs with
+ * IRQs enabled on the local CPU and only reads cached entries.
+ */
+static __noinline __u32 get_cgroup_ancestors(struct bperf_cgrp_ancestors *out,
+					     bool allow_insert)
+{
+	struct bperf_cgrp_cache_set *set;
+	struct task_struct *p;
+	struct cgroup *cgrp;
+	__u64 leaf_id;
+	int level;
+	__u32 cnt;
+
+	if (use_cgroup_v2) {
+		leaf_id = bpf_get_current_cgroup_id();
+		if (leaf_id == 0)
+			return 0;
+
+		set = lookup_cgrp_cache_set(leaf_id);
+		if (cgrp_cache_lookup(set, leaf_id, out, &cnt))
+			return cnt;
+
+		{
+			struct bperf_cgrp_ancestors tmp = {};
+			bool consistent;
+
+			/*
+			 * Use bpf_get_current_ancestor_cgroup_id() rather than
+			 * BPF_CORE_READ() so cgroup v2 stays compatible with
+			 * lockdown=confidentiality (which denies
+			 * bpf_probe_read_kernel()). Check leaf_id at each
+			 * level and only cache from IRQ-disabled
+			 * on_cgrp_switch() so concurrent migration cannot
+			 * poison the entry.
+			 */
+			tmp.cnt = get_cgroup_v2_idx(tmp.idx,
+						    BPERF_CGROUP__MAX_LEVELS,
+						    leaf_id, &consistent);
+			if (allow_insert && consistent)
+				cgrp_cache_insert(set, leaf_id, &tmp);
+			*out = tmp;
+			return tmp.cnt;
+		}
+	}
+
+	p = (void *)bpf_get_current_task();
+	if (perf_subsys_id == -1) {
+#if __has_builtin(__builtin_preserve_enum_value)
+		perf_subsys_id = bpf_core_enum_value(enum cgroup_subsys_id,
+						     perf_event_cgrp_id);
+#else
+		perf_subsys_id = perf_event_cgrp_id;
+#endif
+	}
+	cgrp = BPF_CORE_READ(p, cgroups, subsys[perf_subsys_id], cgroup);
+	if (!cgrp)
+		return 0;
+
+	level = BPF_CORE_READ(cgrp, level);
+	if (level < 0)
+		return 0;
+
+	leaf_id = get_cgroup_v1_ancestor_id(cgrp, level);
+	if (leaf_id == 0)
+		return 0;
+
+	set = lookup_cgrp_cache_set(leaf_id);
+	if (cgrp_cache_lookup(set, leaf_id, out, &cnt))
+		return cnt;
+
+	{
+		struct bperf_cgrp_ancestors tmp = {};
+
+		tmp.cnt = get_cgroup_v1_idx(cgrp, level, tmp.idx,
+					    BPERF_CGROUP__MAX_LEVELS);
+		if (allow_insert)
+			cgrp_cache_insert(set, leaf_id, &tmp);
+		*out = tmp;
+		return tmp.cnt;
+	}
+}
+
+static __always_inline int bperf_cgroup_count(bool allow_insert)
+{
+	register __u32 idx = 0;  /* to have it in a register to pass BPF verifier */
+	register __u32 c = 0;
 	struct bpf_perf_event_value val, delta, *prev_val, *cgrp_val;
 	__u32 cpu = bpf_get_smp_processor_id();
 	__u32 base = cpu * num_events;
-	__u32 cgrp_idx[BPERF_CGROUP__MAX_LEVELS];
-	int cgrp_cnt;
+	struct bperf_cgrp_ancestors anc = {};
+	__u32 cgrp_cnt = 0;
 	__u32 key, cgrp;
 	long err;
 
-	if (use_cgroup_v2)
-		cgrp_cnt = get_cgroup_v2_idx(cgrp_idx, BPERF_CGROUP__MAX_LEVELS);
-	else
-		cgrp_cnt = get_cgroup_v1_idx(cgrp_idx, BPERF_CGROUP__MAX_LEVELS);
+	if (enabled) {
+		cgrp_cnt = get_cgroup_ancestors(&anc, allow_insert);
+		if (cgrp_cnt > BPERF_CGROUP__MAX_LEVELS)
+			cgrp_cnt = BPERF_CGROUP__MAX_LEVELS;
+	}
 
 	for ( ; idx < BPERF_CGROUP__MAX_EVENTS; idx++) {
 		if (idx == num_events)
 			break;
 
-		// XXX: do not pass idx directly (for verifier)
+		/* XXX: do not pass idx directly (for verifier) */
 		key = idx;
-		// this is per-cpu array for diff
+		/* this is per-cpu array for diff */
 		prev_val = bpf_map_lookup_elem(&prev_readings, &key);
 		if (!prev_val)
 			continue;
@@ -176,18 +331,19 @@ static int bperf_cgroup_count(void)
 		if (err)
 			continue;
 
-		if (enabled) {
+		if (enabled && cgrp_cnt > 0) {
 			delta.counter = val.counter - prev_val->counter;
 			delta.enabled = val.enabled - prev_val->enabled;
 			delta.running = val.running - prev_val->running;
 
 			for (c = 0; c < BPERF_CGROUP__MAX_LEVELS; c++) {
-				if (c == cgrp_cnt)
+				barrier_var(c);
+				if (c >= cgrp_cnt)
 					break;
 
-				cgrp = cgrp_idx[c];
+				cgrp = anc.idx[c];
 
-				// aggregate the result by cgroup
+				/* aggregate the result by cgroup */
 				key = cgrp * num_events + idx;
 				cgrp_val = bpf_map_lookup_elem(&cgrp_readings, &key);
 				if (cgrp_val) {
@@ -207,13 +363,13 @@ static int bperf_cgroup_count(void)
 SEC("perf_event")
 int BPF_PROG(on_cgrp_switch)
 {
-	return bperf_cgroup_count();
+	return bperf_cgroup_count(true);
 }
 
 SEC("raw_tp/sched_switch")
 int BPF_PROG(trigger_read)
 {
-	return bperf_cgroup_count();
+	return bperf_cgroup_count(false);
 }
 
 char LICENSE[] SEC("license") = "Dual BSD/GPL";
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.h b/tools/perf/util/bpf_skel/bperf_cgroup.h
index 3fb84b19d39a..34c8bd3d2a4b 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.h
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.h
@@ -12,4 +12,36 @@
 // max events per cgroup: arbitrary
 #define BPERF_CGROUP__MAX_EVENTS  128
 
+/**
+ * struct bperf_cgrp_ancestors - Cached monitored ancestor cgroups for a leaf.
+ * @cnt: Number of valid entries in @idx (at most BPERF_CGROUP__MAX_LEVELS).
+ * @idx: Monitored cgroup map indices from root toward the leaf cgroup.
+ */
+struct bperf_cgrp_ancestors {
+	__u32 cnt;
+	__u32 idx[BPERF_CGROUP__MAX_LEVELS];
+};
+
+/**
+ * struct bperf_cgrp_cache_entry - One way of the per-CPU cgroup ancestor cache.
+ * @leaf_id: Leaf cgroup ID matching @anc (0 means empty slot).
+ * @anc:     Monitored ancestor cgroup indices for @leaf_id.
+ */
+struct bperf_cgrp_cache_entry {
+	__u64 leaf_id;
+	struct bperf_cgrp_ancestors anc;
+};
+
+/**
+ * struct bperf_cgrp_cache_set - 2-way set in the per-CPU cgroup ancestor cache.
+ * @way:    Two associative cache ways for this set.
+ * @victim: Next way index (0 or 1) to replace on a cache miss (2-way LRU).
+ * @pad:    Reserved alignment padding.
+ */
+struct bperf_cgrp_cache_set {
+	struct bperf_cgrp_cache_entry way[2];
+	__u32 victim;
+	__u32 pad;
+};
+
 #endif /* __BPERF_CGROUP_H */
-- 
2.56.1.987.g2ec0ab4260-goog

