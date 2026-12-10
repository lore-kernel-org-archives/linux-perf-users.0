Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888982;
	b=cykeszece58cGM1C5psimuz3e/cJY4lk3ZM69+H2KsZAUjZCc5QcOgMGq3sGjXKKW4Mq
	 QSWxMvm65D6LwcVPqpZ+WdTcCrTtBWcYKDyqC3HfGNWN1FjAhJ5hjAd+yaRO3NeEVfTgW
	 sSUmcJb5C1mJhzwqEPTqT6KJDSBOGerfPqS10kRti/ZiARRC7UErgI9x9I/WgdtQV4uLJ
	 mLpKElsxLUkTpuHhRdw+GUNl3/emOQFalvl3B9MERsDZOsllf7aHawDHMjo/7WWvJFyNn
	 lwIk5vydJMAdcM3J+9vKJCoajfleb8zmjW9PIoeAgwG1mdhONJ5wdRtB64KUnQl74ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lE71fggUqYEQ2gKMKUsLa/L62Ha8TkW/GrqTZpEjXgk=;
	b=H6ntSHHRN1a8zTHVLejM8oZ7TEu9oGuPdGqd7CaW0jeGMVqKiDeJQZ7UMbXKVInUcXmw
	 xUDSUw7TQ8WmJNxFre3HXRbgE9nvmnlGIil2uvI9nv2U0J3RzRpilB139K3TBbLdMjQsV
	 D8gwwjpmaDClmVYJbIE6mTWhhhrEJFUVP2YKUeSTv56ad5tMbCSmdwDPngGPjVui7rty0
	 GNmk5ZF/PdaG/TPq940zPyv9//5JdBrSPjdKDdASFb2BOcPyjUS+BSNkCoKGpKtGrM2Gr
	 wZHU6mFYdlcxizfIOPvvwXi+/NhHDexrA4oR5lfO5bHQS03Lb6GjaTtw+/UBQJ7+uxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3mjIMoj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC9260A6F57;
	Thu, 10 Dec 2026 07:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3mjIMoj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D17B51F0092B;
	Thu, 10 Dec 2026 07:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888982;
	bh=lE71fggUqYEQ2gKMKUsLa/L62Ha8TkW/GrqTZpEjXgk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b3mjIMojN4RIAhguYl8fjjUDJ7oC7ZAr5dxnUKOopUCEzqtit0gYwdvHFx/BljIlR
	 P5+EJvPCGlxnAjQFWtr/e6zR/sxidM6fZX/tov+tfCp7EQDqk0X1JfeoXndB4Dutb+
	 tDf50RWGfVDCsag9I/lTMcPNWtk+ApTrtNH/z+cLVaZxcRvw5cVGRot66R0qhyTha9
	 Umjwxz4/XiSRoR4F+g5ElX2Y4PSMWcHV3KOI1PIbiRZkm6KA3tk3PxybQok4wvQA5A
	 1JEQexHc6LT70vyYSCgWEy6L5mDN2TRaFWXmHEjXbzkn8c0pd8JH9UqLVy6RLXIJDv
	 r6bSJuvhtWRzQ==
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
Subject: [PATCH v2 25/26] perf dso: Free symtab data cache in dso__named_symbols()
Date: Wed,  9 Dec 2026 23:49:25 -0800
Message-ID: <20261210074926.84472-26-namhyung@kernel.org>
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

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c    | 189 +++++++++++++++++++++------------------
 tools/perf/util/dso.h    |   1 +
 tools/perf/util/symbol.c |   1 +
 3 files changed, 104 insertions(+), 87 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 49b7fed34bf4f71d..4bf6b833af7d8962 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1362,48 +1362,33 @@ static void dso_cache__free(struct dso *dso)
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
 
@@ -1416,16 +1401,9 @@ dso_cache__insert(struct dso *dso, struct dso_data_entry *entry,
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
@@ -1454,6 +1432,46 @@ static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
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
@@ -1476,61 +1494,41 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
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
@@ -1539,13 +1537,30 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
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
index 90507d5f5620824b..48972d8725451f73 100644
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

