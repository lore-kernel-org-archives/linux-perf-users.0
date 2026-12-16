Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400450;
	b=WADTFk0sU+CZkmj9llrCHXlEp91DM+ri8yQZmhc8JXL1DTzW3qTcprucJQ/5WnrDQ1YV
	 GkCBwRcK2MvEiQEMAq3qgMaejNoTm3DTEZpYiSNxdUecR4QF1irQIRbs9eK0JulGLuaVx
	 uzozB6azshxiwbPHVD9JbEJa4FCmR4oXMxc/vwe04+ynbQO9sVj+zAonf0jkPzqDbPzUo
	 7Zfrux5Sv/pS5PF5/fTdOYwd5u+2PCQ1Ig7Tk855Dw6RZrrq/28yC5Pbv4rh6Ha7znC/l
	 odlmx0KQt5QDCVEgeUKBsPkBbw8l3+S6fT/GEYTxsOG8ZLcarhFIHK/WmNNXo2bORcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=qtXH+iT2FvA/OFT6THD+wAqFFIly0u5RIhiX2lY1EJE=;
	b=5d+Zcaa9w1BX19mCbkAOdscntltZcPSUqLdCYr249ljzvnTtcxwJdViz/qe1kZJb3MmU
	 Hagq50C2BJa+KsgZXfxHAmw2mXXvSRYmZNYedFfDud5geTxtzlnw1MuAAuA742tKr4pnH
	 czbKJ02eossjXNbfd77HXnGcCXfCo8zfblzIce6DNeWk9Je+CJD2bxDyaoQe4yPC8Y01v
	 pLf75obJzMqDfjWrmQFBXQMEw4LAwbs64EEcc5CvHlLAAyrOI/ZXiz+OQlbttgGm4x8W0
	 mGed8gTyUQ7eqP5u6uRuBCb7McOLepPNIVMmuWMZAmuh3MKx6js3A4fGl/OUOZ+GvKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FYENzjmA;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC40606A322
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC40606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FYENzjmA
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71fbd0db145so582176eaf.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400449; x=1798005249; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtXH+iT2FvA/OFT6THD+wAqFFIly0u5RIhiX2lY1EJE=;
        b=FYENzjmADJg/V7YEQMFIQP7SY9emxfdnCuDTRutaVj9OWiWEgV60dj9SnyH13NS++Z
         2RYPVy6GNM1Kduwso/l29hgo5yCzoqh2iXc1bLdEz+IrAfgR/E4aSA1cNcgVxpSK3SAD
         eZDVtcW8BP5UVpq9K+/c7cvAk+kME2t9L5dACkGEYafgJhXtZKJKl4vc2Vc2OiU6eGr/
         49A1e9BrRoVYw/D9jqk81u+vmkwXnm9bUae0H312pA/H2l6w7DGTJoZW2bHz06GoMKX3
         lE0kE9WPPX2yG0f84uxIeOD9T3FIsVshWebeRhrlDM8LND/Wb06l/bxZo413TkBWHUY+
         BxaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400449; x=1798005249;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qtXH+iT2FvA/OFT6THD+wAqFFIly0u5RIhiX2lY1EJE=;
        b=Y+nZGnJ06WIQ4ng5pUdate/f/tXrni/quSYUg5d0ThoF7TEk6owNPBy05gll/Qx2eG
         +IsJ/afrID8H1cbKlbxLcD7GtwwUnqV0vARxcoBLFFrcgHyE6vuYnJ42huI8Xibhb1Cq
         /xFKvsLydAZj8j2Ows5a6hxzZiaNihDa6NP6dPr0tW9xel2VhscBnfH9Nay+GQEI9rMh
         CAtmjUs4p6D5WYcPmcuo8kJNSXZhYq35Cq6Nrlqy5r1MWe8FMpUcr1pG3KjEfi/zlObt
         Jwjbw0HOAG6jrKp0AfO2Rjo3mEmekpsQWk8yqLHqrJ/XstbP/OCpAL7duAZ5cOcDbJCZ
         rE4g==
