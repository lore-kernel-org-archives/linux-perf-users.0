Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400442;
	b=U5ruuIg4S31LeFltNEIiFf1F9dA8m0gg2t6q/YNNqj4GXHXlzuW9aqV4q2qtLmXmofKY
	 jhuMH6zlpnL6Kt7L04X7kqqLV+fVITN+ge2aRDDzn8taVk7hGFwH9nGcyGnC+22Hss7Mk
	 k+FGWyyd9sml2+MVg1hrAtFMYuaGokVH+48AaK/pGof9TaVAoYt0nqDth5j3yyvTAM4vn
	 6nGjUXmJuSKh21Oantfcfr+jM5XsnZy/K4B9bkYKsdnLmCeE5hm/14pbpnNKxhWMmWA5k
	 Mx1sDvPx9KMLDT9Wkpx8D2LldWmQNkfKSDqQ217vkp1NjU7sQ+Oz62JaJMHwXoAZeBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gH2nwdrED1BrWMXTIoPoJfZLALoeGUajq958CsgtktM=;
	b=FlNRFaDH7V0ftcTNUa3X+cDeiIgRxDBx/Z38ewL10XwlUHeZZ+d5KK26GIzhP170iH8n
	 sPfmK2uK+ierFv1l2oh+Y7iOGQGwb8Pd2wLr+9V6OcNQ65fPIT0ivf7pH5h2vDBpHeGc8
	 OAXH2EW31q3Ynf7jq7r0lcyxO5o4y1o1A50M+TMj1uSh2SmdiE1hvhIzvxPIk/pvU+mtE
	 xG5ws5UgEc5eYea7L1veWudeQtdBtOJy5ys5qzwQ9rSXzBGlw2/IBT05ipCvjjVMTkg7l
	 9M5IEAAzO4DT3rZ8mZt/WhnlpQ2Dkup016udMDLZhFqOURlreFhSKlbSGjeC3eFVP2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=llZg8EPx;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D392606A336
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D392606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=llZg8EPx
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2109136eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400440; x=1798005240; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gH2nwdrED1BrWMXTIoPoJfZLALoeGUajq958CsgtktM=;
        b=llZg8EPxCHQcTjgNPoTVUqJE/MzEbsKEr3elNBpuI8R0kHkIr64X+9vCvFujZXECcA
         SSWKqRyl84FJ/ymYi3jfSmH0mnbinKCU1bvuCLVI0SDrC/eGrRKzrbdEgF23IzCFLY6P
         YNfAjzhIbboRXpEv9WcXrKD5zr5JQDmdnPgAgJpSGa9JszFuW5dC50bb9xZ6BppaX0g2
         nRiP+is0DWa5EQgqmjP8DFZ823O/Bf5YmQ3B3w1lSJa3HIYHE2sP0J1EYUlcGrHlSwxe
         o5y9wrYh3751i0lflUbliNraZij6jKnuxRqZ+gb6fztBWk2Kv+9NdqRJPlmkJCVvCg8o
         rqhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400440; x=1798005240;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gH2nwdrED1BrWMXTIoPoJfZLALoeGUajq958CsgtktM=;
        b=nI+Yxta0NkxumP0QAnPzjKtvBXHWmcmXqmyrwKqsp8yBRZYfvKXamR1j/FZlxlrzhB
         6zXcHz3X3Pvbhfz1egG+CSwJwlLYrbKoJMzSTaJ0YqEq1jyQOO33/V7WaSm3Q7qbOvrK
         qusEja1hu8YkgjdoOgISFNnVNfK+CWszz0oROP4dxrL72PMxywCOY581OyY2P9zElTB5
         qMXOOmzJVLSutW3uDPt31kUNQJHywff6/vglGml2CP3FaU6EJQnU3GXCeEy7P2yG4TZz
         nikJDwJZlCe33UirD4CO7+SZzR9qq4VCrmeaY2+hqQpUHX4qKaohnvOjblADYORga4bS
         UTnw==
X-Gm-Message-State: AB4q+uFg1gZpE94L3CgFizddoa4LKs3oThnq6JrUzw3lFMyThC2hTXBu
	FRQmHBejt5gsTkRhbBKNJuzs+SNlpIUY5k20/hHo4h72BcwIMbJFnhxzNGvquXsO/I4UF3QqtvW
	6LiBNCM0cGg==
