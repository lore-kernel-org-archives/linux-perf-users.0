Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206670;
	b=Qsrr4W6eJlWzbUTo0GvuQVBVZx728AQfcwe0aHk43vvRZDAQCtiDwVkC4JOgQS9EA2I7
	 e8QginKjT3b3zSj+bkr++S+E1fpnF5w8Ov+iZ8+foZRPLIon5wd9p8M3DplpkFbvhUTQO
	 WjCxruK4RcNrH9YL/x6niHyXwsStCKggEfVOYJj3UNrXL8EBtCjHL86MrNc5SBXZGxXr4
	 cpxr52CwQH0O6QMCEB63Qr3H7RpHQNHdq2hePTPYBCkhS/LkncwgCznyAT1e/VPQhn5Cj
	 tQI0ezbE1nmyAv+aXWGk2ga5RQFhFti/riDQdmnaUXrZ1eAvDLm3jsYWULANHq8K0hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iKTGMaVi/sA0lLOKnE3fVqBw2FZ5LkiDFlB3RuBRbqg=;
	b=eu3SbYkjJ7niHXmdC+gptHXrfnLhM9McoRdw8MvXCLxElN+SGEDRw0vP7zDrmEvBCf7r
	 tks40XMix4xE+EMTApTopuKSLqCV5tqU7b9fV+qBKH2TK1PYGJ0LkulOMqqCTAG39RzdK
	 D+upmBeznd+Ueo6DfHigAUn8BJK8JK4/24wW9OETKr2QYTlEZO0Sr2wRYcM7TrxhkIU5K
	 VltwnHRcynhzBifJCmBlDUC/+bgVBPD+sj8vLrMf6YJhXp2UiyGad+rt/FI+a1xYFIJuo
	 ELcSlDowTMmVEduXYp5dmVxuOYOAKqINjosAtjdyXWuZ6z6QyKWS0wkWVMrOQRfG44g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qe3/9if2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4641606A33C;
	Mon, 14 Dec 2026 00:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qe3/9if2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648B81F01564;
	Mon, 14 Dec 2026 00:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206670;
	bh=iKTGMaVi/sA0lLOKnE3fVqBw2FZ5LkiDFlB3RuBRbqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qe3/9if2Ja7p/rcNs3h74BUoJ7ihg3Ysvt+bquIhHbS5DML30gK4txhilxzBJV5O/
	 7VzcKNf0ITSZyYHt6CNEhcN6hMxWMVWiEJbDwtsaCF4oXbNSdTb4pms1KeYGonJfhT
	 8M6yr4+DOmggBvNKODT1lhTw48mbwIZHMwHy3mfJ18winVAWIrR0/wooNomtsYaHTR
	 meccQ7BKaxLfOsK6R9e1Vol/YgqUNBCdAYzcsJtuxznN1+b9HMACJIjISF6SJDYWvj
	 MgN0pvKWsNdUBLgYZZMo8lA3jIOw/CFYsJ4SGe9zHVYWIBCgdSXN+f7CXdU8DWwK0I
	 DC5AureBJSSTw==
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
Subject: [PATCH v4 04/26] perf dso: Use rw_semaphore for dso_data locking
Date: Sun, 13 Dec 2026 16:03:58 -0800
Message-ID: <20261214000421.407395-5-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214000421.407395-1-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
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

