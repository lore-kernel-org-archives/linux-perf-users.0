Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400440;
	b=mNEgBzj9+adIeuX2REfuocTwFsyi68ruUih2P6ByIegdrpKjd5mIdOs1sx7qHQn9lmp/
	 xW3tK/EeCpxeS6HSW98NWSh0FWKHylW9mtyWsm1Aa+KcFpBx5WjWbTpOcLH44FtR9Zyqe
	 XPQtjnAK1WQIoSn2p6/OCipRbe2aExZbETU+rNQdYojKJCpLBLPJruvC0na45XSAB0Ag5
	 i49V/HMhL+Gtsa/6dtlI2E5f1h5oZupQW+rRdWCceuv+9Ka6Fg9WoYYUa6dUiE6yNWHPG
	 xCxG+gIHTMyqiTFugRcViOYSEtmM0wqHL22HbR6NFp2YQkMETUFvpmE2IggtII21cZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gdWqcDKJ/NY3hMqR5seJnvcWqpNqbwlwSQAyE/VXbf4=;
	b=ybloFMm/sOWL7fMQA1Wjsy0NGF7vYCQViRrOG4RFvRUS07p+Zczx9idJd3Y+mP8zWH2b
	 yAmXuLvx+kz8tWyvPeA5el6gpBWO9oHee3+laUkO5vkDj/xQ23GdTuSdM1GMSxryGWxNF
	 igiSGzYndLsgst+eF/gY5RgXK6PXCwNXcaCXETg4CIB4f2N+ZQuORpEZQUHla6olXShM2
	 NWH2+lU41AuDscoFPZc2hLAl5gmnMkwjszOAFyyT73SELKqoXDy8EqVK2yLOh1SP3r75u
	 Zx2ymQS5RlM3EWbEIyjqqqgB4yY3SPo42mLGidzYJXs+eZwvlDqV9ox/AkNMLCqqEIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c1QZqPf7;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1062E606A326
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1062E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c1QZqPf7
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f5190fso921604c88.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400438; x=1798005238; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gdWqcDKJ/NY3hMqR5seJnvcWqpNqbwlwSQAyE/VXbf4=;
        b=c1QZqPf7SQW/rwYbp6OeBXeCNid+/GilX9JTjbYvPcQLu606Mw+qTridAR/0V6Hgjg
         nzF7yizQgXAP4KsQFgGdsnBDtmqTiSZ0hSIxnQoYoBfcnjSNVooda5Gj8y+tRevG/fNp
         TkhNg8K6XFunHPooijQ+prJ/Ap4P6OkWg9UwXqtOqsB3zj3zua8hpAmMMd8oTqreV7SJ
         Ag0I0wjgCG5y6FE5qoieMbUxeBZSQf/lop8dO1kB5rOMboj1DG9rAVzoNw6X2Glxlynw
         Hcnflx4LSomnoaSzJxLHNy4isxgBMpzkiblscnJmIz3FoHnWjcB8ZaUqsLdZgbE93UZO
         BKsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400438; x=1798005238;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gdWqcDKJ/NY3hMqR5seJnvcWqpNqbwlwSQAyE/VXbf4=;
        b=de8iNYpvkcWG2dZ63FNntCcJ0UbQja6vPBnG75/1TstzLtyRRd4D59mrQ0ea5OZ4zi
         QIEzpvNG8aAz2QO2s5rgZem9LfDCI3SkwlW6GZnETBfhL56rFHE/Bv/prR1WL5WXuJ8I
         d8oYyh5tAAiBme7zqn0a2x1eq0Xt+fvzbStyUiM+taL3WKrGxzuP5nbbidQ6s1W3R0rw
         AeN+6Q9XqO9PpsI8AgMQep8RQvK7RAXSsnODUW1tCALKX2Hlfoda2JquTD06JYqRyYDg
         08l08RDIt1ITvqRzns/ZckQ8JkNN4kEJ0+pm2s7nIL1ALY4NDp4hc6B/0lvbzhibHxF3
         xdbQ==
