Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272978;
	b=uAqL7ZKnfYGyzKP0veI9oZD2AtlEp7jRrlmebMfDLK3qFwMkgW6rBhXzNBLjz+KSedeG
	 I2PYWBP6RcODh5fIjooTMStoRbPw3MdSA7QFajd4O/O4ADyzgGblb+KEJoOCE/9ToZB/L
	 PfZIR9iXFvirPGWaqv6WxvDKVO30arDc2giHr2msmJ7mrXszVkXmfdzmErQXfgkuJK2Zz
	 k8KkkZf8ANs1oCooVsV6ky1xzxu+M2r39z6OZQw8qizP2u8b46hg4134g62IVMRtcaaUh
	 k9NyVOIzdB86m+qPz1j2jBaQmsIYwz1BedWDHkSngTrFpYZeLZ50tk920LShOI5QmCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Wt0aX3b16QqzRZBLYNU5nhWGdcIeXR+s6b5K2PUZAFw=;
	b=CERpRcnC7zWrxKIfH2++cWZksdNgau2YWm4ScVppn7Rw0xN+cGd2nxj7NXI+GNhWYmLj
	 REBLyvMp8129XdKYlu47booP0sgoPLgl1rDQKoF1jdL0OEkd78PtWnvR+cm2TMLHL956a
	 XAVWLgkToAhJyJ1w3HsvkvrXybeaCyDXvMtqpZrbbO2vximkxxqm1bGgAYfnlPcsyUhHp
	 SSWLoqLxaeR7xKYg7RzuKKj2c6sBi/EqyfHi0N9fZzcv+HeHJST/WRsDAm0Ghjn5ZMc3O
	 oKsz1oR6NQX2e0OfWdLaBTJPPe0nJc+09b+lAWw4dPsKTjkRaHLbZqtvv1QYo6CHejg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QTo47ExX;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3587606A321
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3587606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QTo47ExX
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso4423590c88.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272977; x=1797877777; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wt0aX3b16QqzRZBLYNU5nhWGdcIeXR+s6b5K2PUZAFw=;
        b=QTo47ExXBPMgo6vg7SxtZ5wklrnj6aABMaOBJQWKA3XiNpciXm+yGQTooXNnEvkXwW
         jZa2rKgEu182SN/rxfyPi7dM6z7FizQax8U7KUP2Bi8Ky9JcdjaWiA82yFgLnNmNFgNZ
         WhnwnDIYuS3PnZzUwdKwERTb3S4A/p3S+o7XgQIhVw0VRhdavoQYLt7468p8cosHM5WV
         PTRfRGkRIMxsZ2OUW1Zc3lLIfQeaBDBYcGEHVvskcr4c6/jYcAuyc3j1OA2wrVacEMPC
         9MhwMyIQjinlOSNa5S4/XfLw06oDxpA2vxZtn5A5b7M+k49WgZ9zGcICVf/dk2/87UaL
         pxDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272977; x=1797877777;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wt0aX3b16QqzRZBLYNU5nhWGdcIeXR+s6b5K2PUZAFw=;
        b=WijXUnqy+9+ZD7LkWxv95fBaToEoHciUaw2mTf22FgsZsutL9iJz2Q4Eq4dSH9olzb
         H8CyyBCFxP26qJIz4R9KHPK31kn/jLs+38efj6eZENfimQFLQYZpVmSiSrMvPOzVPkP1
         GKip1FNaQvox78VqqOQBOamoDh5pRgZ2wylJQgAs4gAhNCd/Mq9+pS98gIcj7baCPNuH
         zNxmLKpLl88if1MZo9yy9UNU43qUpwfHvKCducmYIkyR+8y4yZ1fp1fbIX9GPrF+lPT2
         N8+0/HMH6bZVVxnuDhxnqWc8rcFM/+dZkN4m+jai9/wyiBQrXh2iaV8GbJJbvASaD+n/
         PWaQ==
X-Gm-Message-State: APuU4Z+MA9xxr5fKszkrgrWaXj6LGP6B0G3vYXo775i2YJRNXd0HLTLW
	3EN+wxxSLKJOHwqNIy+m0V4IcwxfAx6WEPZA6xdmx2CaHrFnFbmQfsELC9ZYwZO6fYR/XDhh2Fz
	oZqaNBzkWMw==
