Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400447;
	b=5B86w5ejyRM4jWd+kzKDR8phv/IryC8zWFUp0uDGAe1j61cSVBu+lcUye5+qNZGsHYqL
	 YrU4tnXnFAcAnHexEtg11tbr/vXIe/P2mbnsDmB2LPmxL+Hi/NS+owq6sDpkphOav8CZR
	 vQHUiiHtg0fCOsOl18UZ49Mx8MG8Vt8F+Z0xBOfGWHrjwWYwAPIgZAW7D9cco9HqUDUyC
	 IODdBGXhG2CoFnlgmJ9CBPytunTqvOmHcey82rjJe5A6UlaGN+KbVTYv3uSRkCjIuCAyE
	 YV4YiR15te7EK8tIpxXo+AqJySPCTjN5g27373Sv4s2fGZ5Bg6vAidUumqorP2VHZmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QSYc4HBstFy/pi9+m+NuCZOoSCfGLCTPaGPRFU0u4XY=;
	b=0Xm8YYFmbvBalyuJOgEDPyAo6xgEI/rTdDV5ITEFkW3zF13wyotezIabhMEEhd6N+30E
	 vxSuQrvJD1lFo9C2UxNYfBQWoH82AfFomR1sFjqXLyjPUhbIJ2vaV63+bgusdvd2fr7Ps
	 AvCkHMtA5Ax36UZQk7dWAgNkTFKpaSzrdL9IAUfk3zPaOHzSoggrh4Eie33ofwCSVeLKR
	 ritntLVN9j6PT6S7CjLzyAjUBVFntZX/UuDqv2gmHByTf82szJH+YhD0U8+mn2kXdQnyk
	 +YZbz0j65pPxnMagybqcBSI2K9p7BzMAy8JiE2lb4JAyNgtIZnnxesCGFv5cv2spbMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ajPNMrwG;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE16B606A336
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE16B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ajPNMrwG
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a486ff73aso3560483eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400445; x=1798005245; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QSYc4HBstFy/pi9+m+NuCZOoSCfGLCTPaGPRFU0u4XY=;
        b=ajPNMrwG1FoCHxv00YtyQZazel2PUw0HYWKzW+w+PEOgRLfouCeoVUKQhuCRmNtevy
         2IRudN9uEvMu1JebmVznu4mY+gdNTy2KelDpA8OAZeIv3Rcel6Mpscm0jA/HU58xsTq5
         c0a0doyK0nbVpJZf3FDMOkgU9C2t/IPJ5ZE6rxTMSS1H+mcAh6pjyhuSp6kATnT0YPO3
         F34P8Mby90rxV7z3YBox1ASrDR6mSrlm/KQWXTQ/jCwSsr/HfN6BJzQTG2CO2oHgKJag
         a4MQ8uMMKnZ9DUa09+e+e9JsV9TAwaRwPzdwA0c8jciUyKoVhCCrmdt+cFEYUs+QzvfJ
         SHDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400445; x=1798005245;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSYc4HBstFy/pi9+m+NuCZOoSCfGLCTPaGPRFU0u4XY=;
        b=0R2Afbn4LpP9iOe/+DUxqgAIXvmcUMqzzIkZD8mjXDLXLezDvB9A7AI1brujHmtxcQ
         CLB4Kfcz3t2qzLdfNiEt1ATaOIo9gSJBQQF0WFipcGywU/sC/NxeXH1UG9EsROj7UQta
         7eL3HLx0mLHfh5qpo6A83DZP3tiOA9z17yktKGp0LsnHOL3nBQ0Ot1vxjpKLQXnJwLe9
         3YiGVaCrkVdao9rieB6qjPU9/btwicJsG0HEajU4JZPlFcHZOOALgvXvIQvaNsw7tFOF
         F863f93HJT5kv7gDYYvYEQEbfUZ722HGNn9ED7h3fuC8kEGHCSHsqwtldGdIBMWEmYL8
         6XUA==
