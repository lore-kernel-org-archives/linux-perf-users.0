Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455055;
	b=nIMpRRVDUXFLfqvfmdjaOScdwSVfAlPXXpuNMELdTe6a7ffKsxmpO2bzgFZu+1U7jHf1
	 S+ay/88p2XyNGe5hjUAdHDtCn9lKRYDjTvZ1Jh59D0C+WQs+2TJV+FntSYR11dilL3GR8
	 Gr3mwRERUOLFqUimkzIW9atStzVbNPdVZx+NJATqH/8Ihfl8uNVxacN37NXTW7MA5tCNP
	 9AmvMGgMhdgKQtVGWrL8v8VK0+Z4A++qWeLcRUdMkNjKRRhMidHX3TcEmhe9/a7JZmO5+
	 JHZJ97bf5x7T86bQccBjFJlLwaH8b6MPDyiyVm7B4MlQshDJ65eYZacrO72WJPQ6/nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SeGr/+4HzNLeFPkHk+FsCIud9BUuJtSCCupO8cp34oo=;
	b=kgJgk7WD7uggq1sR4FsPFHbTOKy4oyTHYZ6HHzxVwxLJYI5hueB35Jucmwltw4pENqQB
	 Zw21KweX/ytHgzaDk8SCXutY2c8c/53NaVbsr4SiJSUyV7CJh6hiUfINfC+2daYrXItWD
	 CtgLDps+Lxdy6pt6XSaXKznTrBf/8Mi3kZltEvoAGmBZ0NavMurOL9Bq+hsUOkRolmpkT
	 aYY7aj5jNJtMLCDuBDmEf5gbC9BEtHqiANgL7dE13V5MGpNzBSuj0ADEgmtteYqVpBXmn
	 jOXWUOnpC4usFld1R6HDq2ffMqbD1/d6zC1wFMLQpY/ss/zAxc1DEhYrALSQcAtistQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L68Mq2K/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A31E6077C92;
	Wed, 16 Dec 2026 21:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L68Mq2K/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0D11F0156C;
	Wed, 16 Dec 2026 21:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455054;
	bh=SeGr/+4HzNLeFPkHk+FsCIud9BUuJtSCCupO8cp34oo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L68Mq2K/owweaT3yPJULsGiwB7m2loceM5uZJm3ZA4Ryl85bgaK9f3XczPCHmM1vp
	 kNptxkSQD2ydVi91qzABsa0QoASn5AUKm1Dt5qsFFrSrELRQ2gIToP1paBMGwmwgOg
	 wsz/9fKh7MGfOJg4UEuPQvmA9T0DeYKO6fW7MQQpO22FdjygAcjsoLRm3cDjL9GVpQ
	 wzYLVnXVezsm/1yw52C/4Md+WMZJGBTFtRbEFY2oiTo8dH940obwvWzoGOd9P3U3xJ
	 6cU38fTerZE7zIF2kZL6v3zmtDSCuT3+4FAn5ThP62dadL/VkbzsfGeSZlJ0SshTfM
	 HYX/zqHC3fbEQ==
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
Subject: [PATCH v7 28/29] perf dso: Free symtab data cache in dso__named_symbols()
Date: Wed, 16 Dec 2026 13:03:56 -0800
Message-ID: <20261216210357.1287996-29-namhyung@kernel.org>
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

Once dso__named_symbols() loads all pending lazy symbol names and
transitions the DSO to DSO_LAZY_NAMES__EAGER, the cached 4 KiB string
table pages are no longer needed for symbol lookups and would otherwise
stay pinned until dso__delete().