X-Received: from dlbay9.prod.google.com ([2002:a05:7022:6609:b0:1b6:1f27:7f68])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4582:20b0:1b6:21ea:e5b4
 with SMTP id a92af1059eb24-1b6252f0297mr4391661c88.40.1797272976631; Mon, 14
 Dec 2026 10:29:36 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:09 -0800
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
Message-ID: <20261214182919.602130-6-irogers@google.com>
Subject: [PATCH v13 05/15] perf dso: Synchronize dso_cache access and make
 loaded and binary_type atomic
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Prepare struct dso for concurrent cache and symbol shrinking:
- Add down_write_trylock() to rwsem and a dedicated rw_semaphore
  (dso->data.cache_lock) to synchronize dso->data.cache instead of
  overloading dso__lock(dso). This preserves the perf_singlethreaded
  fast path on hot dso_cache_io() callers (such as Intel PT and
  CoreSight instruction decoding), allows concurrent multi-threaded
  cache reads, and avoids stalling cache hits behind dso__load() or
  addr2line subprocesses.
- Split __dso_cache__free() and __dso_cache__insert() with
  __must_hold(dso__cache_lock(dso)), returning the populated node from
  dso_cache__populate() so dso_cache_io() takes cache_lock once across
  insert and dso_cache__memcpy() without an unlocked gap or retry loop.
- Make dso->loaded an _Atomic bool accessed with acquire/release
  ordering, and avoid redundant dso__set_loaded() writes when
  dso__load() finds the DSO already loaded under dso__lock(dso).
- Move dso->binary_type and dso->bintype_searched out of the shared
  bitfield into _Atomic fields, publish binary_type before
  bintype_searched with release ordering in
  dso__find_binary_type_locked() (passing is_kallsyms=false explicitly
  via __dso__build_id_filename() for DSO_BINARY_TYPE__BUILD_ID_CACHE*
  instead of relying on speculative binary_type mutation during the
  probe loop, and checking that binary_type/bintype_searched were not
  updated concurrently on EMFILE retry exit), and add a lockless acquire
  fast path in dso__find_binary_type(). This eliminates C11 bitfield
  data races against sibling fields (such as annotate_warned,
  debuginfo_warned, dbginfo_type, and has_srcline) and removes
  steady-state dso__data_open_lock / dso__lock(dso) acquisitions from
  hot trace-decoding and unwinding paths.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dso.c    | 129 ++++++++++++++++++++++++---------------
 tools/perf/util/dso.h    |  28 ++++++---
 tools/perf/util/rwsem.c  |  10 +++
 tools/perf/util/rwsem.h  |   1 +
 tools/perf/util/symbol.c |   3 +-
 5 files changed, 112 insertions(+), 59 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 5a549c7feca6..93f328eea0a1 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -3,6 +3,7 @@
 
 #include <assert.h>
 #include <errno.h>
+#include <stdatomic.h>
 #include <stdlib.h>
 
 #include <asm/bug.h>
@@ -165,12 +166,12 @@ int dso__read_binary_type_filename(const struct dso *dso,
 		break;
 	}
 	case DSO_BINARY_TYPE__BUILD_ID_CACHE:
-		if (dso__build_id_filename(dso, filename, size, false) == NULL)
+		if (__dso__build_id_filename(dso, filename, size, false, false) == NULL)
 			ret = -1;
 		break;
 
 	case DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO:
-		if (dso__build_id_filename(dso, filename, size, true) == NULL)
+		if (__dso__build_id_filename(dso, filename, size, true, false) == NULL)
 			ret = -1;
 		break;
 
@@ -855,6 +856,7 @@ static int dso__find_binary_type_locked(struct dso *dso)
 		dso__symtab_type(dso),
 		DSO_BINARY_TYPE__NOT_FOUND,
 	};
+	enum dso_binary_type type;
 	int i = 0;
 	char *path;
 	bool found = false;
@@ -863,9 +865,9 @@ static int dso__find_binary_type_locked(struct dso *dso)
 
 	if (dso__bintype_searched(dso))
 		return dso__binary_type(dso);
