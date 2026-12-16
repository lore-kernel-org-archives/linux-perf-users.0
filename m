Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455046;
	b=2lzkhD/tLCyy0NapWsL8zvCoNFXwO5ypqNpBIUM0I3NIEAzjtbVC238BVuCljZM9vepx
	 WsgJdm3jiz32bEIPE8o4fD6M6HEwWmrB3DT2K1cqYsXwN8eZoHfnOcMxsa+Fz4cQr6xXy
	 r2r8My+DArzSAeeOr+37ngTDpPe60Xo/IqG/sIB+Yn2slTXkgUYMddqlN3EqIqQpmQ9VL
	 rM8+oCWCkOr7Js+q98jdSwwD56JhpEcaj8muMe/PbRL2yYYy3vtEy7hkX8qXDgDVrjMZK
	 Eeavwwt6XFVzncRZeNoxysS3sQSams6Og1/VIxf1hDpjwZe9nSFvzPQCnvruwuoZThA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fjasw/bOHTH76AB9a1kCD+HpgL0JAIa6KLQYZoi20P4=;
	b=0/8Msi2DRSL3j32RhZbRjy2c2EzF0OblWg75BRQBzODapia7Z+B14GPnBdfByYtsv6JR
	 Y2VN/LcCKMNWWf/oU0GfD2OL2Qs4qMCYLE8ZZeuo30dhM4/jFSCQbiNLMuqSoe41J0NLw
	 e6b2LQ7mnIxRrWIPI0yultwhvcSHzJmFG/3RiWH/Dr2xhj2HsVRxGP4JQAEkZccFYT2vh
	 ET0SE5fd7OYeT7967XDIH3iKcJ7GHbXF1hv2fkNrLzLR1t82vNUbV41Lyt0AH72xMeG/v
	 RsCx/iE8t6sR9GL2zOHUfKj0LzgSDv8WZpFinyktWzD4rjzqmovVPxmkwfexvf2Xryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/+jsAUn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CCF607435F;
	Wed, 16 Dec 2026 21:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/+jsAUn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42C611F01565;
	Wed, 16 Dec 2026 21:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455046;
	bh=fjasw/bOHTH76AB9a1kCD+HpgL0JAIa6KLQYZoi20P4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c/+jsAUnHlgqR7jU9KrjIypYqhojBBHHyZEY+57sxFXSBLV7IkfrMaEADghJQLUY6
	 LamA9A3u4HwRhBkUuaoTp8bkRNV6fnxZMGnpkKR6MNZ49LXkX6yO+sTs41CYewhKY1
	 ZvXgoRanOP2fndwlXQnr1xYkXXtrDABfh5P51NctYxlxirXeL1nHiKPGARZZpMfE/C
	 KPl8M/J7aXHc+2vtqg6MhLQiudfZMI6p/tkhuARyT3ZwmacN5ZkhKbMBF3ERJFnQWU
	 +9s15ExiD6w8KQHhP4Mvb5C2QMczq4rd7iROMkCriND40VMostxSXD/bk7Z4WBgXlN
	 Rbf0tMoGpdifw==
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
Subject: [PATCH v7 12/29] perf dso: Maintain separate fd and cache per binary type
Date: Wed, 16 Dec 2026 13:03:40 -0800
Message-ID: <20261216210357.1287996-13-namhyung@kernel.org>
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

Move the per-file state (fd, cache rb-tree, and file_size) from struct
dso_data into a list of struct dso_data_entry keyed by enum
dso_binary_type, protected by dso_data->lock (rw_semaphore).  This
allows a single DSO to maintain separate file descriptors and data
caches for different binary types (e.g., runtime binary vs
debuginfo/symtab) without 64-bit atomics or dso__lock(dso) contention.

When closing a DSO due to hitting the open file descriptor limit or on
dso__data_close(), close all open entries on that DSO and update
dso__data_open_cnt accordingly.  Run check_data_close() before
recording the newly opened fd and adding it to dso__data_open so
eviction cannot close the new descriptor itself.

