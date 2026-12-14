Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206699;
	b=H44s67wljHHuZ8oI8YzMqYDnDhBY5JP7pQPXwPStszDcDqzsgJRfJju1Nd/CoMJJdH6a
	 75HK7N2iXG4IN9WDcMysVv6UfvrGuMiREmmCZRDorQN7f0K+e9nXg9kDwkDjOh44bf2Dv
	 5VgrSsw9Pgc388S0UmEs8UJDZzb4Jm/EtxVoXXZfLg5nYT97Tg4qaXGCPCI8m93RTKHYB
	 8EYpGJQNunqejuZ7HHu3BJlB3M9XrwPwrbryKaLG+vdZuuy+P/79z4nOzwsXredro4Bdj
	 QdXr+/4mRx7MFpmv1DgtmKYyawbMBnx9azVe0Bg9yGVvlLNuFVDkL8aETjG/irUFiLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t4E6wJV3BXpQXZU0gzeQ0dUxo/Za61E8h1YJGhZvF+o=;
	b=jfAZr2x7fD41VF3V7cSVTa5iSbbgwtT8ioPtiEUmF4FKly+6VsVevEylByLErY5Smzi+
	 R0OTxDThti+V+Y2N/HY7QWc90FQ91N4k8CghI8l2HKGUx8qjEq8zQBwuIDHGV9dU3KB2j
	 1KHCiO9qfLfmRT1qG77ENLUzvkBmYxIRKtQw8810KHH0inCY2UUAXVjEAkONpAqo+A9mV
	 gMhjYXsVn/jG1B4HZ32YCO7eiwVQYZMU5LaUFigGdmLcc5CR3UpawJKotenlI83GYvVsG
	 YwqL7Zvtn39rV4j/N2bIeA9EUdwYMz3icIVnhAK4U021Py4zyKZ1dQk0EZBhI7ZqXcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q41BdKxG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98140606A6A0;
	Mon, 14 Dec 2026 00:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q41BdKxG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB571F0156C;
	Mon, 14 Dec 2026 00:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206699;
	bh=t4E6wJV3BXpQXZU0gzeQ0dUxo/Za61E8h1YJGhZvF+o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q41BdKxG1tHJRrkaHJWJ/N7Ylb+KOTJ/9HWJf/L0utzINzLK0qOCO8p0ibBBi/AyY
	 j6oVZhLjyUmfGCu7LWzOjPynGG+8Iz8tn190J4tuYFWZEW/lZbtszNMEDPiND4uJYs
	 v1HlZ5jVyY4fDcciQLVLhtoKBBTKWG1t6VyuUpJ4paCPFm5hkCbiJ8BmD4AU5sZZP8
	 ZeiPYcRPARi+qZDmPF3W8gBZ2UgSdq+c13o42feitPPGm1JeiEORe4CNGkPkvGx/Dy
	 6fKdtY1J98flBP23iOtgcGCKnO9drlyGcC4b6jeh5HeL205QBbaeXYHtbVA9xZ1f/y
	 E5lYX8wzxqrGA==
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
Subject: [PATCH v4 25/26] perf dso: Free symtab data cache in dso__named_symbols()
Date: Sun, 13 Dec 2026 16:04:19 -0800
Message-ID: <20261214000421.407395-26-namhyung@kernel.org>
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

Once dso__named_symbols() loads all pending lazy symbol names and
transitions the DSO to DSO_LAZY_NAMES__EAGER, the cached 4 KiB string
table pages are no longer needed for symbol lookups and would otherwise
stay pinned until dso__delete().

Add dso__data_free_cache() to release the cached pages for a given
binary type while keeping its entry and fd intact.  Hold
dso__data(dso)->lock across dso_cache__memcpy() (read lock on read
hits, write lock on write hits and insert) so freeing cache nodes
cannot race with concurrent readers or writers, and call
dso__data_free_cache() for dso__symtab_type(dso) at the end of
dso__named_symbols().

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c    | 189 ++++++++++++++++++++-------------------
 tools/perf/util/dso.h    |   1 +
 tools/perf/util/symbol.c |   1 +
 3 files changed, 101 insertions(+), 90 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 8afc3269ffd4d849..b92ac50b9505d8d2 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1298,8 +1298,27 @@ static void dso_cache__free(struct dso *dso)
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
+
+	down_write(&dso__data(dso)->lock);
+	entry = dso_data__find_entry(dso, type);
+	if (entry)
+		dso_cache__free_entry(entry);
+	up_write(&dso__data(dso)->lock);
+}
+
+static struct dso_cache *__dso_cache__find_locked(struct dso_data_entry *entry,
+						  u64 offset)
 {
 	const struct rb_root *root = &entry->cache;
 	struct rb_node * const *p = &root->rb_node;
@@ -1323,27 +1342,44 @@ __dso_cache__find_locked(struct dso_data_entry *entry, u64 offset)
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
@@ -1353,47 +1389,23 @@ dso_cache__insert(struct dso *dso, struct dso_data_entry *entry,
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
@@ -1418,61 +1430,41 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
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
+	cache->size   = ret;
 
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
-
-	return cache ? cache : dso_cache__populate(dso, machine, entry, offset,
-						   ret, try_open);
+	return dso_cache__insert_and_io(dso, entry, cache, offset, data, size,
+					out);
 }
 
 static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
@@ -1481,13 +1473,30 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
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
index 04c79799c600b9d1..8db393455db7776f 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -944,6 +944,7 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine,
 	__cond_acquires(true, &dso__data_open_lock);
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
+void dso__data_free_cache(struct dso *dso, enum dso_binary_type type);
 
 int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
 off_t dso__data_size(struct dso *dso, struct machine *machine,
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index 6979d611c2464a8b..477c4b65315da7cd 100644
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
2.56.1.987.g2ec0ab4260-goog

