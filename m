Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360400;
	b=V3QuFWcwHEJ8Bav9GkIOVOaqbr2ExQNoEcmbTXoG/z55dfG26G1cIgKifx8JavUmFyw+
	 4MiAjCoQpKhxyOgRe3fTPu33odzcJPpgVu6i412k5K0Xq3o9HgKHzpJjmSM2XO9KgCtP3
	 zMJZqGkNugYGJGbhXpXWRyd/7MI3KQV5/H687Gp/AuObCFkc/o/LsQw6GtvT7QAuTc1h/
	 5wOhpvmvSI2UWWhElCB6HPm9SFBqM9leuWky8dS6WqoPHECP2TWLfO6cqRqlnMIk9kWNq
	 jkGA39ZxoFsjLrZow+GEEonwxOcHuyCmu9/Miq65ZQHeEOovtYDdtEeG2tznPVg1Z/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=cVvG+xzfGphrO2v5kmA5FAHSgkeNgorS8Bnh9skRXrA=;
	b=vA+ByZ/xo/lW+1VrHis+uGoIL6r0rJQdM240P/v81xB060JuyZd6KCPu2YFavdnCLLIz
	 lVsctBbiVBQipP35rbL6supCIDtQLAUJbrawqDaj6r6xhC6lcaugi3THU6qZcGZA/+sft
	 /KHYWvaEfj+kXzP9RP1tR5EyrBQaCzYfmpDn9hU9ABasxhVeC5aBZZeBqEDN8jpGt+JaN
	 QkdEjs7z/Ec8aoiMKZghwOhX5jqINGQkhXOFeyyBnoeX9//llEsUCIuQC9Y6U0irKi3tj
	 ZFyUO4yQgO104Xp1Us/KT7BPA601l7SW6QPL0kh3g2AIIMetrKgjO3UehOzyCjbMoCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kVFVhFhf;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B9A606A695
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 05:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B9A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kVFVhFhf
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so1527454eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 21:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796360399; x=1796965199; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cVvG+xzfGphrO2v5kmA5FAHSgkeNgorS8Bnh9skRXrA=;
        b=kVFVhFhfCZrB4gR194a8/Ztd9555C0Ev5+bXljRdneVI5tSlXhsh5NMHq1KsRA69wD
         kvuTGF0LwoDuHkUGJEeT7Fg4esyE0KBzK0b9+kiEmNM52hj9jZceS/2aXdIuROqZyqvL
         KSiLiPkGTR59u0jLZ6rY3HtvynGgJ9+/0XQvowBqChuokUJ89Ee38gbXxgQ/fI0YcGGa
         jSTxFBstKTNB3GBvcTsdUqgp3sdbswk0P7YLdFwk7Uk62uL6JwZf7uoNvXPSzyIGDafX
         AcSRy9f+zqBGhRbevfZ5Uy+LOfvC1x7yk4F0cw0WUIZnV2yjE9XDo3XmoeHBkqDe/rw/
         HCig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796360399; x=1796965199;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cVvG+xzfGphrO2v5kmA5FAHSgkeNgorS8Bnh9skRXrA=;
        b=KgDLU+njEB+sXQF3/bNjcsxWseoAR0/owzVp29htxY9LKqxfx9c2NUyZ68CfEd6Nbu
         4jN99XN0LNm3w2ur0o+GGHkW1UMFsLWFNHUwTSuZb+V1R6mWyRMxURI3ii9xZC2YCH9N
         5TqWml9D6dWoKKBLxhKwo1lv6phcuGF1gA81FozuEcNCQXkMmiLAG/bOsjwLK7rsrfAb
         8lDEEJWyVtVA8obF5ATennKgApmwjmIv4cWAYxcMQTkTOi8wczk+fhQJq/X4mp0vOKzH
         6q+HqrAD/cxpe2vP4p5Xa/oQpMdoAcyyYZd+itvQIb4jJN3eeIT76BJRsef44BLsFWm9
         zJUQ==
X-Gm-Message-State: APuU4Z/aAt6ADahQ4xmQgYmd0mr3Ir+B9cvC9/q74qu22F6IMKuu1wK1
	WA+J3QRbW6Cfybdo5JjjZTioS6gu+hZMG8NkpQM0IUyvxhJA/W7xQb1Vn5WFdwyHEGLG8lzjdjO
	lo3nHvvioqQSPZI3RcppV21iYuWfWRCIGT7EgKfuCFTNmhXypcCz8AEvl+3YR6151FCQGGZHOuK
	mvF3++LK1j8JABtoroZpliI0NDgr6iG0jvQp3YOtSh9QvyjW4ZkGGkwg8=
