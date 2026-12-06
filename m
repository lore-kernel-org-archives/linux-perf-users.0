Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583705;
	b=4PqvqZiPf3VtkgLfpnm4JTb9bZ4W3WMN0V+N8i4hQoK1buIKCoQZh7UgUEW0BLwp1LVu
	 iCzrnuFoQTBb1vpTD3pmFkMxycz6LHtsMFoLMffIe1JCYojjrgCjioyJslROg6XcNpQdH
	 /PWi5Tei408KK/ICt2hO7sWVM/aaFYUcVLQj2uybraf3Lx6N2gK3uqDxplsrdZ1s/HUjq
	 9JWruCm7JBW1O4jz3GA3UI5eu3jLzURiQEn6ee3VGeS+Md1ULyzUY2C57bx/VmyOCGOCq
	 87In+mDLKUFyTh+k51J4cKOtKUW8yDYgXMghVokODLMU+4Nk2VU+NAt5Ue13NDaWRWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KNZc4ujeRW152W/99XVbcnhDqlUZNE7Q61Pi2BRWHtA=;
	b=yAcsyccE3hdvl5GSMK013OIQbV+8bCYUB1CMvg6VJuuxwYIgEVwW3ibwfv60wS5A6Tdf
	 9MzecE1KowTNlE3UdIGAJLoEl5DHvoMZAg/WRFp/31btBWbf4jct0Id22t4Jzmap8/S48
	 nrBUiBx+48enNYWK3MgLDy1rF8A1r/ARR1l9cmFR4rBmKKmd6N4xqEEwAByN3FnAYKAom
	 1lqSLugRZyRoppg2ZMJYnxJ/8SDY9rlFmwjIHrdpUuZgg2K8xFrLiKrB20mki/HfEO9jb
	 eQfharHu8jTMvDzo4o41Iy9iax4+CyqDepytlDr9nfX3IyBZBASoggleg7qRcYAMmkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hqQYy+bs;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA09606A321
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA09606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hqQYy+bs
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-382af5cfc58so7437208eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583704; x=1797188504; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KNZc4ujeRW152W/99XVbcnhDqlUZNE7Q61Pi2BRWHtA=;
        b=hqQYy+bskh//PaKaxJaudKMZEGTczd+h+VPZz/ntKRz/Lw7G6Pa/JVOtTZEFo477BR
         sHEN83xZ/RZUXTA3VRoL0Y5CggiUiefDauN4SQVj+QuDX3aQH+lZ+XhKy6xV3eypvdPm
         zO9cO47+hbBI/mPK/EC/Pzko60apjZaH+VOS9/G5PnwTbNHUFpbYucLS8EQaPHh1Sbxy
         YnzrVxfrzw0YATulVDjT+5e8uNo1zieBV4WHJ7VNGNIIl1db7CnN5lGh1E5VhiwKlstZ
         3ABlY1n/ualG5T882UCw1yOvmu30gj0SpbNbRofNZOR2WqIpFU7/4cP1WOXRpDSe03QY
         IxqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583704; x=1797188504;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KNZc4ujeRW152W/99XVbcnhDqlUZNE7Q61Pi2BRWHtA=;
        b=lvsBkmE1B2jp96mrs/4kjKiIxby8pVGDU5fCi686+FzHV8ntARdNDj9rIZ8G/C9M4J
         6/oufiZc5KXh4R8aOpNeDfpO44OnVauDFM6WPw9TS+s0/OM1MVXJY+OfgffYcY778DNi
         TU6Fw9tmZ0vv4sBjcuumbW+Ytnn8uNsdN8SQ8aW9YRWdI0S4ltQWAIKYjdoMhPJSWOyN
         iA7xFBbu6n/rm+p1Q5bHZ/HorImpNgKdS7Vgs0aRFuV+y/u/GN0JzCosEo/Y4FOwh+1u
         O564a41/fpspJLWUm4VKG7aNu3d7CW1o2XZHIDp0Wt77oZod3S6cpskW5xTf35dW3R20
         r64g==
X-Forwarded-Encrypted: i=1; AL+hErHTY7V00F35yWn7YMjWGvN++1VINUt+r1v6zNSpMFSKkra9qtRX153To34QTpbxsyVhBGi92YC7nUrjIA0hQxl4@vger.kernel.org
X-Gm-Message-State: AB4q+uF3XUPwNKbELDAFOlr+ajsL7j28kgu0j/125QXQQytLw+ZJvC07
	EawDCe59MGLLmYvgOjH/mOWpiH+o/gx0MZdyoMi/XzqMIPT1GcFzzN0s6P6ZCOyyup2axCvPHjY
	hSNj46R0Zhw==
