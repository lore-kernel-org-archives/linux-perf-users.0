Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549439;
	b=ogmh7dyy0MIueU5h+ds0VuC/M9nxC1VIfGwmTOIy1VNICX8yY4A8nKe93IiOMLE5qWct
	 7HnGaNFfgGdZve3RceuDSAXL1t02V35/9gwuUbvRuZ1pIzo9f0YLfLmvIMkDVnXRJKY72
	 utkaeGfHhGPUlTm47Op4sZUBeg61aZrDY+aprVb2Ggwf5BU7UnI6x1z3l8pEF3uk61sxs
	 MCjDAVFZ+qMemXVnWttN6n9Opae50HKBmUrTWSjwKHeqdyjVMg9kNJyPCGivy256oUsdc
	 XrQXh1lvQXmsyNa5fSwy+OALTPkzL+/wgDsx5DWoPYrxOySmkqN+XqG5JaQ8wyaCqVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qLsXXRMQfUDCWH0YaU4bVtgQ3UmnUoSqnxNBRkkxy2w=;
	b=bonYUTRo2ICJEqlJebjpgGJfVbVfTIBwVOPThks0Kp/aTf57WTo7C+qf9mdBlXXy8JOZ
	 lZbMUgxkeS1ONviz7IuaKYMSi0q36RxwB3UW3yL35fzbkYEnmpxctIlnoodqX8qRZ0VHi
	 NbdEOhyH55EGF26UI3qLDMm9SWY4QJ39HbPweE0Ryhu/BSin11tu4Pe/bPJ2fMJxBcF2s
	 dW1ADFxHGmre9+QYJga7DGl7UIiSoMlEpKBWf9P8kl4UgQ4q9V60tHkUjivg1V+DIExoe
	 N49Mj+5HqGouhcJ+0AVQkdkxJc3Q8MjKc66h5JtL18RGafzmplS6rwnuptmtFop7Sxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVLFTZm+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3DA60A3839;
	Thu, 17 Dec 2026 23:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVLFTZm+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FF8F1F008B5;
	Thu, 17 Dec 2026 23:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549438;
	bh=qLsXXRMQfUDCWH0YaU4bVtgQ3UmnUoSqnxNBRkkxy2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DVLFTZm+QaGd8H8cV9pxiMK4w0ft8p/2riUNFEG51bu7smU3jfYzm1MP+RBfVDvQU
	 /PObYTEpTqendviIni2X4BKchP+bT8yaFbyLBg/lX4p2j15fQoCZnDGjMb4a0+5c7e
	 ibgSmndSVOZeFTvMOa9jLEPDMaSYhL0BDMhOjefuYljUC+1t8Xx26cEp7HxBllbwHk
	 o87rKBqZmM9CSwc76F20Yv6Su7Zz48tBiViP5g/nWedhBvLc0OTdqDqpcEUoaId2kB
	 8MJOx3bEttBBKBPxnh9tzh4lSvB4mJOeW4Bi5EtZZOJLQJSnqnl/KdbOeEoDLg848c
	 pricL/VjzmdCw==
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
Subject: [PATCH v8 18/19] perf dso: Hold dso_data lock across dso_cache__memcpy()
Date: Thu, 17 Dec 2026 15:17:02 -0800
Message-ID: <20261217231703.1736290-19-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261217231703.1736290-1-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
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

Hold dso__data(dso)->lock across dso_cache__memcpy() (read lock on read
hits, write lock on write hits and insert) so cache accesses are
properly serialized with cache teardown and concurrent writers.

Also simplify dso_cache__free() to use postorder traversal via
dso_cache__free_root().

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 182 +++++++++++++++++++-----------------------
 1 file changed, 83 insertions(+), 99 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 9cd4dbde4729d963..15876b8155ebb865 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1338,19 +1338,13 @@ static int bpf_size(struct dso *dso, enum dso_binary_type type,
 }
 #endif // HAVE_LIBBPF_SUPPORT
 
-static void dso_cache__free_entry(struct dso_data_entry *entry)
+static void dso_cache__free_root(struct rb_root *root)
 {
-	struct rb_root *root = &entry->cache;
-	struct rb_node *next = rb_first(root);
-
-	while (next) {
-		struct dso_cache *cache;
+	struct dso_cache *cache, *tmp;
 
-		cache = rb_entry(next, struct dso_cache, rb_node);
-		next = rb_next(&cache->rb_node);
-		rb_erase(&cache->rb_node, root);
+	rbtree_postorder_for_each_entry_safe(cache, tmp, root, rb_node)
 		free(cache);
-	}
+	*root = RB_ROOT;
 }
 
 static void dso_cache__free(struct dso *dso)