X-Gm-Message-State: AB4q+uHGRIInD67+3G10tZGgMAJGuHMevg3l+tR942jhCTv82Am1RhiG
	Rw4KVaH+4SgcOlpzOs3bqRL+9pbQdiJgAPGA3N90PB1KvbTzEOs7Hb3uVOm3OHeRk9X8GO35oLN
	3wI7pb181tA==
X-Received: from jafm14-n1.prod.google.com ([2002:a05:6638:8c4e:10b0:624:44ec:5050])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1895:b0:71a:f390:ae4d
 with SMTP id 006d021491bc7-71f6e6e2d97mr1281541eaf.75.1797400448741; Tue, 15
 Dec 2026 21:54:08 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:08 -0800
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
Message-ID: <20261216055313.281856-20-irogers@google.com>
Subject: [PATCH v14 19/24] perf session: Add dsos, machine, and perf_session shrinking
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add container-level shrinking helpers walking DSOs across a session's
host and guest machines:
- dsos__shrink_batch() / dsos__shrink(): Performs a single O(N) write-
  locked pass calling dso__shrink_defer() and dso__try_evict_defer()
  across all DSOs, compacting survivors in place while preserving
  dsos->sorted (evicted DSOs link intrusively onto batch->evicted with
  no capacity cap, avoiding per-entry memmove() tail shifts), and
  compacts/shrinks the dsos array with hysteresis (shrinking to
  max(cnt * 2, 8) when cnt <= allocated / 4, or freeing when cnt == 0
  and allocated > 0 so prior realloc() failures can recover on later
  passes). If more than DSO_SHRINK_BATCH_HANDLES (16) surviving DSOs
  hold cached debuginfo handles, records a struct dsos_shrink_cursor
  (including a dsos->order_gen generation counter incremented on qsort(),
  compaction, or purge so concurrent reorders/evictions restart cleanly
  from index 0 instead of skipping moved handles) and drains remaining
  handles across read-locked handles-only passes without blocking
  readers.
- machine__shrink(), __machines__shrink() / machines__shrink(), and
  perf_session__shrink(): Shrink host and guest machine DSO
  collections, using down_read_trylock(&machines->lock) for guests,
  preserving per-guest struct dsos_shrink_cursor across drain passes,
  and dropping machines->lock before draining deferred batches so
  neither dsos->lock nor machines->lock is held across blocking
  teardowns. Call malloc_trim(0) unconditionally on glibc (guarded with
  defined(__GLIBC__) && !defined(__UCLIBC__)) after releasing locks to
  return free arena pages to the OS under memory pressure, and report
  whether malloc_trim(0) returned non-zero via __machines__shrink()'s
  optional @trimmed out-parameter. Document the locking preconditions
  and return values on dsos__shrink(), machine__shrink(),
  machines__shrink(), and perf_session__shrink().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dsos.c    | 137 ++++++++++++++++++++++++++++++++++++++
 tools/perf/util/dsos.h    |  33 +++++++++
 tools/perf/util/machine.c | 124 ++++++++++++++++++++++++++++++++++
 tools/perf/util/machine.h |  16 +++++
 tools/perf/util/session.c |   8 +++
 tools/perf/util/session.h |  15 +++++
 6 files changed, 333 insertions(+)

diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
index e095eb59ae7b..4eb4a1691b97 100644
--- a/tools/perf/util/dsos.c
+++ b/tools/perf/util/dsos.c
@@ -5,6 +5,8 @@
 #include "util.h"
 #include "vdso.h"
 #include <errno.h>
+#include <limits.h>
+#include <linux/kernel.h>
 #include <linux/perf_event.h>
 #include <stdlib.h>
 #include <string.h>
@@ -19,6 +21,7 @@ void dsos__init(struct dsos *dsos)
 	dsos->cnt = 0;
 	dsos->allocated = 0;
 	dsos->dsos = NULL;