Add dso__data_free_cache() to release the cached pages for a given
binary type while keeping its entry and fd intact; detach the rbtree
under the write lock and free the nodes afterward via postorder traversal
so freeing does not stall concurrent readers.  Hold dso__data(dso)->lock
across dso_cache__memcpy() (read lock on read hits, write lock on write
hits and insert) so freeing cache nodes cannot race with concurrent
readers or writers, and call dso__data_free_cache() for
dso__symtab_type(dso) at the end of dso__named_symbols().

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c    | 210 ++++++++++++++++++++-------------------
 tools/perf/util/dso.h    |   1 +
 tools/perf/util/symbol.c |   1 +
 3 files changed, 111 insertions(+), 101 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 1b1a21a7f09e9068..3a753027a7e8a3fa 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1287,19 +1287,13 @@ static int bpf_size(struct dso *dso, enum dso_binary_type type,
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
@@ -1308,15 +1302,39 @@ static void dso_cache__free(struct dso *dso)
 
 	down_write(&dso__data(dso)->lock);
 	list_for_each_entry_safe(entry, tmp, &dso__data(dso)->entries, node) {
-		dso_cache__free_entry(entry);
+		dso_cache__free_root(&entry->cache);
 		list_del(&entry->node);
 		free(entry);
 	}
 	up_write(&dso__data(dso)->lock);
 }
 
-static struct dso_cache *
-__dso_cache__find_locked(struct dso_data_entry *entry, u64 offset)
+/**
+ * dso__data_free_cache - Free cached data pages for a binary type
+ * @dso: dso object
+ * @type: binary type of DSO data cache to free
+ *
+ * Free all cached DSO data pages for @type while keeping its entry and file
+ * descriptor intact.
+ */
+void dso__data_free_cache(struct dso *dso, enum dso_binary_type type)
+{
+	struct dso_data_entry *entry;
+	struct rb_root root = RB_ROOT;
+
+	down_write(&dso__data(dso)->lock);
+	entry = dso_data__find_entry(dso, type);
+	if (entry) {
+		root = entry->cache;
+		entry->cache = RB_ROOT;
+	}
+	up_write(&dso__data(dso)->lock);
+
+	dso_cache__free_root(&root);
+}
+
+static struct dso_cache *__dso_cache__find_locked(struct dso_data_entry *entry,
+						  u64 offset)
 {
 	const struct rb_root *root = &entry->cache;
 	struct rb_node * const *p = &root->rb_node;
@@ -1340,27 +1358,44 @@ __dso_cache__find_locked(struct dso_data_entry *entry, u64 offset)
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
-	cache = __dso_cache__find_locked(entry, offset);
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
@@ -1370,47 +1405,23 @@ dso_cache__insert(struct dso *dso, struct dso_data_entry *entry,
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
@@ -1435,61 +1446,41 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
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
@@ -1498,13 +1489,30 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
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
+		cache = __dso_cache__find_locked(entry, offset);
+		if (cache) {
+			ret = dso_cache__memcpy(cache, offset, data, size, true);
+			up_read(&dso__data(dso)->lock);
+			return ret;
+		}
+		up_read(&dso__data(dso)->lock);
+	} else {
+		down_write(&dso__data(dso)->lock);
+		cache = __dso_cache__find_locked(entry, offset);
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
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 01c7265d25d63774..4b85fed76a7427b0 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -947,6 +947,7 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine,
 	__cond_acquires(true, &dso__data_open_lock);
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
+void dso__data_free_cache(struct dso *dso, enum dso_binary_type type);
 
 int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
 off_t dso__data_size(struct dso *dso, struct machine *machine,
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index d0c99b9a1eed8571..91ecf01441661f5b 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -1259,6 +1259,7 @@ struct symbols *dso__named_symbols(struct dso *dso)
 			down_read(&symbols->lock);
 			dso__load_symbol_names(dso, symbols->symbols, symbols->cnt);
 			up_read(&symbols->lock);
+			dso__data_free_cache(dso, dso__symtab_type(dso));
 		}
 		dso__set_lazy_names(dso, DSO_LAZY_NAMES__EAGER);
 		mutex_unlock(dso__lock(dso));
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

