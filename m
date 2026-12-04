Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346984;
	b=EbMS5xBJQamEFSQf8ZzzMexRWFtqOvBYuBygROyb2xCjkK5LRVlm89Zwp9Ex/8ErOHPJ
	 fF7XoF3mN5fEyv4PgavyDxpoHIsrsrugswOnNhxsyd26w/3pdGnAnurz1PFxm/eGtnQs7
	 EdA0ndkfxtBDhkMS4ApM0f61YxjGn0umuApp9yTNvSf39BsGMMx/MPdkwGZQnEWEFMmZK
	 VbOUXVWyttD5zYDkudM3wrIaMF3i7Rlsa/C+6fldW48XeDmKTVvSvgWd8Sf3zcC2CWnG1
	 vSw6Qn0nnTg/yS06eQSovZj/Ck0mlbhGuzQg3fIJOtfIeOIJrYOcVVAW4B3G9mhOgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yh2/JiWW00CrPe9jdJAwDroG7D70d8D17h2lNhGjbbc=;
	b=le3Aoo77c1Mflj3VK2zbJGjWcfws229O4xTbuXtg7mVTAWzZGRBHBoc2HBPYzfXaxwpK
	 S5GkAEkmZnrNFLwsCnOTru6RHbUaabJGFj/dLx4vY5e6H40GHanOplTpnjKZfgSGAyFTT
	 Es1ySE9+TpXSLgXIsoT8NdQIIPmyVWW2jS10RtCSypcOx9HgO0N9+xPHV3wd4sMnOMt80
	 YjlhHbl7uTfUYfQJfGts8tJMCybGZ+G++L4AeX1qaVbmr+LYi/kWGc1weVIcTwj2Zz/Oq
	 dDUSyQimSxDNsgATmrhJF+wIFPo24IMvzzFQj7tr1JOvtlLKtK+B1TJ4PiS4R2e1SUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SckKdxMP;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74CE606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SckKdxMP
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-851f720d7afso377173a34.3
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 17:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796346983; x=1796951783; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yh2/JiWW00CrPe9jdJAwDroG7D70d8D17h2lNhGjbbc=;
        b=SckKdxMPyHKI8b/qj89FNAFtolnw3Ftf3c+8fkrmIkGLpvBGXMmNrLp+aFHrQCFTKU
         dVXOwOvuEtff1FHB3yLjaBKcHm8F44WKC+l5RPW+o22KLiv0Q2Atfyb7BqlmirBZs5cf
         arjYH9Tc2Q9cyI3c6/XAxCBYZ5z9IKvV44aRzWtmMuWxg9dVa+hgiX277IrwPsXuceti
         A0agFSx8m3wbdDgnjEHCZ1uside5arpwQkH3VyBgcRwHJzsnnXuzNX79ww0B5bILlsuo
         DliJV1BkwD5w6Av3k256s+f/AbaW9KxsRFS1DHfDKM7Nr1L4W2nRt3v55m3F00i76ZPJ
         PBWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346983; x=1796951783;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yh2/JiWW00CrPe9jdJAwDroG7D70d8D17h2lNhGjbbc=;
        b=naTR52zHwI7+fBaQF0nvr6zr2i7TncOuOLqfBlX9iDIPgOxBhLdR5iuf9bbfOUO9VG
         iKS94Gg75Jfp27DBASJHMnZ+Giw9IUblzBffDANOJcg+o+EkbxXTBbUhKNmCr3ASjsFd
         2dblsNCuLB+Scm+CixazhI8yJzIt61pOzkGR+z1xQJhj6B+H/lMgfxFxEQ+JtfJC3Spi
         g278DCKlx8AIw6mGQPg187oXzswoHKVdLN7E0uM21HKG2HnDpMCequt5P1iRi58vcgFt
         Gm1yeHqDixjLlrdweM9vF80mnjfnQ1BwXwOLWppFtZporwRdoLSx/3nI3THqfWt0Rj6q
         W/vw==
X-Forwarded-Encrypted: i=1; AL+hErFP/ZPBzdqgkUODGR161gIeny7CHCfHKwQPOzQBNlWZzlfz2/xKmneh4n9k6kfeUPN19U0gA0qX0GB8oVLwfYLJ@vger.kernel.org
X-Gm-Message-State: APuU4Z9qRSefkdZ7xw35u52MWNMZs5n9XKiuSBRUcDETUqYPjDq9D5l+
	ccdZ/ySSU/HVztQZQfmXM2ZhvnBvr9T31SD0kjXFUTTBv/RnF8Dka4Jrr7EsF9N/eBqtV4p6g7x
	t3QZWukEvqA==
