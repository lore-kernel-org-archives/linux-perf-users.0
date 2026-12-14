Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272991;
	b=YVHRBEiTLlD/XstNYpaB3MnyNd+wBh62M7rN+0r3/0tP7Xmzoxx/LPB0PD9Is5Gg3uSA
	 rUFWBBXWe+IbNvE5iFQ9neyoscYl/hp+pR1a+33XFpDLe5L556uvsM8CEgoLkItwN+T4P
	 EL/hKtFuHPpyfgsZOrPt7uThlpXz0FLPIGKnsCZsbaMQ2WOxGa3N7jW8w8fz7rwk09QeM
	 Iw4VRJ0Ff0eu+i+wNEyLfiIY0ysHMWmWZzLOCdsV0PiidKBisroZpxLwm+p6TlGBW5wKZ
	 Q/Gj3IBg//cIAel0KKkRYT1bQ/BUBtuX6pNYFnGdsZ291E13YRUS+vyxg4bsz8KcLVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/UL7LqlxEEklr5fMT6c57dWgpJVD7LeOCE5fEEkyAr0=;
	b=T17NWtO+YFkiRO+XBj3XTMVaBdNHtG7eUw3ZZ+Z0iVrWKuNEek40d8EYX/Lu9nXzBe7X
	 RyokfXZufAJQ/SGIQRW4LEqAhrSQC2EAkXS85E9pPt38UTrdan6vIM90Ge+Zgdd9RP36K
	 A34xGiDiJ+kF1t85QVkFyott8a2VMOWZS0z0jS+fbS69ws68ZYzC7Y1vNW0P5b2L3886f
	 dC5KQyGhOVXK6YORqIoUGc317oG6gNSwyTmX0zOOgJbSxftXYxX+MJuq4mC/F77aekOPS
	 c8dq2M6potXr2k2y5kttcj25xg1cOjgwFQXx2gjAAQClzmSUVTf0TUgAcLFAds2vZng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U2v65mnF;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06F9606A32C
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06F9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U2v65mnF
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4a8eeb3386bso436022fac.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272990; x=1797877790; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/UL7LqlxEEklr5fMT6c57dWgpJVD7LeOCE5fEEkyAr0=;
        b=U2v65mnFPQ0eR2azZP2HJqbE1bobaW4pUp+X3Ey8/bZs8yQMWCnPLebuZcheAKPmdt
         kb0bnewQ+BtpUMFXJOW2hQPIBoCg6nw7tGIAXYDK7SxLpv8mZgugHgs9SHTA83mlzwk1
         fjSMMVXTR/1wQmpioRzSrq6VtjsaimRKL5F5EbfJcMTGFhlSA+WERhHSUTPY2GgbzdJR
         +GahWkPh+WVF/72BVSiPrVear7EWlhs0HFRlLE1/M74ewRtOZ4Cz6XXBJVgGmw131lnv
         MJ0Omc1sJ8Af6dYG/iS57qg0+A2uwfihUzYgwojiuigL3RH/ZUbk5C9/rnVUE4D3xN30
         bJtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272990; x=1797877790;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/UL7LqlxEEklr5fMT6c57dWgpJVD7LeOCE5fEEkyAr0=;
        b=i5XDTdUUkOLdtv65gh7qMK1WhN0LFcDRYIixYobvKVU0UWmXYGww1qlpdbFKEmPqGX
         nmyem6nkLSMD/tboifTYNt8yVj33/FajVLMuFgR4Qyzx30MMEjYITmjDDQJcqLbC09LK
         ixhB9ciYyQHH27/6Dkbmu6+ZP+EZ0F0UlNiCvg/KgpRr/btbEOHsNeXRu7u+FOlk1t1q
         34adP6rxBCO44JlCiJtg53JzH4msIobiSl+7Nx7ysngJ173KR8kvCEu/fysGpa5FHyOv
         2yRJY2UijGI2pN1+69pBVF9zjEDve+MFTtyfOprmu0nqs/OxLNMOC0RUHV4G4Ac4xVEL
         t3Jg==
X-Gm-Message-State: AB4q+uFYQ9hMlFv7ttY+A9zHsk8HBL/VnhJZntaXC5Orfn1iWxhcuAbb
	pQq9e7asNa9t9vp+iblhy8h89FcpNzv+EtJh2nxaFh42cTopz05fi9npb7wmk5ctud6j0VfgwsD
	sb7fjHabbQQ==
