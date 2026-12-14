Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272988;
	b=Cui2AGQkYzocJ4aaZLAIUdXG4QOqLCpLauRGYtB1z6EYKtH/o7VR2eq6+7uwHTp7/VYn
	 ABPsU8JWPncjFAFO7s9hohN/BUffz3xqUIUBTGiqTOrx/7EX52HMZb87vCLu7araL2t2g
	 nYndvGS3ckG6oKI1GwrcFbSEAqaNHXxEBBRcyDIa+9GmaCW6egeKQ6QFf+hQTo2Ra6IHC
	 vsehwrgNvcufbFrWrQE6+DUn/a69MYmjM0pLnj61JyG9e23tcLKMHGkaI5cEXwvBRifCI
	 2qnAw3AnsBr8dN+rBlKfeVYG8uWp2rKRY8pHmbVdsMCrq9X0+dP8HPTwoKfigBv6ZGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=k+i4eHJc7kZZrLo1e210267OB3V2Q3v3URDtA2waE08=;
	b=0C9hlj05em9dvY6clsZvLt7AiuL6pBPhauQ+SGVbNfLY5IXjry6huN3X5g6hMD/6r7S9
	 acGoR5gKmP4/y4qrstEKUBbp2G5bevDmHSSNi2nachADPsLSmeu/TzWZQ7wgS3ZHbFn12
	 G9ioSvthAF0NrZAs+OWQJ5++IP8XigaT2RTtXlEOVt4TFbgjysifXXQczqEGG8e/88nZo
	 UN5/7tOkbgFsj/CnRw5UVx/8GkCPvExbp5qcsSqwriZJ94b6UCiCOjUp2HLHOxxjcJ6Cz
	 awTDzwUuvyK/PDOX8hHpNGOIQvhybExv+L6Gal0NPGf3ggyuOgn2ONPsOKhoTeIRCNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cyLuR9hX;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289FB606A68C
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 289FB606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cyLuR9hX
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so6976126eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272987; x=1797877787; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+i4eHJc7kZZrLo1e210267OB3V2Q3v3URDtA2waE08=;
        b=cyLuR9hXkcyuTV5p3NOB1npnRWMAQ23whtRn+gfe2QzTGvbuLXpGkbBYupuHVyewZh
         5eJ2zYqsaXxfqXZUpldqNKG8aJkJgXwYjIBih7T6zYoGcM3QlXSTBLLS64EGpGI6peTs
         blEL/Jybjh0WywspeBhIiJOi3tZxQYD9ME3gYC8gju/0EJgzsO/5I3gDU0gXKpdgTBKz
         mY3h49DlMVzPFgDivow5au/5OLU0oC6P1EkdsZ1OJbMVImskZOstQkVK9MY3231YFTdH
         cgYQKvSBdB6i0m0d8/eqwBEUmtdE8CBUNrLu4+0fDk8t1Qbqn7uN5Ih0DOI9tglt+qtx
         /w2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272987; x=1797877787;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+i4eHJc7kZZrLo1e210267OB3V2Q3v3URDtA2waE08=;
        b=lyxR3hwibYZjrAGKE7FSR/xDn9IgOcNsLTqt0HaTzBWoibwMnUo7bP299u7NYA78mc
         zQt6pEWRujHpAjOrd8rEiWf8ajY4rFb7Rvnh8TF7Hv3lNQHrBMd54xZcooVHaDCo77Ol
         UYlzkMiEFjHQdd76ZtGh2XhpRNAR+U2Hx/67juyh66gUEJoE7rvGOA/oAebkpImBYfkv
         56pJ4MoTVPx4rPkYuqr57EjweGmLdTka04po/pX9HPVFQKViogeYCwTtA81aMlQcuzoP
         D/22j0VcpTRPEeV7A6NboGDoLvpBuUfB+le5Gp5KfwPKmXvT5WrtlBrPe9g5FqTXseV9
         VfaA==
X-Gm-Message-State: AB4q+uEN4/WVQmeQL/AXs0NVpHfyv9lGywJKLZy1HDDs3MjeyvDXzwSJ
	7khwif3C2rhEfzRDA1rn4dVOacJvljgQgTNMEMl03TovsF3RWvVGXENa0KurlH+ahqaWgF7gB06
	RKeKyL9YCcA==