X-Received: from otif2.prod.google.com ([2002:a9d:5f02:0:b0:822:27c6:efa8])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:25c2:b0:814:8259:781e
 with SMTP id 46e09a7af769-863f8911438mr579408a34.1.1796346982441; Thu, 03 Dec
 2026 17:16:22 -0800 (PST)
Date: Thu,  3 Dec 2026 17:16:19 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204011619.1955782-1-irogers@google.com>
Subject: [PATCH v2] perf build: Fix bpf-gcc skeleton codegen and CO-RE relocations
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

When building perf with CC=gcc and bpf-gcc installed, commit
63bdd143c589 ("perf build: Support building BPF skeletons with bpf-gcc")
selects bpf-gcc -O2 by default for tools/perf BPF skeletons. Several
BPF skeletons compile with bpf-gcc -O2 yet fail at runtime during
libbpf relocation or kernel BPF verification:

1. -fivopts strength-reduces bounded array loops over BPF map values
   (such as bperf_cgroup.bpf.c) into PTR_TO_MAP_VALUE != PTR_TO_MAP_VALUE
   end-pointer comparisons. In kernel/bpf/verifier.c, is_branch_taken()
   returns unknown for non-packet pointer comparisons, causing the
   verifier to explore one iteration past the map value end and reject
   the program with -EACCES. Pass -fno-ivopts so bpf-gcc preserves
   scalar loop induction variables.

2. -fipa-sra and -fpartial-inlining outline cold tails of static BPF
   functions into .isra/.part subprogram clones (such as
   task_traced.part.0 in augmented_raw_syscalls.bpf.c and do_exit.part.0
   in syscall_summary.bpf.c) without .BTF.ext func_info entries, causing
   libbpf call relocation to fail with -ENOENT. Pass -fno-ipa-sra and
   -fno-partial-inlining.

3. -ftree-loop-im and -fmove-loop-invariants treat CO-RE LDIMM64
   relocation builtins as pure loop-invariant constants and hoist them
   out of bpf_core_field_exists() conditional blocks into enclosing loop
   preheaders (such as cgrp_old->ancestor_ids in bperf_cgroup.bpf.c).
   When the guarded field is absent on the running kernel, libbpf
   poisons the hoisted LDIMM64 with call 195896080 on an unconditionally
   reachable path. Pass -fno-tree-loop-im and -fno-move-loop-invariants.

4. In sample_filter.bpf.c, accessing members inside the anonymous inner
   structs of union perf_sample_weight and union perf_mem_data_src
   through preserve_access_index kctx->data causes bpf-gcc to emit CO-RE
   relocations rooted at anonymous struct types, which libbpf rejects
   with -EINVAL. Read the named union words (.full and .val) into local
   union variables before extracting the subfields, and drop the
   redundant __builtin_preserve_field_info(data->mem_hops,
   BPF_FIELD_EXISTS) check (mem_hops landed in v5.16, whereas
   perf_sample_filter() already requires data->sample_flags from v6.1
   and bpf_cast_to_kern_ctx() from v6.2).

5. In lock_contention.bpf.c, collect_zone_lock() and collect_lock_syms()
   use C offsetof() on preserve_access_index structs (pglist_data, zone,
   rq___new, and rq___old), which bpf-gcc evaluates to compile-time
   offsets without emitting CO-RE field offset relocations (computing
   offset 0 for struct rq___new.__lock). Use the 1-argument
   bpf_core_field_offset(ptr->field) and bpf_core_field_exists(ptr->field)
   forms via typed NULL pointers so bpf-gcc emits BTF CO-RE relocations.

