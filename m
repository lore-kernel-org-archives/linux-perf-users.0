Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836742;
	b=qsvv2wqmJF+t/9CZxm9MpYW9LqzM39dMvrhNi/pwjmMqfbQ4HIiZA/kPgWt95TCFQd33
	 e/O/BrAexYv2jCsScIpA8Ht2ShALKwk6p4fv6MF7ANnHgS477E8nOifXzt4BdeZRpPsHx
	 flKpbXqDKDTY8EmhEX+WV6dIRTFPcMm9ENow3Itq/daYwtxPWmdTNS19txT6YIowewhv5
	 w0HjpA7VqzsEmFRepD56dufjYXgGzeA8oWWqvbN81EU57Y5JOPSWaxWGR650Fm5Z1XHVv
	 5A0hySRE1dbjvNvOQsngzxwmtUKzP98QdCcyr3pCqqtvq9ziiyTK9/T9eNfDNfCo/1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jvX0XhQfVwE9UZ2j1vEx3FTbavr4PpmYCgUHhRFbcsE=;
	b=iRu+Vj/O0/0Uc2jk/dFB5PiJChG2syRbvHugqP3Qp9lVESwjJb5ryOFxFHtPSsg72hKQ
	 Z0GBax5NOT9xgvMh2wOySV+a4soMshnu9FcF2iO7FWLmun5fvx09I6j9LG/UV+Yz5ELtu
	 Ue91ytAROv2WDPOrwFD+r86njWLyJaiPzYA/5yd+EcKtylAP1WtqqXd1ZC6itoN5KyIDs
	 XDhdElfyy4byOKtvHTXT/mJINVfsTqGWx75yVVszUgg0j194ScYOpOlKF0W5FmwRL5GF1
	 P+HreETf9a9RPqHhXiIjAGnxqqMT1v76Zt3rsIHphbw3xORZvHybmY17t5BwFqP+ZHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQ25TgkV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95201606A339;
	Wed,  9 Dec 2026 17:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQ25TgkV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE8741F00A13;
	Wed,  9 Dec 2026 17:18:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836742;
	bh=jvX0XhQfVwE9UZ2j1vEx3FTbavr4PpmYCgUHhRFbcsE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fQ25TgkV9p0X1SQdJGjYhwJ2GhyRhJPquTWC1S8/gwNMTN+XiMPfL3r7YsQ0lMTiY
	 POIEe2pgM4rgDavHqiImbIvtzjoS2NVuoEXSopmg44hyIrc2r6oeabJzI67uj8+39e
	 dnCFkK8DnNxgBr7nZnu8GjwxnAMULOZ0kea5UF8af7TmVtVLtBNc3UnQSeeH7t0D9Y
	 zrggpEDE2diiGa4WSWXOkzj5m5m8cyGIltKJ/FDJ9ApikK8XLIgh0U14P5r0CCBIs+
	 geNmlHHGIMhmoQLjoG0k9dRkxFWKGtB/hcAtMlJjBR1f/bgNzZKXE+5pGYxl+KUVeN
	 hbZQv+xUuKKgQ==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>,
	linux-perf-users@vger.kernel.org
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v6 4/5] perf annotate-data: Cache the per-instruction data type resolution
Date: Wed,  9 Dec 2026 14:18:42 -0300
Message-ID: <20261209171843.19834-5-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209171843.19834-1-acme@kernel.org>
References: <20261209171843.19834-1-acme@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Arnaldo Carvalho de Melo <acme@redhat.com>

Resolving the data type behind a sampled memory operand parses the
instruction and then looks for the CU, the CFA, the scopes and the
variable in DWARF, all of it a function of the instruction rather than
of the sample.  A 560k-sample redis capture has 9,618 instructions that
reach the walk, but the per-CPU report walks them 86,557 times, once per
CPU and event hist entry.

Memoize the result on (dso, ip): ip is sym->start plus the offset in its
disasm line, already dso-relative, and the types it yields live in the
dso's type tree, so the key holds a dso reference and every map of that
dso shares the entry.  On a capture of six instances of one program the
peak RSS is 6 MB below a per-map key.  A saved stats delta is replayed
on a hit, so that 'perf report --sort cpu,type' and 'perf annotate
--data-type --type-stat' come out byte-identical to the uncached build
on the multi-process captures, the kernel-only i7 capture and the redis
one.