X-Gm-Message-State: AB4q+uEOVWZhxbvVau/B21xqwIHg6nDP5GSzHZsWolCO00adhrVLkH9h
	spszmMZFJzR0TMh6hQ5tiPY15jp689iIeG0eQK9UFfOtogUsQGo47g0V2izYg2QZqL/EGXt1U2L
	5kYreHZN5Yw==
X-Received: from dlgw17-n1.prod.google.com ([2002:a05:701a:cc91:10b0:1ac:f9af:14c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:ccd4:10b0:1b7:7f4e:7fbd
 with SMTP id a92af1059eb24-1b8ec2c5bf9mr1179124c88.19.1797400444801; Tue, 15
 Dec 2026 21:54:04 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:07 -0800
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
Message-ID: <20261216055313.281856-19-irogers@google.com>
Subject: [PATCH v14 18/24] perf dso: Add dso__shrink() and dso__try_evict_defer()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add per-DSO memory shrinking and unreferenced DSO eviction helpers using
a stack-allocated batch so blocking teardowns never run under
dso__lock(dso) or dsos->lock and require no heap allocation under OOM:
- struct dso_shrink_batch and dso_shrink_batch__drain(): Collect detached
  addr2line, libbfd, and libdw handles into fixed-capacity arrays and
  link evicted DSOs intrusively via dso->evict_next (preserving the
  struct dso * handle for REFCNT_CHECKING=1 with no eviction capacity
  cap or heap allocation), freeing/deleting them after unlocking.
- dso__can_shrink_symbols(): Identify reloadable user-space DSOs,
  excluding kernel/kmodule/vDSO/synthetic/deleted DSOs, DSOs whose
  loaded symbols or separate runtime_ss came from a foreign mount
  namespace or chroot fallback (tracked via dso->symtab_foreign_ns using
  chroot || nscookie__entered() under dso__lock() in dso__load(),
  covering ELF, stripped .dynsym-only, and libbfd loads even if
  dso->nsinfo is later replaced by another thread that exits before
  lazy init), and DSOs whose symtab or separate runtime_ss uses mount
  namespace lookup when associated with a live or foreign nsinfo (via
  non-blocking nsinfo__try_may_enter_mntns()).
- dso__shrink_defer() / dso__shrink(): Without blocking on contended
  locks (dso__data_open_lock, dso__lock(), dso__cache_lock(),
  annotations_lock(), or symbols->lock via symbols__try_is_empty()),
  closes cached DSO data file descriptors, reclaims cached 4KB data
  pages, and detaches addr2line, libbfd, and libdw handles into the
  batch. Only when dsos_write_locked is true and a reloadable user DSO
  has refcnt == 1 (paired with an acquire fence for dso__put()'s release
  decrement) and no annotated symbols or inlines, evicts its symbol
  table via symbols__try_delete_unannotated(), clears dso->lazy_names,
  dso->symtab_type (resetting to DSO_BINARY_TYPE__NOT_FOUND),
  dso->symtab_foreign_ns, and dso->symtab_needs_ns, frees
  dso->symsrc_filename (and resets debug_frame_offset when
  HAVE_LIBUNWIND_SUPPORT is enabled so split .debug_frame discovery
  reruns on demand), and marks dso->loaded false; otherwise calls
  symbols__shrink(). Return value counts only heap-backed items
  reclaimed so callers do not trigger allocation retries when only an fd
  is closed.
- dso__try_evict_defer(): Under the owning dsos write lock, checks
  refcnt == 1 first (with an acquire fence) before reading non-atomic
  bitfields, checks symbols/inlines under dso__lock(dso) before touching
  global dso__data_open_lock, and links eligible unreferenced user DSOs
  onto batch->evicted via dso->evict_next for deletion after unlocking.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dso.c            | 311 ++++++++++++++++++++++++++++++-
 tools/perf/util/dso.h            |  75 ++++++++
 tools/perf/util/symbol-elf.c     |   1 +
 tools/perf/util/symbol-minimal.c |   2 +
 tools/perf/util/symbol.c         |  21 ++-
 tools/perf/util/symsrc.h         |   2 +
 6 files changed, 406 insertions(+), 6 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index a580de9f5a95..87c8c041059b 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -17,6 +17,7 @@
 #include <sys/types.h>
 #include <unistd.h>
 
+#include "annotate.h"
 #include "annotate-data.h"
 #include "auxtrace.h"
 #include "compress.h"
@@ -2003,13 +2004,16 @@ struct dso *dso__new(const char *name)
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
@@ -2025,7 +2029,8 @@ void dso__delete(struct dso *dso)
 		RC_CHK_ACCESS(dso)->long_name_allocated = false;
 	}
 
-	dso__data_close(dso);
+	if (close_data)
+		dso__data_close(dso);
 	auxtrace_cache__free(RC_CHK_ACCESS(dso)->auxtrace_cache);
 	dso_cache__free(dso);
 	exit_rwsem(dso__cache_lock(dso));
@@ -2038,6 +2043,306 @@ void dso__delete(struct dso *dso)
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
+	/*
+	 * A DSO opened via another process's mount namespace or chroot
+	 * fallback cannot be reloaded once that process exits unless its
+	 * symbol table is in the build-id cache.
+	 */
+	if (dso__symtab_foreign_ns(dso))
+		return false;
+
+	if (dso_binary_type__needs_ns(dso__symtab_type(dso)) ||
+	    dso__symtab_needs_ns(dso)) {
+		const struct nsinfo *nsi = dso__nsinfo_const(dso);
+
+		if (nsi && nsinfo__try_may_enter_mntns(nsi))
+			return false;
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
+void dso_shrink_batch__drain(struct dso_shrink_batch *batch)
+{
+	for (unsigned int i = 0; i < batch->nr_a2l; i++)
+		dso__free_a2l_handle(batch->a2l[i]);
+	for (unsigned int i = 0; i < batch->nr_a2l_libbfd; i++)
+		dso__free_a2l_libbfd_handle(batch->a2l_libbfd[i]);
+	for (unsigned int i = 0; i < batch->nr_libdw; i++)
+		dso__free_libdw_handle(batch->libdw[i]);
+	while (batch->evicted) {
+		struct dso *dso = batch->evicted;
+
+		batch->evicted = RC_CHK_ACCESS(dso)->evict_next;
+		RC_CHK_ACCESS(dso)->evict_next = NULL;
+		if (refcount_dec_and_test(&RC_CHK_ACCESS(dso)->refcnt))
+			__dso__delete(dso, /*close_data=*/false, /*unannotated=*/true);
+		else
+			RC_CHK_PUT(dso);
+	}
+	batch->nr_a2l = 0;
+	batch->nr_a2l_libbfd = 0;
+	batch->nr_libdw = 0;
+	batch->deferred_full = false;
+}
+
+/*
+ * Reclaim cached data, debuginfo handles, and auxiliary symbol buffers from
+ * @dso without blocking on dso__data_open_lock, dso__lock(@dso),
+ * dso__cache_lock(@dso), annotations_lock(), or symbols->lock. Full symbol
+ * table deletion only occurs when @dsos_write_locked is true (caller holds
+ * the owning dsos->lock for write) and @dso has refcount == 1.
+ *
+ * Returns the number of heap-backed caches/buffers reclaimed (closing a cached
+ * file descriptor alone is not counted so callers only retry when heap memory
+ * was freed).
+ */
+size_t dso__shrink_defer(struct dso *dso, struct dso_shrink_batch *batch,
+			 bool dsos_write_locked)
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
+		if (batch->nr_a2l < DSO_SHRINK_BATCH_HANDLES) {
+			batch->a2l[batch->nr_a2l++] = dso__a2l(dso);
+			dso__set_a2l(dso, NULL);
+			freed++;
+		} else {
+			batch->deferred_full = true;
+		}
+	}
+#ifdef HAVE_LIBBFD_SUPPORT
+	if (dso__a2l_libbfd(dso)) {
+		if (batch->nr_a2l_libbfd < DSO_SHRINK_BATCH_HANDLES) {
+			batch->a2l_libbfd[batch->nr_a2l_libbfd++] = dso__a2l_libbfd(dso);
+			dso__set_a2l_libbfd(dso, NULL);
+			freed++;
+		} else {
+			batch->deferred_full = true;
+		}
+	}
+#endif
+#ifdef HAVE_LIBDW_SUPPORT
+	if (dso__libdw(dso)) {
+		if (batch->nr_libdw < DSO_SHRINK_BATCH_HANDLES) {
+			batch->libdw[batch->nr_libdw++] = dso__libdw(dso);
+			dso__set_libdw(dso, NULL);
+			freed++;
+		} else {
+			batch->deferred_full = true;
+		}
+	}
+#endif
+
+	if (dsos_write_locked && dso__dsos(dso) && refcount_read(dso__refcnt(dso)) == 1) {
+		/*
+		 * Pair with the release decrement in dso__put() before reading
+		 * fields written without dso__lock(dso) (such as inlined_nodes).
+		 */
+		atomic_thread_fence(memory_order_acquire);
+		if (dso__can_shrink_symbols(dso) &&
+		    !symbols__try_is_empty(dso__symbols(dso)) &&
+		    !dso__has_annotated_inlines(dso) &&
+		    symbols__try_delete_unannotated(dso__symbols(dso),
+						    dso__delete_inlines_and_srclines, dso)) {
+			dso__set_lazy_names(dso, DSO_LAZY_NAMES__NONE);
+			dso__set_symtab_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
+			dso__set_symtab_foreign_ns(dso, false);
+			dso__set_symtab_needs_ns(dso, false);
+			dso__free_symsrc_filename(dso);
+#ifdef HAVE_LIBUNWIND_SUPPORT
+			dso__data(dso)->debug_frame_offset = 0;
+#endif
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
+size_t dso__shrink(struct dso *dso)
+{
+	struct dso_shrink_batch batch = {};
+	size_t freed = dso__shrink_defer(dso, &batch, /*dsos_write_locked=*/false);
+
+	dso_shrink_batch__drain(&batch);
+	return freed;
+}
+
+/*
+ * Try to detach an unreferenced @dso from its owning struct dsos (whose write
+ * lock must be held by the caller) without blocking on any lock, queuing it
+ * into @batch for deletion after releasing dsos->lock.
+ */
+bool dso__try_evict_defer(struct dso *dso, struct dso_shrink_batch *batch)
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
+	if (!mutex_trylock(dso__lock(dso)))
+		return false;
+	can_evict = symbols__try_is_empty(dso__symbols(dso)) &&
+		    !dso__has_annotated_inlines(dso);
+	mutex_unlock(dso__lock(dso));
+	if (!can_evict)
+		return false;
+
+	if (!mutex_trylock(&dso__data_open_lock))
+		return false;
+	can_evict = dso__data(dso)->fd < 0 &&
+		    list_empty(&dso__data(dso)->open_entry);
+	mutex_unlock(&dso__data_open_lock);
+	if (!can_evict)
+		return false;
+
+	dso__set_dsos(dso, NULL);
+	RC_CHK_ACCESS(dso)->evict_next = batch->evicted;
+	batch->evicted = dso;
+	return true;
+}
+
 struct dso *dso__get(struct dso *dso)
 {
 	struct dso *result;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index c7420355374c..0e968feeaaa9 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -393,6 +393,10 @@ DECLARE_RC_STRUCT(dso) {
 	/* Under the DSO lock. */
 	enum dso_lazy_names lazy_names;
 	u8		 rel;
+	bool		 symtab_foreign_ns;
+	bool		 symtab_needs_ns;
+	/* Under the owning dsos write lock during deferred eviction. */
+	struct dso	*evict_next;
 	char		 name[];
 };
 
@@ -660,6 +664,26 @@ static inline void dso__set_lazy_names(struct dso *dso, enum dso_lazy_names lazy
 	RC_CHK_ACCESS(dso)->lazy_names = lazy_names;
 }
 
+static inline bool dso__symtab_foreign_ns(const struct dso *dso)
+{
+	return RC_CHK_ACCESS(dso)->symtab_foreign_ns;
+}
+
+static inline void dso__set_symtab_foreign_ns(struct dso *dso, bool val)
+{
+	RC_CHK_ACCESS(dso)->symtab_foreign_ns = val;
+}
+
+static inline bool dso__symtab_needs_ns(const struct dso *dso)
+{
+	return RC_CHK_ACCESS(dso)->symtab_needs_ns;
+}
+
+static inline void dso__set_symtab_needs_ns(struct dso *dso, bool val)
+{
+	RC_CHK_ACCESS(dso)->symtab_needs_ns = val;
+}
+
 static inline struct mutex *dso__lock(struct dso *dso)
 	__returns_ctx_lock(&RC_CHK_ACCESS(dso)->lock)
 {
@@ -852,6 +876,57 @@ static inline bool dso__has_symbols(const struct dso *dso)
 	return res;
 }
 
+static inline refcount_t *dso__refcnt(struct dso *dso)
+{
+	return &RC_CHK_ACCESS(dso)->refcnt;
+}
+
+bool dso__can_shrink_symbols(const struct dso *dso);
+#define DSO_SHRINK_BATCH_HANDLES 16
+
+/*
+ * Stack-allocated batch used by dsos__shrink() and dso__shrink() to defer
+ * blocking handle teardown (addr2line waitpid(), libbfd/libdw cleanup) and
+ * evicted DSO deletion until after dsos->lock and dso__lock() are released,
+ * without allocating heap memory under OOM. Evicted DSOs are linked
+ * intrusively via dso->evict_next with no capacity cap; deferred_full is set
+ * only when a handle array reaches DSO_SHRINK_BATCH_HANDLES.
+ */
+struct dso_shrink_batch {
+	struct dso	*evicted;
+	void		*a2l[DSO_SHRINK_BATCH_HANDLES];
+	void		*a2l_libbfd[DSO_SHRINK_BATCH_HANDLES];
+	void		*libdw[DSO_SHRINK_BATCH_HANDLES];
+	unsigned int	 nr_a2l;
+	unsigned int	 nr_a2l_libbfd;
+	unsigned int	 nr_libdw;
+	bool		 deferred_full;
+};
+
+void dso_shrink_batch__drain(struct dso_shrink_batch *batch);
+/*
+ * Shrink cached data, debuginfo handles, and auxiliary symbol buffers from
+ * @dso without blocking on locks. Full symbol-table deletion only runs when
+ * @dsos_write_locked is true (caller holds the owning dsos->lock for write)
+ * and @dso has refcnt == 1. Blocking teardowns are queued into @batch for
+ * dso_shrink_batch__drain() after releasing locks.
+ */
+size_t dso__shrink_defer(struct dso *dso, struct dso_shrink_batch *batch,
+			 bool dsos_write_locked);
+/*
+ * Try to detach an unreferenced @dso from its owning struct dsos (whose write
+ * lock must be held by the caller) and queue it into @batch for deletion after
+ * releasing dsos->lock.
+ */
+bool dso__try_evict_defer(struct dso *dso, struct dso_shrink_batch *batch);
+/*
+ * Standalone non-blocking shrink of @dso (does not perform refcnt == 1 full
+ * symbol deletion because dsos->lock is not held; use dsos__shrink() for full
+ * eviction). Frees any detached debuginfo/addr2line handles after unlocking
+ * dso__lock(@dso).
+ */
+size_t dso__shrink(struct dso *dso);
+
 char *dso__filename_with_chroot(const struct dso *dso, const char *filename);
 
 bool dso__sorted_by_name(const struct dso *dso);
diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
index 3aaef6630c53..4e88706d0a60 100644
--- a/tools/perf/util/symbol-elf.c
+++ b/tools/perf/util/symbol-elf.c
@@ -1398,6 +1398,7 @@ int symsrc__init(struct symsrc *ss, struct dso *dso, const char *name,
 	ss->ehdr   = ehdr;
 	ss->type   = type;
 	ss->chroot = false;
+	ss->entered_ns = false;
 
 	return 0;
 
diff --git a/tools/perf/util/symbol-minimal.c b/tools/perf/util/symbol-minimal.c
index 16f7b96502ce..e3eb6ad5461d 100644
--- a/tools/perf/util/symbol-minimal.c
+++ b/tools/perf/util/symbol-minimal.c
@@ -260,6 +260,8 @@ int symsrc__init(struct symsrc *ss, struct dso *dso, const char *name,
 
 	ss->fd = fd;
 	ss->type = type;
+	ss->chroot = false;
+	ss->entered_ns = false;
 
 	return 0;
 out_close:
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index afe5248d6088..c38ec5f55a3f 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -2600,6 +2600,8 @@ int dso__load(struct dso *dso, struct map *map)
 	}
 
 	dso__set_adjust_symbols(dso, false);
+	dso__set_symtab_foreign_ns(dso, false);
+	dso__set_symtab_needs_ns(dso, false);
 
 	perfmap = is_perf_pid_map_name(map_path);
 	if (perfmap) {
@@ -2648,6 +2650,7 @@ int dso__load(struct dso *dso, struct map *map)
 		bool is_reg;
 		bool nsenter;
 		bool chroot = false;
+		bool entered_ns = false;
 		int bfdrc = -1;
 		int sirc = -1;
 
@@ -2666,8 +2669,10 @@ int dso__load(struct dso *dso, struct map *map)
 			continue;
 
 		nsenter = dso_binary_type__needs_ns(symtab_type);
-		if (nsenter)
+		if (nsenter) {
 			nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
+			entered_ns = nscookie__entered(&nsc);
+		}
 
 		if (symtab_type == DSO_BINARY_TYPE__DEBUGLINK &&
 		    dso__read_binary_type_filename(dso, symtab_type,
@@ -2700,6 +2705,8 @@ int dso__load(struct dso *dso, struct map *map)
 
 		if (bfdrc > 0) {
 			dso__set_symtab_type(dso, symtab_type);
+			dso__set_symtab_foreign_ns(dso, chroot || entered_ns);
+			dso__set_symtab_needs_ns(dso, dso_binary_type__needs_ns(symtab_type));
 			ret = 1;
 			goto out_destroy;
 		}
@@ -2707,6 +2714,7 @@ int dso__load(struct dso *dso, struct map *map)
 		if (!is_reg || sirc < 0)
 			continue;
 		ss->chroot = chroot;
+		ss->entered_ns = entered_ns;
 
 		if (!syms_ss && symsrc__has_symtab(ss)) {
 			syms_ss = ss;
@@ -2741,10 +2749,17 @@ int dso__load(struct dso *dso, struct map *map)
 	if (!runtime_ss && syms_ss)
 		runtime_ss = syms_ss;
 
-	if (syms_ss)
+	if (syms_ss) {
+		dso__set_symtab_foreign_ns(dso, syms_ss->chroot || syms_ss->entered_ns ||
+					   (runtime_ss &&
+					    (runtime_ss->chroot || runtime_ss->entered_ns)));
+		dso__set_symtab_needs_ns(dso, dso_binary_type__needs_ns(syms_ss->type) ||
+					 (runtime_ss &&
+					  dso_binary_type__needs_ns(runtime_ss->type)));
 		ret = dso__load_sym(dso, map, syms_ss, runtime_ss, kmod);
-	else
+	} else {
 		ret = -1;
+	}
 
 	if (ret > 0) {
 		int nr_plt;
diff --git a/tools/perf/util/symsrc.h b/tools/perf/util/symsrc.h
index 94f51dfaef64..680ab353de28 100644
--- a/tools/perf/util/symsrc.h
+++ b/tools/perf/util/symsrc.h
@@ -18,6 +18,8 @@ struct symsrc {
 	enum dso_binary_type type;
 	/* Found through the chroot fallback of dso__load(). */
 	bool		     chroot;
+	/* Opened while entered into another mount namespace via setns(). */
+	bool		     entered_ns;
 
 #ifdef HAVE_LIBELF_SUPPORT
 	Elf		     *elf;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