-	dso__set_bintype_searched(dso);
 
-	switch (dso__binary_type(dso)) {
+	type = dso__binary_type(dso);
+	switch (type) {
 	case DSO_BINARY_TYPE__KALLSYMS:
 	case DSO_BINARY_TYPE__GUEST_KALLSYMS:
 	case DSO_BINARY_TYPE__VMLINUX:
@@ -874,13 +876,15 @@ static int dso__find_binary_type_locked(struct dso *dso)
 	case DSO_BINARY_TYPE__GUEST_KCORE:
 		/* Nothing to do with kernel images */
 		WARN_ON(!dso__kernel(dso));
-		return dso__binary_type(dso);
+		dso__set_bintype_searched(dso);
+		return type;
 	case DSO_BINARY_TYPE__BPF_PROG_INFO:
 	case DSO_BINARY_TYPE__BPF_IMAGE:
 	case DSO_BINARY_TYPE__OOL:
 	case DSO_BINARY_TYPE__JAVA_JIT:
 		/* Same for the special DSOs */
-		return dso__binary_type(dso);
+		dso__set_bintype_searched(dso);
+		return type;
 	case DSO_BINARY_TYPE__GUEST_KMODULE:
 	case DSO_BINARY_TYPE__GUEST_KMODULE_COMP:
 	case DSO_BINARY_TYPE__SYSTEM_PATH_KMODULE:
@@ -906,10 +910,9 @@ static int dso__find_binary_type_locked(struct dso *dso)
 
 	do {
 		struct nscookie nsc;
-		enum dso_binary_type type = binary_type_data[i++];
 		bool nsenter = false;
 
-		dso__set_binary_type(dso, type);
+		type = binary_type_data[i++];
 
 		errno = 0;
 		path = __dso__get_filename(dso, "", &decomp, type, &nsc, &nsenter);
@@ -928,18 +931,18 @@ static int dso__find_binary_type_locked(struct dso *dso)
 			nsinfo__mountns_exit(&nsc);
 
 		if (found)
-			return type;
+			break;
 		else if (saved_errno == EMFILE)
 			goto open_err;
 
-	} while (dso__binary_type(dso) != DSO_BINARY_TYPE__NOT_FOUND);
+	} while (type != DSO_BINARY_TYPE__NOT_FOUND);
 
-	return dso__binary_type(dso);
+	dso__set_binary_type(dso, type);
+	dso__set_bintype_searched(dso);
+	return type;
 
 open_err:
 	/* Too many open files.  Allow retry after closing one. */
-	RC_CHK_ACCESS(dso)->bintype_searched = 0;
-	dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
 	return -1;
 }
 
