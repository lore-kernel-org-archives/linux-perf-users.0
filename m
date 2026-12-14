Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272983;
	b=nitG+y8D3PRGrgqvioq/+cxunJETEo0+OUX2Y+9YXCko7tIxQAiia2rWTlGnnbhQTtXD
	 ZYqu6nTZ6AgxfmK/ELLwCuWKdpes6/x8rGE2OUdRBOmGbfUQ9slL4EvhF0Msq6lCn+gCF
	 Np3mlZDjTT1KqVfsUX5TLe0vuCJ3cHTKDhVLd7WfKwlFCwrUkcf8+PZn5AI767Aw6CUhS
	 bTQhRLzJT3ED016tPOFkQnVw1e7MmZ3Ee1qejb01nxS839faL3i+JE7VEUMAvcmWNVD0d
	 4NoYtaX8dHwslDrIpSLSFVypa0CLZvspZqz7qY1d84BZnEs3RNqD/M+5YLPVOMO6LOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Plk1UzfwWRp/GLgZReWDjrYdsQmPQiMp0l7fZISKmfg=;
	b=hl5HyPvThx/ZJu2vb7cZrJ17B6UsiJ8c5nE+c9Rf45zwnWUZRLfmf0nzOCaLCf9AOeiL
	 ZFLB1COPqI70ubh0YGXFJtUmstUm5XLkKT6HpsX5vCe3r04IRiTNp+Qask13D1rRcmeHd
	 MLLWbvnX7x2JiJTEk02vD0pl0Xh0XHbYYgnkGIqF2kQ5zmqIteCQtgtuSZTO+ibA4f5lr
	 gtdBjmRftNxnL8AbH3NuphSSB4fC0OvUrBhUcPi2nWiuMyvSzZE7NRGhD35ZxP5vBHxMw
	 hW9lLG4YCpbwvHspGT3bPFYKPoX3MVtgObIfyZDQRGozALCdnYp8+wKrCRG9U7uljDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h1i64yvn;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0DE60A2609
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D0DE60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h1i64yvn
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso5241701eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272981; x=1797877781; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Plk1UzfwWRp/GLgZReWDjrYdsQmPQiMp0l7fZISKmfg=;
        b=h1i64yvnFdTGXSz5SHkyhYEe3evmOe0+pvLnsUbuf+Ca3O20DiZqXmDboWwawOMbfr
         w793j8/c/Oi4pE6gg0NN/lByriD2W1O71osu631xkWXUwcUKME6S/16LmHmcxH/mLCzD
         X6llYTFWkgmu2z2N66PKSOWcb5FZAMFtMF64F46sXxxoSBRQThjjnS4hi3k2HTYMPuRO
         70nxBVPMf5svWL17YgqS5kqdj9qYya8W3mS0FZufPjbfOmt/BSyzrqUr9bEL95FTPHbv
         Z3ih9slDf5RZH6OjqXgixVuti3+NgqzS7FkMdCjothsCtreEIBvm5EyLGd7ZwmaFj4Y6
         dgRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272981; x=1797877781;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Plk1UzfwWRp/GLgZReWDjrYdsQmPQiMp0l7fZISKmfg=;
        b=D+iq/SoH7fRnbhpKXE2F+xgz99dv+r9e48P1BPRqwBVky2N+JqcCRDkfNNwwODkuUr
         CuWxz9zibAlrJSBUX5gbUjFvGNsG0QkCiNcxy/8fCPgeLv9PTMzeJvWyO0HyiTWoaM1e
         UbEIQdtBxmoi5iKkwMyuYbWrgUl31J3/OcqxFbJVw0P+7wKWkHTIIkNc9RJhl5S6d5NY
         vameaBhYwC2t4HM1iH6Md7MPeIYp6G8Hq9HPQ9S5CJPuPsN3qJA+QkQJsTHUeQN9PA3z
         smEmchHb4az4EYsQFeGK7jIpQ02Twxr9lyCpFtjcWJP5NN6j/qSTy6t23z6OK1uYwdu+
         66AA==
X-Gm-Message-State: AB4q+uF+bcBMteQaIRDktbavodAvw1Z5zmaWXATN67LT0tbXfvxYQes9
	yLK7+DND1sT/SApxgnoIUv5jD/T6mIMkkaEilsGEB0vluUuJkv+ylT8RQVFoew3vlYjxLdbZuDB
	iSVD0PqyiTQ==