X-Received: from dlbqc9.prod.google.com ([2002:a05:7023:a89:b0:1a4:c892:b166])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:240e:b0:1b6:bd6:2e84
 with SMTP id a92af1059eb24-1b857eee8a1mr1557402c88.13.1797400439808; Tue, 15
 Dec 2026 21:53:59 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:05 -0800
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
Message-ID: <20261216055313.281856-17-irogers@google.com>
Subject: [PATCH v14 16/24] perf dso: Add deferred handle-free, inline, nsinfo,
 and atomic kernel helpers
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Prepare struct dso and its debuginfo/inline/namespace helpers for
non-blocking memory shrinking and unreferenced DSO eviction:
- Move dso->kernel out of the shared non-atomic bitfield into an
  _Atomic u8 (initialized via atomic_init() in dso__new_id()) so
  concurrent readers do not race with sibling bitfield writes (such as
  annotate_warned/debuginfo_warned in perf top).
- Extract dso__free_a2l_handle(), dso__free_a2l_libbfd_handle(), and
  dso__free_libdw_handle() (with no-op inline stubs when optional
  libraries are disabled) and clear the pointer field on struct dso
  before cleanup so callers can detach handles under lock and run
  blocking teardown (such as addr2line waitpid()) after unlocking.
- Add inline_nodes__any_annotated() in util/annotate and
  inlines__tree_delete_unannotated() in util/srcline to check and delete
  unannotated inline frames without blocking on annotations_lock().
- Track whether mount-namespace probing confirmed the host namespace
  (host_mntns) on struct nsinfo, add nscookie__entered() so callers can
  record whether a load actually entered a foreign mount namespace, and
  add nsinfo__try_may_enter_mntns() in util/namespaces for a
  non-blocking, non-initializing check of whether future lookups using
  an nsinfo may enter a foreign mount namespace (conservatively
  returning true when contended, foreign, uninitialized, or when
  /proc/ns/mnt probing failed on a live task).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/addr2line.c  | 11 ++++++++---
 tools/perf/util/annotate.c   | 30 ++++++++++++++++++++++++++++++
 tools/perf/util/annotate.h   | 10 ++++++----
 tools/perf/util/dso.c        |  2 +-
 tools/perf/util/dso.h        |  7 ++++---
 tools/perf/util/libbfd.c     | 11 ++++++++---
 tools/perf/util/libbfd.h     |  5 +++++
 tools/perf/util/libdw.c      | 10 ++++++++--
 tools/perf/util/libdw.h      |  5 +++++
 tools/perf/util/namespaces.c | 36 +++++++++++++++++++++++++++++++++++-
 tools/perf/util/namespaces.h |  7 +++++++
 tools/perf/util/srcline.c    | 32 +++++++++++++++++++++++++++-----
 tools/perf/util/srcline.h    |  1 +
 13 files changed, 145 insertions(+), 22 deletions(-)

diff --git a/tools/perf/util/addr2line.c b/tools/perf/util/addr2line.c
index 960dd48701bb..2f713e0dbf4f 100644
--- a/tools/perf/util/addr2line.c
+++ b/tools/perf/util/addr2line.c
@@ -465,14 +465,19 @@ int cmd__addr2line(const char *dso_name, u64 addr,
 	return ret;
 }
 