@@ -1359,7 +1353,7 @@ static void dso_cache__free(struct dso *dso)
 
 	down_write(&dso__data(dso)->lock);
 	list_for_each_entry_safe(entry, tmp, &dso__data(dso)->entries, node) {
-		dso_cache__free_entry(entry);
+		dso_cache__free_root(&entry->cache);
 		list_del(&entry->node);
 		free(entry);
 	}
@@ -1393,27 +1387,44 @@ __dso_cache__find_locked(struct dso *dso __maybe_unused,
 	return NULL;
 }
 
-static struct dso_cache *__dso_cache__find(struct dso *dso,
-					   struct dso_data_entry *entry,
-					   u64 offset)
+static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
+				 u64 size, bool out)
 {
-	struct dso_cache *cache;
+	u64 cache_offset = offset - cache->offset;
+	u64 cache_size;
 
-	down_read(&dso__data(dso)->lock);
-	cache = __dso_cache__find_locked(dso, entry, offset);
-	up_read(&dso__data(dso)->lock);
-	return cache;
+	/*
+	 * The RB tree matches using DSO__DATA_CACHE_SIZE, but a short
+	 * pread may leave cache->size smaller.  For a regular file a
+	 * short pread only happens at end-of-file, so an offset past
+	 * the valid data is EOF: return 0, matching what a direct
+	 * pread() at that offset would return, and cached_io() then
+	 * stops its read loop.
+	 */
+	if (cache_offset >= cache->size)
+		return 0;
+
+	cache_size = min(cache->size - cache_offset, size);
+
+	if (out)
+		memcpy(data, cache->data + cache_offset, cache_size);
+	else
+		memcpy(cache->data + cache_offset, data, cache_size);
+	return cache_size;
 }
 
-static struct dso_cache *
-dso_cache__insert(struct dso *dso, struct dso_data_entry *entry,
-		  struct dso_cache *new)
+static ssize_t dso_cache__insert_and_io(struct dso *dso,
+					struct dso_data_entry *entry,
+					struct dso_cache *new,
+					u64 offset, u8 *data, ssize_t size,
+					bool out)
 {
 	struct rb_root *root = &entry->cache;
 	struct rb_node **p = &root->rb_node;
 	struct rb_node *parent = NULL;
 	struct dso_cache *cache;
-	u64 offset = new->offset;
+	u64 new_offset = new->offset;
+	ssize_t ret;
 
 	down_write(&dso__data(dso)->lock);
 	while (*p != NULL) {
@@ -1423,47 +1434,23 @@ dso_cache__insert(struct dso *dso, struct dso_data_entry *entry,
 		cache = rb_entry(parent, struct dso_cache, rb_node);
 		end = cache->offset + DSO__DATA_CACHE_SIZE;
 
-		if (offset < cache->offset)
+		if (new_offset < cache->offset)
 			p = &(*p)->rb_left;
-		else if (offset >= end)
+		else if (new_offset >= end)
 			p = &(*p)->rb_right;
 		else
-			goto out;
+			goto found;
 	}
 
 	rb_link_node(&new->rb_node, parent, p);
 	rb_insert_color(&new->rb_node, root);
-
-	cache = NULL;
-out:
+	cache = new;
+	new = NULL;
+found:
+	ret = dso_cache__memcpy(cache, offset, data, size, out);
 	up_write(&dso__data(dso)->lock);
-	return cache;
-}
-
-static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
-				 u64 size, bool out)
-{
-	u64 cache_offset = offset - cache->offset;
-	u64 cache_size;
-
-	/*
-	 * The RB tree matches using DSO__DATA_CACHE_SIZE, but a short
-	 * pread may leave cache->size smaller.  For a regular file a
-	 * short pread only happens at end-of-file, so an offset past
-	 * the valid data is EOF: return 0, matching what a direct
-	 * pread() at that offset would return, and cached_io() then
-	 * stops its read loop.
-	 */
-	if (cache_offset >= cache->size)
-		return 0;
-
-	cache_size = min(cache->size - cache_offset, size);
-
-	if (out)
-		memcpy(data, cache->data + cache_offset, cache_size);
-	else
-		memcpy(cache->data + cache_offset, data, cache_size);
-	return cache_size;
+	free(new);
+	return ret;
 }
 
 static ssize_t file_read(struct dso *dso, struct machine *machine,
@@ -1488,61 +1475,41 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	return ret;
 }
 
