Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400457;
	b=wJhnixVa+W7UfdKrUlG20QHWpvq2CerX4y99xhbNEcfCCFkBGE++PUyxsRyKl2SgMZSS
	 IqGkQEadK1TPBhNn8dIQSd/0q2RJLcd+0DnjGet0oDFEJanim3KIqHs8F9x4YpdmDvKfL
	 wJcOeB5PEuqv8wW7bU/W9dFj/zncyunU18LVf8QTDhmevzJjfI1lXgEGnl1FLkJT8TxNK
	 vzc7hVCeM6JVT8wywk5mi9NCnuubkVTOFcAwU8q7rkhPD/gIe+QAfAAubY9zYWXVo4sVz
	 0k5s13TSBawKCpSZSeRKZ1L3gyaUqZG+ErP/fBsdP+fiShwsaneECP4yx9q5wCFvsaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=J3GxivZpNW64FJ6PPLyYpEyUVVcJIayHIPLX32JKGDA=;
	b=OWPlGjcBAJ9qaIA+9g7JejfLGh+LIGEzoInn4aN92XJmPz5CWsWwP72FhEgyfoWosHrz
	 nquM9n59yPgiVw5zW7S208z/UamF65PuMHSRSYVK5bXLlnWJdtcMSBlyaIB2RkTk38Ewz
	 4epjWJyv7yn30tfR7cOWqwwzvIlXB8U8EAoJzHnq+cRXoLBiZU/OFkjQjkYcGBMzoHVcp
	 3CBFlaGG9yc7VBipbYwyDEXYE+MfOci7fy4H+7i+6+CYs5oAPuTuADYy2hA8w7xV7oKqD
	 tR2gEfAdY2WTcvPDwqAlqvGj3AFgHw1QExlxnYi9SGN+HQxNJ98VEjKAJE7dJSuk/QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L6TveSXV;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6CB606A682
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6CB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L6TveSXV
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05c68629cso17140385ad.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400456; x=1798005256; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3GxivZpNW64FJ6PPLyYpEyUVVcJIayHIPLX32JKGDA=;
        b=L6TveSXVbts2OtPSTpsWrX0Le/uIoM9hCQACMEikdsxn+WGWkhdgqfhDPW9o8VarOc
         LBRbuBX2KjEV6kTceE7VvEydcL/uwOVnufdd8560jI1jrOBXaYh9eVyy7FrqTDQ69Xya
         Vnmd7VZQN551nvzxJ1GE1JbmanqYVHM8SVn+vpIErA6M8Idk89jgbvfjPvkSseW2WYXJ
         1hBdvx9iv8NT34rlWpeHl/u6kEQvKG3lJ+f+PEduX1ZQvSmkZmjLJwnQVVXWckf45PB0
         maNCNPw8jY26FND8hjuOe9eYRUepDg6uxDigzhxd1Qyqpm8TywRzpIcWw+A0imSpS6yG
         9N4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400456; x=1798005256;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3GxivZpNW64FJ6PPLyYpEyUVVcJIayHIPLX32JKGDA=;
        b=ArH3UpPkVTwSICee/L+UEILl+jGjmPXUIM1YzIuyprlNMLlqdEbJbsGbydDCnY/KrR
         P+Zt7dRwE4frNihvl37YXUtTHDwUKnbt84302CZv8AsFpkGWBYvcHsRP3OZMFmxcR70M
         fjXQGGpTsnKyYJ3khT6IYOtZgTVZg3SsgH54pCsmbQM1/hbUOLyRTWwOIRyq4exHHrIV
         dD4NbeuocQRaWhE6WI1R4leHY+PPCBvmzxqDbGg0In9QOIqNRu97TL+wR+BjFPkt9Gsx
         YUuGcsf93NYyiJC25MFreKQ+th6ocEVFiuI1D5d+6XZEr9BV1sgXHLmoLSgYNRksoXMC
         Vj9Q==
X-Gm-Message-State: AB4q+uGRi+Q0Fv4UXMmCw6r5wnlthnNspJNIsxrKusqWxALiekh8vLNG
	uQLhNjQZRFJe1WjWE8tvWe4XY+QjKrFMDq6OUWcWasgbNVf5os8Ux9vuwNBXiCQRgX6/QIxxsg+
	V4l46SwZrkQ==