+	dsos->order_gen = 0;
 	dsos->sorted = true;
 }
 
@@ -36,6 +39,7 @@ static void dsos__purge(struct dsos *dsos)
 	zfree(&dsos->dsos);
 	dsos->cnt = 0;
 	dsos->allocated = 0;
+	dsos->order_gen++;
 	dsos->sorted = true;
 
 	up_write(&dsos->lock);
@@ -174,6 +178,7 @@ static struct dso *__dsos__find_by_longname_id(struct dsos *dsos,
 		qsort(dsos->dsos, dsos->cnt, sizeof(struct dso *),
 		      dsos__cmp_long_name_id_short_name);
 		/* write_locked is true, so dsos->lock is held exclusively. */
+		context_unsafe(dsos->order_gen++);
 		context_unsafe(dsos->sorted = true);
 	}
 
@@ -542,3 +547,135 @@ int dsos__for_each_dso(struct dsos *dsos, int (*cb)(struct dso *dso, void *data)
 	up_read(&dsos->lock);
 	return err;
 }
+
+size_t dsos__shrink_batch(struct dsos *dsos, struct dso_shrink_batch *batch,
+			  struct dsos_shrink_cursor *cursor,
+			  unsigned int *initial_cnt)
+{
+	unsigned int write_idx = 0;
+	unsigned int next_handle_idx = UINT_MAX;
+	size_t freed = 0;
+
+	if (cursor && cursor->handles_only) {
+		unsigned int idx;
+
+		down_read(&dsos->lock);
+		if (initial_cnt)
+			*initial_cnt = dsos->cnt;
+
+		idx = (dsos->order_gen == cursor->order_gen) ? cursor->idx : 0;
+		for (; idx < dsos->cnt; idx++) {
+			if (batch->deferred_full)
+				break;
+
+			freed += dso__shrink_defer(dsos->dsos[idx], batch,
+						   /*dsos_write_locked=*/false);
+			if (batch->deferred_full)
+				break;
+		}
+
+		if (batch->deferred_full) {
+			cursor->idx = idx;
+			cursor->order_gen = dsos->order_gen;
+		} else {
+			cursor->idx = 0;
+			cursor->order_gen = 0;
+			cursor->handles_only = false;
+		}
+		up_read(&dsos->lock);
+		return freed;
+	}
+
+	down_write(&dsos->lock);
+	if (initial_cnt)
+		*initial_cnt = dsos->cnt;
+
+	/*
+	 * Full pass: shrink and evict all eligible DSOs in one O(N) in-place
+	 * compaction while preserving dsos->sorted (evicted DSOs link
+	 * intrusively onto batch->evicted with no capacity cap). If handle
+	 * batching saturates, record the first surviving DSO that still needs
+	 * handle draining for subsequent read-locked handles-only passes.
+	 */
+	for (unsigned int read_idx = 0; read_idx < dsos->cnt; read_idx++) {
+		struct dso *dso = dsos->dsos[read_idx];
+
+		freed += dso__shrink_defer(dso, batch, /*dsos_write_locked=*/true);
+
+		if (dso__try_evict_defer(dso, batch)) {
+			freed++;
+			continue;
+		}
+		dsos->dsos[write_idx++] = dso;
+		if (batch->deferred_full && next_handle_idx == UINT_MAX)
+			next_handle_idx = write_idx - 1;
+	}
+
+	if (write_idx != dsos->cnt)
+		dsos->order_gen++;
+	dsos->cnt = write_idx;
+	if (write_idx == 0) {
+		if (dsos->allocated > 0) {
+			zfree(&dsos->dsos);
+			dsos->allocated = 0;
+			dsos->sorted = true;
+			freed++;
+		}
+	} else if (write_idx <= dsos->allocated / 4) {
+		unsigned int new_alloc = max(write_idx * 2, 8U);
+
+		if (new_alloc < dsos->allocated) {
+			struct dso **shrunk = realloc(dsos->dsos,
+						      new_alloc * sizeof(struct dso *));
+			if (shrunk) {
+				dsos->dsos = shrunk;
+				dsos->allocated = new_alloc;
+				freed++;
+			}
+		}
+	}
+
+	if (batch->deferred_full) {
+		if (next_handle_idx != UINT_MAX && cursor) {
+			cursor->idx = next_handle_idx;
+			cursor->order_gen = dsos->order_gen;
+			cursor->handles_only = true;
+		} else if (next_handle_idx == UINT_MAX) {
+			/*
+			 * All DSOs past handle-batch saturation were evicted;
+			 * their handles will be freed when batch->evicted is
+			 * drained.
+			 */
+			batch->deferred_full = false;
+		}
+	}
+
+	up_write(&dsos->lock);
+	return freed;
+}
+
+size_t dsos__shrink(struct dsos *dsos)
+{
+	struct dso_shrink_batch batch = {};
+	struct dsos_shrink_cursor cursor = {};
+	unsigned int max_passes = 0;
+	unsigned int passes = 0;
+	size_t freed = 0;
+
+	do {
+		unsigned int cnt = 0;
+		bool more;
+
+		freed += dsos__shrink_batch(dsos, &batch, &cursor,
+					    passes == 0 ? &cnt : NULL);
+		if (passes == 0)
+			max_passes = cnt / DSO_SHRINK_BATCH_HANDLES + 3;
+		more = batch.deferred_full;
+		dso_shrink_batch__drain(&batch);
+		passes++;
+		if (!more)
+			break;
+	} while (passes < max_passes);
+
+	return freed;
+}
diff --git a/tools/perf/util/dsos.h b/tools/perf/util/dsos.h
index b3c6a6e9ced5..6761d7346869 100644
--- a/tools/perf/util/dsos.h
+++ b/tools/perf/util/dsos.h
@@ -6,11 +6,13 @@
 #include <stdio.h>
 #include <linux/list.h>
 #include <linux/rbtree.h>