The key carries a kind byte so the two meanings of an entry cannot
collide: INSN entries at the instruction start, which the inner resolver
and the TUI print path look up, and SAMPLE entries at the sample ip,
which the early lookup replays before reloading DWARF or scanning the
disassembly.  A SAMPLE entry is always final, so a fused sample caches
the verdict it got from the previous line and its repeats skip the scan
too; the inner path never looks up a SAMPLE entry, so that verdict cannot
leak onto the TUI line of the instruction that carried it.  On the redis
capture - userspace and kernel samples, perf mem record on i7 - the
per-CPU data type report goes from 20.0s to 7.2s and --sort type from
4.8s to 4.0s.  The data type profiling tests pass with and without
REFCNT_CHECKING=1.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
The repeat counts were measured with a temporary hashmap at the DWARF
walk entry on the uncached parent, and are visible per lookup in the
debug mode of patch 5.  The captures: perf.data.i7 (3.9M samples,
kernel) and perf.data.i7-us (560k, redis+kernel), both perf mem, five
events, with their vmlinux; the redis binaries resolve by build id.

  entries  walks  insns  repeats
  redis --sort type        16,738 14,750  9,618  5,132 (35%)
  redis --sort cpu,type    97,149 86,557  9,618 76,939 (89%)
  i7    --sort type        32,446 26,306 19,104  7,202 (27%)
  i7    --sort cpu,type   184,265 148,501 19,104 129,397 (87%)

"entries" is the row count of the same sort with addr in place of type;
"walks" is the entries that reach the DWARF walk (the rest fail earlier
on a missing symbol, debuginfo or disasm line); "insns" is the distinct
instruction key; repeats = walks - insns.  Times: redis 20.0->7.2s and
4.8->4.0s, i7 26.9->9.8s and 7.9->6.9s, reports byte-identical to the
uncached build.

The key carries a kind byte: INSN at the instruction start (inner
resolver and TUI), SAMPLE at the sample ip (early lookup).  A fused
sample's repeat is now an early SAMPLE replay instead of a retry, e.g.
the sk_buff member at 0x1805828 reached from sample ip 0x180582c:

  dtype-cache: sample MISS event=cpu_atom/mem-stores/P cpu=16 comm=io_thd_2 key=[kernel.kallsyms]:0x180582c sample=0x180582c
  dtype-cache: insn HIT  event=cpu_atom/mem-stores/P cpu=16 comm=io_thd_2 key=[kernel.kallsyms]:0x1805828 sample=0x180582c -> MEM struct sk_buff +0x36
  dtype-cache: sample HIT  event=cpu_core/mem-stores/P cpu=0 comm=redis-benchmark key=[kernel.kallsyms]:0x180582c sample=0x180582c -> MEM struct sk_buff +0x36

The last line is the repeat: no DWARF reload, no disasm scan.  Peak RSS
on the redis capture is 2.07 GB cached against 2.20 GB uncached.
 tools/perf/util/annotate.c | 377 +++++++++++++++++++++++++++++++++++--
 tools/perf/util/annotate.h |   1 +
 tools/perf/util/session.c  |   1 +
 3 files changed, 367 insertions(+), 12 deletions(-)

diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
index 60ce28971484bfc3..423587a4cd995c0c 100644
--- a/tools/perf/util/annotate.c
+++ b/tools/perf/util/annotate.c
@@ -938,6 +938,265 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
 			    const struct arch *arch, struct debuginfo *dbg,
 			    struct disasm_line *dl, int *type_offset);
 
