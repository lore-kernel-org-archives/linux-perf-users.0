Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400847;
	b=mwnyrH3m3unYbx/FUUiiXTIOUl2ErnLnuv9gozOBg/x+oqhuKlBJL/2jRIcgbQ+JAmAf
	 JAliTE2axXj3pSMPY0p7x3UsM9Tsk0/6MNvGvPu2UddYiV8oUgYhf3tFSIBsXJj4cxykC
	 0R6CIrNZb8akLgtC57LfbaqxzuBcqQR0dQhjAO9OG2ge//gRFAV7kwpP20vlFQv6gMx5U
	 pIoNtCCP9w2A8g+iIXktT+ZDrxYmWALh0NGXTIQY4+Ei8Sk3XqK0/VRi2ZZxsa2r29C1J
	 XwczU7pDMJi1BeZVR60RjKGszX6vOF6voVODIusrkHfM9o6esUNCeu9mYhivJKQpmww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fHeshzS8VFkoZluHXNZ00qdlAHZm7+08Gw4jAKpJS2s=;
	b=UBIZ8MeHskp6ujGzmAwavOm+AzU9K5q2O9AwgSiqwyIh5qOKdG1+INPye6JzE079dEx3
	 H3JjXDpU60U0ffL9UOtlp9E4Fu2aJ/JvP8GWfHzOiyIyeqCfWPZ5As5PQpyEkrlFc2h1L
	 ttli2vBJTMiyJ1gBnidfzVBCdiSVJ3EgPe8i59w4Mmyh7Glaw1RW5uxzqnYmSd3fk+4se
	 spOQp/lP5P11Qtm2nuoP/fS+dqSahuLSOZ02xzNJgVGa5nNQrC8x6nh7FaEqLzjrLyAVV
	 kOkupvoM3x7RvSCWqmfmsmv9TIi61vQamhfRYULnm2rZjoBO488jYgvUZ94lftO6mdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dglr4nsq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9BF60A2615;
	Wed, 16 Dec 2026 06:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dglr4nsq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09F731F01568;
	Wed, 16 Dec 2026 06:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400847;
	bh=fHeshzS8VFkoZluHXNZ00qdlAHZm7+08Gw4jAKpJS2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dglr4nsqkJmu5QNBKb7i38CH2cuwnprcAF6YWi91YoqnsjnvAtFAbbGlHsVEzdSgC
	 /V/PiAjzvCO3ef+gzrOu5qXakdpYjHj/GYB9eSIhR2Tcw2IoMzNCdlU4dvjoo2SBOh
	 eNQ3TMpIXqsElMMB/O1U3cleWWrAJLCxARilEZFIqQlqDVvSX+3zs/FsHOyamSZOUh
	 MX8YvVe11H+NbOt76b+BQ2sf44CEox7mYu3ID6982Idhi3hZ2BBTsYAaE8ZinxWPHp
	 fzPvI6JcWdtkMDfJoIayqGE+5uuBbvBDCAm+Zj82mXNNN9sUA64kNUa9kaf7LGGZm9
	 CKCWFhK7MyEBg==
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
Subject: [PATCH v5 28/29] perf dso: Free symtab data cache in dso__named_symbols()
Date: Tue, 15 Dec 2026 22:00:29 -0800
Message-ID: <20261216060030.1035826-29-namhyung@kernel.org>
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
index 8dd7fc6d5081e68c..ab4585a20226c419 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1277,19 +1277,13 @@ static int bpf_size(struct dso *dso, enum dso_binary_type type,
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
@@ -1298,15 +1292,39 @@ static void dso_cache__free(struct dso *dso)
 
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
@@ -1330,27 +1348,44 @@ __dso_cache__find_locked(struct dso_data_entry *entry, u64 offset)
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
@@ -1360,47 +1395,23 @@ dso_cache__insert(struct dso *dso, struct dso_data_entry *entry,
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
@@ -1425,61 +1436,41 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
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
@@ -1488,13 +1479,30 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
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
index c5f4b6ef0af0d2c5..ae98f2d96971d59f 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -1239,6 +1239,7 @@ struct symbols *dso__named_symbols(struct dso *dso)
 			down_read(&symbols->lock);
 			dso__load_symbol_names(dso, symbols->symbols, symbols->cnt);
 			up_read(&symbols->lock);
+			dso__data_free_cache(dso, dso__symtab_type(dso));
 		}
 		dso__set_lazy_names(dso, DSO_LAZY_NAMES__EAGER);
 		mutex_unlock(dso__lock(dso));
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