X-Received: from oamu27.prod.google.com ([2002:a05:6870:51b:b0:45e:e833:abd7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:d889:b0:470:e97e:8f87
 with SMTP id 586e51a60fabf-50590dde798mr624789fac.23.1797272989260; Mon, 14
 Dec 2026 10:29:49 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:15 -0800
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
Message-ID: <20261214182919.602130-12-irogers@google.com>
Subject: [PATCH v13 11/15] perf session: Use session allocation wrappers in
 unlocked paths
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Connect perf_session__try_shrink_since() and the session-scoped
allocation wrappers to unlocked, unambiguous allocation-failure paths
during sample and DSO processing:
- dso_cache__populate(): runs after dso_cache_io() releases
  dso__cache_lock(dso), using perf_session__zalloc() for 4KB DSO data
  cache pages.
- dsos__findnew_id_build_id() (called by dsos__findnew_id()): after
  releasing dsos->lock on NULL return, shrinks the owning session via
  perf_session__try_shrink_since() and retries once.
- hist_entry__new() and hist_entry__init(): resolves the owning session
  solely through he->ms.map -> dso__session() (avoiding unsynchronized
  thread__maps() access against machine__update_thread_pid() in perf
  top) and uses perf_session__try_shrink_since() and
  perf_session__{malloc,calloc,strdup}().
- machine__findnew_thread(): shrinks the owning session via
  perf_session__try_shrink_since() and retries once on NULL return.

Locked symbol/DSO insertion paths (such as dso__load(),
__symbols__insert*(), and __dsos__add()) are intentionally not wired
here so callers always satisfy the unlocked precondition of
perf_session__shrink().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dso.c     |  4 +++-
 tools/perf/util/dsos.c    | 21 +++++++++++++++++----
 tools/perf/util/hist.c    | 29 +++++++++++++++++++++++------
 tools/perf/util/machine.c | 10 +++++++++-
 4 files changed, 52 insertions(+), 12 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 9c4a7ed62727..9253ff4cb31a 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -30,6 +30,7 @@
 #include "map.h"
 #include "namespaces.h"
 #include "path.h"
+#include "session.h"
 #include "srcline.h"
 #include "string2.h"
 #include "symbol.h"
@@ -1243,9 +1244,10 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 					     u64 offset, ssize_t *ret)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
+	struct perf_session *session = machine ? machine__session(machine) : dso__session(dso);
 	struct dso_cache *cache;
 
-	cache = zalloc(sizeof(*cache) + DSO__DATA_CACHE_SIZE);
+	cache = perf_session__zalloc(session, sizeof(*cache) + DSO__DATA_CACHE_SIZE);
 	if (!cache) {
 		*ret = -ENOMEM;
 		return NULL;
diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
index dd347d67988b..6118a456bb83 100644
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
@@ -375,10 +377,21 @@ struct dso *dsos__findnew_id_build_id(struct dsos *dsos, const char *name,
 	up_read(&dsos->lock);
 	dso__put(dso);
 
-	down_write(&dsos->lock);
-	dso = __dsos__findnew_id(dsos, name, id);
-	dso__copy_build_id(dso, bid);
-	up_write(&dsos->lock);
+	{
+		struct perf_session *session = dsos->machine ? machine__session(dsos->machine) : NULL;
+		unsigned long shrink_gen = perf_session__shrink_gen(session);
+
+		down_write(&dsos->lock);
+		dso = __dsos__findnew_id(dsos, name, id);
+		dso__copy_build_id(dso, bid);
+		up_write(&dsos->lock);
+		if (!dso && perf_session__try_shrink_since(session, shrink_gen)) {
+			down_write(&dsos->lock);
+			dso = __dsos__findnew_id(dsos, name, id);
+			dso__copy_build_id(dso, bid);
+			up_write(&dsos->lock);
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
index 23c924be7587..79e06882a13f 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -24,6 +24,7 @@
 #include "mem-info.h"
 #include "namespaces.h"
 #include "path.h"
+#include "session.h"
 #include "srcline.h"
 #include "symbol.h"
 #include "synthetic-events.h"
@@ -616,7 +617,14 @@ static struct thread *__machine__findnew_thread(struct machine *machine,
 
 struct thread *machine__findnew_thread(struct machine *machine, pid_t pid, pid_t tid)
 {
-	return __machine__findnew_thread(machine, pid, tid, /*create=*/true);
+	struct perf_session *session = machine__session(machine);
+	unsigned long shrink_gen = perf_session__shrink_gen(session);
+	struct thread *th = __machine__findnew_thread(machine, pid, tid, /*create=*/true);
+
+	if (!th && perf_session__try_shrink_since(session, shrink_gen))
+		th = __machine__findnew_thread(machine, pid, tid, /*create=*/true);
+
+	return th;
 }
 
 struct thread *machine__find_thread(struct machine *machine, pid_t pid,
-- 
2.56.1.987.g2ec0ab4260-goog

