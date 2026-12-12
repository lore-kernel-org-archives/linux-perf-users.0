Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052659;
	b=AAI5N8cU5/137gHxrPaLCV0t9li5rGRXhZHTem43zK0cz/jXJvpQtCw3uR3msGgCeoh+
	 FVa0PEkMpWnKsXo7EUcBklu/LhyqsF5Q3FmpW8djY9XhzXKsXj3xLZCg7MV8ghKYu/q7j
	 3biHUB3xTQIs8uzSWo+iYQAiLlbr4wQMDVAI79v+52KBMK/QY1PE1YQUp1XSmx8e5zzxd
	 ZbrxdNOGqqn3lbY6giCWCS0w61FCT5B1QRrZM+O/26aptaXHkp63o2vIBLRfLSlmq3Z+x
	 tKwAo71vZnwJc+yTup8zUFcCy00oZgA5OthwZgBOS907DIzEjIZnBMLKF4VniwNSoLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052659;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iKTGMaVi/sA0lLOKnE3fVqBw2FZ5LkiDFlB3RuBRbqg=;
	b=KOb3UesO7nfE5mJQaD/RoUAQ6dwLkhkyx2x0aYfSSpFsV5uAVdfPEjwRsBC+kadRfULp
	 TgHgMXSUwJSGlQkAQrXs0Zdxz3+CxCD7VM15D/IYBLDEPK006zrKCYv/58arneX/qbQqU
	 gz6kDjbty6no8ZN5yTP0Szc+/ASjMD53966nOtLQbzyfmT/cGzOKFU33ckM8LDc/Wq/lF
	 cHLG+LRaqiDQp4YXyQyjL4QzLb7K07mI9WwlcbX9ZA0piOy4UQjJXvjFsn9A2VwyE7C5p
	 6YVDWKUfbbjIjFzC7s91/cam1wfqc3+UUQ/oYsYZKeRRylapCFEoAhAfgnxQrSGe0Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXThMQFr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7892D606A338;
	Sat, 12 Dec 2026 05:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXThMQFr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25C41F00936;
	Sat, 12 Dec 2026 05:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052659;
	bh=iKTGMaVi/sA0lLOKnE3fVqBw2FZ5LkiDFlB3RuBRbqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CXThMQFrDuHsj+vE/Q02yxr672p03L1HC7ESV+Y/k3FuQuiVeILQRN+WUn1ctIrAo
	 7w2PgV0VL+oCNKUhm03hRgk4d5x1qZbu++l0AX4tltuEeGV0WjzywC1+61aCvtW5mU
	 2W0Abc9er6UDdJxndBlu2UvayHM44uw6ep83G5icMlSvsgLj6x9UJTx0XO9XlGGYS0
	 mPinMkqUJE2YFve3DYXtIytiBlTQ+2v+SeFBf+dpisdimapdbiZrSL9BX7lLCS/wHW
	 GAhdiWTuwQgJFd/kqz9VuYbPC/cdJ+SYyilSMVDyyU2ASfArEnn9osfyvnIeNZxJH3
	 Lnd9InqpESL1w==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v3 04/26] perf dso: Use rw_semaphore for dso_data locking
Date: Fri, 11 Dec 2026 21:17:13 -0800
Message-ID: <20261212051736.195902-5-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261212051736.195902-1-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add a dedicated struct rw_semaphore lock to struct dso_data and use it
instead of dso__lock(dso) in dso_cache__free() and dso_cache__insert(),
and add down_read()/up_read() around __dso_cache__find().

Unlike mutex_lock(), rw_semaphore skips pthread locking when
perf_singlethreaded is true and allows concurrent readers in
multi-threaded mode without contending with dso__lock(dso).

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 22 ++++++++++++++--------
 tools/perf/util/dso.h |  2 ++
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 1c96aee0dbdf8ea7..2734be3b619e3487 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1107,9 +1107,10 @@ static void
 dso_cache__free(struct dso *dso)
 {
 	struct rb_root *root = &dso__data(dso)->cache;
-	struct rb_node *next = rb_first(root);
+	struct rb_node *next;
 
-	mutex_lock(dso__lock(dso));
+	down_write(&dso__data(dso)->lock);
+	next = rb_first(root);
 	while (next) {
 		struct dso_cache *cache;
 
@@ -1118,7 +1119,7 @@ dso_cache__free(struct dso *dso)
 		rb_erase(&cache->rb_node, root);
 		free(cache);
 	}
-	mutex_unlock(dso__lock(dso));
+	up_write(&dso__data(dso)->lock);
 }
 
 static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
@@ -1128,6 +1129,7 @@ static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
 	const struct rb_node *parent = NULL;
 	struct dso_cache *cache;
 
+	down_read(&dso__data(dso)->lock);
 	while (*p != NULL) {
 		u64 end;
 
@@ -1140,10 +1142,12 @@ static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
 		else if (offset >= end)
 			p = &(*p)->rb_right;
 		else
-			return cache;
+			goto out;
 	}
-
-	return NULL;
+	cache = NULL;
+out:
+	up_read(&dso__data(dso)->lock);
+	return cache;
 }
 
 static struct dso_cache *
@@ -1155,7 +1159,7 @@ dso_cache__insert(struct dso *dso, struct dso_cache *new)
 	struct dso_cache *cache;
 	u64 offset = new->offset;
 
-	mutex_lock(dso__lock(dso));
+	down_write(&dso__data(dso)->lock);
 	while (*p != NULL) {
 		u64 end;
 
@@ -1176,7 +1180,7 @@ dso_cache__insert(struct dso *dso, struct dso_cache *new)
 
 	cache = NULL;
 out:
-	mutex_unlock(dso__lock(dso));
+	up_write(&dso__data(dso)->lock);
 	return cache;
 }
 
@@ -1900,6 +1904,7 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		mutex_init(&dso->lock);
 		refcount_set(&dso->refcnt, 1);
 		data = &dso->data;
+		init_rwsem(&data->lock);
 		data->cache = RB_ROOT;
 		data->fd = -1;
 		data->status = DSO_DATA_STATUS_UNKNOWN;
@@ -1938,6 +1943,7 @@ void dso__delete(struct dso *dso)
 	dso__data_close(dso);
 	auxtrace_cache__free(RC_CHK_ACCESS(dso)->auxtrace_cache);
 	dso_cache__free(dso);
+	exit_rwsem(&RC_CHK_ACCESS(dso)->data.lock);
 	dso__free_a2l(dso);
 	dso__free_a2l_libbfd(dso);
 	dso__free_libdw(dso);
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 1423a7348ae79993..ea3294b4fbe6edf2 100644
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
+	struct rw_semaphore lock;
 	struct rb_root	 cache;
 	struct list_head open_entry;
 	int		 fd;
-- 
2.56.1.987.g2ec0ab4260-goog

