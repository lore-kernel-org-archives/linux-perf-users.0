Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597257;
	b=Lx7mmyQG/liTH6BpcGUTVdsksWfCVtNkaiW1fRr8Y7FHp7Cmtmo/KDlGLMzM4LnILm/g
	 ytTE4IC3dVOXRSD4C4TNa6fTKdoXwdaCHfAFCmWzoe6gKUSXZahaZUelakvjYIerdF/68
	 6JVJhE4TyMqzMSGqlymChfF26TYjhc03tDdyfDDK2KU2CywleirChwYRfVeGkLzdN04JJ
	 gCvFWxyQOJ59Bp8jPqNSPhEQP9jE2YVEDPZ6N4/pqwdZ73IUnO6KR5WUcAJfOZA2wwkSl
	 UyBpuGOskL9a6qTBFGbnHyCfsNmY4QeAqydUTlEediCrMGFvRn7/4AYoHyIFfY9GpJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WZOSzUtwAwad/TKHC3YPDTFr0s3LpeeXsAvyiA6RWp4=;
	b=LcNMMrQcXvVXsOp+QgR1s9gMhKfYcO3kpTfKBstvcuOm7KQfM5DGaY7z3Gdk1CXHz9hO
	 1PXsQM48D+yoVbqEwhVz51+ITf4e3weWgc9o+r3mXMuFiyMOvria+/s0VB3yFkSa9XQ2I
	 kT3N+kPMFNDlexBqJEpYqNgdd9a7acSRy6Q8kvMWM7kwmePMu8YrwGNing/4/0678wJpx
	 HkVj6DENV28nb3YkVhO4S68iLzXbuNQ50gI4sWu3sZ47skmZ9NkFd187ia1fMfnDzHd+Y
	 +ModRp1CXUgOYdwZsOfGOsMzbXwdgd7gg9kfmbmPfVgWuQYcVNhfJVmKf8vPPjqcOrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eF5ATGp5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2254560A2604;
	Sun,  6 Dec 2026 22:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eF5ATGp5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95CE11F00A25;
	Sun,  6 Dec 2026 22:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597257;
	bh=WZOSzUtwAwad/TKHC3YPDTFr0s3LpeeXsAvyiA6RWp4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eF5ATGp5cLS/48Xwy6T8J++3VYT+WU8MbyUa3Mmj3vtYpxBoRaK4m9n8tjuBvrmCI
	 oakn4vCH0RE2Lo7kMoqLt5G5Z45ZlI8Xm/wr1aYZWopA4y+YJnrcQREMPZbfHy9wwX
	 lXfiL0g+cf6jvn3LwtPNlTLYsL1qL0+d2dGiB/7RJcVyva4Lrb3SC6xhUnqteNwAmd
	 4O+LpUa/hVOtluVg/Ammj1QWVLXjD6LRnOpUpQXXFz7khhaIxc2nuZd3eq1gOebezV
	 KcFjLo591dGeBsQYaUvEcJw0x9ijst5tLBg5/CHtpfwvxIiLtFqnumzZfoPukDnrlb
	 zD8ysB7eYmg5Q==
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
Subject: [PATCH v1 08/21] perf dso: Maintain separate fd and cache per binary type
Date: Sun,  6 Dec 2026 14:47:18 -0800
Message-ID: <20261206224731.3306351-9-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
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

Move the per-file state (fd, cache rb-tree, status, and file_size)
from struct dso_data into a list of struct dso_data_entry keyed by
enum dso_binary_type. This allows a single DSO to maintain separate
file descriptors and data caches for different binary types (e.g.,
runtime binary vs debuginfo/symtab).

When closing a DSO due to hitting the open file descriptor limit or on
dso__data_close(), close all associated open file descriptors for that
DSO and update dso__data_open_cnt accordingly.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 415 ++++++++++++++++++++++++++++--------------
 tools/perf/util/dso.h |   5 +-
 2 files changed, 284 insertions(+), 136 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index ab82d8e26e9df433..5796ee3a0bcfc307 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -521,6 +521,15 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
 	dso__set_short_name(dso, strdup(m->name), true);
 }
 