X-Received: from dybmf7.prod.google.com ([2002:a05:7301:907:b0:386:d33:70e9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:4d0e:b0:387:1be3:2c1b
 with SMTP id 5a478bee46e88-387521958e9mr8156513eec.15.1796583703818; Sun, 06
 Dec 2026 11:01:43 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:51 -0800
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
Message-ID: <20261206190053.3584-11-irogers@google.com>
Subject: [PATCH v12 10/12] perf session: Use session allocation wrappers in
 unlocked paths
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Connect perf_session__shrink() and the session-scoped allocation wrappers
to unlocked, unambiguous allocation-failure paths during sample and DSO
processing:
- dso_cache__populate(): runs after dso_cache_io() releases dso__lock(),
  using perf_session__zalloc() for 4KB DSO data cache pages.
- dsos__findnew_id(): after releasing dsos->lock on NULL return, shrinks
  the owning session and retries once.
- hist_entry__new() and hist_entry__init(): uses perf_session__shrink()
  and perf_session__{malloc,calloc,strdup}() for histogram entries and
  their auxiliary allocations.
- machine__findnew_thread(): shrinks the owning session and retries once
  on NULL return.

Locked symbol/DSO insertion paths (such as dso__load(),
__symbols__insert*(), and __dsos__add()) are intentionally not wired
here so callers always satisfy the unlocked precondition of
perf_session__shrink().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dso.c     |  4 +++-
 tools/perf/util/dsos.c    |  8 ++++++++
 tools/perf/util/hist.c    | 43 ++++++++++++++++++++++++++++++++++-----
 tools/perf/util/machine.c |  8 +++++++-
 4 files changed, 56 insertions(+), 7 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 8e00dcda8f5a..970691ee819d 100644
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
@@ -1236,10 +1237,11 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 					     u64 offset, ssize_t *ret)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
+	struct perf_session *session = machine ? machine__session(machine) : dso__session(dso);
 	struct dso_cache *cache;
 	struct dso_cache *old;
 
-	cache = zalloc(sizeof(*cache) + DSO__DATA_CACHE_SIZE);
+	cache = perf_session__zalloc(session, sizeof(*cache) + DSO__DATA_CACHE_SIZE);
 	if (!cache) {
 		*ret = -ENOMEM;
 		return NULL;
diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
index 7d240dc02f36..e69720abc6be 100644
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
@@ -360,6 +362,12 @@ struct dso *dsos__findnew_id(struct dsos *dsos, const char *name, const struct d
 	down_write(&dsos->lock);
 	dso = __dsos__findnew_id(dsos, name, id);
 	up_write(&dsos->lock);
+	if (!dso && dsos->machine &&
+	    perf_session__shrink(machine__session(dsos->machine)) > 0) {
+		down_write(&dsos->lock);
+		dso = __dsos__findnew_id(dsos, name, id);
+		up_write(&dsos->lock);
+	}
 	return dso;
 }
 
diff --git a/tools/perf/util/hist.c b/tools/perf/util/hist.c
index 3b5d4e13a96b..ad5744d18b85 100644
--- a/tools/perf/util/hist.c
+++ b/tools/perf/util/hist.c
@@ -5,7 +5,9 @@
 #include "build-id.h"
 #include "hist.h"
 #include "kvm-stat.h"
+#include "machine.h"
 #include "map.h"
+#include "maps.h"
 #include "map_symbol.h"
 #include "branch.h"
 #include "mem-events.h"
@@ -524,16 +526,45 @@ struct hist_entry *hists__get_entry(struct hists *hists, int idx)
  * histogram, sorted on item, collects periods
  */
 
+static struct perf_session *hist_entry__session(const struct hist_entry *he)
+{
+	struct maps *maps;
+
+	if (!he)
+		return NULL;
+
+	if (he->ms.map) {
+		struct dso *dso = map__dso(he->ms.map);
+		struct perf_session *session = dso__session(dso);
+
+		if (session)
+			return session;
+	}
+
+	maps = he->thread ? thread__maps(he->thread) : NULL;
+	if (maps) {
+		struct machine *machine = maps__machine(maps);
+		struct perf_session *session = machine__session(machine);
+
+		if (session)
+			return session;
+	}
+
+	return NULL;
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
@@ -551,7 +582,7 @@ static int hist_entry__init(struct hist_entry *he,
 		 * sample__resolve_bstack() and will be freed after
 		 * adding new entries.  So we need to save a copy.
 		 */
-		he->branch_info = malloc(sizeof(*he->branch_info));
+		he->branch_info = perf_session__malloc(session, sizeof(*he->branch_info));
 		if (he->branch_info == NULL)
 			goto err;
 
@@ -580,14 +611,14 @@ static int hist_entry__init(struct hist_entry *he,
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
@@ -653,6 +684,8 @@ static struct hist_entry *hist_entry__new(struct hist_entry *template,
 		callchain_size = sizeof(struct callchain_root);
 
 	he = ops->new(callchain_size);
+	if (!he && perf_session__shrink(hist_entry__session(template)) > 0)
+		he = ops->new(callchain_size);
 	if (he) {
 		err = hist_entry__init(he, template, sample_self, callchain_size);
 		if (err) {
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index de6fb5bf4b76..59a66eeee396 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -21,6 +21,7 @@
 #include "mem-info.h"
 #include "namespaces.h"
 #include "path.h"
+#include "session.h"
 #include "srcline.h"
 #include "symbol.h"
 #include "synthetic-events.h"
@@ -609,7 +610,12 @@ static struct thread *__machine__findnew_thread(struct machine *machine,
 
 struct thread *machine__findnew_thread(struct machine *machine, pid_t pid, pid_t tid)
 {
-	return __machine__findnew_thread(machine, pid, tid, /*create=*/true);
+	struct thread *th = __machine__findnew_thread(machine, pid, tid, /*create=*/true);
+
+	if (!th && perf_session__shrink(machine__session(machine)) > 0)
+		th = __machine__findnew_thread(machine, pid, tid, /*create=*/true);
+
+	return th;
 }
 
 struct thread *machine__find_thread(struct machine *machine, pid_t pid,
-- 
2.56.1.915.g69d5ec7298-goog