X-Received: from dybpn10.prod.google.com ([2002:a05:7301:438a:b0:369:fbca:f649])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:188b:b0:386:959c:11ac
 with SMTP id 5a478bee46e88-389f63158d3mr9098980eec.6.1797272986906; Mon, 14
 Dec 2026 10:29:46 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:14 -0800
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
Message-ID: <20261214182919.602130-11-irogers@google.com>
Subject: [PATCH v13 10/15] perf session: Add dso__session() and session-scoped
 allocation wrappers
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add explicit session-scoped memory allocation wrappers and a coordinated
shrink helper:
- perf_session__try_shrink(session)
- perf_session__malloc(session, size)
- perf_session__zalloc(session, size)
- perf_session__calloc(session, nmemb, size)
- perf_session__realloc(session, ptr, size)
- perf_session__strdup(session, s)

When an allocation fails and returns NULL, if a non-NULL struct
perf_session is provided, perf_session__try_shrink() invokes
machines__shrink() to evict unreferenced symbols, DSOs, and cached
debuginfo across the session's machines and retries the allocation once.
This avoids the thrashing overhead of periodic heuristic shrinking while
allowing perf to recover from memory exhaustion.

Serialize and coalesce concurrent OOM shrink attempts per session using
machines->shrink_lock and a generation counter (shrink_gen /
shrink_freed_gen) so waiting threads reuse a concurrent shrink's outcome
instead of repeating scans over already-shrunk DSOs or skipping their
allocation retry. Guard against same-thread recursion via a thread-local
flag, and document the unlocked-caller precondition shared with
perf_session__shrink() (callers must not hold machines->lock for write,
dsos->lock, dso__lock(), dso__cache_lock(), or symbols->lock; callers
holding machines->lock for read are safe via down_read_trylock()).

Also plumb a back-pointer from struct dsos to its owning struct machine
so machine__session(machine) and dso__session(dso) can resolve the
active perf_session.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dso.c     |   7 +++
 tools/perf/util/dso.h     |   2 +
 tools/perf/util/dsos.c    |   1 +
 tools/perf/util/dsos.h    |   1 +
 tools/perf/util/machine.c |   5 ++
 tools/perf/util/machine.h |   9 +++
 tools/perf/util/session.c | 115 ++++++++++++++++++++++++++++++++++++++
 tools/perf/util/session.h |  20 +++++++
 8 files changed, 160 insertions(+)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index e5b4b6261074..9c4a7ed62727 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1976,6 +1976,13 @@ void dso__delete(struct dso *dso)
 	__dso__delete(dso, /*close_data=*/true, /*unannotated=*/false);
 }
 