6. -fif-conversion, -fif-conversion2, -fssa-phiopt, -fschedule-insns,
   and -fschedule-insns2 convert pointer NULL checks into branchless
   (-ptr | ptr) >> 63 pointer ALU (rejected with "pointer |= pointer
   prohibited") or schedule non-trapping pointer offsets (such as
   rq + lock_off in collect_lock_syms) ahead of their NULL or bounds
   checks (rejected with "pointer arithmetic on ptr_or_null_
   prohibited"). Disable those passes for bpf-gcc builds.

Fixes: 63bdd143c589 ("perf build: Support building BPF skeletons with bpf-gcc")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Changes in v2:
- Drop the redundant __builtin_preserve_field_info(data->mem_hops,
  BPF_FIELD_EXISTS) check for both compilers instead of guarding it with
  #ifdef __clang__, and document why in the commit message (Sashiko).
- Drop the redundant barrier_var(rq) in collect_lock_syms(), already
  handled by -fno-schedule-insns{,2} (Sashiko).
- v1: https://lore.kernel.org/linux-perf-users/20261203221459.1567050-1-irogers@google.com/

 tools/perf/bpf_skel.mak                       | 19 ++++++-
 .../perf/util/bpf_skel/lock_contention.bpf.c  | 14 ++++--
 tools/perf/util/bpf_skel/sample_filter.bpf.c  | 49 +++++++++++--------
 3 files changed, 56 insertions(+), 26 deletions(-)

diff --git a/tools/perf/bpf_skel.mak b/tools/perf/bpf_skel.mak
index 7b7edf506509..400e84c4fd34 100644
--- a/tools/perf/bpf_skel.mak
+++ b/tools/perf/bpf_skel.mak
@@ -32,7 +32,24 @@ ifeq ($(CONFIG_PERF_BPF_SKEL_BPF_GCC),y)
   QUIET_BPF_CC = $(QUIET_BPF_GCC)
   IS_LITTLE_ENDIAN := $(shell $(CC) -dM -E - </dev/null | \
 			grep 'define __BYTE_ORDER__ __ORDER_LITTLE_ENDIAN__')
-  BPF_OPTIONS = -Wall -mcpu=v3 -fno-ident -DBPF_NO_PRESERVE_ACCESS_INDEX -Wno-attributes \
+  # Disable GCC passes that emit BPF code rejected by libbpf or the verifier:
+  # - -fno-ivopts: keep scalar loop counters instead of PTR_TO_MAP_VALUE
+  #   pointer-equality latches that is_branch_taken() cannot bound.
+  # - -fno-ipa-sra -fno-partial-inlining: avoid .isra/.part subprogram clones
+  #   that omit .BTF.ext func_info records.
+  # - -fno-tree-loop-im -fno-move-loop-invariants: keep CO-RE relocations
+  #   inside bpf_core_field_exists() guards instead of hoisting them into loop
+  #   preheaders where libbpf poisons missing-field relocations.
+  # - -fno-if-conversion -fno-if-conversion2 -fno-ssa-phiopt
+  #   -fno-schedule-insns -fno-schedule-insns2: prevent converting pointer
+  #   NULL checks into branchless (-ptr | ptr) >> 63 pointer ALU or hoisting
+  #   pointer arithmetic above NULL / bounds checks.
+  BPF_OPTIONS = -Wall -mcpu=v3 -fno-ident \
+		-fno-ivopts -fno-ipa-sra -fno-partial-inlining \
+		-fno-tree-loop-im -fno-move-loop-invariants \
+		-fno-if-conversion -fno-if-conversion2 -fno-ssa-phiopt \
+		-fno-schedule-insns -fno-schedule-insns2 \
+		-DBPF_NO_PRESERVE_ACCESS_INDEX -Wno-attributes \
 		-D__TARGET_ARCH_$(SRCARCH) $(if $(IS_LITTLE_ENDIAN),-mlittle-endian,-mbig-endian)
   BPF_SYS_INCLUDES = $(call get_sys_includes,$(CC),)
 else
diff --git a/tools/perf/util/bpf_skel/lock_contention.bpf.c b/tools/perf/util/bpf_skel/lock_contention.bpf.c
index 0d9c6f55050e..03456e292f31 100644
--- a/tools/perf/util/bpf_skel/lock_contention.bpf.c
+++ b/tools/perf/util/bpf_skel/lock_contention.bpf.c
@@ -925,12 +925,14 @@ struct rq___new {
 
 static void collect_zone_lock(void)
 {
+	struct pglist_data *pgd_null = NULL;
+	struct zone *zone_null = NULL;
 	__u64 nr_zones, zone_off;
 	__u64 lock_addr, lock_off;
 	__u32 lock_flag = LOCK_CLASS_ZONE_LOCK;
 
-	zone_off = offsetof(struct pglist_data, node_zones);
-	lock_off = offsetof(struct zone, lock);
+	zone_off = bpf_core_field_offset(pgd_null->node_zones);
+	lock_off = bpf_core_field_offset(zone_null->lock);
 
 	if (contig_page_data_addr) {
 		struct pglist_data *contig_page_data;
@@ -979,13 +981,15 @@ static void collect_zone_lock(void)
 SEC("raw_tp/bpf_test_finish")
 int BPF_PROG(collect_lock_syms)
 {
+	struct rq___new *rq_new = NULL;
+	struct rq___old *rq_old = NULL;
 	__u64 lock_addr, lock_off;
 	__u32 lock_flag;
 
-	if (bpf_core_field_exists(struct rq___new, __lock))
-		lock_off = offsetof(struct rq___new, __lock);
+	if (bpf_core_field_exists(rq_new->__lock))
+		lock_off = bpf_core_field_offset(rq_new->__lock);
 	else
-		lock_off = offsetof(struct rq___old, lock);
+		lock_off = bpf_core_field_offset(rq_old->lock);
 
 	for (int i = 0; i < MAX_CPUS; i++) {
 		struct rq *rq = bpf_per_cpu_ptr(&runqueues, i);
diff --git a/tools/perf/util/bpf_skel/sample_filter.bpf.c b/tools/perf/util/bpf_skel/sample_filter.bpf.c
index e5666d4c1722..cc77eb20503e 100644
--- a/tools/perf/util/bpf_skel/sample_filter.bpf.c
+++ b/tools/perf/util/bpf_skel/sample_filter.bpf.c
@@ -124,14 +124,19 @@ static inline __u64 perf_get_sample(struct bpf_perf_event_data_kern *kctx,
 		return kctx->data->period;
 	case PBF_TERM_TRANSACTION:
 		return kctx->data->txn;
-	case PBF_TERM_WEIGHT_STRUCT:
+	case PBF_TERM_WEIGHT_STRUCT: {
+		union perf_sample_weight weight = {
+			.full = kctx->data->weight.full,
+		};
+
 		if (entry->part == 1)
-			return kctx->data->weight.var1_dw;
+			return weight.var1_dw;
 		if (entry->part == 2)
-			return kctx->data->weight.var2_w;
+			return weight.var2_w;
 		if (entry->part == 3)
-			return kctx->data->weight.var3_w;
-		/* fall through */
+			return weight.var3_w;
+		return weight.full;
+	}
 	case PBF_TERM_WEIGHT:
 		return kctx->data->weight.full;
 	case PBF_TERM_PHYS_ADDR:
@@ -142,35 +147,39 @@ static inline __u64 perf_get_sample(struct bpf_perf_event_data_kern *kctx,
 		return kctx->data->code_page_size;
 	case PBF_TERM_DATA_PAGE_SIZE:
 		return kctx->data->data_page_size;
-	case PBF_TERM_DATA_SRC:
+	case PBF_TERM_DATA_SRC: {
+		union perf_mem_data_src src = {
+			.val = kctx->data->data_src.val,
+		};
+
 		if (entry->part == 1)
-			return kctx->data->data_src.mem_op;
+			return src.mem_op;
 		if (entry->part == 2)
-			return kctx->data->data_src.mem_lvl_num;
+			return src.mem_lvl_num;
 		if (entry->part == 3) {
-			__u32 snoop = kctx->data->data_src.mem_snoop;
-			__u32 snoopx = kctx->data->data_src.mem_snoopx;
+			__u32 snoop = src.mem_snoop;
+			__u32 snoopx = src.mem_snoopx;
 
 			return (snoopx << 5) | snoop;
 		}
 		if (entry->part == 4)
-			return kctx->data->data_src.mem_remote;
+			return src.mem_remote;
 		if (entry->part == 5)
-			return kctx->data->data_src.mem_lock;
+			return src.mem_lock;
 		if (entry->part == 6)
-			return kctx->data->data_src.mem_dtlb;
+			return src.mem_dtlb;
 		if (entry->part == 7)
-			return kctx->data->data_src.mem_blk;
+			return src.mem_blk;
 		if (entry->part == 8) {
-			union perf_mem_data_src___new *data = (void *)&kctx->data->data_src;
-
-			if (__builtin_preserve_field_info(data->mem_hops, BPF_FIELD_EXISTS))
-				return data->mem_hops;
+			union perf_mem_data_src___new src_new = {
+				.val = src.val,
+			};
 
-			return 0;
+			return src_new.mem_hops;
 		}
 		/* return the whole word */
-		return kctx->data->data_src.val;
+		return src.val;
+	}
 	case PBF_TERM_UID:
 		return bpf_get_current_uid_gid() & 0xFFFFFFFF;
 	case PBF_TERM_GID:
-- 
2.56.1.915.g69d5ec7298-goog