+#define FOREACH_ANNOTATED_DATA_STAT_FIELD(f)	\
+	f(total)				\
+	f(no_sym)				\
+	f(no_insn)				\
+	f(no_insn_ops)				\
+	f(no_mem_ops)				\
+	f(no_reg)				\
+	f(no_dbginfo)				\
+	f(no_cuinfo)				\
+	f(no_var)				\
+	f(no_typeinfo)				\
+	f(invalid_size)				\
+	f(bad_offset)				\
+	f(insn_track)
+
+/*
+ * The data-type cache replays these stats on a hit: if you add a field,
+ * add it to FOREACH_ANNOTATED_DATA_STAT_FIELD and bump the count here.
+ */
+static_assert(sizeof(struct annotated_data_stat) == 13 * sizeof(int),
+	      "update FOREACH_ANNOTATED_DATA_STAT_FIELD");
+
+#define DATA_STAT_SUB(field) delta->field = ann_data_stat.field - before->field;
+#define DATA_STAT_ADD(field) ann_data_stat.field += delta->field;
+
+static void annotated_data_stat__delta(struct annotated_data_stat *delta,
+				       const struct annotated_data_stat *before)
+{
+	FOREACH_ANNOTATED_DATA_STAT_FIELD(DATA_STAT_SUB)
+}
+
+static void annotated_data_stat__add(const struct annotated_data_stat *delta)
+{
+	FOREACH_ANNOTATED_DATA_STAT_FIELD(DATA_STAT_ADD)
+}
+
+#undef DATA_STAT_SUB
+#undef DATA_STAT_ADD
+
+/*
+ * The data-type resolution is a function of the instruction, not of the
+ * sample: the operand address comes from the PC-relative displacement or
+ * the per-cpu GS offset, and the whole DWARF walk keys on the code
+ * address.  Sample streams hit the same few thousand instructions
+ * millions of times, so memoize the walk per (dso, ip) and replay only
+ * the per-entry accounting.  The key holds a dso reference because the
+ * cached type lives in the dso's type tree, which dso__delete() frees.
+ * The di_cache above already assumes single-threaded processing; so does
+ * this.
+ */
+enum dtype_replay {
+	DTYPE_REPLAY_NONE,	/* not filled, do not cache */
+	DTYPE_REPLAY_NO_OPS,	/* operands unparsable */
+	DTYPE_REPLAY_STACKOP,	/* push/pop: the stack-op marker */
+	DTYPE_REPLAY_ADDRGEN,	/* lea-like, never a data access */
+	DTYPE_REPLAY_CANARY,
+	DTYPE_REPLAY_MEM,	/* resolved member (type may still be NULL) */
+	DTYPE_REPLAY_NOMEM,	/* no memory operand: caller may retry fused */
+	DTYPE_REPLAY_NOMEM_FINAL,	/* no memory operand, retry exhausted: final */
+};
+
+/*
+ * Two kinds of entry share the table but never collide.  INSN entries are
+ * keyed by the instruction start and hold that instruction's verdict;
+ * they are what the inner resolver and the TUI print path look up.
+ * SAMPLE entries are keyed by the sample ip and hold the final verdict
+ * for that sample - including a fused sample whose type came from the
+ * previous line - so the early lookup replays it without reloading DWARF
+ * or scanning the disassembly.  The inner path never looks up a SAMPLE
+ * entry, so a fused sample's type cannot leak onto the TUI line of the
+ * instruction that carried it.
+ */
+enum dtype_cache_kind {
+	DTYPE_CACHE_INSN,
+	DTYPE_CACHE_SAMPLE,
+};
+
+struct dtype_cache_key {
+	struct dso	*dso;		/* held: it owns the cached type */
+	u64		ip;		/* instruction start (INSN) or sample ip (SAMPLE) */
+	u8		kind;
+};
+
+struct dtype_cache {
+	struct dtype_cache_key key;	/* hashmap key: keep first */
+	enum dtype_replay	replay;
+	int			type_offset;
+	struct annotated_data_type *type;
+	struct annotated_item_stat *istat;
+	struct annotated_data_stat stat_delta;
+};
+
+static size_t dtype_cache__hash(long _key, void *ctx __maybe_unused)
+{
+	const struct dtype_cache_key *key = (const void *)_key;
+	void *dso = key->dso ? RC_CHK_ACCESS(key->dso) : NULL;
+	u64 h;
+
+	/*
+	 * Multiply each part by a different odd constant so their bits
+	 * don't cancel; hash_bits() then picks the top bits.
+	 */
+	h = (u64)(uintptr_t)dso * 0x9E3779B97F4A7C15ULL;
+	h ^= key->ip * 0xC2B2AE3D27D4EB4FULL;
+	h ^= (u64)key->kind * 0xA0761D6478BD642FULL;
+	return h;
+}
+
+static bool dtype_cache__equal(long _key1, long _key2, void *ctx __maybe_unused)
+{
+	const struct dtype_cache_key *k1 = (const void *)_key1;
+	const struct dtype_cache_key *k2 = (const void *)_key2;
+
+	return RC_CHK_EQUAL(k1->dso, k2->dso) && k1->ip == k2->ip &&
+	       k1->kind == k2->kind;
+}
+
+static struct hashmap dtype_cache = {
+	.hash_fn  = dtype_cache__hash,
+	.equal_fn = dtype_cache__equal,
+};
+
+/* Utilization counters, summarized by --debug dtype-cache at session end. */
+static struct {
+	u64 lookups;
+	u64 hits;
+	u64 misses;
+	u64 replays;
+	u64 insn_entries;
+	u64 sample_entries;
+} dtype_cache_stat;
+
+static struct dtype_cache *dtype_cache__find(struct dso *dso, u64 ip,
+					     enum dtype_cache_kind kind)
+{
+	struct dtype_cache_key key = {
+		.dso = dso,
+		.ip = ip,
+		.kind = kind,
+	};
+	struct dtype_cache *dc = NULL;
+
+	if (debug_type_profile)
+		return NULL;
+
+	hashmap__find(&dtype_cache, &key, &dc);
+	dtype_cache_stat.lookups++;
+	if (dc)
+		dtype_cache_stat.hits++;
+	else
+		dtype_cache_stat.misses++;
+	return dc;
+}
+
+static void dtype_cache__add(struct dso *dso, u64 ip,
+			     enum dtype_cache_kind kind,
+			     const struct dtype_cache *fill)
+{
+	struct dtype_cache *dc;
+
+	if (fill->replay == DTYPE_REPLAY_NONE || debug_type_profile)
+		return;
+
+	dc = zalloc(sizeof(*dc));
+	if (dc == NULL)
+		return;
+
+	dc->key.dso = dso__get(dso);
+	if (dc->key.dso == NULL) {
+		free(dc);
+		return;
+	}
+	dc->key.ip = ip;
+	dc->key.kind = kind;
+	dc->replay = fill->replay;
+	dc->type = fill->type;
+	dc->istat = fill->istat;
+	dc->stat_delta = fill->stat_delta;
+	dc->type_offset = fill->type_offset;
+
+	if (hashmap__add(&dtype_cache, &dc->key, dc) < 0) {
+		dso__put(dc->key.dso);
+		free(dc);
+		return;
+	}
+
+	if (kind == DTYPE_CACHE_INSN)
+		dtype_cache_stat.insn_entries++;
+	else
+		dtype_cache_stat.sample_entries++;
+}
+
+void dtype_cache__delete(void)
+{
+	struct hashmap_entry *cur, *tmp;
+	struct dtype_cache *dc;
+	size_t bkt;
+
+	hashmap__for_each_entry_safe(&dtype_cache, cur, tmp, bkt) {
+		dc = cur->pvalue;
+		dso__put(dc->key.dso);
+		free(dc);
+	}
+	hashmap__clear(&dtype_cache);
+}
+
+/*
+ * Replay a cached resolution: add the stats the live walk bumped for this
+ * instruction and emit the same verdict.
+ */
+static struct annotated_data_type *
+dtype_cache__replay(struct dtype_cache *dc, struct hist_entry *he, int *type_offset)
+{
+	dtype_cache_stat.replays++;
+	annotated_data_stat__add(&dc->stat_delta);
+
+	switch (dc->replay) {
+	case DTYPE_REPLAY_NONE:		/* not reachable: not cached */
+	case DTYPE_REPLAY_NOMEM:	/* caller retries a fused instruction */
+		return NULL;
+	case DTYPE_REPLAY_NOMEM_FINAL:
+		if (dc->istat)
+			dc->istat->bad++;
+		return NULL;
+	case DTYPE_REPLAY_NO_OPS:
+		dc->istat->bad++;
+		return NO_TYPE;
+	case DTYPE_REPLAY_STACKOP:
+		dc->istat->good++;
+		*type_offset = 0;
+		return &stackop_type;
+	case DTYPE_REPLAY_ADDRGEN:
+		dc->istat->bad++;
+		return NO_TYPE;
+	case DTYPE_REPLAY_CANARY:
+		dc->istat->good++;
+		*type_offset = 0;
+		return &canary_type;
+	case DTYPE_REPLAY_MEM:
+		if (dc->type)
+			dc->istat->good++;
+		else
+			dc->istat->bad++;
+
+		if (symbol_conf.annotate_data_sample) {
+			struct evsel *evsel = hists_to_evsel(he->hists);
+
+			annotated_data_type__update_samples(dc->type, evsel,
+							    dc->type_offset,
+							    he->stat.nr_events,
+							    he->stat.period);
+		}
+		*type_offset = dc->type_offset;
+		return dc->type ?: NO_TYPE;
+	default:
+		return NULL;
+	}
+}
+
 static bool needs_type_info(struct annotated_data_type *data_type)
 {
 	if (data_type == NULL || data_type == NO_TYPE)
@@ -3018,8 +3277,13 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
 {
 	struct annotated_insn_loc loc;
 	struct annotated_op_loc *op_loc;
-	struct annotated_data_type *mem_type;
+	struct annotated_data_type *mem_type = NULL, *ret;
 	struct annotated_item_stat *istat;
+	struct dtype_cache fill = { .replay = DTYPE_REPLAY_NONE };
+	struct dtype_cache *dc;
+	struct annotated_data_stat before;
+	struct dso *dso;
+	u64 insn_ip;
 	int i;
 
 	if (ms->map == NULL || ms->sym == NULL) {
@@ -3035,28 +3299,44 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
 	if (ins__is_lock(&dl->ins) && *dl->ops.raw == '\0')
 		return NULL;
 
+	dso = map__dso(ms->map);
+	insn_ip = ms->sym->start + dl->al.offset;
+
+	dc = dtype_cache__find(dso, insn_ip, DTYPE_CACHE_INSN);
+	if (dc)
+		return dtype_cache__replay(dc, he, type_offset);
+
+	before = ann_data_stat;
+
 	istat = annotate_data_stat(&ann_insn_stat, dl->ins.name);
 	if (istat == NULL) {
 		ann_data_stat.no_insn++;
-		return NO_TYPE;
+		goto out_none_type;
 	}
 
 	if (annotate_get_insn_location(arch, dl, &loc) < 0) {
 		ann_data_stat.no_insn_ops++;
 		istat->bad++;
-		return NO_TYPE;
+		fill.replay = DTYPE_REPLAY_NO_OPS;
+		fill.istat = istat;
+		goto out_none_type;
 	}
 
 	if (is_stack_operation(arch, dl)) {
 		istat->good++;
 		*type_offset = 0;
-		return &stackop_type;
+		fill.replay = DTYPE_REPLAY_STACKOP;
+		fill.istat = istat;
+		mem_type = &stackop_type;
+		goto out_cached;
 	}
 
 	if (is_address_gen_insn(arch, dl)) {
 		istat->bad++;
 		ann_data_stat.no_mem_ops++;
-		return NO_TYPE;
+		fill.replay = DTYPE_REPLAY_ADDRGEN;
+		fill.istat = istat;
+		goto out_none_type;
 	}
 
 	for_each_insn_op_loc(&loc, i, op_loc) {
@@ -3092,7 +3372,10 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
 		if (mem_type == NULL && is_stack_canary(arch, op_loc)) {
 			istat->good++;
 			*type_offset = 0;
-			return &canary_type;
+			fill.replay = DTYPE_REPLAY_CANARY;
+			fill.istat = istat;
+			mem_type = &canary_type;
+			goto out_cached;
 		}
 
 		if (mem_type)
@@ -3109,11 +3392,24 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
 							    he->stat.period);
 		}
 		*type_offset = dloc.type_offset;
-		return mem_type ?: NO_TYPE;
-	}
-
-	/* retry with a fused instruction */
-	return NULL;
+		fill.replay = DTYPE_REPLAY_MEM;
+		fill.istat = istat;
+		fill.type_offset = dloc.type_offset;
+		goto out_cached;
+	}
+
+	fill.replay = DTYPE_REPLAY_NOMEM;
+	ret = NULL;
+	goto out_add;
+
+out_cached:
+	fill.type = mem_type;
+out_none_type:
+	ret = mem_type ?: NO_TYPE;
+out_add:
+	annotated_data_stat__delta(&fill.stat_delta, &before);
+	dtype_cache__add(dso, insn_ip, DTYPE_CACHE_INSN, &fill);
+	return ret;
 }
 
 /**
@@ -3133,6 +3429,9 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 	struct disasm_line *dl;
 	struct annotated_data_type *mem_type;
 	struct annotated_item_stat *istat;
+	struct dtype_cache *dc;
+	struct dso *dso;
+	struct annotated_data_stat before;
 	u64 ip = he->ip;
 
 	ann_data_stat.total++;
@@ -3155,6 +3454,21 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 	 */
 	assert(perf_singlethreaded);
 