+#include <linux/types.h>
 #include "rwsem.h"
 
 struct build_id;
 struct dso;
 struct dso_id;
+struct dso_shrink_batch;
 struct kmod_path;
 struct machine;
 
@@ -23,6 +25,7 @@ struct dsos {
 	struct dso **dsos __pt_guarded_by(&lock) __guarded_by(&lock);
 	unsigned int cnt __guarded_by(&lock);
 	unsigned int allocated __guarded_by(&lock);
+	u64 order_gen __guarded_by(&lock);
 	bool sorted __guarded_by(&lock);
 };
 
@@ -55,4 +58,34 @@ struct dso *dsos__find_kernel_dso(struct dsos *dsos);
 
 int dsos__for_each_dso(struct dsos *dsos, int (*cb)(struct dso *dso, void *data), void *data);
 
+/*
+ * Tracks progress across batched handle-drain passes in dsos__shrink_batch().
+ * Zero-initialize before the first pass.
+ */
+struct dsos_shrink_cursor {
+	unsigned int	idx;
+	u64		order_gen;
+	bool		handles_only;
+};
+
+/*
+ * Reclaim unreferenced symbols, DSOs, and cached debuginfo from @dsos,
+ * returning the number of heap-backed items reclaimed. Blocking handle
+ * teardowns and evicted DSO deletions are deferred until after dsos->lock is
+ * released. Pass 0 acquires dsos->lock for write, shrinks and evicts all
+ * eligible DSOs in one O(N) in-place compaction (preserving dsos->sorted), and
+ * records @cursor if more than DSO_SHRINK_BATCH_HANDLES surviving DSOs still
+ * hold cached debuginfo handles; subsequent passes acquire dsos->lock for read
+ * and drain remaining handles from @cursor->idx without re-scanning earlier
+ * DSOs.
+ *
+ * Locking: acquires dsos->lock internally (and trylocks dso__lock(),
+ * dso__cache_lock(), and symbols->lock). Callers must not hold dsos->lock,
+ * dso__lock(), dso__cache_lock(), or symbols->lock.
+ */
+size_t dsos__shrink_batch(struct dsos *dsos, struct dso_shrink_batch *batch,
+			  struct dsos_shrink_cursor *cursor,
+			  unsigned int *initial_cnt);
+size_t dsos__shrink(struct dsos *dsos);
+
 #endif /* __PERF_DSOS */
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 1bf1838e3f1b..c695a9a276db 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -2,6 +2,10 @@
 #include <dirent.h>
 #include <errno.h>
 #include <inttypes.h>