+struct dso_data_entry {
+	struct list_head	node;
+	struct rb_root		cache;
+	enum dso_binary_type	type;
+	int			fd;
+	enum dso_data_status	status;
+	u64			file_size;
+};
+
 /*
  * Global list of open DSOs and the counter.
  */
@@ -531,18 +540,54 @@ static long dso__data_open_cnt __guarded_by(&dso__data_open_lock);
 
 static void dso__list_add(struct dso *dso) __must_hold(&dso__data_open_lock)
 {
-	list_add_tail(&dso__data(dso)->open_entry, &dso__data_open);
-	/* Assume the dso is part of dsos, holding it live while on dso__data_open. */
-	assert(dso__dsos(dso));
+	struct dso_data *dso_data = dso__data(dso);
+
+	if (list_empty(&dso_data->open_entry)) {
+		/* Assume the dso is part of dsos, holding it live while on dso__data_open. */
+		assert(dso__dsos(dso));
+		list_add_tail(&dso_data->open_entry, &dso__data_open);
+	} else {
+		list_move_tail(&dso_data->open_entry, &dso__data_open);
+	}
 	dso__data_open_cnt++;
 }
 
-static void dso__list_del(struct dso_data *dso_data) __must_hold(&dso__data_open_lock)
+static struct dso_data_entry *
+dso_data__find_entry(struct dso *dso, enum dso_binary_type type)
 {
-	list_del_init(&dso_data->open_entry);
-	WARN_ONCE(dso__data_open_cnt <= 0,
-		  "DSO data fd counter out of bounds.");
-	dso__data_open_cnt--;
+	struct dso_data_entry *entry;
+
+	list_for_each_entry(entry, &dso__data(dso)->entries, node) {
+		if (entry->type == type)
+			return entry;
+	}
+	return NULL;
+}
+
+static struct dso_data_entry *
+dso_data__get_entry(struct dso *dso, enum dso_binary_type type)
+	__must_hold(&dso__data_open_lock)
+{
+	struct dso_data_entry *entry;
+
+	entry = dso_data__find_entry(dso, type);
+	if (entry)
+		return entry;
+
+	entry = zalloc(sizeof(*entry));
+	if (!entry)
+		return NULL;
+
+	entry->cache = RB_ROOT;
+	entry->type = type;
+	entry->fd = -1;
+	entry->status = DSO_DATA_STATUS_UNKNOWN;
+
+	mutex_lock(dso__lock(dso));
+	list_add_tail(&entry->node, &dso__data(dso)->entries);
+	mutex_unlock(dso__lock(dso));
+
+	return entry;
 }
 
 static void close_first_dso(void);
@@ -723,44 +768,57 @@ static void check_data_close(void);
  * list/count of open DSO objects.
  */
 static int open_dso(struct dso *dso, struct machine *machine,
-		    enum dso_binary_type type)
+		    struct dso_data_entry *entry)
 	__must_hold(&dso__data_open_lock)
 {
 	int fd;
 	struct nscookie nsc;
-	bool nsenter = dso_binary_type__needs_ns(type);
+	bool nsenter = dso_binary_type__needs_ns(entry->type);
 
 	if (nsenter) {
 		mutex_lock(dso__lock(dso));
 		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
 		mutex_unlock(dso__lock(dso));
 	}
-	fd = __open_dso(dso, machine, type);
+	fd = __open_dso(dso, machine, entry->type);
 	if (nsenter)
 		nsinfo__mountns_exit(&nsc);
 
 	if (fd >= 0) {
+		entry->fd = fd;
 		dso__list_add(dso);
 		/*
 		 * Check if we crossed the allowed number
 		 * of opened DSOs and close one if needed.
 		 */
 		check_data_close();
+		return entry->fd;
 	}
 
 	return fd;
 }
 
