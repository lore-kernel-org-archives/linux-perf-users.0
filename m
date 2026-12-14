Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272984;
	b=UJ4CHTZMuiNOzhCNOoNj1fren9LgfHFh+pSw3+VPDUtCe+Fr5l8LmxBQTaJjRPYWUJHN
	 X4d/oJ0Ta12a5AW0bW4nIWQKLCiKbi8Pek4eAj6KvFVldy5qNnhspn9I3MZsXOmBFFc9Q
	 xc2ATMF5LFfYvH9AOAdRT70ICCGFFfxvJXksSLVKS+qyf8TqY7ZYpJGBMyNI9wI+SChak
	 GYaE5VGdAoj+1y5KUcdEY1Nd30R2F3VILwVnSfWG0QI15ysBztcoNKRLpR2VjeMxfvbYw
	 VsZMswndsd2vqPs2wYuS4vDkF9tPjkIzB3cAx4gv4QK/phF55wy1xrtwip/eW5/5AkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Jqlv8fQ/XBZL/L67IuquBZgGEuMDQuzoEOEo6FgNMDA=;
	b=BHjzmJFajAxrF2TaE8HTg6cRGCGKNwSbdbjDTnzyqjTxxqI6d1bJEVe5QmXirI9YE75n
	 C5OKayT6NMC7QHmqB47F3gEydew6AAjb+9BXCc6yjuALF9X5oQU2f8hbPKx0SlGu3s0pD
	 KDSd+JfT59BImA5nWF3XVQOJkvWDjI4n2Qcam9zDpQL2I4EL1pcha03CEenHXoUjuiihN
	 PzOrBrRbphdczZguoqMaTRFN/5+jLHIxOF9CL/RAFDrUhbfDQ4ppTmX4Z30e3PnNLIvoV
	 87i92x09UlD3dcLjYA6GRtmQkve1rEou9eZddS6SVFFYvjhe6W/5VNromb6mModvMgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eW1Tg8en;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5A060A2612
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5A060A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eW1Tg8en
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87860so2835166c88.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272983; x=1797877783; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jqlv8fQ/XBZL/L67IuquBZgGEuMDQuzoEOEo6FgNMDA=;
        b=eW1Tg8enzR/v4dkTOUxziatNvpb08DwaxAyHQ2JbU3DWUHeLQUIb4rNR9mgLidMjnU
         v1YmJojIiWNwe5o5Q4ipmt0BM7V3vjUvduhLXlALDRZ3u3HvaxZqF0+gXY+hv6IdwvCn
         eh+wBlR+0BFkV2rf33ac1qJsugzttO8q7Uq/0JgHfb8Ejnx6YZt4O6oRtLtcWk3/vDoy
         67xCOmPO9rbwrp5kf58PCLRj5zwfZ98ND5mcOud1PSZyaIdS3A9zOsS2a564h9EXSp3n
         yf2knNjGBE+JMiYDXuKKw0bHV9ebGb7ZNV7fpSSjKnA2eH2dc46xNz3++875o+F+QNwP
         LzgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272983; x=1797877783;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jqlv8fQ/XBZL/L67IuquBZgGEuMDQuzoEOEo6FgNMDA=;
        b=DR3RyQyjfGO3rqvAnHCDTRBSTK95LIRCfoZBALh/gY3+rC1HOft2qKGDRMPKOLipIA
         g8ZuL6HH7JJ9wb1oxb2Wh21uk6K8ratz2Go/dzPhowgZGAuxTa9IvUADZOHjqFj92v1g
         CQz+T854KeKlrKqphkVivm2ozn7SOPRjpOdPAwbH2332Ee3x3MkDaxC9dOFmBoZCF8iF
         gp3Y0zqsVuyRJcdr3XOOA0mEr6Ef5m0nlOrRXFTLJdIFOZlh+25ONjD092E6Y1dKarf+
         vFIifgdgjJUqo3XKj8KoWh9knqzl2ksW9X4jVhvBe9H6blES8WeJL1gwPJTTlTbjPK23
         FUSA==
X-Gm-Message-State: APuU4Z8T5JUn5fzcwiYw/IY7vjIoSHM10d1t/nzqiNB0LxheWj5znNcL
	8SJib3Okw5oaAlQ7fVN+CU1SHu3AocjgSi5En/1fsGSI7GQpTn6K1FPc07aZnmi/beD9f2oDJ3O
	+mXrA0OIXyg==
X-Received: from dlak6.prod.google.com ([2002:a05:701b:2906:b0:1b6:1bb1:6713])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b056:20b0:1b5:d171:ef99
 with SMTP id a92af1059eb24-1b621b7b828mr5713574c88.27.1797272982783; Mon, 14
 Dec 2026 10:29:42 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:12 -0800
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
Message-ID: <20261214182919.602130-9-irogers@google.com>
Subject: [PATCH v13 08/15] perf session: Add dsos, machine, and perf_session shrinking
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add container-level shrinking helpers walking DSOs across a session's
host and guest machines:
- dsos__shrink(): Acquires dsos->lock for write internally, calls
  dso__shrink() and dso__try_evict() across all DSOs, and compacts the
  array when unreferenced DSOs are evicted.