X-Received: from dycnl11.prod.google.com ([2002:a05:7300:d10b:b0:386:2134:b328])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6da2:b0:381:1926:dba3
 with SMTP id 5a478bee46e88-389f603facbmr9843256eec.0.1797272981068; Mon, 14
 Dec 2026 10:29:41 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:11 -0800
In-Reply-To: <20261214182919.602130-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182919.602130-8-irogers@google.com>
Subject: [PATCH v13 07/15] perf dso: Add dso__shrink() and dso__try_evict()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add per-DSO memory shrinking and unreferenced DSO eviction helpers:
- Move dso->kernel out of the shared non-atomic bitfield into an
  _Atomic u8 so dso__shrink() can read dso__kernel() on live DSOs
  without racing against unsynchronized writes to sibling bitfields
  (such as annotate_warned/debuginfo_warned in perf top).
- dso__shrink(): Without blocking on contended locks
  (dso__data_open_lock, dso__lock(), dso__cache_lock(),
  annotations_lock(), or symbols->lock), closes cached DSO data file
  descriptors and reclaims cached 4KB data pages, addr2line handles,
  libbfd handles, and libdw DWARF contexts. When a reloadable user DSO
  in a dsos collection has no external references (refcnt == 1, paired
  with an acquire fence for dso__put()'s release decrement) and no
  annotated symbols or inlines, evicts its symbol table via
  symbols__try_delete_unannotated(), resets dso->lazy_names to
  DSO_LAZY_NAMES__NONE, and marks dso->loaded false so it reloads on
  demand; otherwise calls symbols__shrink(). Return value counts only
  heap-backed items reclaimed so callers do not trigger allocation
  retries when only an fd is closed.
- dso__try_evict(): Under the owning dsos write lock, checks
  refcnt == 1 first (with an acquire fence) before reading non-atomic
  bitfields (header_build_id, hit) or acquiring locks, avoiding
  bitfield data races, TOCTOU evictions, and blocking on live DSOs.
  Evicts eligible unreferenced user DSOs without blocking on locks.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/annotate.c |  30 +++++
 tools/perf/util/annotate.h |   1 +
 tools/perf/util/dso.c      | 236 ++++++++++++++++++++++++++++++++++++-
 tools/perf/util/dso.h      |  15 ++-
 tools/perf/util/srcline.c  |  32 ++++-
 tools/perf/util/srcline.h  |   1 +
 6 files changed, 304 insertions(+), 11 deletions(-)

diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
index d25a34c78fbb..efd6f9c6c43b 100644
--- a/tools/perf/util/annotate.c
+++ b/tools/perf/util/annotate.c
@@ -206,6 +206,36 @@ bool symbol__annotated(const struct symbol *sym)
 	return found;
 }
 
+bool inline_nodes__any_annotated(struct rb_root_cached *tree)
+{
+	struct rb_node *nd;
+	bool found = false;
+
+	if (!tree || RB_EMPTY_ROOT(&tree->rb_root) ||
+	    atomic_load_explicit(&nr_annotations, memory_order_acquire) == 0)
+		return false;
+
+	if (!down_read_trylock(annotations_lock()))
+		return true;
+
+	if (annotations) {
+		for (nd = rb_first_cached(tree); nd && !found; nd = rb_next(nd)) {
+			struct inline_node *node = rb_entry(nd, struct inline_node, rb_node);
+			struct inline_list *ilist;
+
+			list_for_each_entry(ilist, &node->val, list) {
+				if (ilist->symbol &&
+				    hashmap__find(annotations, (long)ilist->symbol, NULL)) {
+					found = true;
+					break;
+				}
+			}
+		}
+	}
+	up_read(annotations_lock());
+	return found;
+}
+
 bool symbols__any_annotated(struct symbol *const *syms, size_t cnt)
 {
 	bool found = false;
diff --git a/tools/perf/util/annotate.h b/tools/perf/util/annotate.h
index 5f4ed8be2d3d..f2309678764f 100644
--- a/tools/perf/util/annotate.h
+++ b/tools/perf/util/annotate.h
@@ -455,6 +455,7 @@ struct sym_hist_entry *
 annotated_source__hist_entry(struct annotated_source *src, const struct evsel *evsel, u64 offset);
 
 bool symbol__annotated(const struct symbol *sym);
+bool inline_nodes__any_annotated(struct rb_root_cached *tree);
 bool symbols__any_annotated(struct symbol *const *syms, size_t cnt);
 struct annotation *symbol__annotation(struct symbol *sym);
 void symbol__annotation_delete(struct symbol *sym);
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 93f328eea0a1..e5b4b6261074 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -17,6 +17,7 @@
 #include <sys/types.h>
 #include <unistd.h>
 
+#include "annotate.h"
 #include "annotate-data.h"
 #include "auxtrace.h"
 #include "compress.h"
@@ -1931,13 +1932,16 @@ struct dso *dso__new(const char *name)
 	return dso__new_id(name, NULL);
 }
 
