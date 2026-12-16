Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400460;
	b=cHjMJ40hBWooMvtGYPIq/LxqvflArfGEnB7Xew19zbTaYFqslc8Up/k6Ycsl6onYMFRe
	 wkwdbktTeFHlJLuJZK2JuasKLJrzLx0bzHu6aHAILKV+J/K9TFV6ESLtmzelZlaPN++JD
	 UD1k4Yy6EAqwF+F6F1SQu2nFUQzd3sHPtx98Iva109UHSKUmHhD4/Hxj7qhRvmg3CwaaL
	 UxS41ppV2bb9tTLbtjAkRcLr3Tkf8D4UgMfBFaDXFS4bZtro1tT6UPeYeNnFFaa76RjR7
	 iCFyQg37m31SK7RX701otzmEWDNZpRCk3DEbqDaE72dFtZzNIKV+06kFI8HgWtmgpyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=vftvTeD4Zpai/jxnMps5qy8bUoyyO84D0MKaBz2o3ik=;
	b=H4Mij26jmtEHX0lNcP21XZUps5qWUyLmO/8W4uQ7GQaCbm63ScNDzzsBgAVbv5cFOAvg
	 in3iLLmA3vu53pUlrIiZp3EtHGndhUDte5DwPsDwi045QZf3tnjXPjGXbmjahjMxfTpWy
	 5BFTmtfQfwb4W24pHqI5boEN7yTs/UAnZL1mHMe3HyFE7A6M/ayNJXedIdsl/ELb5aKDS
	 h3Ej6LaB6AbCADv7KD8N0TR0MH4FdWjjJ6Li3kvtRLyNVLNkHad5xPdkcFVaMkKvr32+I
	 4QSRKqIZvujM3Gln8GW7mKy1T5Pgw/yHdwNUeXxxQxELIatmpxoVU2P1ETyMSYzmutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lMMwSbXt;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACE8606A699
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ACE8606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lMMwSbXt
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso4061754eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400459; x=1798005259; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vftvTeD4Zpai/jxnMps5qy8bUoyyO84D0MKaBz2o3ik=;
        b=lMMwSbXtouIW9e363gzJ7nB4zo7GbvEeDFZPKGUMmq/KYqltBNjevT/RF2eAFdlSy/
         dWUwj+rXHkZfXlyLXHv8ROp7R3IExmeQLmSKwkTDZZQH9g0mJdNwmSltHeMinzAexRee
         IZOg3We/SrQtrqBhoCR0AE39nQUxWzdwbQBM5Rbo2DKL0DIsUmbeUEsQHiuHbrIcF6mY
         3bk2XAdI1smA5fI1qr+kRn3GU+PE7dH/SwEFHVckb++eBNgwGDtSzMknG6xbB6CvPxVz
         jCNtRjhtL+pZajOhyvfFCOAGC9qNQ+xT6tywW8WdHlGORYdBzkQOIeMqaS8nIEykE4Xl
         59kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400459; x=1798005259;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vftvTeD4Zpai/jxnMps5qy8bUoyyO84D0MKaBz2o3ik=;
        b=rUiOCGG9rnAaf0Be3BUdnUxDI/6lcxi10Mk0yb9zYD0IbaQb9po7PVt2JQM9VLJCJj
         d31jY6IoU9x65oD6sYX2cRBFaILkA+ZQWLS1XWIJaKFwLIQFjieNul+aDiwhVTbLvaEc
         K8/j8hIwb0Mpi0dPmVQwTwFMp2EuBkKT2bBMDJVROcAYkClnmwlxplgZJt9JTNjxJFpb
         OwfYVZr6T5h8LQd7fdIa1QTbc5T4fFx14n+SVj5GTeiCqEpn0XUwDE1L86b/vSOmZwjv
         nuzB9loo9TLW+XXR58nm7x9w2eCLSYDihSdQDakYF5YdbZ3QjymXcKar1awfeKHRhyDO
         Cw+A==