+struct perf_session *dso__session(const struct dso *dso)
+{
+	struct dsos *dsos = dso ? RC_CHK_ACCESS(dso)->dsos : NULL;
+
+	return dsos ? machine__session(dsos->machine) : NULL;
+}
+
 bool dso__can_shrink_symbols(const struct dso *dso)
 {
 	const char *name;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 8dff6b05a3bd..3940bcafe99d 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -20,6 +20,7 @@
 struct machine;
 struct map;
 struct perf_env;
+struct perf_session;
 
 #define DSO__NAME_KALLSYMS	"[kernel.kallsyms]"
 #define DSO__NAME_KCORE		"[kernel.kcore]"
@@ -859,6 +860,7 @@ static inline refcount_t *dso__refcnt(struct dso *dso)
 bool dso__can_shrink_symbols(const struct dso *dso);
 bool dso__try_evict(struct dso *dso);
 size_t dso__shrink(struct dso *dso);
+struct perf_session *dso__session(const struct dso *dso);
 
 char *dso__filename_with_chroot(const struct dso *dso, const char *filename);
 
diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
index 5f49e581be21..dd347d67988b 100644
--- a/tools/perf/util/dsos.c
+++ b/tools/perf/util/dsos.c
@@ -16,6 +16,7 @@ void dsos__init(struct dsos *dsos)
 {
 	init_rwsem(&dsos->lock);
 
+	dsos->machine = NULL;
 	dsos->cnt = 0;
 	dsos->allocated = 0;
 	dsos->dsos = NULL;
diff --git a/tools/perf/util/dsos.h b/tools/perf/util/dsos.h
index 9f676eda2848..1c6c1062d924 100644
--- a/tools/perf/util/dsos.h
+++ b/tools/perf/util/dsos.h
@@ -20,6 +20,7 @@ struct machine;
  */
 struct dsos {
 	struct rw_semaphore lock;
+	struct machine *machine;
 	struct dso **dsos __pt_guarded_by(&lock) __guarded_by(&lock);
 	unsigned int cnt __guarded_by(&lock);
 	unsigned int allocated __guarded_by(&lock);
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 50667f110d9f..23c924be7587 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -85,6 +85,7 @@ int machine__init(struct machine *machine, const char *root_dir, pid_t pid)
 	memset(machine, 0, sizeof(*machine));
 	RB_CLEAR_NODE(&machine->rb_node);
 	dsos__init(&machine->dsos);
+	machine->dsos.machine = machine;
 	threads__init(&machine->threads);
 
 	machine->kmaps = maps__new(machine);
@@ -243,6 +244,9 @@ int machines__init(struct machines *machines, struct perf_session *session)
 	int err = machine__init(&machines->host, "", HOST_KERNEL_ID);
 
 	init_rwsem(&machines->lock);
+	mutex_init(&machines->shrink_lock);
+	atomic_init(&machines->shrink_gen, 0);
+	machines->shrink_freed_gen = 0;
 	machines->session = session;
 	machines->host.machines = machines;
 	machines->guests = RB_ROOT_CACHED;
@@ -253,6 +257,7 @@ void machines__exit(struct machines *machines)
 {
 	machine__exit(&machines->host);
 	/* XXX exit guest */
+	mutex_destroy(&machines->shrink_lock);
 	exit_rwsem(&machines->lock);
 }
 
diff --git a/tools/perf/util/machine.h b/tools/perf/util/machine.h
index b42c363723c9..dd57b32464cd 100644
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
+	atomic_ulong shrink_gen;
+	unsigned long shrink_freed_gen __guarded_by(&shrink_lock);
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
index 3af3e1196340..a196730ed1d5 100644
--- a/tools/perf/util/session.c
+++ b/tools/perf/util/session.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <stdio.h>
 #include <stdlib.h>
+#include <stdatomic.h>
 #include <stdbool.h>
 #include <string.h>
 #include <assert.h>
@@ -4279,3 +4280,117 @@ size_t perf_session__shrink(struct perf_session *session)
 
 	return machines__shrink(&session->machines);
 }
+
+static __thread bool perf_session__in_shrink;
+
+unsigned long perf_session__shrink_gen(struct perf_session *session)
+{
+	if (!session)
+		return 0;
+
+	return atomic_load_explicit(&session->machines.shrink_gen,
+				    memory_order_acquire);
+}
+
+bool perf_session__try_shrink_since(struct perf_session *session, unsigned long gen)
+{
+	struct machines *machines;
+	unsigned long cur_gen;
+	bool ret;
+
+	if (!session || perf_session__in_shrink)
+		return false;
+
+	machines = &session->machines;
+
+	perf_session__in_shrink = true;
+	mutex_lock(&machines->shrink_lock);
+	cur_gen = atomic_load_explicit(&machines->shrink_gen, memory_order_relaxed);
+	if (cur_gen != gen) {
+		unsigned long diff = machines->shrink_freed_gen - gen;
+
+		/*
+		 * Another thread completed a shrink pass since @gen;
+		 * retry if any pass since @gen reclaimed heap memory.
+		 */
+		ret = (long)diff > 0;
+	} else {
+		unsigned long next_gen = cur_gen + 1;
+
+		ret = machines__shrink(machines) > 0;
+		if (ret)
+			machines->shrink_freed_gen = next_gen;
+		atomic_store_explicit(&machines->shrink_gen, next_gen,
+				      memory_order_release);
+	}
+	mutex_unlock(&machines->shrink_lock);
+	perf_session__in_shrink = false;
+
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
+	if (unlikely(!ptr && nmemb != 0 && size != 0) &&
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
+}
diff --git a/tools/perf/util/session.h b/tools/perf/util/session.h
index 78672a1a2986..2ccff587d266 100644
--- a/tools/perf/util/session.h
+++ b/tools/perf/util/session.h
@@ -226,4 +226,24 @@ uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags
  */
 size_t perf_session__shrink(struct perf_session *session);
 
+/*
+ * Coordinated shrink helper and session-scoped allocation wrappers that invoke
+ * perf_session__shrink(@session) once and retry on allocation failure.
+ * Concurrent OOM callers on the same session are coalesced via
+ * machines->shrink_lock and a generation counter so waiting threads reuse a
+ * concurrent shrink's outcome instead of repeating scans or skipping retries.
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
2.56.1.987.g2ec0ab4260-goog