+#include <limits.h>
+#if defined(__GLIBC__) && !defined(__UCLIBC__)
+#include <malloc.h>
+#endif
 #include <regex.h>
 #include <stdlib.h>
 #include <string.h>
@@ -3448,3 +3452,123 @@ int machine__hit_all_dsos(struct machine *machine)
 {
 	return dsos__hit_all(&machine->dsos);
 }
+
+size_t machine__shrink(struct machine *machine)
+{
+	size_t freed;
+
+	if (!machine)
+		return 0;
+
+	freed = dsos__shrink(&machine->dsos);
+#if defined(__GLIBC__) && !defined(__UCLIBC__)
+	/*
+	 * Call malloc_trim(0) unconditionally: entering shrink signals memory
+	 * pressure, and trimming already-free arena pages can relieve it even
+	 * when no DSO caches were reclaimed.
+	 */
+	malloc_trim(0);
+#endif
+	return freed;
+}
+
+static struct rb_node *machines__guest_lower_bound(struct machines *machines, pid_t pid)
+	__must_hold_shared(&machines->lock)
+{
+	struct rb_node *nd = machines->guests.rb_root.rb_node;
+	struct rb_node *best = NULL;
+
+	while (nd) {
+		struct machine *pos = rb_entry(nd, struct machine, rb_node);
+
+		if (pos->pid >= pid) {
+			best = nd;
+			nd = nd->rb_left;
+		} else {
+			nd = nd->rb_right;
+		}
+	}
+	return best;
+}
+
+size_t __machines__shrink(struct machines *machines, bool *trimmed)
+{
+	struct dso_shrink_batch batch = {};
+	bool have_resume_pid = false;
+	bool did_trim = false;
+	pid_t resume_pid = 0;
+	struct dsos_shrink_cursor guest_cursor = {};
+	unsigned int guest_passes = 0;
+	unsigned int guest_max_passes = 0;
+	size_t freed;
+
+	if (trimmed)
+		*trimmed = false;
+	if (!machines)
+		return 0;
+
+	freed = dsos__shrink(&machines->host.dsos);
+
+	while (down_read_trylock(&machines->lock)) {
+		struct rb_node *nd;
+		bool need_drain = false;
+
+		nd = have_resume_pid ?
+		     machines__guest_lower_bound(machines, resume_pid) :
+		     rb_first_cached(&machines->guests);
+		for (; nd; nd = rb_next(nd)) {
+			struct machine *pos = rb_entry(nd, struct machine, rb_node);
+			unsigned int cnt = 0;
+
+			if (!have_resume_pid || resume_pid != pos->pid)
+				guest_cursor = (struct dsos_shrink_cursor){};
+
+			freed += dsos__shrink_batch(&pos->dsos, &batch,
+						    &guest_cursor, &cnt);
+			if (batch.deferred_full) {
+				if (guest_passes > 0 && resume_pid == pos->pid) {
+					guest_passes++;
+				} else {
+					have_resume_pid = true;
+					resume_pid = pos->pid;
+					guest_passes = 1;
+					guest_max_passes = cnt / DSO_SHRINK_BATCH_HANDLES + 3;
+				}
+				/* Bound passes per guest against concurrent churn. */
+				if (guest_passes >= guest_max_passes) {
+					guest_cursor = (struct dsos_shrink_cursor){};
+					if (pos->pid == INT_MAX) {
+						need_drain = false;
+						break;
+					}
+					resume_pid = pos->pid + 1;
+					guest_passes = 0;
+				}
+				need_drain = true;
+				break;
+			}
+		}
+		up_read(&machines->lock);
+		dso_shrink_batch__drain(&batch);
+		if (!need_drain)
+			break;
+	}
+
+#if defined(__GLIBC__) && !defined(__UCLIBC__)
+	/*
+	 * Call malloc_trim(0) unconditionally: entering shrink signals memory
+	 * pressure, and trimming already-free arena pages can relieve it even
+	 * when no DSO caches were reclaimed.
+	 */
+	did_trim = malloc_trim(0) != 0;
+#endif
+
+	if (trimmed)
+		*trimmed = did_trim;
+	return freed;
+}
+
+size_t machines__shrink(struct machines *machines)
+{
+	return __machines__shrink(machines, /*trimmed=*/NULL);
+}
diff --git a/tools/perf/util/machine.h b/tools/perf/util/machine.h
index 67d517742fb6..d53f00e8ef11 100644
--- a/tools/perf/util/machine.h
+++ b/tools/perf/util/machine.h
@@ -339,4 +339,20 @@ int machine__resolve(struct machine *machine, struct addr_location *al,
 
 int machine__hit_all_dsos(struct machine *machine);
 
+/*
+ * Reclaim unreferenced symbols, DSOs, and cached debuginfo from @machine (or
+ * across @machines' host and guest machines), returning the number of
+ * heap-backed items reclaimed. On glibc (excluding uClibc), calls
+ * malloc_trim(0) unconditionally since entering shrink indicates memory
+ * pressure.
+ *
+ * Locking: callers must not hold machines->lock for write, dsos->lock,
+ * dso__lock(), dso__cache_lock(), or symbols->lock. machines__shrink()
+ * acquires machines->lock with down_read_trylock() and drops it before
+ * draining deferred DSO/handle teardowns.
+ */
+size_t machine__shrink(struct machine *machine);
+size_t __machines__shrink(struct machines *machines, bool *trimmed);
+size_t machines__shrink(struct machines *machines);
+
 #endif /* __PERF_MACHINE_H */
diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
index 4d9450ef5df8..3af3e1196340 100644
--- a/tools/perf/util/session.c
+++ b/tools/perf/util/session.c
@@ -4271,3 +4271,11 @@ uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags
 	 */
 	return perf_env__e_machine_nocache(env, e_flags);
 }