-static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__data_open_lock)
+static void close_entry_fd(struct dso_data_entry *entry) __must_hold(&dso__data_open_lock)
 {
-	if (dso_data->fd >= 0) {
-		close(dso_data->fd);
-		dso_data->fd = -1;
-		dso_data->file_size = 0;
-		dso__list_del(dso_data);
+	if (entry->fd >= 0) {
+		close(entry->fd);
+		entry->fd = -1;
+		__atomic_store_n(&entry->file_size, 0, __ATOMIC_RELAXED);
+		WARN_ONCE(dso__data_open_cnt <= 0,
+			  "DSO data fd counter out of bounds.");
+		dso__data_open_cnt--;
 	}
 }
 
+static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__data_open_lock)
+{
+	struct dso_data_entry *entry;
+
+	list_for_each_entry(entry, &dso_data->entries, node)
+		close_entry_fd(entry);
+	list_del_init(&dso_data->open_entry);
+}
+
 /**
  * dso_close - Close DSO data file
  * @dso: dso object
@@ -989,64 +1047,92 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
 }
 
 static void try_to_open_dso(struct dso *dso, struct machine *machine,
-			    enum dso_binary_type type)
+			    struct dso_data_entry *entry)
 	__must_hold(&dso__data_open_lock)
 {
-	struct dso_data *dso_data = dso__data(dso);
+	int fd;
+	enum dso_data_status status;
 
-	if (dso_data->fd >= 0)
+	if (entry->fd >= 0)
 		return;
 
-	dso_data->fd = open_dso(dso, machine, type);
-
-	if (dso_data->fd >= 0)
-		dso_data->status = DSO_DATA_STATUS_OK;
-	else
-		dso_data->status = DSO_DATA_STATUS_ERROR;
+	fd = open_dso(dso, machine, entry);
+	status = fd >= 0 ? DSO_DATA_STATUS_OK : DSO_DATA_STATUS_ERROR;
+	__atomic_store_n(&entry->status, status, __ATOMIC_RELAXED);
 }
 
-bool dso__data_is_open(struct dso *dso, enum dso_binary_type type __maybe_unused)
+bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
 {
+	struct dso_data_entry *entry;
 	bool open;
 
 	mutex_lock(&dso__data_open_lock);
-	open = dso__data(dso)->fd >= 0;
+	entry = dso_data__find_entry(dso, type);
+	open = entry && entry->fd >= 0;
 	mutex_unlock(&dso__data_open_lock);
 
 	return open;
 }
 
-/**
- * dso__data_get_fd - Get dso's data file descriptor
- * @dso: dso object
- * @machine: machine object
- *
- * External interface to find dso's file, open it and
- * returns file descriptor.  It should be paired with
- * dso__data_put_fd() if it returns non-negative value.
- */
-bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
+enum dso_data_status dso__data_status(struct dso *dso,
+				      enum dso_binary_type type)
+{
+	struct dso_data_entry *entry;
+	enum dso_data_status status = DSO_DATA_STATUS_UNKNOWN;
+
+	mutex_lock(dso__lock(dso));
+	entry = dso_data__find_entry(dso, type);
+	if (entry)
+		status = __atomic_load_n(&entry->status, __ATOMIC_RELAXED);
+	mutex_unlock(dso__lock(dso));
+
+	return status;
+}
+
+static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
+			       enum dso_binary_type type, int *fd)
+	__cond_acquires(true, &dso__data_open_lock)
 {
-	enum dso_binary_type type;
+	struct dso_data_entry *entry;
 
 	*fd = -1;
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
+	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
 		return false;
 
-	type = dso__find_binary_type(dso);
-
 	mutex_lock(&dso__data_open_lock);
 
-	try_to_open_dso(dso, machine, type);
+	entry = dso_data__get_entry(dso, type);
+	if (!entry)
+		goto out_unlock;
+
+	if (__atomic_load_n(&entry->status, __ATOMIC_RELAXED) == DSO_DATA_STATUS_ERROR)
+		goto out_unlock;
+
+	try_to_open_dso(dso, machine, entry);
 
-	*fd = dso__data(dso)->fd;
+	*fd = entry->fd;
 	if (*fd >= 0)
 		return true;
 
+out_unlock:
 	mutex_unlock(&dso__data_open_lock);
 	return false;
 }
 
+/**
+ * dso__data_get_fd - Get dso's data file descriptor
+ * @dso: dso object
+ * @machine: machine object
+ *
+ * External interface to find dso's file, open it and
+ * returns file descriptor.  It should be paired with
+ * dso__data_put_fd() if it returns non-negative value.
+ */
+bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
+{
+	return __dso__data_get_fd(dso, machine, dso__find_binary_type(dso), fd);
+}
+
 void dso__data_put_fd(struct dso *dso __maybe_unused)
 {
 	mutex_unlock(&dso__data_open_lock);
@@ -1064,14 +1150,9 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by)
 	return false;
 }
 
