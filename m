Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400431;
	b=Wrp8kvFd2AZv/osVEZDkOgE8EjFHAV21FTTKUE76sceFG9DWVcxW4EYIvq8avCtm3lzK
	 LmLSsjfkR15vNGxPkm8V1XjqGTPoW5SeTw+HiQyqld17L/Qz/rhTp2kyVg3mcX7rWe8pj
	 kRPVhe1CiyGD6EO+rzzzj4gXPonOh9S++o7RRSEZXq9x9bnITve3hwWIe2sekiTurM6PU
	 ucgXhfXvt6yVvg1kfEfOdjLxyoNENRd8fwtMmwVSS0EFl7fFVERzR4ZSeyvXzS7icV28a
	 0mK8OkAWOnuCkvdrRxIONS0mb6WnGs2fcljouW/UZoS1kVYDXdLf3GS469NEe5re9YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BT/CIbGA4MxusLQR3W5Tb/j+JaAQdFNbknVEu2Qy0Uc=;
	b=PjGw/s3XV/Mqkn0qLeLa4G73n5R7LdkRZg/9X/zWa/DXsA/CMjF2pXsvKPfrfel7XTP/
	 6aTBCbrkXW4UKvfU+vQ7P1Z5vxa5SPZSPmgX8CavuVjWs3BCLhX+oe6fRAx+9Ej4t0zfG
	 ViZX1HgZ580vCuNwW0+80sCVLXESJFPfXbZPOlDcfoOVBWdZrR6xF2qWFnPEhkswEqo/P
	 TS9VZTOt90BA4s+TJ3zxMAs/X2ps3BnsO4ZDzGI4C6O5GCtWywW9WuanXo3umjRiY6j66
	 pVBKmCJWM1lCUOp4eCYZjrCEqRC0h3HOB3zbgVScJTqTaz9nC+asmhV2/pWrUNwcRSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Enc5bDAj;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B19606A336
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B19606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Enc5bDAj
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86442dd436dso1700803a34.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400430; x=1798005230; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BT/CIbGA4MxusLQR3W5Tb/j+JaAQdFNbknVEu2Qy0Uc=;
        b=Enc5bDAjpiDpXFhb5XxxmOG4fQDJeQ54dZMcYcQsOI67f7k8PC99imU8P9Fw9/BAQE
         gaJqdDzr8lDW6orYQr7qQM8xf+4LBuztnbIXzsLPFHC+nSrsZ/b6UkA4VeaSlrxy4l+6
         jVtAlY8IG6ciLU4mh8F8iovT6U+wItBfcGIFAL/VlDtfMX+Jazfbfq4r+tJ6hOzg/adm
         zhBPTZ5QuKUxrUuExnXR8jr+LAisvrMxUPL6cRm5dFwexf9+yHUsgTDjeLtBEDpdM2bm
         jlFjBmEPR/Kub33NX0tAiaiE6uoNl1Jmt8VVxxuV83dw6Uer4jfVvIRDyGbttEQfWgWD
         /hfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400430; x=1798005230;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BT/CIbGA4MxusLQR3W5Tb/j+JaAQdFNbknVEu2Qy0Uc=;
        b=csHv43JuJn4og8HzZj/TvhQaPtc/ax3KpsnfOPMyFzWd62A+ZG87CCHMrIQOQbVfcF
         67Q8Huf1N6wQZ5t+cfFkbKd5CDTyTKcaTb2yxL8HCbnWhQfDNY+lIu6xxI5szmTVuyD1
         md7G+22hBt2wp4NcfcfcbgBs/L2ngtWHAi3/5HWoCrErjxLg6GCyETyIu3fRkpLUGnH2
         cPVbidYK4JQauaZtlkGbgk5iYj47/rAEwElabIKjQNdHFdGipFswAiasmGJSPjkvRFRg
         Rbl6RuYqw8h9YZIWEQGpaLxIz+4skE2eXRRPC0ifOxZ2nq19Mit7Bf0WOkZPc/d9aV0o
         VTAg==
X-Gm-Message-State: AB4q+uE4wGCFz7SP6PUVKFevrS6T29QTPnGuhGixH2wiPytrBmM54aS1
	Hz1T1JVgH80mX0tgbxBWQbGjdL6Dpb5A48y2r8uxf2T1hj+MHtouJv317LMUVkekkX6USPYuyYu
	XN4ljLa/bRQ==