Also return -ENOMEM from dso__data_set_file_size() when entry
allocation fails and propagate it in machine__process_ksymbol_register().

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c     | 386 +++++++++++++++++++++++++++-----------
 tools/perf/util/dso.h     |   6 +-
 tools/perf/util/machine.c |   6 +-
 3 files changed, 279 insertions(+), 119 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 749eebfb09943d69..368ac76a568587be 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -523,6 +523,14 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
 	dso__set_short_name(dso, strdup(m->name), true);
 }
 
+struct dso_data_entry {
+	struct list_head	node;
+	struct rb_root		cache;
+	enum dso_binary_type	type;
+	int			fd;
+	u64			file_size;
+};
+
 /*
  * Global list of open DSOs and the counter.
  */
@@ -533,18 +541,60 @@ static long dso__data_open_cnt __guarded_by(&dso__data_open_lock);
 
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
+{
+	struct dso_data_entry *entry, *existing;
+
+	down_read(&dso__data(dso)->lock);
+	entry = dso_data__find_entry(dso, type);
+	up_read(&dso__data(dso)->lock);
+	if (entry)
+		return entry;
+
+	entry = zalloc(sizeof(*entry));
+	if (!entry)
+		return NULL;
+
+	down_write(&dso__data(dso)->lock);
+	existing = dso_data__find_entry(dso, type);
+	if (existing) {
+		up_write(&dso__data(dso)->lock);
+		free(entry);
+		return existing;
+	}
+
+	entry->cache = RB_ROOT;
+	entry->type = type;
+	entry->fd = -1;
+	list_add_tail(&entry->node, &dso__data(dso)->entries);
+	up_write(&dso__data(dso)->lock);
+
+	return entry;
 }
 
 static void close_first_dso(void);
@@ -723,50 +773,66 @@ static void check_data_close(void);
  * open_dso - Open DSO data file
  * @dso: dso object
  * @machine: machine object
- * @type: binary type of DSO data file
+ * @entry: DSO data entry for the target binary type
  *
  * Open @dso's data file descriptor and updates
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
-		dso__list_add(dso);
 		/*
-		 * Check if we crossed the allowed number
-		 * of opened DSOs and close one if needed.
+		 * Check if adding the new descriptor crosses the allowed open
+		 * DSO limit before updating entry->fd or dso__data_open.
 		 */
 		check_data_close();
+		entry->fd = fd;
+		dso__list_add(dso);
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
+		entry->file_size = 0;
+		WARN_ONCE(dso__data_open_cnt <= 0,
+			  "DSO data fd counter out of bounds.");
+		dso__data_open_cnt--;
 	}
 }
 
