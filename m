Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703675;
	b=NACb3omiBHvwMCd0nmeaYcxbNnpyn1WfxbLN3Oq7Z/QvLj5Id/dW+oymzW7DLhG15URy
	 rPasB65CJOeebWUno4I06fLDhZEQdLNCtc57n/YZdw+ANlfLF/1aNMUOfFD2BFIwuHyt+
	 NyY5OZdAQRztIvpgkZli0XL1ToUdNjoKedWEU5vJyoTTpyS857WaI8oUdUsb+WlGg4FMC
	 ywFE4AomLRlCPtdOuJoWhfoTsqczjrljLYClmGJYk0CLyvAyBfXZUlVyJ6e5mzlBqnbm2
	 tducuHAFpfl+yLNE2acQVMz1FFMsaZLLoVL5CumwTpvxvaX16rSBImrcwJwk7qw5Fjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/eqVU1sz0/G6Yy5ZENSh6OB1cntaaRbEj9KJRjjrywA=;
	b=TQbZj4xfSViUO+/hzjdglTHCtaDQqs9zxxgWlHRtc3rO/o6j4iTMsExGZqZ52dgNRDhr
	 q2fKbF3lmqH6gKfCPCtMfMxVOFXd2p/b5GHT1X2JUwAFHXWB0SbspnJex+2dTJFThvLSc
	 U5uWpW2oCF5zQ69LqIqI7JZOb16vCoux7Ol6d4P9Cf5hHleVLQOT/r+NQ+JK4ZmMmCCKP
	 vok/FbbDVMrI1vGugVkQNko8+JI8LvkjHFyGSg4O/JKXjNfJHPB7BuqUrV3xUY/icwh0O
	 Op/12b1oouYbKviRYe3aamMJimUaFjV/nt2HEUrHHkVv0cxeCaGQO0KIdk/Yz524bug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ltgi48/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510D7606A32D;
	Tue,  8 Dec 2026 04:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ltgi48/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C1C91F0092B;
	Tue,  8 Dec 2026 04:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703674;
	bh=/eqVU1sz0/G6Yy5ZENSh6OB1cntaaRbEj9KJRjjrywA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ltgi48/M7aSuLeWZLlEdtviMRElNV3WQ4VrU1hX5gzA24DiZI/W1D9Jm2Orh8pP4R
	 2dFozIkt7yQgX3WlXxiXcx++57M99AhWRNjdxtCenuYiQHmHc2Ogyes3hBRK0I6qKO
	 CdtKzyderlYO2d6wz7dK4sKHmml87ko16ylBkR07+cvLGuYQ77pLbdu/+U5GVgRo2U
	 YNj+ImW0sDa/9QgZtYsCkwDXrueO8oLWNdL2WyCWU03oArDqHjEX3/TGwe1Wn0SCFl
	 yBCyWR51Z7gcK88N4pMYC+xQcNvhmpc9h3tihXXYhc3CcBwZ80H8gntr3fTFyjdtGF
	 1BcySg//FAizA==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v5 4/4] perf annotate-data: Cache the per-instruction data type resolution
Date: Tue,  8 Dec 2026 01:20:54 -0300
Message-ID: <20261208042054.31225-5-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208042054.31225-1-acme@kernel.org>
References: <20261208042054.31225-1-acme@kernel.org>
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
of the sample: a 560k-sample redis capture touches only 3,700 distinct
instructions across the redis and kernel DSOs, so the walk is redone for
every sample of an instruction.

Memoize the result on (dso, ip): ip is sym->start plus the offset in its
disasm line, already dso-relative, and the types it yields live in the
dso's type tree, so the key holds a dso reference and every map of that
dso shares the entry.  On a capture of six instances of one program that
is a fifth of the keys a per-process key needs, with the peak RSS 6 MB
below it.  A saved stats delta is replayed on a hit, so that 'perf
report --sort cpu,type' and 'perf annotate --data-type --type-stat' come
out byte-identical to the uncached build on the multi-process captures,
the kernel-only i7 capture and the redis one.

The lookup runs before the debuginfo reload and the disasm scan, so a
hit skips them; a final no-memory verdict and the lock-prefix alias are
cached at the sample ip so those hits skip them too.  On the redis
capture - userspace and kernel samples, perf mem record on i7 - the
per-CPU data type report goes from 20.0s to 7.2s and --sort type from
4.8s to 4.0s.  The data type profiling tests pass with and without
REFCNT_CHECKING=1.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/util/annotate.c | 337 +++++++++++++++++++++++++++++++++++--
 tools/perf/util/annotate.h |   1 +
 tools/perf/util/session.c  |   1 +
 3 files changed, 327 insertions(+), 12 deletions(-)

diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
index 60ce28971484bfc3..9547452fe795fa1f 100644
--- a/tools/perf/util/annotate.c
+++ b/tools/perf/util/annotate.c
@@ -938,6 +938,244 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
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
+struct dtype_cache_key {
+	struct dso	*dso;		/* held: it owns the cached type */
+	u64		ip;		/* the instruction, in dso space */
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
+	return h;
+}
+
+static bool dtype_cache__equal(long _key1, long _key2, void *ctx __maybe_unused)
+{
+	const struct dtype_cache_key *k1 = (const void *)_key1;
+	const struct dtype_cache_key *k2 = (const void *)_key2;
+
+	return RC_CHK_EQUAL(k1->dso, k2->dso) && k1->ip == k2->ip;
+}
+
+static struct hashmap dtype_cache = {
+	.hash_fn  = dtype_cache__hash,
+	.equal_fn = dtype_cache__equal,
+};
+
+static struct dtype_cache *dtype_cache__find(struct dso *dso, u64 ip)
+{
+	struct dtype_cache_key key = {
+		.dso = dso,
+		.ip = ip,
+	};
+	struct dtype_cache *dc = NULL;
+
+	if (debug_type_profile)
+		return NULL;
+
+	hashmap__find(&dtype_cache, &key, &dc);
+	return dc;
+}
+
+static void dtype_cache__add(struct dso *dso, u64 ip,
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
+	dc->replay = fill->replay;
+	dc->type = fill->type;
+	dc->istat = fill->istat;
+	dc->stat_delta = fill->stat_delta;
+	dc->type_offset = fill->type_offset;
+
+	if (hashmap__add(&dtype_cache, &dc->key, dc) < 0) {
+		dso__put(dc->key.dso);
+		free(dc);
+	}
+}
+
+/*
+ * Store the final verdict for a sample ip, replacing any entry already
+ * there: the inner walk caches a retry-pending NOMEM at the same key.
+ */
+static void dtype_cache__set(struct dso *dso, u64 ip,
+			     const struct dtype_cache *fill)
+{
+	struct dtype_cache_key key = { .dso = dso, .ip = ip };
+	struct dtype_cache *dc = NULL;
+
+	if (fill->replay == DTYPE_REPLAY_NONE || debug_type_profile)
+		return;
+
+	hashmap__find(&dtype_cache, &key, &dc);
+	if (dc) {
+		dc->replay = fill->replay;
+		dc->type = fill->type;
+		dc->istat = fill->istat;
+		dc->stat_delta = fill->stat_delta;
+		dc->type_offset = fill->type_offset;
+		return;
+	}
+
+	dtype_cache__add(dso, ip, fill);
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
+	annotated_data_stat__add(&dc->stat_delta);
+
+	switch (dc->replay) {
+	case DTYPE_REPLAY_NONE:		/* not reachable: not cached */
+	case DTYPE_REPLAY_NOMEM:	/* caller retries a fused instruction */
+		return NULL;
+	case DTYPE_REPLAY_NOMEM_FINAL:	/* final; the sample path adds the accounting */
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
@@ -3018,8 +3256,11 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
 {
 	struct annotated_insn_loc loc;
 	struct annotated_op_loc *op_loc;
-	struct annotated_data_type *mem_type;
+	struct annotated_data_type *mem_type = NULL, *ret;
 	struct annotated_item_stat *istat;
+	struct dtype_cache fill = { .replay = DTYPE_REPLAY_NONE };
+	struct dtype_cache *dc;
+	struct annotated_data_stat before;
 	int i;
 
 	if (ms->map == NULL || ms->sym == NULL) {
@@ -3035,28 +3276,41 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
 	if (ins__is_lock(&dl->ins) && *dl->ops.raw == '\0')
 		return NULL;
 
+	dc = dtype_cache__find(map__dso(ms->map), ms->sym->start + dl->al.offset);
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
@@ -3092,7 +3346,10 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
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
@@ -3109,11 +3366,24 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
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
+	dtype_cache__add(map__dso(ms->map), ms->sym->start + dl->al.offset, &fill);
+	return ret;
 }
 
 /**
@@ -3133,7 +3403,9 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 	struct disasm_line *dl;
 	struct annotated_data_type *mem_type;
 	struct annotated_item_stat *istat;
+	struct dtype_cache *dc;
 	u64 ip = he->ip;
+	u64 insn_ip;
 
 	ann_data_stat.total++;
 
@@ -3155,6 +3427,24 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 	 */
 	assert(perf_singlethreaded);
 
+	/*
+	 * A cached verdict needs neither debuginfo nor the disasm line, so
+	 * replay before reloading DWARF or scanning.  A retry-pending NOMEM
+	 * verdict is left to the fused-instruction retry below; a final
+	 * NOMEM_FINAL one replays with the accounting the tail would add.
+	 */
+	dc = dtype_cache__find(map__dso(ms->map), ip);
+	if (dc && dc->replay != DTYPE_REPLAY_NOMEM) {
+		if (dc->replay == DTYPE_REPLAY_NOMEM_FINAL) {
+			ann_data_stat.no_mem_ops++;
+			if (dc->istat)
+				dc->istat->bad++;
+			return NULL;
+		}
+		mem_type = dtype_cache__replay(dc, he, &he->mem_type_off);
+		return mem_type == NO_TYPE ? NULL : mem_type;
+	}
+
 	if (map__dso(ms->map) != di_cache.dso) {
 		dso__put(di_cache.dso);
 		di_cache.dso = dso__get(map__dso(ms->map));
@@ -3183,12 +3473,25 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 		ann_data_stat.no_insn++;
 		return NULL;
 	}
+	insn_ip = ms->sym->start + dl->al.offset;
 
 retry:
 	mem_type = __hist_entry__get_data_type(he, ms, arch, di_cache.dbg, dl,
 					       &he->mem_type_off);
-	if (mem_type)
+	if (mem_type) {
+		/*
+		 * A lock prefix resolves to the next line; alias the verdict
+		 * to the sample ip so repeats take the early path.  The fused
+		 * retry keeps insn_ip == ip, so it is not aliased.
+		 */
+		if (insn_ip != ip) {
+			dc = dtype_cache__find(map__dso(ms->map),
+					       ms->sym->start + dl->al.offset);
+			if (dc)
+				dtype_cache__set(map__dso(ms->map), ip, dc);
+		}
 		return mem_type == NO_TYPE ? NULL : mem_type;
+	}
 
 	/*
 	 * Some instructions can be fused and the actual memory access came
@@ -3211,6 +3514,16 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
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
+		dtype_cache__set(map__dso(ms->map), ip, &fill);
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