- machine__shrink(), machines__shrink(), and perf_session__shrink():
  Shrink host and guest machine DSO collections, using
  down_read_trylock(&machines->lock) for guests so callers already
  holding machines->lock for read (such as guest iteration) cannot
  deadlock under RWS_ERRORCHECK or writer-preferring rwlocks, and
  running malloc_trim(0) on glibc once after releasing locks to return
  free arena pages to the OS under memory pressure. Document the locking
  preconditions for perf_session__shrink().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dsos.c    | 41 +++++++++++++++++++++++++++++++++++++
 tools/perf/util/dsos.h    |  6 ++++++
 tools/perf/util/machine.c | 43 +++++++++++++++++++++++++++++++++++++++
 tools/perf/util/machine.h |  3 +++
 tools/perf/util/session.c |  8 ++++++++
 tools/perf/util/session.h | 15 ++++++++++++++
 6 files changed, 116 insertions(+)

diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
index e095eb59ae7b..5f49e581be21 100644
--- a/tools/perf/util/dsos.c
+++ b/tools/perf/util/dsos.c
@@ -542,3 +542,44 @@ int dsos__for_each_dso(struct dsos *dsos, int (*cb)(struct dso *dso, void *data)
 	up_read(&dsos->lock);
 	return err;
 }
+
+size_t dsos__shrink(struct dsos *dsos)
+{
+	unsigned int write_idx = 0;
+	size_t freed = 0;
+	bool any_removed = false;
+
+	down_write(&dsos->lock);
+
+	for (unsigned int read_idx = 0; read_idx < dsos->cnt; read_idx++) {
+		struct dso *dso = dsos->dsos[read_idx];
+
+		freed += dso__shrink(dso);
+
+		if (dso__try_evict(dso)) {
+			any_removed = true;
+			freed++;
+			continue;
+		}
+		dsos->dsos[write_idx++] = dso;
+	}
+
+	dsos->cnt = write_idx;
+	if (any_removed) {
+		if (write_idx == 0) {
+			zfree(&dsos->dsos);
+			dsos->allocated = 0;
+			dsos->sorted = true;
+		} else if (write_idx < dsos->allocated / 2) {
+			struct dso **shrunk = realloc(dsos->dsos,
+						      write_idx * sizeof(struct dso *));
+			if (shrunk) {
+				dsos->dsos = shrunk;
+				dsos->allocated = write_idx;
+			}
+		}
+	}
+
+	up_write(&dsos->lock);
+	return freed;
+}
diff --git a/tools/perf/util/dsos.h b/tools/perf/util/dsos.h
index b3c6a6e9ced5..9f676eda2848 100644
--- a/tools/perf/util/dsos.h
+++ b/tools/perf/util/dsos.h
@@ -55,4 +55,10 @@ struct dso *dsos__find_kernel_dso(struct dsos *dsos);
 
 int dsos__for_each_dso(struct dsos *dsos, int (*cb)(struct dso *dso, void *data), void *data);
 
+/*
+ * dsos__shrink() acquires dsos->lock for write internally and must not be
+ * called while holding dsos->lock.
+ */
+size_t dsos__shrink(struct dsos *dsos);
+
 #endif /* __PERF_DSOS */
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 5fbc5941a2bc..50667f110d9f 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -2,6 +2,9 @@
 #include <dirent.h>
 #include <errno.h>
 #include <inttypes.h>
+#ifdef __GLIBC__
+#include <malloc.h>
+#endif
 #include <regex.h>
 #include <stdlib.h>
 #include <string.h>
@@ -3448,3 +3451,43 @@ int machine__hit_all_dsos(struct machine *machine)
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
+#ifdef __GLIBC__
+	malloc_trim(0);
+#endif
+	return freed;
+}
+
+size_t machines__shrink(struct machines *machines)
+{
+	struct rb_node *nd;
+	size_t freed;
+
+	if (!machines)
+		return 0;
+
+	freed = dsos__shrink(&machines->host.dsos);
+
+	if (down_read_trylock(&machines->lock)) {
+		for (nd = rb_first_cached(&machines->guests); nd; nd = rb_next(nd)) {
+			struct machine *pos = rb_entry(nd, struct machine, rb_node);
+
+			freed += dsos__shrink(&pos->dsos);
+		}
+		up_read(&machines->lock);
+	}
+
+#ifdef __GLIBC__
+	malloc_trim(0);
+#endif
+
+	return freed;
+}
diff --git a/tools/perf/util/machine.h b/tools/perf/util/machine.h
index 67d517742fb6..b42c363723c9 100644
--- a/tools/perf/util/machine.h
+++ b/tools/perf/util/machine.h
@@ -339,4 +339,7 @@ int machine__resolve(struct machine *machine, struct addr_location *al,
 
 int machine__hit_all_dsos(struct machine *machine);
 
+size_t machine__shrink(struct machine *machine);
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
2.56.1.987.g2ec0ab4260-goog