+static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__data_open_lock)
+{
+	struct dso_data_entry *entry;
+
+	down_write(&dso_data->lock);
+	list_for_each_entry(entry, &dso_data->entries, node)
+		close_entry_fd(entry);
+	up_write(&dso_data->lock);
+
+	list_del_init(&dso_data->open_entry);
+}
+
 /**
  * dso_close - Close DSO data file
  * @dso: dso object
@@ -783,6 +849,9 @@ static void close_first_dso(void) __must_hold(&dso__data_open_lock)
 {
 	struct dso_data *dso_data;
 
+	if (list_empty(&dso__data_open))
+		return;
+
 	dso_data = list_first_entry(&dso__data_open, struct dso_data, open_entry);
 	close_data_fd(dso_data);
 }
@@ -827,7 +896,7 @@ static bool may_cache_fd(void) __must_hold(&dso__data_open_lock)
 	if (fd_limit == RLIM_INFINITY)
 		return true;
 
-	return fd_limit > (rlim_t) dso__data_open_cnt;
+	return fd_limit > (rlim_t)(dso__data_open_cnt + 1);
 }
 
 /*
@@ -1031,61 +1100,79 @@ static void dso_data__set_status(struct dso *dso, enum dso_binary_type type,
 }
 
 static void try_to_open_dso(struct dso *dso, struct machine *machine,
-			    enum dso_binary_type type)
+			    struct dso_data_entry *entry)
 	__must_hold(&dso__data_open_lock)
 {
-	struct dso_data *dso_data = dso__data(dso);
+	int fd;
 
-	if (dso_data->fd >= 0)
+	if (entry->fd >= 0)
 		return;
 
-	dso_data->fd = open_dso(dso, machine, type);
-	dso_data__set_status(dso, type,
-			     dso_data->fd >= 0 ? DSO_DATA_STATUS_OK :
-						 DSO_DATA_STATUS_ERROR);
+	fd = open_dso(dso, machine, entry);
+	dso_data__set_status(dso, entry->type,
+			     fd >= 0 ? DSO_DATA_STATUS_OK :
+				       DSO_DATA_STATUS_ERROR);
 }
 
-bool dso__data_is_open(struct dso *dso, enum dso_binary_type type __maybe_unused)
+bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
 {
+	struct dso_data_entry *entry;
 	bool open;
 
 	mutex_lock(&dso__data_open_lock);
-	open = dso__data(dso)->fd >= 0;
+	down_read(&dso__data(dso)->lock);
+	entry = dso_data__find_entry(dso, type);
+	open = entry && entry->fd >= 0;
+	up_read(&dso__data(dso)->lock);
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
+static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
+			       enum dso_binary_type type, int *fd)
+	__cond_acquires(true, &dso__data_open_lock)
 {
-	enum dso_binary_type type;
+	struct dso_data_entry *entry;
 
 	*fd = -1;
-	type = dso__find_binary_type(dso);
 	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
 		return false;
 
 	mutex_lock(&dso__data_open_lock);
 
-	try_to_open_dso(dso, machine, type);
+	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
+		goto out_unlock;
+
+	entry = dso_data__get_entry(dso, type);
+	if (!entry)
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
@@ -1120,7 +1207,7 @@ enum dso_data_status dso__data_status(struct dso *dso,
 }
 
 #ifdef HAVE_LIBBPF_SUPPORT
-static ssize_t bpf_read(struct dso *dso, enum dso_binary_type type,
+static ssize_t bpf_read(struct dso *dso, struct dso_data_entry *entry,
 			u64 offset, char *data)
 {
 	struct bpf_prog_info_node *node;
@@ -1131,13 +1218,13 @@ static ssize_t bpf_read(struct dso *dso, enum dso_binary_type type,
 
 	node = perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_prog->id);
 	if (!node || !node->info_linear) {
-		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
+		dso_data__set_status(dso, entry->type, DSO_DATA_STATUS_ERROR);
 		return -1;
 	}
 
 	/* jited_prog_insns is only valid if bpil_offs_to_addr() converted it */
 	if (!(node->info_linear->arrays & (1UL << PERF_BPIL_JITED_INSNS))) {
-		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
+		dso_data__set_status(dso, entry->type, DSO_DATA_STATUS_ERROR);
 		return -1;
 	}
 
@@ -1152,10 +1239,16 @@ static ssize_t bpf_read(struct dso *dso, enum dso_binary_type type,
 	return size;
 }
 
-static int bpf_size(struct dso *dso, enum dso_binary_type type)
+static int bpf_size(struct dso *dso, enum dso_binary_type type,
+		    struct dso_data_entry **entry_out, u64 *size_out)
 {
 	struct bpf_prog_info_node *node;
 	struct dso_bpf_prog *dso_bpf_prog = dso__bpf_prog(dso);
+	struct dso_data_entry *entry;
+
+	entry = dso_data__get_entry(dso, type);
+	if (!entry)
+		return -ENOMEM;
 
 	node = perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_prog->id);
 	if (!node || !node->info_linear) {
@@ -1163,19 +1256,20 @@ static int bpf_size(struct dso *dso, enum dso_binary_type type)
 		return -1;
 	}
 
-	dso__data(dso)->file_size = node->info_linear->info.jited_prog_len;
+	*size_out = node->info_linear->info.jited_prog_len;
+	down_write(&dso__data(dso)->lock);
+	entry->file_size = *size_out;
+	up_write(&dso__data(dso)->lock);
+	*entry_out = entry;
 	return 0;
 }
 #endif // HAVE_LIBBPF_SUPPORT
 
