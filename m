Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417946;
	b=lJ0Bx7xdq+ZJ0DUxuhVl5LOEoOVv9lc1rt8Aqmn/Pb3nQUHUYGXIIErd20sRfzobStfc
	 2P2Dk/OinrgIKG91fivdfY5GXladKkEZn8ZW2ZSL1Qro5b57v0GRPf7WCT4xsPwgTD9L3
	 Z696Kc51jO+7+gUClGRYtt7RVs3pqdcCau35pvTMAY5IPBFmgYE1pzprVqksAvagZai2g
	 XTs3lGSwqbvtiyrpQDgG7+hpQuFeK55+n94GEtE53KJHYGrcwHrA1YdhYdc9swwTlApjq
	 rv256e4NjOyIDofvryoJuNiiCGnVBtG705OcXjO/uucQPj+qyp3TtxyrYfsYAxgf1SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=LJKnuhui9ZABoFv7IDJtFYAVwkQBAn5JAUABv/7yLpc=;
	b=vWa+T17xKQ5YR5Wo9S77bHXGkGUBCmS7uZ5nnTffYfozaW6YEhIkwXTo+3KPDNMFMWqZ
	 7YP3LXW454r8GDS+UWiploCX+pg6HsLda0ybo5ye3a0X9rRAGQO7Qb5G3M4XdOSD0cV/6
	 Ww48lGkZl+B92GV/boFLHc6rHdzIQMrbsiUM3DzazxFMRdDUOpxDzQ4v3QQ7Z9I5ymmPX
	 EuzSwN2oIZBqhS+njcl+awQbyP5/NAYufevWi65KjW24eKBmPjGqvqu+jWg1Ykc3F6otx
	 m2oXHCyX4iGSuq9eJLOpBV6ARDBJ4CXlkF5A9qdCxQC6FLmLfEbe40RfzrmIP6Moblw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kuftzAW3;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C42606A32D
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 20:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C42606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kuftzAW3
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869accaac2so1376264eec.1
        for <linux-perf-users@vger.kernel.org>; Fri, 04 Dec 2026 12:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417945; x=1797022745; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LJKnuhui9ZABoFv7IDJtFYAVwkQBAn5JAUABv/7yLpc=;
        b=kuftzAW3izHBsw+Isafc1r3t3JomLJcXCeSwGkc61fFoQ0wmKmd4g4S5BHsKCSPTp7
         n/X4DYVXR3ACitp6+6tiVTXhjXq50pYs/A2EIq++McjSrbXX/gUWVDOX9I4vM2Z1EYd7
         4IYll+oLkKqumn7AOiiC0fsx5pQ7UXnTDdcjhumFAqfpio29n0Aj+QXKVenipqoj4xR0
         Y1fe/CUM92fD++5kXG5FTeILhI8NVjP3a7UAm8KbVHkjCpbCyuN/f0uLkhwSfUR+sxWe
         At+zxJVdEj27jF5Y0yGV3v5yugccH+gNPqbsmTaHaXMJpi1E+T1L0uzCrMJpmCwOWS1H
         WsZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417945; x=1797022745;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJKnuhui9ZABoFv7IDJtFYAVwkQBAn5JAUABv/7yLpc=;
        b=NTOG+1NExKY0QExv1a4uVejx1fClgwVuIPgrlX/rV0xtwQwFl27cZ0sddTb1SavWWc
         zZMcyg+Dgm/krtB0/zA42ZmxKtCfFij+lBOjE1/Yp80bmLZW6i9K8VSrG2oXOIVkk7bb
         wJsyV94CpK7W+7qRwN/FD/irqHpxUvRR9Yk17oK2Fl42M9PdZ+oRI/hhA+njaDuZshKC
         oO0k8P44B3lVSUgnKtCTGvK17XC9z00SBVNO1QpIOOA2f4QpWCB4Rvv+4OKjG8yudD9H
         driVJFbq4Sosshtp3M7IXN8rgcTCWQlTuHc0MWsKs222uTgIr01rNuf58f4ZovM7wWab
         3Y2w==
X-Gm-Message-State: AB4q+uF2i2SsxmNkcTZj7SVoOKmHSGAkhBgIrdo4qDey9/FbDl5UCoHu
	dBFArfkfT6gLxnF24IqOV7/5dvmZCkWZBVI9s4Mg14l32jNXLKSqid9xA5KoZiqAF+cHnGBlq9/
	loyfgiLoVvAtakHxEJBGLNuf3li7mVUqt16hVxO/qrv/Y4cxiNx3gJsPe37HwKrAQF5MPktuOje
	pmxgfpeNJe9Wm+Vm9QrYXE0EWd0uGscrEMBQ/G80lnjLJrFsW4eTmIMTs=
X-Received: from dydl6.prod.google.com ([2002:a05:7300:7486:b0:342:c2e6:20f7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7c13:b0:386:9618:309c
 with SMTP id 5a478bee46e88-38742dc6dc8mr7980372eec.22.1796417944580; Fri, 04
 Dec 2026 12:59:04 -0800 (PST)
Date: Fri,  4 Dec 2026 12:58:48 -0800
In-Reply-To: <20261204205854.3973609-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204205854.3973609-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204205854.3973609-3-irogers@google.com>
Subject: [PATCH v4 2/7] perf synthetic-events: Fix race on DSO build IDs when synthesizing
From: Ian Rogers <irogers@google.com>
To: linux-perf-users@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, peterz@infradead.org, mingo@redhat.com, 
	acme@kernel.org, namhyung@kernel.org, jolsa@kernel.org, 
	adrian.hunter@intel.com, james.clark@linaro.org, dsahern@gmail.com, 
	andrii@kernel.org, Ian Rogers <irogers@google.com>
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