+
+size_t perf_session__shrink(struct perf_session *session)
+{
+	if (!session)
+		return 0;
+
+	return machines__shrink(&session->machines);
+}
diff --git a/tools/perf/util/session.h b/tools/perf/util/session.h
index 05ea2c1ee8c9..78672a1a2986 100644
--- a/tools/perf/util/session.h
+++ b/tools/perf/util/session.h
@@ -211,4 +211,19 @@ int perf_event__process_finished_round(const struct perf_tool *tool,
 struct perf_env *perf_session__env(struct perf_session *session);
 uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags);
 
+/*
+ * Reclaim unreferenced symbols, DSOs, and cached debuginfo across @session's
+ * host and guest machines.
+ *
+ * Locking: callers must not hold machines->lock for write, dsos->lock,
+ * dso__lock(), dso__cache_lock(), or symbols->lock. Holding those locks can
+ * invert the lock order with dsos__shrink() / dso__named_symbols() when
+ * multithreaded, or re-enter rw_semaphore-protected structures when
+ * single-threaded (where rwsem operations are no-ops). machines__shrink()
+ * acquires machines->lock with down_read_trylock(), so callers already holding
+ * machines->lock for read (e.g. guest machine iteration) do not deadlock under
+ * RWS_ERRORCHECK or writer-preferring rwlocks.
+ */
+size_t perf_session__shrink(struct perf_session *session);
+
 #endif /* __PERF_SESSION_H */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

