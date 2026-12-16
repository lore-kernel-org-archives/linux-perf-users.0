Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455042;
	b=rO4jmjkNtL8kTQMtSXNcR0nr2VfBgLnw0Y/dx9a+kP5EsUXSW2SsLF1RUYTS5Q1UOljX
	 ZnPUrq4cjhjMFwQ5swrTZUfU9RDPeXvmxUHqUPMCrOHkAJvxKvYYMH5r89J4a2t433RPk
	 Jk3Yn4MaRzgR4s34Ile6lq0hFVXlQNP7mpHHI+x0z7H8r2HqmcYf1vVv8NLQthh2A0geL
	 9H0EwKK+lB4HP89trdmRDGm8wdX0ucza2Orvv4vSof27luAeuRmktjguVvU2Tgr3APVju
	 2eBSq1uhIwVbcrVWljdd2A3fgYVNiTXX3q0rNehKxlGsi+2aqN6cqR3/xBEFPmiZQjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rlL0X45o7wT+MRA17+r/0Smi6DkSVCI65redg2IPc4g=;
	b=KTwhQiMXR/qYnei0TR3xh7LkSl0uBJz7wbjZ8ifBr1jeDUFH0I2p2Oc8jb9aT8Shdvma
	 vjMBer6k56AZtwmU5T24OzGYjGJ0zNxKLJ2YuSN4HjVKK6XSkqBmnBR6WXVWC97q3YWgO
	 lC4d1ryW9AcnLHzwomXrpR7+b/tEnCxDCBWq3Cn3rF8nuSlvEiTLv8sVwnF7Qgnqg+nWo
	 YX0SI9HLrRIgnDaRP+uvxU642ibXvWCCjgU50kWK/v5VhL66V0zujoAPzAOUZYgoTl/jt
	 QmnYOMuObqErBhot7ILNPnt07AuQA/IIgE9LAmZQQOyS7ASmiBt98mHsKQFxAaYR4Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEPvI9+o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6244606B11D;
	Wed, 16 Dec 2026 21:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEPvI9+o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AFB61F01579;
	Wed, 16 Dec 2026 21:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455041;
	bh=rlL0X45o7wT+MRA17+r/0Smi6DkSVCI65redg2IPc4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cEPvI9+ohlCGPaaW4oESGNkOyL8kBtsVubV0LvrVNZ8jn+2bRFzsuERC3vL7KjtTo
	 W77JBcbzHZOJE5D3v+JrBD5huC77vl226sjbNHCAmgJd/87ttUebzVfRfG9ibDoBBp
	 mCBOrKL5itC+whdTu+9QXuntoLPqBND02Ar4GuPnH8V1ZtJ3gAULWYkB9wLw+MIz3e
	 hMP6Dm5K0EdaEL8G3JNSLWZ659VIbenIUgovA3NPANiN8OOQNo7bfkxNa5NOEY3QhM
	 9iNpA/k2pZVzIfs4FxbRUzU2XbmjGT+yuobcVC+d1FSnHYxf1RM2Q270PYhqXk9Tas
	 9CwSa4bve4Vaw==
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
Subject: [PATCH v7 04/29] perf dso: Use rw_semaphore for dso_data locking
Date: Wed, 16 Dec 2026 13:03:32 -0800
Message-ID: <20261216210357.1287996-5-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216210357.1287996-1-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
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

