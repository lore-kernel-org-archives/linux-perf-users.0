Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400833;
	b=mNIUPJ64FdEtR9KbPgnIU8FYcvJHAasKnxfwH9tsfRz4T/9wpM6MB+NAediFQz9CZ313
	 lYWVvg4H9wTc+u0fzSeMt2vjT3R+tTlb/Wvk5bdARAH9W8lI/VaBuQ65bV9NPofEHoU7G
	 p5lGNrIZa0JCSkbCOM4ZHniUtyJMOXP3tgXbQqRDSGF0VvKux8ZUG2H762qCYcMxOAesB
	 Ul2Qxxc/G4dQbKrVo/N/j654fxQGLZnR9Qn3zHlNsBoEjm4H8SVjIhHqgYNvpWuf1UJoN
	 OJvnn78HrV0wi1QgxZ5s9uNvQx0PSRDx2X5BkMPgDT3ocdLOnsRtHQOntnYEhcxJFmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KBcv7XvJg5LME4SrVsDbhQUMCeZK/3tZPFrtQ3Ojcbk=;
	b=ocO94FzyRyEpfkB+vcBOxJEHEDSF5uS6TzK9tJkouGX9FetRf88n1MiQs4/J7paD4P9x
	 dsPwAngRYLB5JEjbSS7G+SUktyXXD2c6gYBnldkwvObFB6zHIq6VLsCXJntN1TcASyRUL
	 SXdVijOSaUR/00szV/itXAiKgEalH9ont99WDLHHK6TGxANKKTSXvHw8cV8d5QUghaZ38
	 eUMllf2ZeWZCjO3l3bNykV5jdIzePDRsJfltj0J4w7wvK6xQLyudIbcmpPo/GZurcbSWr
	 8IFIFDO4qZIAXT/mK6nkKWV8RZytVtoAx64sT1kcqzWAKSNe7lsL2Pcp9C3WlqX3WXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1z7+CDP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D050F606A32F;
	Wed, 16 Dec 2026 06:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1z7+CDP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58F011F01569;
	Wed, 16 Dec 2026 06:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400833;
	bh=KBcv7XvJg5LME4SrVsDbhQUMCeZK/3tZPFrtQ3Ojcbk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N1z7+CDPjVtp8fLOMNkmp/mQP2Unnu6afu58muLBPUOhoahH90zp7cVYeX3fNQE9I
	 rBRctbo6sByG5qrHsToqQTU81Uo9LxoFrY881e64AZ6W58iQfTfn8g6cvWBhSg+/Q0
	 7VwK6Wftw8fkzWZS2uMLpGACVCSzCvvDOlxnHTI1RvCM/me/3qlT0JfLFDIPy4gts8
	 MPw5XZtNULPqiGnspwmu4A9jCT8qoZcaIwmUGhGqyJMKu4mOE6ZwwO0c4rZQg1hAu8
	 jsRNQIfU2gRsDZLeEvclIzyLAyILZZLdJ4bcBLbfwl1unAhcfQxEjwthsBauceZHBi
	 B8LUMXsu5QJ+A==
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
Subject: [PATCH v5 04/29] perf dso: Use rw_semaphore for dso_data locking
Date: Tue, 15 Dec 2026 22:00:05 -0800
Message-ID: <20261216060030.1035826-5-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216060030.1035826-1-namhyung@kernel.org>
References: <20261216060030.1035826-1-namhyung@kernel.org>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

