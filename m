Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690990;
	b=GkdbZhp1uirdxR+iMrkWcJcXqv7ng9H8KRIph+FP97Va0F4web6vAgp8MBA6ukHwB9go
	 eOworYQrvFgdAf6QXQB9rSfrOa3CYoa1IUifB2u/QZrXTtTTEhFoog1v2pQRyt8iKazh4
	 P+rgd3MZnUiYfxUaxBD8fmVa44ZmtEBozAGEQvqUc10GpEdnBBC/+x7mXt+MXg82YUoMK
	 tB6HWCSRu/b6Bpgzoi2QEWH9dJKS5A58qaXjF0A3LT4kgBaOghS0I54Iu+Xi9eWlrsewJ
	 9npXwFYNBMzFcRsRHeknwLOrnBnqJOpcUmcr/k5D3/8qgVn1OLJK6dHs8UahFNqNJVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mHkqWyh0cVB4U4OptSe0ZTEw4WOUHn17B3eCAKCS9S0=;
	b=jrGQIuBnrHiGkgfDtRtry1s/ViThB0CPSHGPnK+8exsrP+d6XF5Z9g8DO6gnQg52vwMw
	 8unVqpLOt8oJjtxMF6UMfUsC9B2HSRSyZJWsbK0JZEKImQAtBATl9gOhRUFKQIuwZTx8D
	 g7Y6vQpQLr50BMBJbfW+5d3Y+mM1ivneY1y/qh5StWmU2bBqwhqhtScPl5kXLt8AIlXuS
	 CphM3gzdLe8UjVB4IkAGtoved+jHCP0NlAhXsuquRURtG6rZ91Q75ylNb5DME0lgck0fI
	 uyCRxafxfjIMgWIOzSQKuMyqX3xBwXk0fKCIEgV4jEq4ZsB3JpLuKCfBTz1Q3p5ZZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyQSyGog;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC73F606A33E;
	Tue,  8 Dec 2026 00:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyQSyGog
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDE591F00936;
	Tue,  8 Dec 2026 00:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690990;
	bh=mHkqWyh0cVB4U4OptSe0ZTEw4WOUHn17B3eCAKCS9S0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HyQSyGogiyGt1Grt5G9pE/wVW0WXf6Wg3PyA0Zb4rqC7dBxA2nJWJPh78TVvA/kC3
	 jt/vt4psVtPUmLqdJjG620BUYM2/qrlErVOShDrrA3gSY5aAWzI8pwCzibqpeW4H0Y
	 0Ae6GJyU0MHg98Vsla9j7irX2/E86YhmC70Va5sgszfUuj4H3Z3IWEbTQG6WpPxID6
	 LU1Nh92GjPe1MI/BAwqt6oZF9dR3KvwP1k/pRPxoNzSCp9hH0FfQEYr7Km96XW3UNT
	 o/GyAruYAZca2X00UpAguxmqgD3mwFaLdmgw5MHg/6kbaU86UUnMhFCPX0vCarsdvQ
	 wnplWNJcXeR2Q==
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
Subject: [PATCH v4 3/3] perf annotate-data: Cache the per-instruction data type resolution
Date: Mon,  7 Dec 2026 21:49:36 -0300
Message-ID: <20261208004936.13628-4-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208004936.13628-1-acme@kernel.org>
References: <20261208004936.13628-1-acme@kernel.org>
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
of the sample: a per-CPU data type report on a 3.9M-sample capture makes
149,000 such resolutions for 28,500 distinct instructions.

Memoize the result on (dso, ip): ip is sym->start plus the offset in its
disasm line, already dso-relative, and the types it yields live in the
dso's type tree, so the key holds a dso reference and every map of that
dso shares the entry.  On a capture of six instances of one program that
is a fifth of the keys a per-process key needs, with the peak RSS 6 MB
below it.  A saved stats delta is replayed on a hit, so that 'perf
report --sort cpu,type' and 'perf annotate --data-type --type-stat' come
out byte-identical to the uncached build on that capture, on three
others and on the 3.9M-sample one.

The lookup runs before the debuginfo reload and the disasm scan, so a
hit skips them.  On the 3.9M-sample capture, with the vmlinux it was
recorded on, best of three runs: the per-CPU data type report goes from
27.0s to 10.0s and --sort type from 7.9s to 7.0s.  The data type
profiling tests pass with and without REFCNT_CHECKING=1.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/util/annotate.c | 275 +++++++++++++++++++++++++++++++++++--
 tools/perf/util/annotate.h |   1 +
 tools/perf/util/session.c  |   1 +
 3 files changed, 266 insertions(+), 11 deletions(-)

diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
index d3eb5b6afb68e673..233ae0a54a62ed20 100644
--- a/tools/perf/util/annotate.c
+++ b/tools/perf/util/annotate.c
@@ -938,6 +938,215 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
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
@@ -3018,8 +3227,11 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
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
@@ -3027,28 +3239,41 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
 		return NULL;
 	}
 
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
@@ -3084,7 +3309,10 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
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
@@ -3101,11 +3329,24 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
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
@@ -3125,6 +3366,7 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 	struct disasm_line *dl;
 	struct annotated_data_type *mem_type;
 	struct annotated_item_stat *istat;
+	struct dtype_cache *dc;
 	u64 ip = he->ip;
 
 	ann_data_stat.total++;
@@ -3147,6 +3389,17 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 	 */
 	assert(perf_singlethreaded);
 
+	/*
+	 * A cached verdict needs neither debuginfo nor the disasm line, so
+	 * replay before reloading DWARF or scanning.  A NOMEM verdict is
+	 * left to the fused-instruction retry below.
+	 */
+	dc = dtype_cache__find(map__dso(ms->map), ip);
+	if (dc && dc->replay != DTYPE_REPLAY_NOMEM) {
+		mem_type = dtype_cache__replay(dc, he, &he->mem_type_off);
+		return mem_type == NO_TYPE ? NULL : mem_type;
+	}
+
 	if (map__dso(ms->map) != di_cache.dso) {
 		dso__put(di_cache.dso);
 		di_cache.dso = dso__get(map__dso(ms->map));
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

