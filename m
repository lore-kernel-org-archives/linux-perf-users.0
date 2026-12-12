Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052671;
	b=vb2sQ2mwFmvN0GDvtJLQkkj2aPgRGo3kSKXElZ3dPeLMyFP8gWuXcFnEmwqRaWJElymr
	 mVdyDXG5by1pli/TPTDLvUFcWBzlsv16RyaDuJZsz/Ri8zVXF4RvmqV9pJEiURoD41qTR
	 2az/zEa0SgFxEwMAaCZ04rXmtPGDLaR6P00ij4gnTXsUNpyoFAk6qKEZZ8CmmH+XCjPVg
	 DSUImT6j8tYlhhidEqYOWMje0nqUtx6VRBMHeTPnOsTy0Xde8N4v4vCMXdCPZie26AvhM
	 04zkjCoYnFPxg/uU8ymWrLgyDjaXEUpRcUs40sZSLD7IJTZDTmqtqmRBHBS05CeNF2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Tce0X3hYntjQ32Lb/k4R3xb4mNSlQErJ4S0JtPeRS2Y=;
	b=LSoVNeRrqkLkKu1aogytDBi4v06RXFs2gs9F7o0eadB0lQgt7lnmj1TOFuQa9k8B4mzd
	 /l2ehJ8RLyw0ny+2e8iuqV4AdEvsuDpYvGH+popW8IGcmeLghteOs2Z8Or3z0ZujmCmTh
	 BxReGzc+Yc7qtb4MybwFgg4M9UbGi407H/9ktzhT2H9umYJ8LjgU3RjwLTxrk35fLnvkZ
	 C58qRSFu1CV4WHLlKXWKzKt+7X++vTCpuQAyX0S/6fUuPr4KGi8h/iGC6C+lrLCrxws21
	 aes11v3nOtVzalaM8n8/EFLsFsMG0FP1SFzGZpmZ+EazKYEE5GHh5NGWYpC0yfcu51A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMGbg3jz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53732606A698;
	Sat, 12 Dec 2026 05:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMGbg3jz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3DD51F00936;
	Sat, 12 Dec 2026 05:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052671;
	bh=Tce0X3hYntjQ32Lb/k4R3xb4mNSlQErJ4S0JtPeRS2Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AMGbg3jzriFGUimhZQ8PsQbxceHIYJAL6F+98RCdycnlKGaR7Up1s52kEjKKy2t7B
	 47FDvxkAgUXa++PvGRgv6qoWPEr0ucx8O6ZDIOPgHPUnSpSq1QW3PZkX/M7KhOgwbS
	 eKO5AQ3aKYBvtSjx5bcZItRJm15E3Y6eKDwqLvSFuO+kpYoq038l2HiFTwgkyLbe2T
	 z0Zm6U0IGykHP3B1e+7SpWu1r3FU2R0piKQQXwZEvtXBEXuj5se7qBffcezwyFAB3F
	 7eaG+eM1sp89B10E0oMzlLabqGIhZMXnZNBGnQ8zYaFXVcGyadfYJDmH9PtuyV2ZO9
	 cxNRMp833EVSg==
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
Subject: [PATCH v3 25/26] perf dso: Free symtab data cache in dso__named_symbols()
Date: Fri, 11 Dec 2026 21:17:34 -0800
Message-ID: <20261212051736.195902-26-namhyung@kernel.org>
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
 tools/perf/util/dso.c    | 189 +++++++++++++++++++++------------------
 tools/perf/util/dso.h    |   1 +
 tools/perf/util/symbol.c |   1 +
 3 files changed, 104 insertions(+), 87 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 1bfe604b6d0d2660..18c76e1d5becdb22 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1336,48 +1336,33 @@ static void dso_cache__free(struct dso *dso)
 	up_write(&dso__data(dso)->lock);
 }
 