-enum dso_data_status dso__data_status(struct dso *dso,
-				      enum dso_binary_type type __maybe_unused)
-{
-	return dso__data(dso)->status;
-}
-
 #ifdef HAVE_LIBBPF_SUPPORT
-static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
+static ssize_t bpf_read(struct dso *dso, struct dso_data_entry *entry,
+			u64 offset, char *data)
 {
 	struct bpf_prog_info_node *node;
 	ssize_t size = DSO__DATA_CACHE_SIZE;
@@ -1081,13 +1162,13 @@ static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
 
 	node = perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_prog->id);
 	if (!node || !node->info_linear) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		__atomic_store_n(&entry->status, DSO_DATA_STATUS_ERROR, __ATOMIC_RELAXED);
 		return -1;
 	}
 
 	/* jited_prog_insns is only valid if bpil_offs_to_addr() converted it */
 	if (!(node->info_linear->arrays & (1UL << PERF_BPIL_JITED_INSNS))) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		__atomic_store_n(&entry->status, DSO_DATA_STATUS_ERROR, __ATOMIC_RELAXED);
 		return -1;
 	}
 
@@ -1102,29 +1183,42 @@ static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
 	return size;
 }
 
-static int bpf_size(struct dso *dso)
+static int bpf_size(struct dso *dso, enum dso_binary_type type,
+		    struct dso_data_entry **entry_out, u64 *size_out)
 {
 	struct bpf_prog_info_node *node;
 	struct dso_bpf_prog *dso_bpf_prog = dso__bpf_prog(dso);
+	struct dso_data_entry *entry;
+	int ret = 0;
+
+	mutex_lock(&dso__data_open_lock);
+	entry = dso_data__get_entry(dso, type);
+	if (!entry) {
+		ret = -ENOMEM;
+		goto out;
+	}
 
 	node = perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_prog->id);
 	if (!node || !node->info_linear) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
-		return -1;
+		__atomic_store_n(&entry->status, DSO_DATA_STATUS_ERROR, __ATOMIC_RELAXED);
+		ret = -1;
+		goto out;
 	}
 
-	dso__data(dso)->file_size = node->info_linear->info.jited_prog_len;
-	return 0;
+	*size_out = node->info_linear->info.jited_prog_len;
+	__atomic_store_n(&entry->file_size, *size_out, __ATOMIC_RELAXED);
+	*entry_out = entry;
+out:
+	mutex_unlock(&dso__data_open_lock);
+	return ret;
 }
 #endif // HAVE_LIBBPF_SUPPORT
 
-static void
-dso_cache__free(struct dso *dso)
+static void dso_cache__free_entry(struct dso_data_entry *entry)
 {
-	struct rb_root *root = &dso__data(dso)->cache;
+	struct rb_root *root = &entry->cache;
 	struct rb_node *next = rb_first(root);
 
-	mutex_lock(dso__lock(dso));
 	while (next) {
 		struct dso_cache *cache;
 
@@ -1133,16 +1227,32 @@ dso_cache__free(struct dso *dso)
 		rb_erase(&cache->rb_node, root);
 		free(cache);
 	}
+}
+
+static void dso_cache__free(struct dso *dso)
+{
+	struct dso_data_entry *entry, *tmp;
+
+	mutex_lock(dso__lock(dso));
+	list_for_each_entry_safe(entry, tmp, &dso__data(dso)->entries, node) {
+		dso_cache__free_entry(entry);
+		list_del(&entry->node);
+		free(entry);
+	}
 	mutex_unlock(dso__lock(dso));
 }
 