-static void
-dso_cache__free(struct dso *dso)
+static void dso_cache__free_entry(struct dso_data_entry *entry)
 {
-	struct rb_root *root = &dso__data(dso)->cache;
-	struct rb_node *next;
+	struct rb_root *root = &entry->cache;
+	struct rb_node *next = rb_first(root);
 
-	down_write(&dso__data(dso)->lock);
-	next = rb_first(root);
 	while (next) {
 		struct dso_cache *cache;
 
@@ -1184,12 +1278,26 @@ dso_cache__free(struct dso *dso)
 		rb_erase(&cache->rb_node, root);
 		free(cache);
 	}
+}
+
+static void dso_cache__free(struct dso *dso)
+{
+	struct dso_data_entry *entry, *tmp;
+
+	down_write(&dso__data(dso)->lock);
+	list_for_each_entry_safe(entry, tmp, &dso__data(dso)->entries, node) {
+		dso_cache__free_entry(entry);
+		list_del(&entry->node);
+		free(entry);
+	}
 	up_write(&dso__data(dso)->lock);
 }
 
-static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
+static struct dso_cache *__dso_cache__find(struct dso *dso,
+					   struct dso_data_entry *entry,
+					   u64 offset)
 {
-	const struct rb_root *root = &dso__data(dso)->cache;
+	const struct rb_root *root = &entry->cache;
 	struct rb_node * const *p = &root->rb_node;
 	const struct rb_node *parent = NULL;
 	struct dso_cache *cache;
@@ -1216,9 +1324,10 @@ static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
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
@@ -1276,25 +1385,25 @@ static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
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
-		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
-		ret = dso__data(dso)->fd;
+	if (entry->fd < 0) {
+		dso_data__set_status(dso, entry->type, DSO_DATA_STATUS_ERROR);
+		ret = entry->fd;
 		goto out;
 	}
 
-	ret = pread(dso__data(dso)->fd, data, DSO__DATA_CACHE_SIZE, offset);
+	ret = pread(entry->fd, data, DSO__DATA_CACHE_SIZE, offset);
 out:
 	mutex_unlock(&dso__data_open_lock);
 	return ret;
@@ -1302,7 +1411,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 
 static struct dso_cache *dso_cache__populate(struct dso *dso,
 					     struct machine *machine,
-					     enum dso_binary_type type,
+					     struct dso_data_entry *entry,
 					     u64 offset, ssize_t *ret)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
@@ -1315,14 +1424,14 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 		return NULL;
 	}
 #ifdef HAVE_LIBBPF_SUPPORT
-	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
-		*ret = bpf_read(dso, type, cache_offset, cache->data);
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
@@ -1332,7 +1441,7 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 	cache->offset = cache_offset;
 	cache->size   = *ret;
 
