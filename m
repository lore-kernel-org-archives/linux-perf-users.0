Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443504;
	b=b7CRYXKmx4QTvxVr3e36lFAe2NsjTBoFy972bLfyRohC+LlIYnfF5gEfmVr/+8eux2ek
	 OpCZl6N4fG4RgXOqFAnhZBVqe3/Qss6jh2KbLpg3fS21YAHwngkTNHw3qdABW+Arff3t6
	 tBKV3h0wuHpy/LS1VxLaVqhs/HyGW9C23kinFrTRZp1TOIu45fBRFxtUmlSjI9itPgI81
	 UhtMsMhRAb3XUOenmvJl7eEp+uGh2iu70RdghBQsjdSHPlFgi4SC9U40a/xG9+YK+8ufU
	 jzfO7xJVMvu3MDuBxlU5xgontjt8nc5JAgB/K7fhtX6EKpyQvoeEAqNBV0v2mqKH6gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rlL0X45o7wT+MRA17+r/0Smi6DkSVCI65redg2IPc4g=;
	b=Hw96VXtn/G/9zVSu1V/nQaAaRm/ErzC8VnQtpd3HsH/bVST1XxZ1tcgkoEEeKA0GR0oO
	 iRHPg0tyDfJIkWdiH9VKX6tcI5gu3xFrKlHEVkiKHYqGA8F9Rfpyc+wA8ERkAxWKIleAU
	 z/yOBR/ESLpIy0mYnLP5Iiga+N56zDKsr76hjr++7xuRSUPt4Hm3j36sDsRYIAbKkmwtU
	 Fm+Dty5DLMQmS/omfVLPVQJRDgJPKu3xq56V1fiMyZhLKox4MoIZLvpW9/MlbpQJR+Avz
	 Ra0oauos3Y+B+SOqWdr3MQhMBbxHuoRC1sIm/nLSvw+wB+vLNCwZb/e6YnFlf+qbHSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMgm+vR5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E245606A686;
	Wed, 16 Dec 2026 17:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMgm+vR5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1458A1F0156D;
	Wed, 16 Dec 2026 17:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443504;
	bh=rlL0X45o7wT+MRA17+r/0Smi6DkSVCI65redg2IPc4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aMgm+vR5fnJn7Ryxhsx4XKjlV3+OwYW3Hs+EMojfpHTPBRVnaFiwe43U0IWEG/hrz
	 5IRgVMTndZuWHdtbfzy4IGahATllNhTYHYfh6bc4zZghPGt9f2akt263QOinUTnn2M
	 JmUo6RSs3KB+O2sKkyK3XnTWGTVJCACMPmCHSsiR84e6wUfY9mHeRfn6ySR8oQ8NqD
	 X7iTJXDetOoiWup93cMlp1e+NgQUvDXQuwKF6tjwa5Xk1TK+Q5xwJwXR0+07v8QQom
	 ySbwe/fNyXa6qdJeIVHoymc1E40UXAZ3DWV081vYkAo88tP/3Nch0rvJRxbJ0ceNBo
	 P6uz+BrSwMHfA==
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
Subject: [PATCH v6 04/29] perf dso: Use rw_semaphore for dso_data locking
Date: Wed, 16 Dec 2026 09:51:15 -0800
Message-ID: <20261216175141.1175133-5-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216175141.1175133-1-namhyung@kernel.org>
References: <20261216175141.1175133-1-namhyung@kernel.org>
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
index 74e4ba1c0b5e1e2e..f1c5649f7b161a7a 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1109,9 +1109,10 @@ static void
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
 
@@ -1120,7 +1121,7 @@ dso_cache__free(struct dso *dso)
 		rb_erase(&cache->rb_node, root);
 		free(cache);
 	}
-	mutex_unlock(dso__lock(dso));
+	up_write(&dso__data(dso)->lock);
 }
 
 static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
@@ -1130,6 +1131,7 @@ static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
 	const struct rb_node *parent = NULL;
 	struct dso_cache *cache;
 
+	down_read(&dso__data(dso)->lock);
 	while (*p != NULL) {
 		u64 end;
 
@@ -1142,10 +1144,12 @@ static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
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
@@ -1157,7 +1161,7 @@ dso_cache__insert(struct dso *dso, struct dso_cache *new)
 	struct dso_cache *cache;
 	u64 offset = new->offset;
 
-	mutex_lock(dso__lock(dso));
+	down_write(&dso__data(dso)->lock);
 	while (*p != NULL) {
 		u64 end;
 
@@ -1178,7 +1182,7 @@ dso_cache__insert(struct dso *dso, struct dso_cache *new)
 
 	cache = NULL;
 out:
-	mutex_unlock(dso__lock(dso));
+	up_write(&dso__data(dso)->lock);
 	return cache;
 }
 
@@ -1902,6 +1906,7 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		mutex_init(&dso->lock);
 		refcount_set(&dso->refcnt, 1);
 		data = &dso->data;
+		init_rwsem(&data->lock);
 		data->cache = RB_ROOT;
 		data->fd = -1;
 		data->status = DSO_DATA_STATUS_UNKNOWN;
@@ -1940,6 +1945,7 @@ void dso__delete(struct dso *dso)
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

