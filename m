Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583684;
	b=jAJZEQXRhj84IL7DIzCzdZAW3w17eDek1dhQT5mElO7QJwu3+f5nslHiOiRIQOjifV1E
	 WLnxoevxglQTIdWaDBWTnXEkokzKjflzBsbvB9c1P8Wv/iCKhRTNcpph1UdZa/CL5Jcub
	 e9+y6U1YPQnIOwjHVMQAwoJDjxePpqEyVCFHJC5a63z9R/B5kaTxD4hjRTRGYiS+Mr/Xr
	 +klEKpernVTIb7hSh1VgRy64SzryCO3enw5LgfOs/5+GZEwLgxPcA8rsHBHba2Viw/u7h
	 MFE+iQE1ZrK22GkU7cQ39hOS0ZxSxAspajDz9gjdDNIwGVsQNO7QM3JR9UZlFcHemPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YcQ+nQohxYUNYdaZkYnyIL1fGQHYAZnFn1Ec7uUJjzU=;
	b=goYMy/+m72IR11Z8uo/acGHJrWzi9PNJnWe/JB3uLfKCz8wzVgLMVkmBNXdlJgBcfUq3
	 k8acnTpeFAyig3IvA1qLDXR2QRz7ZYHCuiw5NAMOZVRzJ7J7yFHTJzfrqZe5022A7VdPh
	 KRD9Vql8AxuJvvKiyxi2BmY1BkT3Zdi48kPuNq18UH0TAn9eXEuTVK85M9+RcmdC5npQH
	 KuNM8MT9X5LL4Y9tp7+URtkm/n5IZZFOXfCFb0+zrlq5mRCBOjEMJHNSAv1Flx0Jk9NOS
	 gyE6dEoG5XfR7C8Z43vFYtJRSKQYXukUY5C8dS6fxjTTCDD0zTdkHfqkhp5zOSTn6rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ksxzLNqG;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94197606A326
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94197606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ksxzLNqG
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71be386bb06so4780613eaf.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583683; x=1797188483; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcQ+nQohxYUNYdaZkYnyIL1fGQHYAZnFn1Ec7uUJjzU=;
        b=ksxzLNqGxBzrJGltWhISYRGJnZJXUOaPStc7ecxhxVoH6HrIhXF80cJkWRwIlkgNfH
         Ay/yCK/b7NA7wG/E5MdXISRAMbMg/u2kni88brX/PbOoNC+Zerin1jdiNqlWC8iPHTGR
         OIdbFp7hqESPRK/OOuAhraMzNN2075poXSwNHg8cjaeuGoOZBS6FKEmrpuVcgUszn+Su
         F1l3sBeUq4FuEc+YSqhu1peXLWV1vfGb/0uckJa4mwswjIZZuw/G4fQ8z2PGgwIH8ZAF
         b5Vy26ytvGPa6fPfjMAztmYOamykpToU8DzJLhz5LRMHK43j/wh4/qXTI2rXSM6/vVz0
         GIuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583683; x=1797188483;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcQ+nQohxYUNYdaZkYnyIL1fGQHYAZnFn1Ec7uUJjzU=;
        b=VlOf3esfaQ2fOzyxlBGQh8GXCmIOWmOZTIU7L9Uyuk62SDR40D+r93QZyMLzqqVGZC
         43whGyI/onqvBIZz3F1p/iIAxbd5AK6A8v1O8UVLHshtLi4cvoeTY1DGoqDyLtVZdXdX
         915j7jB0SdAd9CcoCzeq2E4ansYxZ2/9Gi1C5aV818y1o91TTohMDEVJNvrW0a0ZLDF1
         ICWC/t2C8132U0+arCcP5AKvw53PuBN6iSKsEmh8qjkqoFr32Yn/n4pNIa6J4/hgMnia
         7sxqPG+Z6emnNBjU0AeOvNh+9K2/h6v2Wjg+ZO5fQOiUDXXEKptLJhpwJxHMhADbDUPv
         vNxQ==
X-Forwarded-Encrypted: i=1; AL+hErE3iQufPc9XwDdHJz5Nws3L606NhJtfDFnzVlaBxqapjVm4CFHLYTIJa+cUQIvfZqpbq6Hh8/ccZfCbBdCznt+y@vger.kernel.org
X-Gm-Message-State: APuU4Z/aYe5aQRc1k9TmIlUgvAUB/d2pQnwVnEgiJuQPNnf0KYbPXb8d
	IMFBWoXldUXQA52+NWyN+gowiRoqQod4MVlkvhlJgcJ3Ys6dG91X9o0hXoLBEmvaZiQ1nWuCl4Z
	gMBHWJ8vY9w==