@@ -947,11 +950,13 @@ static int dso__find_binary_type_locked(struct dso *dso)
 static int __dso__find_binary_type(struct dso *dso)
 	__must_hold(&dso__data_open_lock)
 {
+	enum dso_binary_type orig_type = DSO_BINARY_TYPE__NOT_FOUND;
 	int ret;
 	int retry = 0;
 
 again:
 	mutex_lock(dso__lock(dso));
+	orig_type = dso__binary_type(dso);
 	ret = dso__find_binary_type_locked(dso);
 	mutex_unlock(dso__lock(dso));
 
@@ -964,8 +969,12 @@ static int __dso__find_binary_type(struct dso *dso)
 
 	if (ret == -1) {
 		mutex_lock(dso__lock(dso));
+		if (!dso__bintype_searched(dso) &&
+		    dso__binary_type(dso) == orig_type) {
+			dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
+			dso__set_bintype_searched(dso);
+		}
 		ret = dso__binary_type(dso);
-		dso__set_bintype_searched(dso);
 		mutex_unlock(dso__lock(dso));
 	}
 
@@ -977,6 +986,9 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
 {
 	int ret;
 
+	if (dso__bintype_searched(dso))
+		return dso__binary_type(dso);
+
 	mutex_lock(&dso__data_open_lock);
 	ret = __dso__find_binary_type(dso);
 	mutex_unlock(&dso__data_open_lock);
@@ -1094,12 +1106,12 @@ static int bpf_size(struct dso *dso)
 #endif // HAVE_LIBBPF_SUPPORT
 
 static void
-dso_cache__free(struct dso *dso)
+__dso_cache__free(struct dso *dso)
+	__must_hold(dso__cache_lock(dso))
 {
 	struct rb_root *root = &dso__data(dso)->cache;
 	struct rb_node *next = rb_first(root);
 
-	mutex_lock(dso__lock(dso));
 	while (next) {
 		struct dso_cache *cache;
 
@@ -1108,10 +1120,18 @@ dso_cache__free(struct dso *dso)
 		rb_erase(&cache->rb_node, root);
 		free(cache);
 	}
-	mutex_unlock(dso__lock(dso));
+}
+
+static void
+dso_cache__free(struct dso *dso)
+{
+	down_write(dso__cache_lock(dso));
+	__dso_cache__free(dso);
+	up_write(dso__cache_lock(dso));
 }
 
 static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
+	__must_hold_shared(dso__cache_lock(dso))
 {
 	const struct rb_root *root = &dso__data(dso)->cache;
 	struct rb_node * const *p = &root->rb_node;
@@ -1137,7 +1157,8 @@ static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
 }
 
 static struct dso_cache *
-dso_cache__insert(struct dso *dso, struct dso_cache *new)
+__dso_cache__insert(struct dso *dso, struct dso_cache *new)
+	__must_hold(dso__cache_lock(dso))
 {
 	struct rb_root *root = &dso__data(dso)->cache;
 	struct rb_node **p = &root->rb_node;
@@ -1145,7 +1166,6 @@ dso_cache__insert(struct dso *dso, struct dso_cache *new)
 	struct dso_cache *cache;
 	u64 offset = new->offset;
 
-	mutex_lock(dso__lock(dso));
 	while (*p != NULL) {
 		u64 end;
 
@@ -1158,16 +1178,12 @@ dso_cache__insert(struct dso *dso, struct dso_cache *new)
 		else if (offset >= end)
 			p = &(*p)->rb_right;
 		else
-			goto out;
+			return cache;
 	}
 
 	rb_link_node(&new->rb_node, parent, p);
 	rb_insert_color(&new->rb_node, root);
-
-	cache = NULL;
-out:
-	mutex_unlock(dso__lock(dso));
-	return cache;
+	return NULL;
 }
 
 static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
@@ -1227,7 +1243,6 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
 	struct dso_cache *cache;
-	struct dso_cache *old;
 
 	cache = zalloc(sizeof(*cache) + DSO__DATA_CACHE_SIZE);
 	if (!cache) {
@@ -1251,38 +1266,49 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 
 	cache->offset = cache_offset;
 	cache->size   = *ret;
-
-	old = dso_cache__insert(dso, cache);
-	if (old) {
-		/* we lose the race */
-		free(cache);
-		cache = old;
-	}
-
 	return cache;
 }
 
-static struct dso_cache *dso_cache__find(struct dso *dso,
-					 struct machine *machine,
-					 u64 offset,
-					 ssize_t *ret)
-{
-	struct dso_cache *cache = __dso_cache__find(dso, offset);
-
-	return cache ? cache : dso_cache__populate(dso, machine, offset, ret);
-}
-
 static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
 			    u64 offset, u8 *data, ssize_t size, bool out)
 {
-	struct dso_cache *cache;
+	struct dso_cache *cache, *old;
 	ssize_t ret = 0;
 
-	cache = dso_cache__find(dso, machine, offset, &ret);
+	if (out) {
+		down_read(dso__cache_lock(dso));
+		cache = __dso_cache__find(dso, offset);
+		if (cache) {
+			ret = dso_cache__memcpy(cache, offset, data, size, true);
+			up_read(dso__cache_lock(dso));
+			return ret;
+		}
+		up_read(dso__cache_lock(dso));
+	} else {
+		down_write(dso__cache_lock(dso));
+		cache = __dso_cache__find(dso, offset);
+		if (cache) {
+			ret = dso_cache__memcpy(cache, offset, data, size, false);
+			up_write(dso__cache_lock(dso));
+			return ret;
+		}
+		up_write(dso__cache_lock(dso));
+	}
+
+	cache = dso_cache__populate(dso, machine, offset, &ret);
 	if (!cache)
 		return ret;
 
-	return dso_cache__memcpy(cache, offset, data, size, out);
+	down_write(dso__cache_lock(dso));
+	old = __dso_cache__insert(dso, cache);
+	if (old) {
+		/* we lose the race */
+		free(cache);
+		cache = old;
+	}
+	ret = dso_cache__memcpy(cache, offset, data, size, out);
+	up_write(dso__cache_lock(dso));
+	return ret;
 }
 
 /*
@@ -1841,7 +1867,7 @@ int dso__name_len(const struct dso *dso)
 
 bool dso__loaded(const struct dso *dso)
 {
-	return RC_CHK_ACCESS(dso)->loaded;
+	return atomic_load_explicit(&RC_CHK_ACCESS(dso)->loaded, memory_order_acquire);
 }
 
 bool dso__sorted_by_name(const struct dso *dso)
@@ -1876,10 +1902,11 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		dso->data_types = RB_ROOT;
 		dso->global_vars = RB_ROOT;
 		dso->symtab_type = DSO_BINARY_TYPE__NOT_FOUND;
-		dso->binary_type = DSO_BINARY_TYPE__NOT_FOUND;
+		atomic_init(&dso->binary_type, DSO_BINARY_TYPE__NOT_FOUND);
+		atomic_init(&dso->bintype_searched, false);
 		dso->dbginfo_type = DSO_BINARY_TYPE__NOT_FOUND;
 		dso->is_64_bit = (sizeof(void *) == 8);
-		dso->loaded = 0;
+		atomic_init(&dso->loaded, false);
 		dso->rel = 0;
 		dso->has_srcline = 1;
 		dso->a2l_fails = 1;
@@ -1890,6 +1917,7 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		mutex_init(&dso->lock);
 		refcount_set(&dso->refcnt, 1);
 		data = &dso->data;
+		init_rwsem(&data->cache_lock);
 		data->cache = RB_ROOT;
 		data->fd = -1;
 		data->status = DSO_DATA_STATUS_UNKNOWN;
@@ -1928,6 +1956,7 @@ void dso__delete(struct dso *dso)
 	dso__data_close(dso);
 	auxtrace_cache__free(RC_CHK_ACCESS(dso)->auxtrace_cache);
 	dso_cache__free(dso);
+	exit_rwsem(dso__cache_lock(dso));
 	dso__free_a2l(dso);
 	dso__free_a2l_libbfd(dso);
 	dso__free_libdw(dso);
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 75483598e093..b92f7e54e968 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -6,6 +6,7 @@
 #include <linux/types.h>
 #include <linux/rbtree.h>
 #include <sys/types.h>
+#include <stdatomic.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <linux/bitops.h>
@@ -303,6 +304,7 @@ struct dso_cache {
 };
 
 struct dso_data {
+	struct rw_semaphore cache_lock;
 	struct rb_root	 cache;
 	struct list_head open_entry;
 	int		 fd;
@@ -369,7 +371,6 @@ DECLARE_RC_STRUCT(dso) {
 	 * the binary or the debug file.  Let's separate them.
 	 */
 	enum dso_binary_type	symtab_type:8;
-	enum dso_binary_type	binary_type:8;
 	enum dso_binary_type	dbginfo_type:8;
 	enum dso_space_type	kernel:2;
 	enum dso_swap_type	needs_swap:2;
@@ -384,9 +385,10 @@ DECLARE_RC_STRUCT(dso) {
 	u8		 short_name_allocated:1;
 	u8		 long_name_allocated:1;
 	u8		 is_64_bit:1;
-	u8		 bintype_searched:1;
 	u8		 debuginfo_searched:1;
-	bool		 loaded;
+	_Atomic u8	 binary_type;
+	_Atomic bool	 bintype_searched;
+	_Atomic bool	 loaded;
 	/* Under the DSO lock. */
 	enum dso_lazy_names lazy_names;
 	u8		 rel;
@@ -644,7 +646,7 @@ static inline enum dso_load_errno *dso__load_errno(struct dso *dso)
 
 static inline void dso__set_loaded(struct dso *dso)
 {
-	RC_CHK_ACCESS(dso)->loaded = true;
+	atomic_store_explicit(&RC_CHK_ACCESS(dso)->loaded, true, memory_order_release);
 }
 
 static inline enum dso_lazy_names dso__lazy_names(const struct dso *dso)
@@ -663,6 +665,12 @@ static inline struct mutex *dso__lock(struct dso *dso)
 	return &RC_CHK_ACCESS(dso)->lock;
 }
 
+static inline struct rw_semaphore *dso__cache_lock(struct dso *dso)
+	__returns_ctx_lock(&RC_CHK_ACCESS(dso)->data.cache_lock)
+{
+	return &RC_CHK_ACCESS(dso)->data.cache_lock;
+}
+
 static inline const char *dso__long_name(const struct dso *dso)
 {
 	return RC_CHK_ACCESS(dso)->long_name;
@@ -979,22 +987,26 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso);
 
 static inline enum dso_binary_type dso__binary_type(const struct dso *dso)
 {
-	return RC_CHK_ACCESS(dso)->binary_type;
+	return atomic_load_explicit(&RC_CHK_ACCESS(dso)->binary_type,
+				    memory_order_relaxed);
 }
 
 static inline void dso__set_binary_type(struct dso *dso, enum dso_binary_type bt)
 {
-	RC_CHK_ACCESS(dso)->binary_type = bt;
+	atomic_store_explicit(&RC_CHK_ACCESS(dso)->binary_type, bt,
+			      memory_order_relaxed);
 }
 
 static inline bool dso__bintype_searched(const struct dso *dso)
 {
-	return RC_CHK_ACCESS(dso)->bintype_searched;
+	return atomic_load_explicit(&RC_CHK_ACCESS(dso)->bintype_searched,
+				    memory_order_acquire);
 }
 
 static inline void dso__set_bintype_searched(struct dso *dso)
 {
-	RC_CHK_ACCESS(dso)->bintype_searched = 1;
+	atomic_store_explicit(&RC_CHK_ACCESS(dso)->bintype_searched, true,
+			      memory_order_release);
 }
 
 static inline bool dso__is_vmlinux(const struct dso *dso)
diff --git a/tools/perf/util/rwsem.c b/tools/perf/util/rwsem.c
index cc720b482333..ee0af897d135 100644
--- a/tools/perf/util/rwsem.c
+++ b/tools/perf/util/rwsem.c
@@ -59,6 +59,16 @@ int down_write(struct rw_semaphore *sem)
 #endif
 }
 