X-Gm-Message-State: AB4q+uHh8y+axSCftfpeu9/dybJNwo6wVP/0/WPx7KWgNKlJIRjWVjta
	l1NRhY+nnx2bFs5NCYZLwD5tp3bNMkmwZILtp6icC1ZBAEmpNmh1yoa5+d8jiyMgJIA4jhnoRcX
	1mMyrbgwzTQ==
X-Received: from dybso16.prod.google.com ([2002:a05:7301:6910:b0:387:46b7:3e71])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6d05:b0:387:5be7:7a7
 with SMTP id 5a478bee46e88-38a5460c249mr2166301eec.12.1797400458252; Tue, 15
 Dec 2026 21:54:18 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:12 -0800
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
Message-ID: <20261216055313.281856-24-irogers@google.com>
Subject: [PATCH v14 23/24] perf session: Use session allocation wrappers in
 unlocked paths
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Connect perf_session__try_shrink_since() and the session-scoped
allocation wrappers to unlocked, unambiguous allocation-failure paths
during sample and DSO processing:
- dsos__findnew_id_build_id() (called by dsos__findnew_id()): after
  releasing dsos->lock on NULL return, shrinks the owning session via
  perf_session__try_shrink_since() and retries once. Also check
  __dsos__add() < 0 in __dsos__addnew_id() and defer dso__put() until
  after up_write(&dsos->lock) so realloc() failure triggers the
  shrink-and-retry path without returning an orphaned DSO or acquiring
  dso__data_open_lock under dsos->lock.
- hist_entry__new() and hist_entry__init(): resolves the owning session
  solely through he->ms.map -> dso__session() (avoiding unsynchronized
  thread__maps() access against machine__update_thread_pid() in perf
  top) and uses perf_session__try_shrink_since() and
  perf_session__{malloc,calloc,strdup}().
- machine__findnew_thread(): checks the lookup hit path before reading
  perf_session__shrink_gen(), and on creation failure shrinks the owning
  session via perf_session__try_shrink_since() and retries once.

dso_cache__populate() is intentionally left on plain zalloc() so
optional 4KB read-cache misses neither close the active DSO's fd (which
could poison dso->data.status on a failed reopen under OOM) nor defeat
the empty-shrink cooldown by thrashing the cache page by page. Locked
symbol/DSO insertion paths (such as dso__load(), __symbols__insert*(),
and __dsos__add()) are likewise not wired here so callers always satisfy
the unlocked precondition of perf_session__shrink().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dsos.c    | 46 ++++++++++++++++++++++++++++++++-------
 tools/perf/util/hist.c    | 29 +++++++++++++++++++-----
 tools/perf/util/machine.c | 42 ++++++++++++++++++++---------------
 3 files changed, 86 insertions(+), 31 deletions(-)

diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
index fcd8a6531745..98f40398ce17 100644
--- a/tools/perf/util/dsos.c
+++ b/tools/perf/util/dsos.c
@@ -2,6 +2,8 @@
 #include "debug.h"
 #include "dsos.h"
 #include "dso.h"
+#include "machine.h"
+#include "session.h"
 #include "util.h"
 #include "vdso.h"
 #include <errno.h>
@@ -318,7 +320,9 @@ static void dso__set_basename(struct dso *dso)
 	dso__set_short_name(dso, base, allocated);
 }
 
-static struct dso *__dsos__addnew_id(struct dsos *dsos, const char *name, const struct dso_id *id)
+static struct dso *__dsos__addnew_id(struct dsos *dsos, const char *name,
+				     const struct dso_id *id,
+				     struct dso **failed_dso)
 	__must_hold(&dsos->lock)
 {
 	struct dso *dso = dso__new_id(name, id);
@@ -330,12 +334,22 @@ static struct dso *__dsos__addnew_id(struct dsos *dsos, const char *name, const
 		 * the array isn't sorted.
 		 */
 		dso__set_basename(dso);
-		__dsos__add(dsos, dso);
+		if (__dsos__add(dsos, dso) < 0) {
+			/*
+			 * Defer dso__put() until after releasing dsos->lock so
+			 * dso__delete() -> dso__data_close() does not acquire
+			 * dso__data_open_lock under dsos->lock.
+			 */
+			*failed_dso = dso;
+			return NULL;
+		}
 	}
 	return dso;
 }
 