X-Received: from oarb22-n2.prod.google.com ([2002:a05:6870:c056:20b0:46a:40e5:1fa8])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:2226:b0:71a:f794:49af
 with SMTP id 006d021491bc7-71bf2076260mr7375328eaf.56.1796583683496; Sun, 06
 Dec 2026 11:01:23 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:48 -0800
In-Reply-To: <20261206190053.3584-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206190053.3584-8-irogers@google.com>
Subject: [PATCH v12 07/12] perf session: Add dsos, machine, and perf_session shrinking
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add container-level shrinking helpers walking DSOs across a session's host
and guest machines:
- dsos__shrink(): Calls dso__shrink() and dso__try_evict() across all DSOs
  under dsos->lock, compacts the array when unreferenced DSOs are evicted,
  and calls malloc_trim(0) on glibc when memory was reclaimed.
- machine__shrink(), machines__shrink(), and perf_session__shrink():
  Shrink host and guest machine DSO collections. Document the unlocked
  caller requirement for perf_session__shrink() (must not hold
  machines->lock for write, dsos->lock, dso__lock(), or symbols->lock).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dsos.c    | 50 +++++++++++++++++++++++++++++++++++++++
 tools/perf/util/dsos.h    |  2 ++
 tools/perf/util/machine.c | 29 +++++++++++++++++++++++
 tools/perf/util/machine.h |  3 +++
 tools/perf/util/session.c |  8 +++++++
 tools/perf/util/session.h | 12 ++++++++++
 6 files changed, 104 insertions(+)

diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
index 9ae27ee93413..db3021bb1382 100644
--- a/tools/perf/util/dsos.c
+++ b/tools/perf/util/dsos.c
@@ -6,6 +6,9 @@
 #include "vdso.h"
 #include <errno.h>
 #include <linux/perf_event.h>
+#ifdef __GLIBC__
+#include <malloc.h>
+#endif
 #include <stdlib.h>
 #include <string.h>
 #include <symbol.h> // filename__read_build_id_ns
@@ -506,3 +509,50 @@ int dsos__for_each_dso(struct dsos *dsos, int (*cb)(struct dso *dso, void *data)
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
+
+#ifdef __GLIBC__
+	if (freed > 0)
+		malloc_trim(0);
+#endif
+
+	return freed;
+}
diff --git a/tools/perf/util/dsos.h b/tools/perf/util/dsos.h
index cc7e3a42f9cb..de10a10de777 100644
--- a/tools/perf/util/dsos.h
+++ b/tools/perf/util/dsos.h
@@ -51,4 +51,6 @@ struct dso *dsos__find_kernel_dso(struct dsos *dsos);
 
 int dsos__for_each_dso(struct dsos *dsos, int (*cb)(struct dso *dso, void *data), void *data);
 
+size_t dsos__shrink(struct dsos *dsos);
+
 #endif /* __PERF_DSOS */
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 2750d507aecc..d066e0a2a9a1 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -3448,3 +3448,32 @@ int machine__hit_all_dsos(struct machine *machine)
 {
 	return dsos__hit_all(&machine->dsos);
 }
+
+size_t machine__shrink(struct machine *machine)
+{
+	if (!machine)
+		return 0;
+
+	return dsos__shrink(&machine->dsos);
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
+	freed = machine__shrink(&machines->host);
+
+	down_read(&machines->lock);
+	for (nd = rb_first_cached(&machines->guests); nd; nd = rb_next(nd)) {
+		struct machine *pos = rb_entry(nd, struct machine, rb_node);
+
+		freed += machine__shrink(pos);
+	}
+	up_read(&machines->lock);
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
index 05ea2c1ee8c9..5418ed0f5bcb 100644
--- a/tools/perf/util/session.h
+++ b/tools/perf/util/session.h
@@ -211,4 +211,16 @@ int perf_event__process_finished_round(const struct perf_tool *tool,
 struct perf_env *perf_session__env(struct perf_session *session);
 uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags);
 
+/*
+ * Reclaim unreferenced symbols, DSOs, and cached debuginfo across @session's
+ * host and guest machines.
+ *
+ * Locking: callers must not hold machines->lock (write), dsos->lock,
+ * dso__lock(), or symbols->lock. Holding those locks can invert the lock
+ * order with dsos__shrink() / dso__named_symbols() when multithreaded or
+ * re-enter rw_semaphore-protected structures when single-threaded (where
+ * rwsem operations are no-ops).
+ */
+size_t perf_session__shrink(struct perf_session *session);
+
 #endif /* __PERF_SESSION_H */
-- 
2.56.1.915.g69d5ec7298-goog