X-Received: from dybmt11.prod.google.com ([2002:a05:7300:d58b:b0:378:1191:3e95])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1604:b0:386:bc42:b5bd
 with SMTP id 5a478bee46e88-38752130265mr929414eec.25.1796360399052; Thu, 03
 Dec 2026 20:59:59 -0800 (PST)
Date: Thu,  3 Dec 2026 20:59:44 -0800
In-Reply-To: <20261204045948.2254888-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204045948.2254888-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204045948.2254888-3-irogers@google.com>
Subject: [PATCH v2 2/6] perf synthetic-events: Fix race on DSO build IDs when synthesizing
From: Ian Rogers <irogers@google.com>
To: linux-perf-users@vger.kernel.org, acme@kernel.org, namhyung@kernel.org
Cc: linux-kernel@vger.kernel.org, peterz@infradead.org, mingo@redhat.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	dsahern@gmail.com, andrii@kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

perf_event__synthesize_threads() may use several threads that share the
machine's dsos. perf_record_mmap2__read_build_id() reads a DSO's build
ID, to avoid reading the file again, and sets it after reading the
file, without any locking. Threads synthesizing processes that map the
same file, such as libc, can race reading and writing the same build
ID, and the build ID is also read by dsos__findnew_id() when comparing
DSO ids and checking if an id needs improving.

Those lookups hold the dsos lock, and DSO ids are already updated by
__dso__improve_id() with the dsos write lock held. Add
dsos__findnew_id_build_id(), which also copies the DSO's build ID
while the lookup holds the dsos lock, and dsos__set_dso_build_id() to
set the build ID, if unset, holding the dsos write lock, and use them
when synthesizing. The writer then excludes both the synthesis readers
and the lookups, and reading the build ID needs no extra locking. As
before, setting the build ID doesn't re-sort dsos; DSOs created when
synthesizing are keyed by device and inode, which are compared before
the build ID.

ThreadSanitizer reported 8 data races on the build ID, between
dso__set_build_id() and dso__has_build_id()/dso__needs_improve_id(), in
'perf bench internals synthesize -t -m 8 -M 8' (with the benchmark
fixed to initialize libelf so build IDs are read) and none with this
change.

Fixes: fd643afc8f60 ("perf record: Save DSO build-ID for synthesizing")
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    The race was found by the Sashiko AI review tool when reviewing an
    earlier version of this series.
    
    This change was developed with the help of an AI coding assistant
    (Gemini in Jetski), which wrote the initial code, tests and
    changelog; it was reviewed, built and tested by the author.

 tools/perf/util/dsos.c             | 38 +++++++++++++++++++++++++++++-
 tools/perf/util/dsos.h             |  4 ++++
 tools/perf/util/synthetic-events.c | 12 ++++++----
 3 files changed, 48 insertions(+), 6 deletions(-)

diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
index 9ae27ee93413..e095eb59ae7b 100644
--- a/tools/perf/util/dsos.c
+++ b/tools/perf/util/dsos.c
@@ -340,13 +340,34 @@ static struct dso *__dsos__findnew_id(struct dsos *dsos, const char *name, const
 	return dso ? dso : __dsos__addnew_id(dsos, name, id);
 }
 