-	old = dso_cache__insert(dso, cache);
+	old = dso_cache__insert(dso, entry, cache);
 	if (old) {
 		/* we lose the race */
 		free(cache);
@@ -1344,23 +1453,23 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 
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
 
@@ -1373,7 +1482,7 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
  * by cached data. Writes update the cache only, not the backing file.
  */
 static ssize_t cached_io(struct dso *dso, struct machine *machine,
-			 enum dso_binary_type type, u64 offset,
+			 struct dso_data_entry *entry, u64 offset,
 			 u8 *data, ssize_t size, bool out)
 {
 	ssize_t r = 0;
@@ -1382,7 +1491,7 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	do {
 		ssize_t ret;
 
-		ret = dso_cache_io(dso, machine, type, offset, p, size, out);
+		ret = dso_cache_io(dso, machine, entry, offset, p, size, out);
 		if (ret < 0)
 			return ret;
 
@@ -1403,32 +1512,60 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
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
 
+	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR) {
+		ret = -1;
+		goto out;
+	}
+
+	entry = dso_data__get_entry(dso, type);
+	if (!entry) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	down_read(&dso__data(dso)->lock);
+	size = entry->file_size;
+	up_read(&dso__data(dso)->lock);
+
+	if (size) {
+		*entry_out = entry;
+		*size_out = size;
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
+	if (entry->fd < 0) {
 		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
-		ret = dso__data(dso)->fd;
+		ret = entry->fd;
 		goto out;
 	}
 
-	if (fstat(dso__data(dso)->fd, &st) < 0) {
+	if (fstat(entry->fd, &st) < 0) {
 		ret = -errno;
 		pr_err("dso cache fstat failed: %m\n");
 		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		goto out;
 	}
-	dso__data(dso)->file_size = st.st_size;
+	*size_out = st.st_size;
+	down_write(&dso__data(dso)->lock);
+	entry->file_size = *size_out;
+	up_write(&dso__data(dso)->lock);
+	*entry_out = entry;
 
 out:
 	mutex_unlock(&dso__data_open_lock);
@@ -1436,24 +1573,48 @@ static int file_size(struct dso *dso, struct machine *machine,
 }
 
 static int __dso__data_file_size(struct dso *dso, struct machine *machine,
-				 enum dso_binary_type type)
+				 enum dso_binary_type type,
+				 struct dso_data_entry **entry_out,
+				 u64 *size_out)
 {
-	if (dso__data(dso)->file_size)
-		return 0;
+	struct dso_data_entry *entry;
+	u64 size = 0;
 
 	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
 		return -1;
+
+	down_read(&dso__data(dso)->lock);
+	entry = dso_data__find_entry(dso, type);
+	if (entry)
+		size = entry->file_size;
+	up_read(&dso__data(dso)->lock);
+
+	if (entry && size) {
+		*entry_out = entry;
+		*size_out = size;
+		return 0;
+	}
+
 #ifdef HAVE_LIBBPF_SUPPORT
 	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
-		return bpf_size(dso, type);
+		return bpf_size(dso, type, entry_out, size_out);
 #endif
-	return file_size(dso, machine, type);
+	return file_size(dso, machine, type, entry_out, size_out);
 }
 
-void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type __maybe_unused,
-			     u64 size)
+int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
+			    u64 size)
 {
-	dso__data(dso)->file_size = size;
+	struct dso_data_entry *entry;
+
+	entry = dso_data__get_entry(dso, type);
+	if (!entry)
+		return -ENOMEM;
+
+	down_write(&dso__data(dso)->lock);
+	entry->file_size = size;
+	up_write(&dso__data(dso)->lock);
+	return 0;
 }
 
 /**
@@ -1465,31 +1626,38 @@ void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type __maybe_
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
+	struct dso_data_entry *entry;
+	u64 fsize;
+
 	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
 		return -1;
 
-	if (__dso__data_file_size(dso, machine, type))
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
@@ -1644,20 +1812,13 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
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
 
@@ -1981,9 +2142,8 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		refcount_set(&dso->refcnt, 1);
 		data = &dso->data;
 		init_rwsem(&data->lock);
-		data->cache = RB_ROOT;
-		data->fd = -1;
 		INIT_LIST_HEAD(&data->open_entry);
+		INIT_LIST_HEAD(&data->entries);
 	}
 	return res;
 }
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index d0b86793a9fb795e..9824649796617b65 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -305,13 +305,11 @@ struct dso_cache {
 
 struct dso_data {
 	struct rw_semaphore lock;
-	struct rb_root	 cache;
 	struct list_head open_entry;
-	int		 fd;
+	struct list_head entries;
 	u32		 status_seen;
 	u32		 status_ok;
 	u32		 status_error;
-	u64		 file_size;
 #ifdef HAVE_LIBUNWIND_SUPPORT
 	u64		 elf_base_addr;
 	u64		 debug_frame_offset;
@@ -947,7 +945,7 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 
-void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
+int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
 off_t dso__data_size(struct dso *dso, struct machine *machine);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size);
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 3bcb8b34939d15ea..f11bb87c99245ad5 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -799,8 +799,10 @@ static int machine__process_ksymbol_register(struct machine *machine,
 		}
 		if (event->ksymbol.ksym_type == PERF_RECORD_KSYMBOL_TYPE_OOL) {
 			dso__set_binary_type(dso, DSO_BINARY_TYPE__OOL);
-			dso__data_set_file_size(dso, DSO_BINARY_TYPE__OOL,
-						event->ksymbol.len);
+			err = dso__data_set_file_size(dso, DSO_BINARY_TYPE__OOL,
+						      event->ksymbol.len);
+			if (err)
+				goto out;
 			dso__set_loaded(dso);
 		} else if (event->ksymbol.ksym_type == PERF_RECORD_KSYMBOL_TYPE_BPF &&
 			   is_bpf_image(event->ksymbol.name)) {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