-void dso__delete(struct dso *dso)
+static void __dso__delete(struct dso *dso, bool close_data, bool unannotated)
 {
 	if (dso__dsos(dso))
 		pr_err("DSO %s is still in rbtree when being deleted!\n", dso__long_name(dso));
 
 	/* free inlines first, as they reference symbols */
-	inlines__tree_delete(&RC_CHK_ACCESS(dso)->inlined_nodes);
+	if (unannotated)
+		inlines__tree_delete_unannotated(&RC_CHK_ACCESS(dso)->inlined_nodes);
+	else
+		inlines__tree_delete(&RC_CHK_ACCESS(dso)->inlined_nodes);
 	srcline__tree_delete(&RC_CHK_ACCESS(dso)->srclines);
 	symbols__exit(&RC_CHK_ACCESS(dso)->symbols);
 	annotated_data_type__tree_delete(dso__data_types(dso));
@@ -1953,7 +1957,8 @@ void dso__delete(struct dso *dso)
 		RC_CHK_ACCESS(dso)->long_name_allocated = false;
 	}
 
-	dso__data_close(dso);
+	if (close_data)
+		dso__data_close(dso);
 	auxtrace_cache__free(RC_CHK_ACCESS(dso)->auxtrace_cache);
 	dso_cache__free(dso);
 	exit_rwsem(dso__cache_lock(dso));
@@ -1966,6 +1971,231 @@ void dso__delete(struct dso *dso)
 	RC_CHK_FREE(dso);
 }
 