+bool down_write_trylock(struct rw_semaphore *sem)
+	__no_context_analysis
+{
+#if RWS_ERRORCHECK
+	return mutex_trylock(&sem->mtx);
+#else
+	return perf_singlethreaded ? true : (pthread_rwlock_trywrlock(&sem->lock) == 0);
+#endif
+}
+
 int up_write(struct rw_semaphore *sem)
 	__no_context_analysis
 {
diff --git a/tools/perf/util/rwsem.h b/tools/perf/util/rwsem.h
index 235bb63c92d0..a777408c0400 100644
--- a/tools/perf/util/rwsem.h
+++ b/tools/perf/util/rwsem.h
@@ -25,6 +25,7 @@ int down_read(struct rw_semaphore *sem) __acquires_shared(sem);
 int up_read(struct rw_semaphore *sem) __releases_shared(sem);
 
 int down_write(struct rw_semaphore *sem) __acquires(sem);
+bool down_write_trylock(struct rw_semaphore *sem) __cond_acquires(true, sem);
 int up_write(struct rw_semaphore *sem) __releases(sem);
 
 #endif /* _PERF_RWSEM_H */
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index c5f4b6ef0af0..f1a9a3250cfd 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -2474,7 +2474,7 @@ int dso__load(struct dso *dso, struct map *map)
 	/* check again under the dso->lock */
 	if (dso__loaded(dso)) {
 		ret = 1;
-		goto out;
+		goto out_unlock;
 	}
 
 	kmod = dso__is_kmod(dso);
@@ -2655,6 +2655,7 @@ int dso__load(struct dso *dso, struct map *map)
 		ret = 0;
 out:
 	dso__set_loaded(dso);
+out_unlock:
 	mutex_unlock(dso__lock(dso));
 
 	return ret;
-- 
2.56.1.987.g2ec0ab4260-goog