-static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
+static struct dso_cache *__dso_cache__find(struct dso *dso,
+					   struct dso_data_entry *entry,
+					   u64 offset)
 {
-	const struct rb_root *root = &dso__data(dso)->cache;
-	struct rb_node * const *p = &root->rb_node;
+	const struct rb_root *root = &entry->cache;
+	struct rb_node * const *p;
 	const struct rb_node *parent = NULL;
-	struct dso_cache *cache;
+	struct dso_cache *cache = NULL;
 
+	mutex_lock(dso__lock(dso));
+	p = &root->rb_node;
 	while (*p != NULL) {
 		u64 end;
 
@@ -1155,16 +1265,19 @@ static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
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
+	mutex_unlock(dso__lock(dso));
+	return cache;
 }
 
 static struct dso_cache *
-dso_cache__insert(struct dso *dso, struct dso_cache *new)
+dso_cache__insert(struct dso *dso, struct dso_data_entry *entry,
+		  struct dso_cache *new)
 {
-	struct rb_root *root = &dso__data(dso)->cache;
+	struct rb_root *root = &entry->cache;
 	struct rb_node **p = &root->rb_node;
 	struct rb_node *parent = NULL;
 	struct dso_cache *cache;
@@ -1222,25 +1335,25 @@ static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
 }
 
 static ssize_t file_read(struct dso *dso, struct machine *machine,
-			 enum dso_binary_type type, u64 offset, char *data)
+			 struct dso_data_entry *entry, u64 offset, char *data)
 {
 	ssize_t ret;
 
 	mutex_lock(&dso__data_open_lock);
 
 	/*
-	 * dso__data(dso)->fd might be closed if other thread opened another
+	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine, type);
+	try_to_open_dso(dso, machine, entry);
 
-	if (dso__data(dso)->fd < 0) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
-		ret = dso__data(dso)->fd;
+	if (entry->fd < 0) {
+		__atomic_store_n(&entry->status, DSO_DATA_STATUS_ERROR, __ATOMIC_RELAXED);
+		ret = entry->fd;
 		goto out;
 	}
 
-	ret = pread(dso__data(dso)->fd, data, DSO__DATA_CACHE_SIZE, offset);
+	ret = pread(entry->fd, data, DSO__DATA_CACHE_SIZE, offset);
 out:
 	mutex_unlock(&dso__data_open_lock);
 	return ret;
@@ -1248,7 +1361,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 
 static struct dso_cache *dso_cache__populate(struct dso *dso,
 					     struct machine *machine,
-					     enum dso_binary_type type,
+					     struct dso_data_entry *entry,
 					     u64 offset, ssize_t *ret)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
@@ -1261,14 +1374,14 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 		return NULL;
 	}
 #ifdef HAVE_LIBBPF_SUPPORT
-	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
-		*ret = bpf_read(dso, cache_offset, cache->data);
+	if (entry->type == DSO_BINARY_TYPE__BPF_PROG_INFO)
+		*ret = bpf_read(dso, entry, cache_offset, cache->data);
 	else
 #endif
-	if (type == DSO_BINARY_TYPE__OOL)
+	if (entry->type == DSO_BINARY_TYPE__OOL)
 		*ret = DSO__DATA_CACHE_SIZE;
 	else
-		*ret = file_read(dso, machine, type, cache_offset, cache->data);
+		*ret = file_read(dso, machine, entry, cache_offset, cache->data);
 
 	if (*ret <= 0) {
 		free(cache);
@@ -1278,7 +1391,7 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 	cache->offset = cache_offset;
 	cache->size   = *ret;
 
-	old = dso_cache__insert(dso, cache);
+	old = dso_cache__insert(dso, entry, cache);
 	if (old) {
 		/* we lose the race */
 		free(cache);
@@ -1290,23 +1403,23 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 
 static struct dso_cache *dso_cache__find(struct dso *dso,
 					 struct machine *machine,
-					 enum dso_binary_type type,
+					 struct dso_data_entry *entry,
 					 u64 offset,
 					 ssize_t *ret)
 {
-	struct dso_cache *cache = __dso_cache__find(dso, offset);
+	struct dso_cache *cache = __dso_cache__find(dso, entry, offset);
 
-	return cache ? cache : dso_cache__populate(dso, machine, type, offset, ret);
+	return cache ? cache : dso_cache__populate(dso, machine, entry, offset, ret);
 }
 
 static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
-			    enum dso_binary_type type, u64 offset,
+			    struct dso_data_entry *entry, u64 offset,
 			    u8 *data, ssize_t size, bool out)
 {
 	struct dso_cache *cache;
 	ssize_t ret = 0;
 
-	cache = dso_cache__find(dso, machine, type, offset, &ret);
+	cache = dso_cache__find(dso, machine, entry, offset, &ret);
 	if (!cache)
 		return ret;
 
@@ -1319,7 +1432,7 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
  * by cached data. Writes update the cache only, not the backing file.
  */
 static ssize_t cached_io(struct dso *dso, struct machine *machine,
-			 enum dso_binary_type type, u64 offset,
+			 struct dso_data_entry *entry, u64 offset,
 			 u8 *data, ssize_t size, bool out)
 {
 	ssize_t r = 0;
@@ -1328,7 +1441,7 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	do {
 		ssize_t ret;
 
-		ret = dso_cache_io(dso, machine, type, offset, p, size, out);
+		ret = dso_cache_io(dso, machine, entry, offset, p, size, out);
 		if (ret < 0)
 			return ret;
 
@@ -1349,32 +1462,55 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 }
 
 static int file_size(struct dso *dso, struct machine *machine,
-		     enum dso_binary_type type)
+		     enum dso_binary_type type,
+		     struct dso_data_entry **entry_out, u64 *size_out)
 {
 	int ret = 0;
 	struct stat st;
+	struct dso_data_entry *entry;
+	u64 size;
 
 	mutex_lock(&dso__data_open_lock);
 
+	entry = dso_data__get_entry(dso, type);
+	if (!entry) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	size = __atomic_load_n(&entry->file_size, __ATOMIC_RELAXED);
+	if (size) {
+		*entry_out = entry;
+		*size_out = size;
+		goto out;
+	}
+
+	if (__atomic_load_n(&entry->status, __ATOMIC_RELAXED) == DSO_DATA_STATUS_ERROR) {
+		ret = -1;
+		goto out;
+	}
+
 	/*
-	 * dso__data(dso)->fd might be closed if other thread opened another
+	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine, type);
+	try_to_open_dso(dso, machine, entry);
 
-	if (dso__data(dso)->fd < 0) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
-		ret = dso__data(dso)->fd;
+	if (entry->fd < 0) {
+		__atomic_store_n(&entry->status, DSO_DATA_STATUS_ERROR, __ATOMIC_RELAXED);
+		ret = entry->fd;
 		goto out;
 	}
 
-	if (fstat(dso__data(dso)->fd, &st) < 0) {
+	if (fstat(entry->fd, &st) < 0) {
 		ret = -errno;
 		pr_err("dso cache fstat failed: %m\n");
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		__atomic_store_n(&entry->status, DSO_DATA_STATUS_ERROR, __ATOMIC_RELAXED);
 		goto out;
 	}
-	dso__data(dso)->file_size = st.st_size;
+	*size_out = st.st_size;
+	__atomic_store_n(&entry->file_size, *size_out, __ATOMIC_RELAXED);
+	*entry_out = entry;
 
 out:
 	mutex_unlock(&dso__data_open_lock);
@@ -1382,24 +1518,47 @@ static int file_size(struct dso *dso, struct machine *machine,
 }
 
 static int __dso__data_file_size(struct dso *dso, struct machine *machine,
-				 enum dso_binary_type type)
+				 enum dso_binary_type type,
+				 struct dso_data_entry **entry_out,
+				 u64 *size_out)
 {
-	if (dso__data(dso)->file_size)
+	struct dso_data_entry *entry;
+	u64 size = 0;
+	enum dso_data_status status = DSO_DATA_STATUS_UNKNOWN;
+
+	mutex_lock(dso__lock(dso));
+	entry = dso_data__find_entry(dso, type);
+	if (entry) {
+		size = __atomic_load_n(&entry->file_size, __ATOMIC_RELAXED);
+		status = __atomic_load_n(&entry->status, __ATOMIC_RELAXED);
+	}
+	mutex_unlock(dso__lock(dso));
+
+	if (entry && size) {
+		*entry_out = entry;
+		*size_out = size;
 		return 0;
+	}
 
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
+	if (status == DSO_DATA_STATUS_ERROR)
 		return -1;
 #ifdef HAVE_LIBBPF_SUPPORT
 	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
-		return bpf_size(dso);
+		return bpf_size(dso, type, entry_out, size_out);
 #endif
-	return file_size(dso, machine, type);
+	return file_size(dso, machine, type, entry_out, size_out);
 }
 
-void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type __maybe_unused,
+void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
 			     u64 size)
 {
-	dso__data(dso)->file_size = size;
+	struct dso_data_entry *entry;
+
+	mutex_lock(&dso__data_open_lock);
+	entry = dso_data__get_entry(dso, type);
+	if (entry)
+		__atomic_store_n(&entry->file_size, size, __ATOMIC_RELAXED);
+	mutex_unlock(&dso__data_open_lock);
 }
 
 /**
@@ -1411,28 +1570,35 @@ void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type __maybe_
  */
 off_t dso__data_size(struct dso *dso, struct machine *machine)
 {
-	if (__dso__data_file_size(dso, machine, dso__find_binary_type(dso)))
+	struct dso_data_entry *entry;
+	u64 size;
+
+	if (__dso__data_file_size(dso, machine, dso__find_binary_type(dso),
+				  &entry, &size))
 		return -1;
 
 	/* For now just estimate dso data size is close to file size */
-	return dso__data(dso)->file_size;
+	return size;
 }
 
 static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 				      enum dso_binary_type type, u64 offset,
 				      u8 *data, ssize_t size, bool out)
 {
-	if (__dso__data_file_size(dso, machine, type))
+	struct dso_data_entry *entry;
+	u64 fsize;
+
+	if (__dso__data_file_size(dso, machine, type, &entry, &fsize))
 		return -1;
 
 	/* Check the offset sanity. */
-	if (offset > dso__data(dso)->file_size)
+	if (offset > fsize)
 		return -1;
 
 	if (offset + size < offset)
 		return -1;
 
-	return cached_io(dso, machine, type, offset, data, size, out);
+	return cached_io(dso, machine, entry, offset, data, size, out);
 }
 
 /**
@@ -1449,9 +1615,6 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size)
 {
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return -1;
-
 	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
 				      offset, data, size, true);
 }
@@ -1590,20 +1753,13 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
 		return EM_NONE;
 	}
 
-	mutex_lock(&dso__data_open_lock);
-
-	/*
-	 * dso__data(dso)->fd might be closed if other thread opened another
-	 * file (dso) due to open file limit (RLIMIT_NOFILE).
-	 */
-	try_to_open_dso(dso, machine, dbt);
-	fd = dso__data(dso)->fd;
-	if (fd >= 0)
+	if (__dso__data_get_fd(dso, machine, dbt, &fd)) {
 		e_machine = dso__read_e_machine_endian(dso, fd, e_flags, is_big_endian);
-	else if (e_flags)
+		dso__data_put_fd(dso);
+	} else if (e_flags) {
 		*e_flags = 0;
+	}
 
-	mutex_unlock(&dso__data_open_lock);
 	return e_machine;
 }
 
@@ -1641,9 +1797,6 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 {
 	u8 *data = (u8 *)data_in; /* cast away const to use same fns for r/w */
 
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return -1;
-
 	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
 				      offset, data, size, false);
 }
@@ -1929,10 +2082,8 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		mutex_init(&dso->lock);
 		refcount_set(&dso->refcnt, 1);
 		data = &dso->data;
-		data->cache = RB_ROOT;
-		data->fd = -1;
-		data->status = DSO_DATA_STATUS_UNKNOWN;
 		INIT_LIST_HEAD(&data->open_entry);
+		INIT_LIST_HEAD(&data->entries);
 	}
 	return res;
 }
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 1b811b69ffe19d9e..f7dbb5c9accab9e7 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -303,12 +303,9 @@ struct dso_cache {
 };
 
 struct dso_data {
-	struct rb_root	 cache;
 	struct list_head open_entry;
-	int		 fd;
-	int		 status;
+	struct list_head entries;
 	u32		 status_seen;
-	u64		 file_size;
 #ifdef HAVE_LIBUNWIND_SUPPORT
 	u64		 elf_base_addr;
 	u64		 debug_frame_offset;
-- 
2.56.1.987.g2ec0ab4260-goog