X-Received: from plgx17.prod.google.com ([2002:a17:902:ec91:b0:2f0:4522:d39d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1988:b0:2f0:4a4f:635
 with SMTP id d9443c01a7336-2f52126b850mr12947145ad.49.1797400456211; Tue, 15
 Dec 2026 21:54:16 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:11 -0800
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
Message-ID: <20261216055313.281856-23-irogers@google.com>
Subject: [PATCH v14 22/24] perf session: Add dso__session() and session-scoped
 allocation wrappers
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add explicit session-scoped memory allocation wrappers and a coordinated
shrink helper:
- perf_session__shrink_gen(session)
- perf_session__try_shrink_since(session, gen)
- perf_session__try_shrink(session)
- perf_session__malloc(session, size)
- perf_session__zalloc(session, size)
- perf_session__calloc(session, nmemb, size)
- perf_session__realloc(session, ptr, size)
- perf_session__strdup(session, s)

When an allocation fails and returns NULL (excluding nmemb * size
overflow in perf_session__calloc()), if a non-NULL struct perf_session
is provided, perf_session__try_shrink_since() coordinates a shrink pass
across the session's machines, preserves errno across the shrink attempt,
and lets the caller retry the allocation once if either DSO caches or
malloc_trim(0) reclaimed heap memory. This avoids the thrashing overhead
of periodic heuristic shrinking while allowing perf to recover from
memory exhaustion.

Route both perf_session__shrink() and perf_session__try_shrink_since()
through a shared locked helper serialized by machines->shrink_lock with
a thread-local recursion guard (perf_session__in_shrink) and a
word-sized _Atomic(unsigned long) shrink_freed_gen counter incremented
only when a pass actually reclaims memory (avoiding both 64-bit atomics
requiring -latomic on 32-bit architectures and empty-shrink wraparound).
Concurrent OOM callers compare cur_freed_gen != gen to reuse a completed
reclaim without repeating scans; otherwise they fall through to a 100ms
empty-shrink cooldown (shrink_empty_until_ns, armed whenever no DSO
items were reclaimed so trim-only reclaim retries at most once per
window) so sustained OOM coalesces within 100ms while callers arriving
after the cooldown expires run a fresh shrink pass.

Also plumb a back-pointer from struct dsos to its owning struct machine
and make dso->dsos an _Atomic(struct dsos *) accessed with
acquire/release semantics so machine__session(machine) and
dso__session(dso) can safely resolve the active perf_session even if
dsos__add() runs concurrently with lockless lookups.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dso.c     |   8 ++
 tools/perf/util/dso.h     |  10 ++-
 tools/perf/util/dsos.c    |   1 +
 tools/perf/util/dsos.h    |   1 +
 tools/perf/util/machine.c |   5 ++
 tools/perf/util/machine.h |   9 ++
 tools/perf/util/session.c | 178 +++++++++++++++++++++++++++++++++++++-
 tools/perf/util/session.h |  22 +++++
 8 files changed, 229 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 87c8c041059b..43a12d5e8366 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1967,6 +1967,7 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		strcpy(dso->name, name);
 		if (id)
 			dso->id = *id;
+		atomic_init(&dso->dsos, NULL);
 		dso__set_long_name_id(res, dso->name, false);
 		dso__set_short_name(res, dso->name, false);
 		symbols__init(&dso->symbols);
@@ -2048,6 +2049,13 @@ void dso__delete(struct dso *dso)
 	__dso__delete(dso, /*close_data=*/true, /*unannotated=*/false);
 }
 
+struct perf_session *dso__session(const struct dso *dso)
+{
+	struct dsos *dsos = dso ? dso__dsos(dso) : NULL;
+
+	return dsos ? machine__session(dsos->machine) : NULL;
+}
+
 bool dso__can_shrink_symbols(const struct dso *dso)
 {
 	const char *name;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 0e968feeaaa9..0464b1fad4e9 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -21,6 +21,7 @@
 struct machine;
 struct map;
 struct perf_env;
+struct perf_session;
 
 #define DSO__NAME_KALLSYMS	"[kernel.kallsyms]"
 #define DSO__NAME_KCORE		"[kernel.kcore]"
@@ -330,7 +331,7 @@ struct auxtrace_cache;
 
 DECLARE_RC_STRUCT(dso) {
 	struct mutex	 lock;
-	struct dsos	 *dsos;
+	_Atomic(struct dsos *) dsos;
 	struct symbols	 symbols;
 	struct rb_root_cached inlined_nodes;
 	struct rb_root_cached srclines;
@@ -559,14 +560,14 @@ static inline void dso__set_db_id(struct dso *dso, u64 db_id)
 	RC_CHK_ACCESS(dso)->db_id = db_id;
 }
 
-static inline struct dsos *dso__dsos(struct dso *dso)
+static inline struct dsos *dso__dsos(const struct dso *dso)
 {
-	return RC_CHK_ACCESS(dso)->dsos;
+	return atomic_load_explicit(&RC_CHK_ACCESS(dso)->dsos, memory_order_acquire);
 }
 
 static inline void dso__set_dsos(struct dso *dso, struct dsos *dsos)
 {
-	RC_CHK_ACCESS(dso)->dsos = dsos;
+	atomic_store_explicit(&RC_CHK_ACCESS(dso)->dsos, dsos, memory_order_release);
 }
 
 static inline bool dso__header_build_id(struct dso *dso)
@@ -926,6 +927,7 @@ bool dso__try_evict_defer(struct dso *dso, struct dso_shrink_batch *batch);
  * dso__lock(@dso).
  */
 size_t dso__shrink(struct dso *dso);
+struct perf_session *dso__session(const struct dso *dso);
 
 char *dso__filename_with_chroot(const struct dso *dso, const char *filename);
 
diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
index 4eb4a1691b97..fcd8a6531745 100644
--- a/tools/perf/util/dsos.c
+++ b/tools/perf/util/dsos.c
@@ -18,6 +18,7 @@ void dsos__init(struct dsos *dsos)
 {
 	init_rwsem(&dsos->lock);
 
+	dsos->machine = NULL;
 	dsos->cnt = 0;
 	dsos->allocated = 0;
 	dsos->dsos = NULL;
diff --git a/tools/perf/util/dsos.h b/tools/perf/util/dsos.h
index 6761d7346869..976281fa5255 100644
--- a/tools/perf/util/dsos.h
+++ b/tools/perf/util/dsos.h
@@ -22,6 +22,7 @@ struct machine;
  */
 struct dsos {
 	struct rw_semaphore lock;
+	struct machine *machine;
 	struct dso **dsos __pt_guarded_by(&lock) __guarded_by(&lock);
 	unsigned int cnt __guarded_by(&lock);
 	unsigned int allocated __guarded_by(&lock);
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 9b66fe21d4bf..b63869ad1093 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -86,6 +86,7 @@ int machine__init(struct machine *machine, const char *root_dir, pid_t pid)
 	memset(machine, 0, sizeof(*machine));
 	RB_CLEAR_NODE(&machine->rb_node);
 	dsos__init(&machine->dsos);
+	machine->dsos.machine = machine;
 	threads__init(&machine->threads);
 
 	machine->kmaps = maps__new(machine);
@@ -249,6 +250,9 @@ int machines__init(struct machines *machines, struct perf_session *session)
 		return err;
 
 	init_rwsem(&machines->lock);
+	mutex_init(&machines->shrink_lock);
+	atomic_init(&machines->shrink_freed_gen, 0);
+	machines->shrink_empty_until_ns = 0;
 	machines->session = session;
 	machines->host.machines = machines;
 	machines->guests = RB_ROOT_CACHED;
@@ -259,6 +263,7 @@ void machines__exit(struct machines *machines)
 {
 	machine__exit(&machines->host);
 	/* XXX exit guest */
+	mutex_destroy(&machines->shrink_lock);
 	exit_rwsem(&machines->lock);
 }
 
diff --git a/tools/perf/util/machine.h b/tools/perf/util/machine.h
index d53f00e8ef11..a67de70cc07e 100644
--- a/tools/perf/util/machine.h
+++ b/tools/perf/util/machine.h
@@ -2,6 +2,7 @@
 #ifndef __PERF_MACHINE_H
 #define __PERF_MACHINE_H
 
+#include <stdatomic.h>
 #include <sys/types.h>
 #include <linux/compiler-context-analysis.h>
 #include <linux/rbtree.h>
@@ -153,6 +154,9 @@ struct machines {
 	/** @session: back link to owning session if there is one. */
 	struct perf_session *session;
 	struct rw_semaphore lock;
+	struct mutex shrink_lock;
+	_Atomic(unsigned long) shrink_freed_gen;
+	u64 shrink_empty_until_ns __guarded_by(&shrink_lock);
 	struct machine host;
 	struct rb_root_cached guests __guarded_by(&lock);
 };
@@ -165,6 +169,11 @@ static inline struct perf_session *machines__session(struct machines *machines)
 	return machines->session;
 }
 
+static inline struct perf_session *machine__session(const struct machine *machine)
+{
+	return machine && machine->machines ? machine->machines->session : NULL;
+}
+
 void machines__process_guests(struct machines *machines,
 			      machine__process_t process, void *data);
 
diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
index 1eae095b50c0..7907cacb23e6 100644
--- a/tools/perf/util/session.c
+++ b/tools/perf/util/session.c
@@ -1,14 +1,18 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <stdio.h>
 #include <stdlib.h>
+#include <stdatomic.h>
 #include <stdbool.h>
 #include <string.h>
 #include <assert.h>
 #include <errno.h>
 #include <signal.h>
 #include <inttypes.h>
+#include <stdint.h>
+#include <time.h>
 #include <linux/err.h>
 #include <linux/kernel.h>
+#include <linux/time64.h>
 #include <linux/zalloc.h>
 #include <api/fs/fs.h>
 
@@ -4275,10 +4279,182 @@ uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags
 	return perf_env__e_machine_nocache(env, e_flags);
 }
 
+#define SHRINK_EMPTY_COOLDOWN_NS (100ULL * NSEC_PER_MSEC)
+
+static __thread bool perf_session__in_shrink;
+
+static u64 monotonic_ns(void)
+{
+	struct timespec ts;
+
+	if (clock_gettime(CLOCK_MONOTONIC, &ts) != 0)
+		return 0;
+
+	return (u64)ts.tv_sec * NSEC_PER_SEC + (u64)ts.tv_nsec;
+}
+
+static size_t __perf_session__shrink_locked(struct machines *machines,
+					    bool *reclaimed)
+	__must_hold(&machines->shrink_lock)
+{
+	bool trimmed = false;
+	size_t freed;
+
+	freed = __machines__shrink(machines, &trimmed);
+	if (freed > 0) {
+		machines->shrink_empty_until_ns = 0;
+	} else {
+		u64 now = monotonic_ns();
+
+		machines->shrink_empty_until_ns =
+			now ? now + SHRINK_EMPTY_COOLDOWN_NS : 0;
+	}
+	if (freed > 0 || trimmed) {
+		unsigned long next_gen =
+			atomic_load_explicit(&machines->shrink_freed_gen,
+					     memory_order_relaxed) + 1;
+
+		atomic_store_explicit(&machines->shrink_freed_gen, next_gen,
+				      memory_order_release);
+	}
+	if (reclaimed)
+		*reclaimed = freed > 0 || trimmed;
+	return freed;
+}
+
 size_t perf_session__shrink(struct perf_session *session)
+{
+	struct machines *machines;
+	size_t freed;
+
+	if (!session || perf_session__in_shrink)
+		return 0;
+
+	machines = &session->machines;
+
+	perf_session__in_shrink = true;
+	mutex_lock(&machines->shrink_lock);
+	freed = __perf_session__shrink_locked(machines, /*reclaimed=*/NULL);
+	mutex_unlock(&machines->shrink_lock);
+	perf_session__in_shrink = false;
+
+	return freed;
+}
+
+unsigned long perf_session__shrink_gen(struct perf_session *session)
 {
 	if (!session)
 		return 0;
 
-	return machines__shrink(&session->machines);
+	return atomic_load_explicit(&session->machines.shrink_freed_gen,
+				    memory_order_acquire);
+}
+
+bool perf_session__try_shrink_since(struct perf_session *session, unsigned long gen)
+{
+	int saved_errno = errno;
+	struct machines *machines;
+	unsigned long cur_freed_gen;
+	bool ret;
+
+	if (!session || perf_session__in_shrink)
+		return false;
+
+	machines = &session->machines;
+
+	perf_session__in_shrink = true;
+	mutex_lock(&machines->shrink_lock);
+	cur_freed_gen = atomic_load_explicit(&machines->shrink_freed_gen,
+					     memory_order_relaxed);
+	if (cur_freed_gen != gen) {
+		/*
+		 * Another thread completed a shrink pass since @gen that
+		 * reclaimed heap memory; let this caller retry once.
+		 */
+		ret = true;
+	} else {
+		u64 now = machines->shrink_empty_until_ns ? monotonic_ns() : 0;
+
+		if (now && now < machines->shrink_empty_until_ns) {
+			/*
+			 * A recent shrink pass reclaimed no DSO items; avoid
+			 * repeated O(N_dsos) scans and malloc_trim() stalls
+			 * under sustained OOM.
+			 */
+			ret = false;
+		} else {
+			__perf_session__shrink_locked(machines, &ret);
+		}
+	}
+	mutex_unlock(&machines->shrink_lock);
+	perf_session__in_shrink = false;
+
+	errno = saved_errno;
+	return ret;
+}
+
+bool perf_session__try_shrink(struct perf_session *session)
+{
+	return perf_session__try_shrink_since(session, perf_session__shrink_gen(session));
+}
+
+void *perf_session__malloc(struct perf_session *session, size_t size)
+{
+	unsigned long gen = perf_session__shrink_gen(session);
+	void *ptr = malloc(size);
+
+	if (unlikely(!ptr && size != 0) && perf_session__try_shrink_since(session, gen))
+		ptr = malloc(size);
+
+	return ptr;
+}
+
+void *perf_session__zalloc(struct perf_session *session, size_t size)
+{
+	unsigned long gen = perf_session__shrink_gen(session);
+	void *ptr = zalloc(size);
+
+	if (unlikely(!ptr && size != 0) && perf_session__try_shrink_since(session, gen))
+		ptr = zalloc(size);
+
+	return ptr;
+}
+
+void *perf_session__calloc(struct perf_session *session, size_t nmemb, size_t size)
+{
+	unsigned long gen = perf_session__shrink_gen(session);
+	void *ptr = calloc(nmemb, size);
+
+	if (unlikely(!ptr && nmemb != 0 && size != 0 && nmemb <= SIZE_MAX / size) &&
+	    perf_session__try_shrink_since(session, gen))
+		ptr = calloc(nmemb, size);
+
+	return ptr;
+}
+
+void *perf_session__realloc(struct perf_session *session, void *ptr, size_t size)
+{
+	unsigned long gen = perf_session__shrink_gen(session);
+	void *new_ptr = realloc(ptr, size);
+
+	if (unlikely(!new_ptr && size != 0) && perf_session__try_shrink_since(session, gen))
+		new_ptr = realloc(ptr, size);
+
+	return new_ptr;
+}
+
+char *perf_session__strdup(struct perf_session *session, const char *s)
+{
+	unsigned long gen;
+	char *dup;
+
+	if (!s)
+		return NULL;
+
+	gen = perf_session__shrink_gen(session);
+	dup = strdup(s);
+	if (unlikely(!dup) && perf_session__try_shrink_since(session, gen))
+		dup = strdup(s);
+
+	return dup;
 }
diff --git a/tools/perf/util/session.h b/tools/perf/util/session.h
index 78672a1a2986..f677bdcbb96d 100644
--- a/tools/perf/util/session.h
+++ b/tools/perf/util/session.h
@@ -226,4 +226,26 @@ uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags
  */
 size_t perf_session__shrink(struct perf_session *session);
 
+/*
+ * Coordinated shrink helper and session-scoped allocation wrappers that invoke
+ * perf_session__shrink(@session) once and retry on allocation failure.
+ * Concurrent OOM callers on the same session are coalesced via
+ * machines->shrink_lock and a generation counter so waiting threads reuse a
+ * concurrent shrink's outcome instead of repeating scans or skipping retries;
+ * an empty-shrink cooldown avoids repeated O(N_dsos) scans and malloc_trim()
+ * stalls under sustained OOM.
+ *
+ * Must follow the same unlocked-caller rules as perf_session__shrink(): do not
+ * call while holding machines->lock for write, dsos->lock, dso__lock(),
+ * dso__cache_lock(), or symbols->lock.
+ */
+unsigned long perf_session__shrink_gen(struct perf_session *session);
+bool perf_session__try_shrink_since(struct perf_session *session, unsigned long gen);
+bool perf_session__try_shrink(struct perf_session *session);
+void *perf_session__malloc(struct perf_session *session, size_t size);
+void *perf_session__zalloc(struct perf_session *session, size_t size);
+void *perf_session__calloc(struct perf_session *session, size_t nmemb, size_t size);
+void *perf_session__realloc(struct perf_session *session, void *ptr, size_t size);
+char *perf_session__strdup(struct perf_session *session, const char *s);
+
 #endif /* __PERF_SESSION_H */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