-struct dso *dsos__findnew_id(struct dsos *dsos, const char *name, const struct dso_id *id)
+/* Copy the build ID of dso, size 0 if it has none, with dsos->lock held. */
+static void dso__copy_build_id(const struct dso *dso, struct build_id *bid)
+{
+	if (!bid)
+		return;
+
+	if (dso && dso__has_build_id(dso))
+		*bid = *dso__bid(dso);
+	else
+		bid->size = 0;
+}
+
+/*
+ * Like dsos__findnew_id() but, if bid isn't NULL, also copies the DSO's build
+ * ID to bid, with size 0 if there is none, while holding the dsos lock. A
+ * DSO's build ID is part of the id compared by lookups holding the lock, and
+ * it may be set by threads synthesizing events in parallel, see
+ * dsos__set_dso_build_id(), so it must not be read without the lock.
+ */
+struct dso *dsos__findnew_id_build_id(struct dsos *dsos, const char *name,
+				      const struct dso_id *id, struct build_id *bid)
 {
 	struct dso *dso;
 
 	down_read(&dsos->lock);
 	dso = __dsos__find_id(dsos, name, id, false, /*write_locked=*/false);
 	if (dso && !dso__needs_improve_id(dso, id)) {
+		dso__copy_build_id(dso, bid);
 		up_read(&dsos->lock);
 		return dso;
 	}
@@ -355,10 +376,25 @@ struct dso *dsos__findnew_id(struct dsos *dsos, const char *name, const struct d
 
 	down_write(&dsos->lock);
 	dso = __dsos__findnew_id(dsos, name, id);
+	dso__copy_build_id(dso, bid);
 	up_write(&dsos->lock);
 	return dso;
 }
 
+struct dso *dsos__findnew_id(struct dsos *dsos, const char *name, const struct dso_id *id)
+{
+	return dsos__findnew_id_build_id(dsos, name, id, /*bid=*/NULL);
+}
+
+/* Set the build ID of a DSO in dsos, if it has none, holding the dsos lock. */
+void dsos__set_dso_build_id(struct dsos *dsos, struct dso *dso, const struct build_id *bid)
+{
+	down_write(&dsos->lock);
+	if (!dso__has_build_id(dso))
+		dso__set_build_id(dso, bid);
+	up_write(&dsos->lock);
+}
+
 struct dsos__fprintf_buildid_cb_args {
 	FILE *fp;
 	bool (*skip)(struct dso *dso, int parm);
diff --git a/tools/perf/util/dsos.h b/tools/perf/util/dsos.h
index cc7e3a42f9cb..b3c6a6e9ced5 100644
--- a/tools/perf/util/dsos.h
+++ b/tools/perf/util/dsos.h
@@ -8,6 +8,7 @@
 #include <linux/rbtree.h>
 #include "rwsem.h"
 
+struct build_id;
 struct dso;
 struct dso_id;
 struct kmod_path;
@@ -35,6 +36,9 @@ struct dso *__dsos__find(struct dsos *dsos, const char *name, bool cmp_short, bo
 struct dso *dsos__find(struct dsos *dsos, const char *name, bool cmp_short);
 
 struct dso *dsos__findnew_id(struct dsos *dsos, const char *name, const struct dso_id *id);
+struct dso *dsos__findnew_id_build_id(struct dsos *dsos, const char *name,
+				      const struct dso_id *id, struct build_id *bid);
+void dsos__set_dso_build_id(struct dsos *dsos, struct dso *dso, const struct build_id *bid);
  
 bool dsos__read_build_ids(struct dsos *dsos, bool with_hits);
 
diff --git a/tools/perf/util/synthetic-events.c b/tools/perf/util/synthetic-events.c
index 3c8d29f27fd9..445199d7bbd4 100644
--- a/tools/perf/util/synthetic-events.c
+++ b/tools/perf/util/synthetic-events.c
@@ -4,6 +4,7 @@
 #include "util/data.h"
 #include "util/debug.h"
 #include "util/dso.h"
+#include "util/dsos.h"
 #include "util/event.h"
 #include "util/evlist.h"
 #include "util/machine.h"
@@ -462,9 +463,10 @@ static void perf_record_mmap2__read_build_id(struct perf_record_mmap2 *event,
 		dso_id.mmap2_ino_generation_valid = true;
 	}
 
-	dso = dsos__findnew_id(&machine->dsos, event->filename, &dso_id);
-	if (dso && dso__has_build_id(dso)) {
-		bid = *dso__bid(dso);
+	dso = dsos__findnew_id_build_id(&machine->dsos, event->filename, &dso_id, &bid);
+	if (dso && bid.size) {
+		/* The DSO already has the build ID, don't set it again. */
+		dso__zput(dso);
 		rc = 0;
 		goto out;
 	}
@@ -485,8 +487,8 @@ static void perf_record_mmap2__read_build_id(struct perf_record_mmap2 *event,
 		event->__reserved_1 = 0;
 		event->__reserved_2 = 0;
 
-		if (dso && !dso__has_build_id(dso))
-			dso__set_build_id(dso, &bid);
+		if (dso)
+			dsos__set_dso_build_id(&machine->dsos, dso, &bid);
 	} else {
 		if (event->filename[0] == '/') {
 			pr_debug2("Failed to read build ID for %s\n",
-- 
2.56.1.915.g69d5ec7298-goog