-static struct dso_cache *__dso_cache__find(struct dso *dso,
-					   struct dso_data_entry *entry,
-					   u64 offset)
+/**
+ * dso__data_free_cache - Free cached data pages for a binary type
+ * @dso: dso object
+ * @type: binary type of DSO data cache to free
+ *
+ * Free all cached DSO data pages for @type while keeping its entry and file
+ * descriptor intact.
+ */
+void dso__data_free_cache(struct dso *dso, enum dso_binary_type type)
 {
-	const struct rb_root *root = &entry->cache;
-	struct rb_node * const *p;
-	const struct rb_node *parent = NULL;
-	struct dso_cache *cache;
-
-	down_read(&dso__data(dso)->lock);
-	p = &root->rb_node;
-	while (*p != NULL) {
-		u64 end;
-
-		parent = *p;
-		cache = rb_entry(parent, struct dso_cache, rb_node);
-		end = cache->offset + DSO__DATA_CACHE_SIZE;
+	struct dso_data_entry *entry;
 
-		if (offset < cache->offset)
-			p = &(*p)->rb_left;
-		else if (offset >= end)
-			p = &(*p)->rb_right;
-		else
-			goto out;
-	}
-	cache = NULL;
-out:
-	up_read(&dso__data(dso)->lock);
-	return cache;
+	down_write(&dso__data(dso)->lock);
+	entry = dso_data__find_entry(dso, type);
+	if (entry)
+		dso_cache__free_entry(entry);
+	up_write(&dso__data(dso)->lock);
 }
 
-static struct dso_cache *
-dso_cache__insert(struct dso *dso, struct dso_data_entry *entry,
-		  struct dso_cache *new)
+static struct dso_cache *__dso_cache__find_locked(struct dso_data_entry *entry,
+						  u64 offset)
 {
-	struct rb_root *root = &entry->cache;
-	struct rb_node **p = &root->rb_node;
-	struct rb_node *parent = NULL;
+	const struct rb_root *root = &entry->cache;
+	struct rb_node * const *p = &root->rb_node;
+	const struct rb_node *parent = NULL;
 	struct dso_cache *cache;
-	u64 offset = new->offset;
 
-	down_write(&dso__data(dso)->lock);
 	while (*p != NULL) {
 		u64 end;
 
@@ -1390,16 +1375,9 @@ dso_cache__insert(struct dso *dso, struct dso_data_entry *entry,
 		else if (offset >= end)
 			p = &(*p)->rb_right;
 		else
-			goto out;
+			return cache;
 	}
-
-	rb_link_node(&new->rb_node, parent, p);
-	rb_insert_color(&new->rb_node, root);
-
-	cache = NULL;
-out:
-	up_write(&dso__data(dso)->lock);
-	return cache;
+	return NULL;
 }
 
 static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
@@ -1428,6 +1406,46 @@ static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
 	return cache_size;
 }
 
+static ssize_t dso_cache__insert_and_io(struct dso *dso,
+					struct dso_data_entry *entry,
+					struct dso_cache *new,
+					u64 offset, u8 *data, ssize_t size,
+					bool out)
+{
+	struct rb_root *root = &entry->cache;
+	struct rb_node **p = &root->rb_node;
+	struct rb_node *parent = NULL;
+	struct dso_cache *cache;
+	u64 new_offset = new->offset;
+	ssize_t ret;
+
+	down_write(&dso__data(dso)->lock);
+	while (*p != NULL) {
+		u64 end;
+
+		parent = *p;
+		cache = rb_entry(parent, struct dso_cache, rb_node);
+		end = cache->offset + DSO__DATA_CACHE_SIZE;
+
+		if (new_offset < cache->offset)
+			p = &(*p)->rb_left;
+		else if (new_offset >= end)
+			p = &(*p)->rb_right;
+		else
+			goto found;
+	}
+
+	rb_link_node(&new->rb_node, parent, p);
+	rb_insert_color(&new->rb_node, root);
+	cache = new;
+	new = NULL;
+found:
+	ret = dso_cache__memcpy(cache, offset, data, size, out);
+	up_write(&dso__data(dso)->lock);
+	free(new);
+	return ret;
+}
+
 static ssize_t file_read(struct dso *dso, struct machine *machine,
 			 struct dso_data_entry *entry, u64 offset, char *data,
 			 try_open_fn try_open)
@@ -1450,61 +1468,41 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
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
+	cache->size   = ret;
 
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
@@ -1513,13 +1511,30 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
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
index 5ef212eb039a561a..21d9705ce743cc10 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -944,6 +944,7 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine,
 	__cond_acquires(true, &dso__data_open_lock);
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
+void dso__data_free_cache(struct dso *dso, enum dso_binary_type type);
 
 void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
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