+	dso = map__dso(ms->map);
+
+	/*
+	 * A SAMPLE verdict needs neither debuginfo nor the disasm line, so
+	 * replay before reloading DWARF or scanning.  SAMPLE entries are
+	 * always final (a retry-pending NOMEM lives only in the INSN table),
+	 * so every hit replays, NOMEM_FINAL included: its stat_delta carries
+	 * the no_mem_ops the tail bumped and replay() adds the istat->bad.
+	 */
+	dc = dtype_cache__find(dso, ip, DTYPE_CACHE_SAMPLE);
+	if (dc) {
+		mem_type = dtype_cache__replay(dc, he, &he->mem_type_off);
+		return mem_type == NO_TYPE ? NULL : mem_type;
+	}
+
 	if (map__dso(ms->map) != di_cache.dso) {
 		dso__put(di_cache.dso);
 		di_cache.dso = dso__get(map__dso(ms->map));
@@ -3183,12 +3497,40 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 		ann_data_stat.no_insn++;
 		return NULL;
 	}
+	before = ann_data_stat;
 
 retry:
 	mem_type = __hist_entry__get_data_type(he, ms, arch, di_cache.dbg, dl,
 					       &he->mem_type_off);
-	if (mem_type)
+	if (mem_type) {
+		/*
+		 * Install a SAMPLE verdict at the sample ip so repeats take
+		 * the early path, including a fused sample whose type came
+		 * from the previous line.  Copy the resolved instruction's
+		 * INSN verdict, but replay the stats of the whole resolution
+		 * (the fused retry's intermediate line included).  The INSN
+		 * entries stay for the inner and TUI callers.
+		 */
+		u64 resolved_ip = ms->sym->start + dl->al.offset;
+		struct dtype_cache_key key = { .dso = dso, .ip = resolved_ip,
+					       .kind = DTYPE_CACHE_INSN };
+		struct dtype_cache sample_fill;
+
+		/*
+		 * The inner call just inserted or replayed this INSN entry,
+		 * so peek without counting a lookup: it always hits, and
+		 * counting it would score every cold resolution a miss plus
+		 * a hit and overstate the hit rate.
+		 */
+		dc = NULL;
+		hashmap__find(&dtype_cache, &key, &dc);
+		if (dc) {
+			sample_fill = *dc;
+			annotated_data_stat__delta(&sample_fill.stat_delta, &before);
+			dtype_cache__add(dso, ip, DTYPE_CACHE_SAMPLE, &sample_fill);
+		}
 		return mem_type == NO_TYPE ? NULL : mem_type;
+	}
 
 	/*
 	 * Some instructions can be fused and the actual memory access came
@@ -3211,6 +3553,17 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 	istat = annotate_data_stat(&ann_insn_stat, dl->ins.name);
 	if (istat)
 		istat->bad++;
+
+	/* Final no-memory verdict for the sample ip: replayable early. */
+	{
+		struct dtype_cache fill = {
+			.replay = DTYPE_REPLAY_NOMEM_FINAL,
+			.istat = istat,
+		};
+
+		annotated_data_stat__delta(&fill.stat_delta, &before);
+		dtype_cache__add(dso, ip, DTYPE_CACHE_SAMPLE, &fill);
+	}
 	return NULL;
 }
 
diff --git a/tools/perf/util/annotate.h b/tools/perf/util/annotate.h
index 5a0dbd3dbb1534a5..bab7f88c350c673e 100644
--- a/tools/perf/util/annotate.h
+++ b/tools/perf/util/annotate.h
@@ -680,6 +680,7 @@ int annotate_get_basic_blocks(struct symbol *sym, s64 src, s64 dst,
 			      struct list_head *head);
 
 void debuginfo_cache__delete(void);
+void dtype_cache__delete(void);
 
 int annotation_br_cntr_entry(char **str, int br_cntr_nr, u64 *br_cntr,
 			     int num_aggr, struct evsel *evsel);
diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
index 4d9450ef5df8e9ce..62f75541e75966e9 100644
--- a/tools/perf/util/session.c
+++ b/tools/perf/util/session.c
@@ -265,6 +265,7 @@ void perf_session__delete(struct perf_session *session)
 	auxtrace__free(session);
 	auxtrace_index__free(&session->auxtrace_index);
 	debuginfo_cache__delete();
+	dtype_cache__delete();
 	perf_session__destroy_kernel_maps(session);
 	perf_decomp__release_events(session->decomp_data.decomp);
 	perf_env__exit(&session->header.env);
-- 
2.56.0