-static struct dso *__dsos__findnew_id(struct dsos *dsos, const char *name, const struct dso_id *id)
+static struct dso *__dsos__findnew_id(struct dsos *dsos, const char *name,
+				      const struct dso_id *id,
+				      struct dso **failed_dso)
 	__must_hold(&dsos->lock)
 {
 	struct dso *dso = __dsos__find_id(dsos, name, id, false, /*write_locked=*/true);
@@ -343,7 +357,7 @@ static struct dso *__dsos__findnew_id(struct dsos *dsos, const char *name, const
 	if (dso)
 		__dso__improve_id(dso, id);
 
-	return dso ? dso : __dsos__addnew_id(dsos, name, id);
+	return dso ? dso : __dsos__addnew_id(dsos, name, id, failed_dso);
 }
 
 /* Copy the build ID of dso, size 0 if it has none, with dsos->lock held. */
@@ -380,10 +394,26 @@ struct dso *dsos__findnew_id_build_id(struct dsos *dsos, const char *name,
 	up_read(&dsos->lock);
 	dso__put(dso);
 
-	down_write(&dsos->lock);
-	dso = __dsos__findnew_id(dsos, name, id);
-	dso__copy_build_id(dso, bid);
-	up_write(&dsos->lock);
+	{
+		struct perf_session *session =
+			dsos->machine ? machine__session(dsos->machine) : NULL;
+		unsigned long shrink_gen = perf_session__shrink_gen(session);
+		struct dso *failed_dso = NULL;
+
+		down_write(&dsos->lock);
+		dso = __dsos__findnew_id(dsos, name, id, &failed_dso);
+		dso__copy_build_id(dso, bid);
+		up_write(&dsos->lock);
+		dso__put(failed_dso);
+		if (!dso && perf_session__try_shrink_since(session, shrink_gen)) {
+			failed_dso = NULL;
+			down_write(&dsos->lock);
+			dso = __dsos__findnew_id(dsos, name, id, &failed_dso);
+			dso__copy_build_id(dso, bid);
+			up_write(&dsos->lock);
+			dso__put(failed_dso);
+		}
+	}
 	return dso;
 }
 
diff --git a/tools/perf/util/hist.c b/tools/perf/util/hist.c
index 3b5d4e13a96b..3df60a6a52de 100644
--- a/tools/perf/util/hist.c
+++ b/tools/perf/util/hist.c
@@ -524,16 +524,26 @@ struct hist_entry *hists__get_entry(struct hists *hists, int idx)
  * histogram, sorted on item, collects periods
  */
 
+static struct perf_session *hist_entry__session(const struct hist_entry *he)
+{
+	if (!he || !he->ms.map)
+		return NULL;
+
+	return dso__session(map__dso(he->ms.map));
+}
+
 static int hist_entry__init(struct hist_entry *he,
 			    struct hist_entry *template,
 			    bool sample_self,
 			    size_t callchain_size)
 {
+	struct perf_session *session = hist_entry__session(template);
+
 	*he = *template;
 	he->callchain_size = callchain_size;
 
 	if (symbol_conf.cumulate_callchain) {
-		he->stat_acc = malloc(sizeof(he->stat));
+		he->stat_acc = perf_session__malloc(session, sizeof(he->stat));
 		if (he->stat_acc == NULL)
 			return -ENOMEM;
 		memcpy(he->stat_acc, &he->stat, sizeof(he->stat));
@@ -551,7 +561,7 @@ static int hist_entry__init(struct hist_entry *he,
 		 * sample__resolve_bstack() and will be freed after
 		 * adding new entries.  So we need to save a copy.
 		 */
-		he->branch_info = malloc(sizeof(*he->branch_info));
+		he->branch_info = perf_session__malloc(session, sizeof(*he->branch_info));
 		if (he->branch_info == NULL)
 			goto err;
 
@@ -580,14 +590,14 @@ static int hist_entry__init(struct hist_entry *he,
 	}
 
 	if (he->srcline && he->srcline != SRCLINE_UNKNOWN) {
-		he->srcline = strdup(he->srcline);
+		he->srcline = perf_session__strdup(session, he->srcline);
 		if (he->srcline == NULL)
 			goto err_rawdata;
 	}
 
 	if (symbol_conf.res_sample) {
-		he->res_samples = calloc(symbol_conf.res_sample,
-					sizeof(struct res_sample));
+		he->res_samples = perf_session__calloc(session, symbol_conf.res_sample,
+						       sizeof(struct res_sample));
 		if (!he->res_samples)
 			goto err_srcline;
 	}
@@ -652,7 +662,14 @@ static struct hist_entry *hist_entry__new(struct hist_entry *template,
 	if (symbol_conf.use_callchain)
 		callchain_size = sizeof(struct callchain_root);
 
-	he = ops->new(callchain_size);
+	{
+		struct perf_session *session = hist_entry__session(template);
+		unsigned long shrink_gen = perf_session__shrink_gen(session);
+
+		he = ops->new(callchain_size);
+		if (!he && perf_session__try_shrink_since(session, shrink_gen))
+			he = ops->new(callchain_size);
+	}
 	if (he) {
 		err = hist_entry__init(he, template, sample_self, callchain_size);
 		if (err) {
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index b63869ad1093..23b5d88f800c 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -25,6 +25,7 @@
 #include "mem-info.h"
 #include "namespaces.h"
 #include "path.h"
+#include "session.h"
 #include "srcline.h"
 #include "symbol.h"
 #include "synthetic-events.h"
@@ -582,22 +583,22 @@ static void machine__update_thread_pid(struct machine *machine,
  * Caller must eventually drop thread->refcnt returned with a successful
  * lookup/new thread inserted.
  */
-static struct thread *__machine__findnew_thread(struct machine *machine,
-						pid_t pid,
-						pid_t tid,
-						bool create)
+struct thread *machine__find_thread(struct machine *machine, pid_t pid,
+				    pid_t tid)
 {
 	struct thread *th = threads__find(&machine->threads, tid);
-	bool created;
 
-	if (th) {
+	if (th)
 		machine__update_thread_pid(machine, th, pid);
-		return th;
-	}
-	if (!create)
-		return NULL;
+	return th;
+}
+
+static struct thread *__machine__create_thread(struct machine *machine,
+					       pid_t pid, pid_t tid)
+{
+	bool created;
+	struct thread *th = threads__findnew(&machine->threads, pid, tid, &created);
 
-	th = threads__findnew(&machine->threads, pid, tid, &created);
 	if (created) {
 		/*
 		 * We have to initialize maps separately after rb tree is
@@ -622,13 +623,20 @@ static struct thread *__machine__findnew_thread(struct machine *machine,
 
 struct thread *machine__findnew_thread(struct machine *machine, pid_t pid, pid_t tid)
 {
-	return __machine__findnew_thread(machine, pid, tid, /*create=*/true);
-}
+	struct thread *th = machine__find_thread(machine, pid, tid);
+	struct perf_session *session;
+	unsigned long shrink_gen;
 
-struct thread *machine__find_thread(struct machine *machine, pid_t pid,
-				    pid_t tid)
-{
-	return __machine__findnew_thread(machine, pid, tid, /*create=*/false);
+	if (th)
+		return th;
+
+	session = machine__session(machine);
+	shrink_gen = perf_session__shrink_gen(session);
+	th = __machine__create_thread(machine, pid, tid);
+	if (!th && perf_session__try_shrink_since(session, shrink_gen))
+		th = __machine__create_thread(machine, pid, tid);
+
+	return th;
 }
 
 /*
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