X-Received: from otfu23.prod.google.com ([2002:a05:6830:2357:b0:866:11ae:5052])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:3d8f:b0:862:a9cc:75cb
 with SMTP id 46e09a7af769-8661cf64950mr733348a34.34.1797400430083; Tue, 15
 Dec 2026 21:53:50 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:01 -0800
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
Message-ID: <20261216055313.281856-13-irogers@google.com>
Subject: [PATCH v14 12/24] perf dso: Synchronize dso_cache access with dso->data.cache_lock
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add down_write_trylock() to rwsem and introduce a dedicated rw_semaphore
(dso->data.cache_lock) to synchronize dso->data.cache instead of
overloading dso__lock(dso). This preserves the perf_singlethreaded fast
path on hot dso_cache_io() callers (such as Intel PT and CoreSight
instruction decoding), allows concurrent multi-threaded cache reads, and
avoids stalling cache hits behind dso__load() or addr2line subprocesses.

Split __dso_cache__free() and __dso_cache__insert() with
__must_hold(dso__cache_lock(dso)), returning the populated node from
dso_cache__populate() so dso_cache_io() holds cache_lock across insert
and dso_cache__memcpy() without an unlocked gap or retry loop.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dso.c   | 82 ++++++++++++++++++++++++-----------------
 tools/perf/util/dso.h   |  8 ++++
 tools/perf/util/rwsem.c | 10 +++++
 tools/perf/util/rwsem.h |  2 +
 4 files changed, 69 insertions(+), 33 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 56fac827e0d4..2246cdd541d7 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1096,12 +1096,12 @@ static int bpf_size(struct dso *dso)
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
 
@@ -1110,10 +1110,18 @@ dso_cache__free(struct dso *dso)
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
@@ -1139,7 +1147,8 @@ static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
 }
 
 static struct dso_cache *
-dso_cache__insert(struct dso *dso, struct dso_cache *new)
+__dso_cache__insert(struct dso *dso, struct dso_cache *new)
+	__must_hold(dso__cache_lock(dso))
 {
 	struct rb_root *root = &dso__data(dso)->cache;
 	struct rb_node **p = &root->rb_node;
@@ -1147,7 +1156,6 @@ dso_cache__insert(struct dso *dso, struct dso_cache *new)
 	struct dso_cache *cache;
 	u64 offset = new->offset;
 
-	mutex_lock(dso__lock(dso));
 	while (*p != NULL) {
 		u64 end;
 
@@ -1160,16 +1168,12 @@ dso_cache__insert(struct dso *dso, struct dso_cache *new)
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
@@ -1229,7 +1233,6 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
 	struct dso_cache *cache;
-	struct dso_cache *old;
 
 	cache = zalloc(sizeof(*cache) + DSO__DATA_CACHE_SIZE);
 	if (!cache) {
@@ -1253,38 +1256,49 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 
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
@@ -1892,6 +1906,7 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		mutex_init(&dso->lock);
 		refcount_set(&dso->refcnt, 1);
 		data = &dso->data;
+		init_rwsem(&data->cache_lock);
 		data->cache = RB_ROOT;
 		data->fd = -1;
 		data->status = DSO_DATA_STATUS_UNKNOWN;
@@ -1930,6 +1945,7 @@ void dso__delete(struct dso *dso)
 	dso__data_close(dso);
 	auxtrace_cache__free(RC_CHK_ACCESS(dso)->auxtrace_cache);
 	dso_cache__free(dso);
+	exit_rwsem(dso__cache_lock(dso));
 	dso__free_a2l(dso);
 	dso__free_a2l_libbfd(dso);
 	dso__free_libdw(dso);
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 75483598e093..bbdf3318e8db 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -13,6 +13,7 @@
 #include "build-id.h"
 #include "debuginfo.h"
 #include "mutex.h"
+#include "rwsem.h"
 #include "symbol.h"
 #include <internal/rc_check.h>
 
@@ -303,6 +304,7 @@ struct dso_cache {
 };
 
 struct dso_data {
+	struct rw_semaphore cache_lock;
 	struct rb_root	 cache;
 	struct list_head open_entry;
 	int		 fd;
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
index 235bb63c92d0..e8b9e2c1f3c8 100644
--- a/tools/perf/util/rwsem.h
+++ b/tools/perf/util/rwsem.h
@@ -2,6 +2,7 @@
 #define _PERF_RWSEM_H
 
 #include <pthread.h>
+#include <stdbool.h>
 #include "mutex.h"
 
 /*
@@ -25,6 +26,7 @@ int down_read(struct rw_semaphore *sem) __acquires_shared(sem);
 int up_read(struct rw_semaphore *sem) __releases_shared(sem);
 
 int down_write(struct rw_semaphore *sem) __acquires(sem);
+bool down_write_trylock(struct rw_semaphore *sem) __cond_acquires(true, sem);
 int up_write(struct rw_semaphore *sem) __releases(sem);
 
 #endif /* _PERF_RWSEM_H */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

