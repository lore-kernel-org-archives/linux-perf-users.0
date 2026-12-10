Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888970;
	b=kbBiTgiAyATlwZECzd+7UXb1lZmzjQbbXPmq0LQndtFuvddIFMYonDONfl/g78UbobFh
	 VF1Mip7cxEUrr8Z+aXAq3uIzAE5szOkdM2mlyZthHhbZ25+DDWVc1RCjTv+uusjxAWVUq
	 cUbcAoA7JxaZ8+KPtsOVU8edsLqmNMd1iYPHmfSbwChcks05KicovgukmoDTWzKCT99zg
	 f0a3shW+GAgFatUptVoQVLpFL46oZOdj7vSKu0tvZ38I1Vl66jYpgRxqvJYzFV1dAfdxD
	 mJ+HgJY/T/p13o0uixy7V2s3eiOtSoKH/W42zzLHbQjHsMn4G8tjptigjDjdlX44qBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MtzpxE9/u6zvBQgnOcco7stPCndtFn1u+Qo+XGlh6yI=;
	b=OhgW3jv6piBUC87lbzyPlXy2uY9gPsN7L5haplV2tmzbh3y7mvM3UvNzs5vx1ZsC9AsR
	 6o30BiP4SakXQSuIUU8nFHrd96xYAjLgWF6ElBCmIlkgW0zIMJ1twqqfabk7k2WrxGZc5
	 K5JdhZVfwHudN9+opgbTGviXvWOS0hSkfdpFR2QsNcmWiQ8FzKdJAjtPqpWZ3HLoK0lcy
	 JqtrKEizrRS+QzjcvdJrE5nROdO0qQmPAM0nVVuv+i9/2rTlGA+0Or3JLadWLY6Hf2c0o
	 geECjAGvzFDRMBB0LoD8hEOVtGGno+5R3qGOb+hO9ocy6m0MI2FAN81p8pCpODGZkrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OY4SvTAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2815C606A331;
	Thu, 10 Dec 2026 07:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OY4SvTAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723641F00A06;
	Thu, 10 Dec 2026 07:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888969;
	bh=MtzpxE9/u6zvBQgnOcco7stPCndtFn1u+Qo+XGlh6yI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OY4SvTAG1ALpxgLdmcswYLqCVFKOxkWIP2Q1VCOjvP0ZNnBGIN6PhjiJj564tLOK0
	 OWNxqqQh4MkKdjM9lmEJAr+MIbMaEoYU7111nxbwz3tMjraR0dzwLbF7cbeS9CPCwz
	 jTPEU6zBdQX/XbKvbUEVdAEQ79+lLc/jbyHahJsS8UCMZB9oqDtyf7heJjHbETs4o/
	 IoTdTFgznL6b6GqIQY6tECJIkdM90N/7MP0b60KeoUNezqWeiYanlHiME8QIOehk4x
	 rmeAnMbkszoU8ubin3EVmGv/UiJLZkHY+z1WEWum1K5ihIrlyNjpBnjizf71L87Ili
	 mY9liOSt4bdXQ==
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
Subject: [PATCH v2 04/26] perf dso: Use rw_semaphore for dso_data locking
Date: Wed,  9 Dec 2026 23:49:04 -0800
Message-ID: <20261210074926.84472-5-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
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
index 820bf3687bc6cabd..8afd619d04dea4c1 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1104,9 +1104,10 @@ static void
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
 
@@ -1115,7 +1116,7 @@ dso_cache__free(struct dso *dso)
 		rb_erase(&cache->rb_node, root);
 		free(cache);
 	}
-	mutex_unlock(dso__lock(dso));
+	up_write(&dso__data(dso)->lock);
 }
 
 static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
@@ -1125,6 +1126,7 @@ static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
 	const struct rb_node *parent = NULL;
 	struct dso_cache *cache;
 
+	down_read(&dso__data(dso)->lock);
 	while (*p != NULL) {
 		u64 end;
 
@@ -1137,10 +1139,12 @@ static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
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
@@ -1152,7 +1156,7 @@ dso_cache__insert(struct dso *dso, struct dso_cache *new)
 	struct dso_cache *cache;
 	u64 offset = new->offset;
 
-	mutex_lock(dso__lock(dso));
+	down_write(&dso__data(dso)->lock);
 	while (*p != NULL) {
 		u64 end;
 
@@ -1173,7 +1177,7 @@ dso_cache__insert(struct dso *dso, struct dso_cache *new)
 
 	cache = NULL;
 out:
-	mutex_unlock(dso__lock(dso));
+	up_write(&dso__data(dso)->lock);
 	return cache;
 }
 
@@ -1897,6 +1901,7 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		mutex_init(&dso->lock);
 		refcount_set(&dso->refcnt, 1);
 		data = &dso->data;
+		init_rwsem(&data->lock);
 		data->cache = RB_ROOT;
 		data->fd = -1;
 		data->status = DSO_DATA_STATUS_UNKNOWN;
@@ -1935,6 +1940,7 @@ void dso__delete(struct dso *dso)
 	dso__data_close(dso);
 	auxtrace_cache__free(RC_CHK_ACCESS(dso)->auxtrace_cache);
 	dso_cache__free(dso);
+	exit_rwsem(&RC_CHK_ACCESS(dso)->data.lock);
 	dso__free_a2l(dso);
 	dso__free_a2l_libbfd(dso);
 	dso__free_libdw(dso);
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 207e62dd86635659..dcd4c5c6cc3e7ea1 100644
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