X-Gm-Message-State: AB4q+uEBkbLjtng1fA1Pan8Z3HWtG7oUWeBHdzyV6N5SCyc3s5dCSbTB
	Zk5+bcorGHS0d7qXA+kAH2MI3gafJXtjEzfro50drWip/TOyJzyxC+h3rS6m2ivD/8xwFOSp7W7
	7yJk6t7y71w==
X-Received: from dlae25.prod.google.com ([2002:a05:701b:2319:b0:1b7:704d:af9f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc44:10b0:1b6:aa23:a352
 with SMTP id a92af1059eb24-1b852b0cdedmr1815135c88.3.1797400437772; Tue, 15
 Dec 2026 21:53:57 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:04 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-16-irogers@google.com>
Subject: [PATCH v14 15/24] perf symbol: Add symbols__shrink() and symbols__try_delete_unannotated()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add non-blocking memory-reclamation helpers for struct symbols along
with down_read_trylock() in util/rwsem and a batched non-blocking
symbols__any_annotated() check in util/annotate:
- symbols__shrink(): Uses down_write_trylock(&symbols->lock) to free the
  secondary name-sorted index (symbols_by_name, rebuilt on demand by
  dso__sort_by_name()) and trim excess over-allocated tail capacity in
  symbols->symbols without touching live symbol entries or blocking on
  contended locks.
- symbols__try_is_empty(): Non-blocking check under
  down_read_trylock(&symbols->lock) returning true only when cnt == 0
  (conservatively false on contention).
- symbols__try_delete_unannotated(): Uses down_write_trylock() and a
  single non-blocking down_read_trylock(annotations_lock()) pass in
  symbols__any_annotated() to verify none of the symbols are annotated,
  runs an optional pre_delete callback (e.g. freeing inlines/srclines)
  while holding symbols->lock, and deletes all symbols via
  symbol__delete_unannotated() without re-acquiring annotations_lock().
  Document the trylock and external-serialization contract in annotate.h
  and symbol.h.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/annotate.c | 22 +++++++++
 tools/perf/util/annotate.h |  7 +++
 tools/perf/util/rwsem.c    | 10 ++++
 tools/perf/util/rwsem.h    |  1 +
 tools/perf/util/symbol.c   | 98 ++++++++++++++++++++++++++++++++++++--
 tools/perf/util/symbol.h   | 23 +++++++++
 6 files changed, 156 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
index 60ce28971484..d25a34c78fbb 100644
--- a/tools/perf/util/annotate.c
+++ b/tools/perf/util/annotate.c
@@ -206,6 +206,28 @@ bool symbol__annotated(const struct symbol *sym)
 	return found;
 }
 
+bool symbols__any_annotated(struct symbol *const *syms, size_t cnt)
+{
+	bool found = false;
+
+	if (!cnt || atomic_load_explicit(&nr_annotations, memory_order_acquire) == 0)
+		return false;
+
+	if (!down_read_trylock(annotations_lock()))
+		return true;
+
+	if (annotations) {
+		for (size_t i = 0; i < cnt; i++) {
+			if (syms[i] && hashmap__find(annotations, (long)syms[i], NULL)) {
+				found = true;
+				break;
+			}
+		}
+	}
+	up_read(annotations_lock());
+	return found;
+}
+
 struct annotation *symbol__annotation(struct symbol *sym)
 {
 	struct annotation *notes = NULL;
diff --git a/tools/perf/util/annotate.h b/tools/perf/util/annotate.h
index 5a0dbd3dbb15..c89dec43a0f9 100644
--- a/tools/perf/util/annotate.h
+++ b/tools/perf/util/annotate.h
@@ -455,6 +455,13 @@ struct sym_hist_entry *
 annotated_source__hist_entry(struct annotated_source *src, const struct evsel *evsel, u64 offset);
 
 bool symbol__annotated(const struct symbol *sym);
+/*
+ * Non-blocking check for whether any symbol in @syms[0..cnt-1] has an entry in
+ * the annotations hashmap. Uses down_read_trylock(annotations_lock()) and
+ * conservatively returns true if the lock is contended. Callers must
+ * externally serialize against concurrent symbol__annotation() calls on @syms.
+ */
+bool symbols__any_annotated(struct symbol *const *syms, size_t cnt);
 struct annotation *symbol__annotation(struct symbol *sym);
 void symbol__annotation_delete(struct symbol *sym);
 
diff --git a/tools/perf/util/rwsem.c b/tools/perf/util/rwsem.c
index ee0af897d135..ae4b285896cc 100644
--- a/tools/perf/util/rwsem.c
+++ b/tools/perf/util/rwsem.c
@@ -37,6 +37,16 @@ int down_read(struct rw_semaphore *sem)
 #endif
 }
 
+bool down_read_trylock(struct rw_semaphore *sem)
+	__no_context_analysis
+{
+#if RWS_ERRORCHECK
+	return mutex_trylock(&sem->mtx);
+#else
+	return perf_singlethreaded ? true : (pthread_rwlock_tryrdlock(&sem->lock) == 0);
+#endif
+}
+
 int up_read(struct rw_semaphore *sem)
 	__no_context_analysis
 {
diff --git a/tools/perf/util/rwsem.h b/tools/perf/util/rwsem.h
index e8b9e2c1f3c8..27532238e4a3 100644
--- a/tools/perf/util/rwsem.h
+++ b/tools/perf/util/rwsem.h
@@ -23,6 +23,7 @@ int init_rwsem(struct rw_semaphore *sem);
 int exit_rwsem(struct rw_semaphore *sem);
 
 int down_read(struct rw_semaphore *sem) __acquires_shared(sem);
+bool down_read_trylock(struct rw_semaphore *sem) __cond_acquires_shared(true, sem);
 int up_read(struct rw_semaphore *sem) __releases_shared(sem);
 
 int down_write(struct rw_semaphore *sem) __acquires(sem);
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index 54394a0a03a2..afe5248d6088 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -267,11 +267,13 @@ void symbols__init(struct symbols *symbols)
 	symbols->allocated = 0;
 }
 
-static void symbols__delete_locked(struct symbols *symbols)
+static void __symbol__delete(struct symbol *sym, bool delete_annotation);
+
+static void symbols__delete_locked(struct symbols *symbols, bool delete_annotations)
 	__must_hold(&symbols->lock)
 {
 	for (unsigned int i = 0; i < symbols->cnt; i++)
-		symbol__delete(symbols->symbols[i]);
+		__symbol__delete(symbols->symbols[i], delete_annotations);
 
 	zfree(&symbols->symbols);
 	zfree(&symbols->symbols_by_name);
@@ -284,7 +286,7 @@ static void symbols__delete_locked(struct symbols *symbols)
 void symbols__delete(struct symbols *symbols)
 {
 	down_write(&symbols->lock);
-	symbols__delete_locked(symbols);
+	symbols__delete_locked(symbols, /*delete_annotations=*/true);
 	up_write(&symbols->lock);
 }
 
@@ -294,6 +296,81 @@ void symbols__exit(struct symbols *symbols)
 	exit_rwsem(&symbols->lock);
 }
 
+bool symbols__try_delete_unannotated(struct symbols *symbols,
+				     void (*pre_delete)(void *ctx), void *ctx)
+{
+	if (!down_write_trylock(&symbols->lock))
+		return false;
+
+	if (symbols__any_annotated(symbols->symbols, symbols->cnt)) {
+		up_write(&symbols->lock);
+		return false;
+	}
+
+	if (pre_delete)
+		pre_delete(ctx);
+
+	symbols__delete_locked(symbols, /*delete_annotations=*/false);
+	up_write(&symbols->lock);
+	return true;
+}
+
+bool symbols__try_is_empty(struct symbols *symbols)
+{
+	bool empty;
+
+	if (!down_read_trylock(&symbols->lock))
+		return false;
+
+	empty = symbols->cnt == 0;
+	up_read(&symbols->lock);
+	return empty;
+}
+
+/*
+ * Reclaim auxiliary memory from @symbols without blocking on @symbols->lock or
+ * freeing live symbol entries (whose lifetimes are owned by the containing
+ * struct dso):
+ * - Free the secondary name-sorted index (@symbols_by_name), which is
+ *   rebuilt on demand by dso__sort_by_name().
+ * - Trim unused over-allocated tail capacity in @symbols->symbols.
+ *
+ * Returns the number of buffers reclaimed/shrunk.
+ */
+size_t symbols__shrink(struct symbols *symbols)
+{
+	size_t freed = 0;
+
+	if (!down_write_trylock(&symbols->lock))
+		return 0;
+
+	if (symbols->symbols_by_name) {
+		zfree(&symbols->symbols_by_name);
+		freed++;
+	}
+
+	if (symbols->cnt == 0) {
+		if (symbols->allocated > 0) {
+			zfree(&symbols->symbols);
+			symbols->sorted_cnt = 0;
+			symbols->sorted_tail_cnt = 0;
+			symbols->allocated = 0;
+			freed++;
+		}
+	} else if (symbols->cnt < symbols->allocated) {
+		struct symbol **shrunk = realloc(symbols->symbols,
+						 symbols->cnt * sizeof(struct symbol *));
+		if (shrunk) {
+			symbols->symbols = shrunk;
+			symbols->allocated = symbols->cnt;
+			freed++;
+		}
+	}
+
+	up_write(&symbols->lock);
+	return freed;
+}
+
 /*
  * Order symbols by start address only, preserving insertion order among
  * symbols sharing the same start address (matching the previous rbtree
@@ -755,17 +832,28 @@ void symbol__set_unknown_name(struct symbol *sym)
 	symbol__set_loaded_name(sym, (char *)unknown_name);
 }
 
-void symbol__delete(struct symbol *sym)
+static void __symbol__delete(struct symbol *sym, bool delete_annotation)
 {
 	if (!sym)
 		return;
 	if (atomic_load_explicit(&sym->flags, memory_order_relaxed) &
 	    SYMBOL_FLAG_NAME_ALLOCATED)
 		free(sym->name);
-	symbol__annotation_delete(sym);
+	if (delete_annotation)
+		symbol__annotation_delete(sym);
 	free(sym);
 }
 
+void symbol__delete(struct symbol *sym)
+{
+	__symbol__delete(sym, /*delete_annotation=*/true);
+}
+
+void symbol__delete_unannotated(struct symbol *sym)
+{
+	__symbol__delete(sym, /*delete_annotation=*/false);
+}
+
 void symbol__set_ignore(struct symbol *sym, bool ignore)
 {
 	if (ignore)
diff --git a/tools/perf/util/symbol.h b/tools/perf/util/symbol.h
index 209acb5fe314..dfed7ae58787 100644
--- a/tools/perf/util/symbol.h
+++ b/tools/perf/util/symbol.h
@@ -163,9 +163,32 @@ struct symbols {
 };
 
 void symbol__delete(struct symbol *sym);
+void symbol__delete_unannotated(struct symbol *sym);
 void symbols__init(struct symbols *symbols);
 void symbols__exit(struct symbols *symbols);
 void symbols__delete(struct symbols *symbols);
+/*
+ * Delete all symbols under @symbols->lock (without blocking if contended) when
+ * none have entries in the annotations hashmap.
+ *
+ * Locking & lifetime:
+ * - Callers must externally guarantee that no borrowed struct symbol pointers
+ *   or concurrent symbol__annotation() calls exist (for example, the owning
+ *   struct dso has refcnt == 1 under write-locked dsos->lock).
+ * - @pre_delete(@ctx), if non-NULL, runs while @symbols->lock is write-held
+ *   and must not re-enter symbols__* helpers or acquire dso__lock() (which
+ *   would invert dso__named_symbols()'s lock order).
+ * - If @symbols->cnt == 0, @pre_delete(@ctx) still runs and true is returned.
+ */
+bool symbols__try_delete_unannotated(struct symbols *symbols,
+				     void (*pre_delete)(void *ctx), void *ctx);
+/*
+ * Non-blocking check for whether @symbols has zero entries. Uses
+ * down_read_trylock(&symbols->lock) and conservatively returns false if the
+ * lock is contended.
+ */
+bool symbols__try_is_empty(struct symbols *symbols);
+size_t symbols__shrink(struct symbols *symbols);
 void symbols__sort_read_lock(struct symbols *symbols) __acquires_shared(&symbols->lock);
 
 /* Pairs with the release in symbol__set_loaded_name(). */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