+void dso__free_a2l_handle(void *a2l)
+{
+	if (a2l)
+		addr2line_subprocess_cleanup(a2l);
+}
+
 void dso__free_a2l(struct dso *dso)
 {
-	struct child_process *a2l = dso__a2l(dso);
+	void *a2l = dso__a2l(dso);
 
 	if (!a2l)
 		return;
 
-	addr2line_subprocess_cleanup(a2l);
-
 	dso__set_a2l(dso, NULL);
+	dso__free_a2l_handle(a2l);
 }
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
index c89dec43a0f9..50cd2d5af7d9 100644
--- a/tools/perf/util/annotate.h
+++ b/tools/perf/util/annotate.h
@@ -456,11 +456,13 @@ annotated_source__hist_entry(struct annotated_source *src, const struct evsel *e
 
 bool symbol__annotated(const struct symbol *sym);
 /*
- * Non-blocking check for whether any symbol in @syms[0..cnt-1] has an entry in
- * the annotations hashmap. Uses down_read_trylock(annotations_lock()) and
- * conservatively returns true if the lock is contended. Callers must
- * externally serialize against concurrent symbol__annotation() calls on @syms.
+ * Non-blocking checks for whether any inline frame in @tree or any symbol in
+ * @syms[0..cnt-1] has an entry in the annotations hashmap. Both use
+ * down_read_trylock(annotations_lock()) and conservatively return true if the
+ * lock is contended. Callers must externally serialize against concurrent
+ * symbol__annotation() calls on the inspected symbols.
  */
+bool inline_nodes__any_annotated(struct rb_root_cached *tree);
 bool symbols__any_annotated(struct symbol *const *syms, size_t cnt);
 struct annotation *symbol__annotation(struct symbol *sym);
 void symbol__annotation_delete(struct symbol *sym);
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index cf883e452f2f..a580de9f5a95 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1982,7 +1982,7 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		dso->rel = 0;
 		dso->has_srcline = 1;
 		dso->a2l_fails = 1;
-		dso->kernel = DSO_SPACE__USER;
+		atomic_init(&dso->kernel, DSO_SPACE__USER);
 		dso->is_kmod = 0;
 		dso->needs_swap = DSO_SWAP__UNSET;
 		dso->comp = COMP_ID__NONE;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index a9c37744f9d4..c7420355374c 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -373,7 +373,6 @@ DECLARE_RC_STRUCT(dso) {
 	 */
 	enum dso_binary_type	symtab_type:8;
 	enum dso_binary_type	dbginfo_type:8;
-	enum dso_space_type	kernel:2;
 	enum dso_swap_type	needs_swap:2;
 	bool			is_kmod:1;
 	u8		 adjust_symbols:1;
@@ -390,6 +389,7 @@ DECLARE_RC_STRUCT(dso) {
 	_Atomic u8	 binary_type;
 	_Atomic bool	 bintype_searched;
 	_Atomic bool	 loaded;
+	_Atomic u8	 kernel;
 	/* Under the DSO lock. */
 	enum dso_lazy_names lazy_names;
 	u8		 rel;
@@ -632,12 +632,12 @@ static inline void dso__set_is_kmod(struct dso *dso)
 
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
@@ -1092,6 +1092,7 @@ static inline void dso__set_debuginfo_searched(struct dso *dso)
 bool dso__is_object_file(const struct dso *dso);
 
 void dso__free_a2l(struct dso *dso);
+void dso__free_a2l_handle(void *a2l);
 
 enum dso_type dso__type(struct dso *dso, struct machine *machine);
 
diff --git a/tools/perf/util/libbfd.c b/tools/perf/util/libbfd.c
index 9728e2509d4a..ebe2f8362e1b 100644
--- a/tools/perf/util/libbfd.c
+++ b/tools/perf/util/libbfd.c
@@ -332,16 +332,21 @@ int libbfd__addr2line(const char *dso_name, u64 addr,
 	return ret;
 }
 
+void dso__free_a2l_libbfd_handle(void *a2l)
+{
+	if (a2l)
+		addr2line_cleanup(a2l);
+}
+
 void dso__free_a2l_libbfd(struct dso *dso)
 {
-	struct a2l_data *a2l = dso__a2l_libbfd(dso);
+	void *a2l = dso__a2l_libbfd(dso);
 
 	if (!a2l)
 		return;
 
-	addr2line_cleanup(a2l);
-
 	dso__set_a2l_libbfd(dso, NULL);
+	dso__free_a2l_libbfd_handle(a2l);
 }
 
 static int bfd_symbols__cmpvalue(const void *a, const void *b)
diff --git a/tools/perf/util/libbfd.h b/tools/perf/util/libbfd.h
index 14171db8b112..a8b1f567cdcc 100644
--- a/tools/perf/util/libbfd.h
+++ b/tools/perf/util/libbfd.h
@@ -21,6 +21,7 @@ int libbfd__addr2line(const char *dso_name, u64 addr,
 
 
 void dso__free_a2l_libbfd(struct dso *dso);
+void dso__free_a2l_libbfd_handle(void *a2l);
 
 int symbol__disassemble_libbfd(const char *filename, struct symbol *sym,
 			     struct annotate_args *args);
@@ -53,6 +54,10 @@ static inline void dso__free_a2l_libbfd(struct dso *dso __always_unused)
 {
 }
 
+static inline void dso__free_a2l_libbfd_handle(void *a2l __always_unused)
+{
+}
+
 static inline int symbol__disassemble_libbfd(const char *filename __always_unused,
 					struct symbol *sym __always_unused,
 					struct annotate_args *args __always_unused)
diff --git a/tools/perf/util/libdw.c b/tools/perf/util/libdw.c
index 90767361f485..ef498e77dacf 100644
--- a/tools/perf/util/libdw.c
+++ b/tools/perf/util/libdw.c
@@ -16,13 +16,19 @@ static const Dwfl_Callbacks offline_callbacks = {
 	.find_elf = dwfl_build_id_find_elf,
 };
 
+void dso__free_libdw_handle(void *dwfl)
+{
+	if (dwfl)
+		dwfl_end(dwfl);
+}
+
 void dso__free_libdw(struct dso *dso)
 {
-	Dwfl *dwfl = dso__libdw(dso);
+	void *dwfl = dso__libdw(dso);
 
 	if (dwfl) {
-		dwfl_end(dwfl);
 		dso__set_libdw(dso, NULL);
+		dso__free_libdw_handle(dwfl);
 	}
 }
 
diff --git a/tools/perf/util/libdw.h b/tools/perf/util/libdw.h
index c8f319ce35df..f005739108f6 100644
--- a/tools/perf/util/libdw.h
+++ b/tools/perf/util/libdw.h
@@ -38,6 +38,7 @@ int libdw__addr2line(u64 addr, char **file,
  * This function cleans up the Dwfl context used for addr2line lookups.
  */
 void dso__free_libdw(struct dso *dso);
+void dso__free_libdw_handle(void *dwfl);
 
 #else /* HAVE_LIBDW_SUPPORT */
 
@@ -54,6 +55,10 @@ static inline int libdw__addr2line(u64 addr __maybe_unused, char **file __maybe_
 static inline void dso__free_libdw(struct dso *dso __maybe_unused)
 {
 }
+
+static inline void dso__free_libdw_handle(void *dwfl __maybe_unused)
+{
+}
 #endif /* HAVE_LIBDW_SUPPORT */
 
 #endif /* PERF_LIBDW_H */
diff --git a/tools/perf/util/namespaces.c b/tools/perf/util/namespaces.c
index c8a7436fb5d0..7a28b27f6905 100644
--- a/tools/perf/util/namespaces.c
+++ b/tools/perf/util/namespaces.c
@@ -262,6 +262,9 @@ static int nsinfo__init_locked(struct nsinfo *nsi)
 	if (old_stat.st_ino != new_stat.st_ino) {
 		RC_CHK_ACCESS(nsi)->need_setns = true;
 		RC_CHK_ACCESS(nsi)->mntns_ino = new_stat.st_ino;
+		RC_CHK_ACCESS(nsi)->host_mntns = false;
+	} else {
+		RC_CHK_ACCESS(nsi)->host_mntns = true;
 	}
 
 	return 0;
@@ -331,7 +334,7 @@ struct nsinfo *nsinfo__copy(const struct nsinfo *nsi)
 	struct nsinfo *nnsi;
 	pid_t pid, tid, tgid, nstgid;
 	ino_t mntns_ino;
-	bool inited, exited, need_setns, in_pidns;
+	bool inited, exited, need_setns, in_pidns, host_mntns;
 
 	if (nsi == NULL)
 		return NULL;
@@ -350,6 +353,7 @@ struct nsinfo *nsinfo__copy(const struct nsinfo *nsi)
 	exited = RC_CHK_ACCESS(nsi)->exited;
 	need_setns = RC_CHK_ACCESS(nsi)->need_setns;
 	in_pidns = RC_CHK_ACCESS(nsi)->in_pidns;
+	host_mntns = RC_CHK_ACCESS(nsi)->host_mntns;
 	mutex_unlock(nsinfo__lock(nsi));
 
 	RC_CHK_ACCESS(nnsi)->pid = pid;
@@ -362,6 +366,7 @@ struct nsinfo *nsinfo__copy(const struct nsinfo *nsi)
 	RC_CHK_ACCESS(nnsi)->exited = exited;
 	RC_CHK_ACCESS(nnsi)->need_setns = need_setns;
 	RC_CHK_ACCESS(nnsi)->in_pidns = in_pidns;
+	RC_CHK_ACCESS(nnsi)->host_mntns = host_mntns;
 	mutex_unlock(nsinfo__lock(nnsi));
 
 	return nnsi;
@@ -453,6 +458,35 @@ bool nsinfo__need_setns(const struct nsinfo *nsi)
 	return ret;
 }
 
+/*
+ * Non-blocking check for whether future lookups using @nsi may enter (or once
+ * entered) another mount namespace. Does not trigger lazy /proc initialization
+ * so it is safe to call under memory pressure and locks; conservatively returns
+ * true if @nsi->lock is contended, @nsi has a recorded foreign mount namespace,
+ * or @nsi is still live without having confirmed the host mount namespace
+ * (including uninitialized nsinfo or failed /proc/ns/mnt stat). An exited
+ * @nsi with no recorded foreign mntns_ino will never call setns() or chroot on
+ * future lookups (e.g., offline perf report) and returns false; callers that
+ * also need to remember whether an already-loaded symbol table came from a
+ * foreign namespace track nscookie__entered() / chroot at load time.
+ */
+bool nsinfo__try_may_enter_mntns(const struct nsinfo *nsi)
+{
+	bool foreign;
+
+	if (!nsi)
+		return false;
+
+	if (!mutex_trylock(nsinfo__lock(nsi)))
+		return true;
+
+	foreign = RC_CHK_ACCESS(nsi)->need_setns ||
+		  RC_CHK_ACCESS(nsi)->mntns_ino != 0 ||
+		  (!RC_CHK_ACCESS(nsi)->exited && !RC_CHK_ACCESS(nsi)->host_mntns);
+	mutex_unlock(nsinfo__lock(nsi));
+	return foreign;
+}
+
 void nsinfo__clear_need_setns(struct nsinfo *nsi)
 {
 	if (!nsi)
diff --git a/tools/perf/util/namespaces.h b/tools/perf/util/namespaces.h
index 441cab597ae4..95fc37b56d80 100644
--- a/tools/perf/util/namespaces.h
+++ b/tools/perf/util/namespaces.h
@@ -42,6 +42,7 @@ DECLARE_RC_STRUCT(nsinfo) {
 	bool			exited __guarded_by(&lock);
 	bool			need_setns __guarded_by(&lock);
 	bool			in_pidns __guarded_by(&lock);
+	bool			host_mntns __guarded_by(&lock);
 	refcount_t		refcnt;
 };
 
@@ -63,6 +64,7 @@ bool nsinfo__inited(const struct nsinfo *nsi);
 bool nsinfo__exited(const struct nsinfo *nsi);
 ino_t nsinfo__mntns_ino(const struct nsinfo *nsi);
 bool nsinfo__need_setns(const struct nsinfo *nsi);
+bool nsinfo__try_may_enter_mntns(const struct nsinfo *nsi);
 void nsinfo__clear_need_setns(struct nsinfo *nsi);
 void nsinfo__set_exited(struct nsinfo *nsi);
 bool nsinfo__check_proc(struct nsinfo *nsi);
@@ -77,6 +79,11 @@ void nsinfo__set_in_pidns(struct nsinfo *nsi);
 void nsinfo__mountns_enter(struct nsinfo *nsi, struct nscookie *nc);
 void nsinfo__mountns_exit(struct nscookie *nc);
 
+static inline bool nscookie__entered(const struct nscookie *nc)
+{
+	return nc && nc->newns >= 0;
+}
+
 char *nsinfo__realpath(const char *path, struct nsinfo *nsi);
 int nsinfo__stat(const char *filename, struct stat *st, struct nsinfo *nsi);
 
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
2.98.0.rc1.278.g4ba0cf19fe-goog