+void dso__delete(struct dso *dso)
+{
+	__dso__delete(dso, /*close_data=*/true, /*unannotated=*/false);
+}
+
+bool dso__can_shrink_symbols(const struct dso *dso)
+{
+	const char *name;
+
+	if (!dso || !dso__loaded(dso))
+		return false;
+
+	if (dso__kernel(dso) || dso__is_kmod(dso))
+		return false;
+
+	if (dso__is_vdso(dso))
+		return false;
+
+	switch (dso__binary_type(dso)) {
+	case DSO_BINARY_TYPE__KALLSYMS:
+	case DSO_BINARY_TYPE__GUEST_KALLSYMS:
+	case DSO_BINARY_TYPE__VMLINUX:
+	case DSO_BINARY_TYPE__GUEST_VMLINUX:
+	case DSO_BINARY_TYPE__KCORE:
+	case DSO_BINARY_TYPE__GUEST_KCORE:
+	case DSO_BINARY_TYPE__BPF_PROG_INFO:
+	case DSO_BINARY_TYPE__BPF_IMAGE:
+	case DSO_BINARY_TYPE__OOL:
+	case DSO_BINARY_TYPE__JAVA_JIT:
+	case DSO_BINARY_TYPE__GUEST_KMODULE:
+	case DSO_BINARY_TYPE__GUEST_KMODULE_COMP:
+	case DSO_BINARY_TYPE__SYSTEM_PATH_KMODULE:
+	case DSO_BINARY_TYPE__SYSTEM_PATH_KMODULE_COMP:
+		return false;
+	case DSO_BINARY_TYPE__DEBUGLINK:
+	case DSO_BINARY_TYPE__BUILD_ID_CACHE:
+	case DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO:
+	case DSO_BINARY_TYPE__FEDORA_DEBUGINFO:
+	case DSO_BINARY_TYPE__UBUNTU_DEBUGINFO:
+	case DSO_BINARY_TYPE__MIXEDUP_UBUNTU_DEBUGINFO:
+	case DSO_BINARY_TYPE__BUILDID_DEBUGINFO:
+	case DSO_BINARY_TYPE__GNU_DEBUGDATA:
+	case DSO_BINARY_TYPE__SYSTEM_PATH_DSO:
+	case DSO_BINARY_TYPE__OPENEMBEDDED_DEBUGINFO:
+	case DSO_BINARY_TYPE__NOT_FOUND:
+	default:
+		break;
+	}
+
+	switch (dso__symtab_type(dso)) {
+	case DSO_BINARY_TYPE__KALLSYMS:
+	case DSO_BINARY_TYPE__GUEST_KALLSYMS:
+	case DSO_BINARY_TYPE__VMLINUX:
+	case DSO_BINARY_TYPE__GUEST_VMLINUX:
+	case DSO_BINARY_TYPE__KCORE:
+	case DSO_BINARY_TYPE__GUEST_KCORE:
+	case DSO_BINARY_TYPE__BPF_PROG_INFO:
+	case DSO_BINARY_TYPE__BPF_IMAGE:
+	case DSO_BINARY_TYPE__OOL:
+	case DSO_BINARY_TYPE__JAVA_JIT:
+	case DSO_BINARY_TYPE__GUEST_KMODULE:
+	case DSO_BINARY_TYPE__GUEST_KMODULE_COMP:
+	case DSO_BINARY_TYPE__SYSTEM_PATH_KMODULE:
+	case DSO_BINARY_TYPE__SYSTEM_PATH_KMODULE_COMP:
+	case DSO_BINARY_TYPE__NOT_FOUND:
+		return false;
+	case DSO_BINARY_TYPE__DEBUGLINK:
+	case DSO_BINARY_TYPE__BUILD_ID_CACHE:
+	case DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO:
+	case DSO_BINARY_TYPE__FEDORA_DEBUGINFO:
+	case DSO_BINARY_TYPE__UBUNTU_DEBUGINFO:
+	case DSO_BINARY_TYPE__MIXEDUP_UBUNTU_DEBUGINFO:
+	case DSO_BINARY_TYPE__BUILDID_DEBUGINFO:
+	case DSO_BINARY_TYPE__GNU_DEBUGDATA:
+	case DSO_BINARY_TYPE__SYSTEM_PATH_DSO:
+	case DSO_BINARY_TYPE__OPENEMBEDDED_DEBUGINFO:
+	default:
+		break;
+	}
+
+	name = dso__long_name(dso);
+	if (!name || name[0] == '[' || !strncmp(name, "//", 2) ||
+	    is_perf_pid_map_name(name) || strstr(name, " (deleted)") != NULL)
+		return false;
+
+	return true;
+}
+
+static bool dso__has_annotated_inlines(struct dso *dso)
+{
+	return inline_nodes__any_annotated(dso__inlined_nodes(dso));
+}
+
+static void dso__delete_inlines_and_srclines(void *ctx)
+{
+	struct dso *dso = ctx;
+
+	/* Free inlines before symbols, as inline frames reference symbols. */
+	inlines__tree_delete_unannotated(dso__inlined_nodes(dso));
+	srcline__tree_delete(dso__srclines(dso));
+}
+
+/*
+ * Reclaim cached data, debuginfo handles, and auxiliary symbol buffers from
+ * @dso without blocking on dso__data_open_lock, dso__lock(@dso),
+ * dso__cache_lock(@dso), or symbols->lock. Full symbol table deletion only
+ * occurs when @dso is owned solely by its containing struct dsos
+ * (refcount == 1, e.g. under dsos__shrink()'s write lock).
+ *
+ * Returns the number of heap-backed caches/buffers reclaimed (closing a cached
+ * file descriptor alone is not counted so callers only trim/retry when heap
+ * memory was freed).
+ */
+size_t dso__shrink(struct dso *dso)
+{
+	size_t freed = 0;
+
+	if (!dso)
+		return 0;
+
+	if (mutex_trylock(&dso__data_open_lock)) {
+		if (dso__data(dso)->fd >= 0)
+			close_dso(dso);
+		mutex_unlock(&dso__data_open_lock);
+	}
+
+	if (!mutex_trylock(dso__lock(dso)))
+		return freed;
+
+	if (!dso__kernel(dso) && dso__binary_type(dso) != DSO_BINARY_TYPE__OOL &&
+	    down_write_trylock(dso__cache_lock(dso))) {
+		if (!RB_EMPTY_ROOT(&dso__data(dso)->cache)) {
+			__dso_cache__free(dso);
+			freed++;
+		}
+		up_write(dso__cache_lock(dso));
+	}
+	if (dso__a2l(dso)) {
+		dso__free_a2l(dso);
+		freed++;
+	}
+#ifdef HAVE_LIBBFD_SUPPORT
+	if (dso__a2l_libbfd(dso)) {
+		dso__free_a2l_libbfd(dso);
+		freed++;
+	}
+#endif
+#ifdef HAVE_LIBDW_SUPPORT
+	if (dso__libdw(dso)) {
+		dso__free_libdw(dso);
+		freed++;
+	}
+#endif
+
+	if (dso__dsos(dso) && refcount_read(dso__refcnt(dso)) == 1) {
+		/*
+		 * Pair with the release decrement in dso__put() before reading
+		 * fields written without dso__lock(dso) (such as inlined_nodes).
+		 */
+		atomic_thread_fence(memory_order_acquire);
+		if (dso__can_shrink_symbols(dso) && dso__has_symbols(dso) &&
+		    !dso__has_annotated_inlines(dso) &&
+		    symbols__try_delete_unannotated(dso__symbols(dso),
+						    dso__delete_inlines_and_srclines, dso)) {
+			dso__set_lazy_names(dso, DSO_LAZY_NAMES__NONE);
+			atomic_store_explicit(&RC_CHK_ACCESS(dso)->loaded, false,
+					      memory_order_release);
+			freed++;
+		} else {
+			freed += symbols__shrink(dso__symbols(dso));
+		}
+	} else {
+		freed += symbols__shrink(dso__symbols(dso));
+	}
+
+	mutex_unlock(dso__lock(dso));
+	return freed;
+}
+
+/*
+ * Try to evict an unreferenced @dso from its owning struct dsos (whose write
+ * lock must be held by the caller) without blocking on any lock.
+ */
+bool dso__try_evict(struct dso *dso)
+{
+	bool can_evict = false;
+
+	/*
+	 * Caller holds the owning dsos write lock, so once refcnt == 1 no
+	 * other thread holds or can acquire a reference to @dso. Check the
+	 * refcount first with an acquire fence (pairing with dso__put())
+	 * before reading non-atomic bitfields or taking any locks.
+	 */
+	if (!dso || refcount_read(dso__refcnt(dso)) != 1)
+		return false;
+
+	atomic_thread_fence(memory_order_acquire);
+
+	if (dso__header_build_id(dso) ||
+	    dso__hit(dso) ||
+	    dso__kernel(dso) ||
+	    dso__is_vdso(dso))
+		return false;
+
+	if (!mutex_trylock(&dso__data_open_lock))
+		return false;
+
+	if (dso__data(dso)->fd < 0 &&
+	    list_empty(&dso__data(dso)->open_entry) &&
+	    mutex_trylock(dso__lock(dso))) {
+		can_evict = !dso__has_symbols(dso) && !dso__has_annotated_inlines(dso);
+		mutex_unlock(dso__lock(dso));
+	}
+	mutex_unlock(&dso__data_open_lock);
+	if (!can_evict)
+		return false;
+
+	dso__set_dsos(dso, NULL);
+	if (refcount_dec_and_test(&RC_CHK_ACCESS(dso)->refcnt))
+		__dso__delete(dso, /*close_data=*/false, /*unannotated=*/true);
+	else
+		RC_CHK_PUT(dso);
+	return true;
+}
+
 struct dso *dso__get(struct dso *dso)
 {
 	struct dso *result;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index b92f7e54e968..8dff6b05a3bd 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -372,7 +372,6 @@ DECLARE_RC_STRUCT(dso) {
 	 */
 	enum dso_binary_type	symtab_type:8;
 	enum dso_binary_type	dbginfo_type:8;
-	enum dso_space_type	kernel:2;
 	enum dso_swap_type	needs_swap:2;
 	bool			is_kmod:1;
 	u8		 adjust_symbols:1;
@@ -389,6 +388,7 @@ DECLARE_RC_STRUCT(dso) {
 	_Atomic u8	 binary_type;
 	_Atomic bool	 bintype_searched;
 	_Atomic bool	 loaded;
+	_Atomic u8	 kernel;
 	/* Under the DSO lock. */
 	enum dso_lazy_names lazy_names;
 	u8		 rel;
@@ -631,12 +631,12 @@ static inline void dso__set_is_kmod(struct dso *dso)
 
 static inline enum dso_space_type dso__kernel(const struct dso *dso)
 {
-	return RC_CHK_ACCESS(dso)->kernel;
+	return atomic_load_explicit(&RC_CHK_ACCESS(dso)->kernel, memory_order_acquire);
 }
 
 static inline void dso__set_kernel(struct dso *dso, enum dso_space_type kernel)
 {
-	RC_CHK_ACCESS(dso)->kernel = kernel;
+	atomic_store_explicit(&RC_CHK_ACCESS(dso)->kernel, kernel, memory_order_release);
 }
 
 static inline enum dso_load_errno *dso__load_errno(struct dso *dso)
@@ -851,6 +851,15 @@ static inline bool dso__has_symbols(const struct dso *dso)
 	return res;
 }
 
+static inline refcount_t *dso__refcnt(struct dso *dso)
+{
+	return &RC_CHK_ACCESS(dso)->refcnt;
+}
+
+bool dso__can_shrink_symbols(const struct dso *dso);
+bool dso__try_evict(struct dso *dso);
+size_t dso__shrink(struct dso *dso);
+
 char *dso__filename_with_chroot(const struct dso *dso, const char *filename);
 
 bool dso__sorted_by_name(const struct dso *dso);
diff --git a/tools/perf/util/srcline.c b/tools/perf/util/srcline.c
index 23951c35fb66..30d9547e7b61 100644
--- a/tools/perf/util/srcline.c
+++ b/tools/perf/util/srcline.c
@@ -466,7 +466,8 @@ struct inline_node *dso__parse_addr_inlines(struct dso *dso, u64 addr,
 	return node;
 }
 
-void inline_node__clear_frames(struct inline_node *node)
+static void __inline_node__clear_frames(struct inline_node *node,
+					bool delete_annotations)
 {
 	struct inline_list *ilist, *tmp;
 
@@ -477,12 +478,21 @@ void inline_node__clear_frames(struct inline_node *node)
 		list_del_init(&ilist->list);
 		zfree_srcline(&ilist->srcline);
 		/* only the inlined symbols are owned by the list */
-		if (ilist->symbol && symbol__inlined(ilist->symbol))
-			symbol__delete(ilist->symbol);
+		if (ilist->symbol && symbol__inlined(ilist->symbol)) {
+			if (delete_annotations)
+				symbol__delete(ilist->symbol);
+			else
+				symbol__delete_unannotated(ilist->symbol);
+		}
 		free(ilist);
 	}
 }
 
+void inline_node__clear_frames(struct inline_node *node)
+{
+	__inline_node__clear_frames(node, /*delete_annotations=*/true);
+}
+
 void inline_node__delete(struct inline_node *node)
 {
 	inline_node__clear_frames(node);
@@ -531,7 +541,8 @@ struct inline_node *inlines__tree_find(struct rb_root_cached *tree, u64 addr)
 	return NULL;
 }
 
-void inlines__tree_delete(struct rb_root_cached *tree)
+static void __inlines__tree_delete(struct rb_root_cached *tree,
+				   bool delete_annotations)
 {
 	struct inline_node *pos;
 	struct rb_node *next = rb_first_cached(tree);
@@ -540,6 +551,17 @@ void inlines__tree_delete(struct rb_root_cached *tree)
 		pos = rb_entry(next, struct inline_node, rb_node);
 		next = rb_next(&pos->rb_node);
 		rb_erase_cached(&pos->rb_node, tree);
-		inline_node__delete(pos);
+		__inline_node__clear_frames(pos, delete_annotations);
+		free(pos);
 	}
 }
+
+void inlines__tree_delete(struct rb_root_cached *tree)
+{
+	__inlines__tree_delete(tree, /*delete_annotations=*/true);
+}
+
+void inlines__tree_delete_unannotated(struct rb_root_cached *tree)
+{
+	__inlines__tree_delete(tree, /*delete_annotations=*/false);
+}
diff --git a/tools/perf/util/srcline.h b/tools/perf/util/srcline.h
index 1018cbc886d6..42bc9b2358e1 100644
--- a/tools/perf/util/srcline.h
+++ b/tools/perf/util/srcline.h
@@ -56,6 +56,7 @@ void inlines__tree_insert(struct rb_root_cached *tree,
 struct inline_node *inlines__tree_find(struct rb_root_cached *tree, u64 addr);
 /* delete all nodes within the tree of inline_node s */
 void inlines__tree_delete(struct rb_root_cached *tree);
+void inlines__tree_delete_unannotated(struct rb_root_cached *tree);
 
 int inline_list__append(struct symbol *symbol, char *srcline, struct inline_node *node);
 int inline_list__append_tail(struct symbol *symbol, char *srcline, struct inline_node *node);
-- 
2.56.1.987.g2ec0ab4260-goog