-static struct dso_cache *dso_cache__populate(struct dso *dso,
-					     struct machine *machine,
-					     struct dso_data_entry *entry,
-					     u64 offset, ssize_t *ret,
-					     try_open_fn try_open)
+static ssize_t dso_cache__populate_and_io(struct dso *dso,
+					  struct machine *machine,
+					  struct dso_data_entry *entry,
+					  u64 offset, u8 *data, ssize_t size,
+					  bool out, try_open_fn try_open)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
 	struct dso_cache *cache;
-	struct dso_cache *old;
+	ssize_t ret;
 
 	cache = zalloc(sizeof(*cache) + DSO__DATA_CACHE_SIZE);
-	if (!cache) {
-		*ret = -ENOMEM;
-		return NULL;
-	}
+	if (!cache)
+		return -ENOMEM;
+
 #ifdef HAVE_LIBBPF_SUPPORT
 	if (entry->type == DSO_BINARY_TYPE__BPF_PROG_INFO)
-		*ret = bpf_read(dso, entry, cache_offset, cache->data);
+		ret = bpf_read(dso, entry, cache_offset, cache->data);
 	else
 #endif
 	if (entry->type == DSO_BINARY_TYPE__OOL)
-		*ret = DSO__DATA_CACHE_SIZE;
+		ret = DSO__DATA_CACHE_SIZE;
 	else
-		*ret = file_read(dso, machine, entry, cache_offset, cache->data,
-				 try_open);
+		ret = file_read(dso, machine, entry, cache_offset, cache->data,
+				try_open);
 
-	if (*ret <= 0) {
+	if (ret <= 0) {
 		free(cache);
-		return NULL;
+		return ret;
 	}
 
 	cache->offset = cache_offset;
-	cache->size   = *ret;
-
-	old = dso_cache__insert(dso, entry, cache);
-	if (old) {
-		/* we lose the race */
-		free(cache);
-		cache = old;
-	}
-
-	return cache;
-}
-
-static struct dso_cache *dso_cache__find(struct dso *dso,
-					 struct machine *machine,
-					 struct dso_data_entry *entry,
-					 u64 offset,
-					 ssize_t *ret,
-					 try_open_fn try_open)
-{
-	struct dso_cache *cache = __dso_cache__find(dso, entry, offset);
+	cache->size   = ret;
 
-	return cache ? cache : dso_cache__populate(dso, machine, entry, offset,
-						   ret, try_open);
+	return dso_cache__insert_and_io(dso, entry, cache, offset, data, size,
+					out);
 }
 
 static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
@@ -1551,13 +1518,30 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
 			    try_open_fn try_open)
 {
 	struct dso_cache *cache;
-	ssize_t ret = 0;
+	ssize_t ret;
 
-	cache = dso_cache__find(dso, machine, entry, offset, &ret, try_open);
-	if (!cache)
-		return ret;
+	if (out) {
+		down_read(&dso__data(dso)->lock);
+		cache = __dso_cache__find_locked(dso, entry, offset);
+		if (cache) {
+			ret = dso_cache__memcpy(cache, offset, data, size, true);
+			up_read(&dso__data(dso)->lock);
+			return ret;
+		}
+		up_read(&dso__data(dso)->lock);
+	} else {
+		down_write(&dso__data(dso)->lock);
+		cache = __dso_cache__find_locked(dso, entry, offset);
+		if (cache) {
+			ret = dso_cache__memcpy(cache, offset, data, size, false);
+			up_write(&dso__data(dso)->lock);
+			return ret;
+		}
+		up_write(&dso__data(dso)->lock);
+	}
 
-	return dso_cache__memcpy(cache, offset, data, size, out);
+	return dso_cache__populate_and_io(dso, machine, entry, offset, data,
+					  size, out, try_open);
 }
 
 /*
-- 
2.98.0.rc1.299.g237ac43ce3-goog

