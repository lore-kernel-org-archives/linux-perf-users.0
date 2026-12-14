Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206681;
	b=ZIIYZGXVSHJxr08hA4gzEAOJubJg6wZC0u695QckgdTvv2WYkIamQ1AZeBhJs7qi7zlF
	 Gm8aoRDPSWMw29pvnhoB7tRl6ytHP2/ulxhvwwLZkdemtw2HXNZs+ZrR8SnXaWgFa/NKr
	 JegnCF0o4dDd9hN0UamWFfCQOVanIgvVLQFBaU9Shem8JRk07XCYhpE3oHh9wk0DCcjmO
	 UnCHNa9zMaahaGO3A2n88NM2DmVezM2iLLdSDgxhqNMCfGqD/PoVOU6pUXYRVQnI+4Zgl
	 b8+Vmp+FBp7CnZ6QhsaumnpVkpVRVcdFiayHOGw2iBSWh+ANq8GpM1wlSA/tfOfaPxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206681;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=35e5qnQfEAcSY2zADxoC4RUc+IbqlKXWP8Tqia4OYyU=;
	b=VwBoEGEfPKRwEZgsBNGpeHYS6ET3XzsKLonS9rbslj8Z9TPUsexA60IPC//DgiSfLqUo
	 DFU8lI+rjYHcLa42R2udrI7qsSeXHh/Ugo1nrmIIpLwzLgjxeSKwXl9SlsznD0VFCkFng
	 NYdX9CS0wmPY8du2hEBtn6eeYfhsr56g28eqM3KI0c8xBFvweF6+mHkTupNgkkydrq8cC
	 YC53UlG46IPIZDzDk8zQPxVEJPgQsMAM+u4PFv9RY93pqgHMEnrTjMQtCNo9BJuV3nEV6
	 hHtZLvU7BxD7gIcqxZAV/Dj+8V6Q9L1MQPh7RLSRrcY/cYX1Oh0zY0IfUNi9OLjSumg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIxFT3Zu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FE1606A6A8;
	Mon, 14 Dec 2026 00:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIxFT3Zu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3D71F00936;
	Mon, 14 Dec 2026 00:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206681;
	bh=35e5qnQfEAcSY2zADxoC4RUc+IbqlKXWP8Tqia4OYyU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GIxFT3ZusQ+uhboxOkVK/rukvo2AADTnZgF4nfRfbldByBOVhMsEBaPAgSJ0P1uPg
	 ZFO6EuqAhUNR0stKKoY8ImBMBbGLEJz1LKSVrz0ItwLPsyQfiTAWOSTHTusbD8wIah
	 lYrQ0O7FTOW77WjtsJrjrJuKNhMhSL90jLOnPWG7JfBwsn6Hi9Xt/Q/l+AsFtljDUZ
	 7DEH03RSf6hChRGqOO0WiCjJGxoTe8nMjGCVoLjzVeQb32v4ZwVyRYVSdHkdP4G72O
	 z/EyJhZzPiyIfzkULagLh1+JNZ4RkC+VkcVgebgjy4M6TStweJ4O218aeVOdIl9Kw/
	 07eEZkE1MLVnw==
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
Subject: [PATCH v4 11/26] perf dso: Maintain separate fd and cache per binary type
Date: Sun, 13 Dec 2026 16:04:05 -0800
Message-ID: <20261214000421.407395-12-namhyung@kernel.org>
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

Move the per-file state (fd, cache rb-tree, status, and file_size) from
struct dso_data into a list of struct dso_data_entry keyed by enum
dso_binary_type, protected by dso_data->lock (rw_semaphore).  This
allows a single DSO to maintain separate file descriptors and data
caches for different binary types (e.g., runtime binary vs
debuginfo/symtab) without 64-bit atomics or dso__lock(dso) contention.

When closing a DSO due to hitting the open file descriptor limit or on
dso__data_close(), close older open file descriptors for that DSO (or
other entries while keeping the newly opened descriptor in open_dso())
and update dso__data_open_cnt accordingly.

Return -ENOMEM from dso__data_set_file_size() if entry allocation
fails and propagate it in machine__process_ksymbol_register().  Add a
read fast path in data_read_write_offset() to check the entry, file
size, and cached pages under a single down_read() instead of acquiring
dso_data->lock twice per cache hit.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c     | 535 +++++++++++++++++++++++++++-----------
 tools/perf/util/dso.h     |   7 +-
 tools/perf/util/machine.c |   6 +-
 3 files changed, 396 insertions(+), 152 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index d3b2061f6e76d3d4..44a569f224639e1a 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -523,6 +523,15 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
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
@@ -533,21 +542,64 @@ static long dso__data_open_cnt __guarded_by(&dso__data_open_lock);
 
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
 }
 
-static void close_first_dso(void);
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
+	entry->status = DSO_DATA_STATUS_UNKNOWN;
+	list_add_tail(&entry->node, &dso__data(dso)->entries);
+	up_write(&dso__data(dso)->lock);
+
+	return entry;
+}
+
+static void close_first_dso(struct dso_data_entry *keep);
 
 static int do_open(char *name) __must_hold(&dso__data_open_lock)
 {
@@ -563,7 +615,7 @@ static int do_open(char *name) __must_hold(&dso__data_open_lock)
 		if (!dso__data_open_cnt || err != EMFILE)
 			break;
 
-		close_first_dso();
+		close_first_dso(NULL);
 	} while (1);
 
 	return -1;
@@ -715,54 +767,79 @@ static int __open_dso(struct dso *dso, struct machine *machine,
 	return fd;
 }
 
-static void check_data_close(void);
+static void check_data_close(struct dso_data_entry *keep);
 
 /**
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
+		entry->fd = fd;
 		dso__list_add(dso);
 		/*
-		 * Check if we crossed the allowed number
-		 * of opened DSOs and close one if needed.
+		 * Check if we crossed the allowed number of opened DSOs
+		 * and close older entries if needed, without evicting the
+		 * descriptor just opened.
 		 */
-		check_data_close();
+		check_data_close(entry);
+		return entry->fd;
 	}
 
 	return fd;
 }
 
-static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__data_open_lock)
+static void close_entry_fd(struct dso_data_entry *entry) __must_hold(&dso__data_open_lock)
+{
+	if (entry->fd >= 0) {
+		close(entry->fd);
+		entry->fd = -1;
+		entry->file_size = 0;
+		WARN_ONCE(dso__data_open_cnt <= 0,
+			  "DSO data fd counter out of bounds.");
+		dso__data_open_cnt--;
+	}
+}
+
+static void close_data_fd(struct dso_data *dso_data,
+			  struct dso_data_entry *keep) __must_hold(&dso__data_open_lock)
 {
-	if (dso_data->fd >= 0) {
-		close(dso_data->fd);
-		dso_data->fd = -1;
-		dso_data->file_size = 0;
-		dso__list_del(dso_data);
+	struct dso_data_entry *entry;
+	bool has_open = false;
+
+	down_write(&dso_data->lock);
+	list_for_each_entry(entry, &dso_data->entries, node) {
+		if (entry == keep && entry->fd >= 0) {
+			has_open = true;
+			continue;
+		}
+		close_entry_fd(entry);
 	}
+	up_write(&dso_data->lock);
+
+	if (!has_open)
+		list_del_init(&dso_data->open_entry);
 }
 
 /**
@@ -774,15 +851,19 @@ static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__data_open
  */
 static void close_dso(struct dso *dso) __must_hold(&dso__data_open_lock)
 {
-	close_data_fd(dso__data(dso));
+	close_data_fd(dso__data(dso), NULL);
 }
 
-static void close_first_dso(void) __must_hold(&dso__data_open_lock)
+static void close_first_dso(struct dso_data_entry *keep)
+	__must_hold(&dso__data_open_lock)
 {
 	struct dso_data *dso_data;
 
+	if (list_empty(&dso__data_open))
+		return;
+
 	dso_data = list_first_entry(&dso__data_open, struct dso_data, open_entry);
-	close_data_fd(dso_data);
+	close_data_fd(dso_data, keep);
 }
 
 static rlim_t get_fd_limit(void)
@@ -833,12 +914,13 @@ static bool may_cache_fd(void) __must_hold(&dso__data_open_lock)
  * for opened dso file descriptors. The limit is half
  * of the RLIMIT_NOFILE files opened.
 */
-static void check_data_close(void) __must_hold(&dso__data_open_lock)
+static void check_data_close(struct dso_data_entry *keep)
+	__must_hold(&dso__data_open_lock)
 {
 	bool cache_fd = may_cache_fd();
 
 	if (!cache_fd)
-		close_first_dso();
+		close_first_dso(keep);
 }
 
 /**
@@ -966,7 +1048,7 @@ static int __dso__find_binary_type(struct dso *dso)
 
 	if (ret == -1 && retry++ < FIND_MAX_RETRY) {
 		if (dso__data_open_cnt) {
-			close_first_dso();
+			close_first_dso(NULL);
 			goto again;
 		}
 	}
@@ -999,64 +1081,101 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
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
+	fd = open_dso(dso, machine, entry);
+	status = fd >= 0 ? DSO_DATA_STATUS_OK : DSO_DATA_STATUS_ERROR;
 
-	if (dso_data->fd >= 0)
-		dso_data->status = DSO_DATA_STATUS_OK;
-	else
-		dso_data->status = DSO_DATA_STATUS_ERROR;
+	down_write(&dso__data(dso)->lock);
+	entry->status = status;
+	up_write(&dso__data(dso)->lock);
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
+enum dso_data_status dso__data_status(struct dso *dso,
+				      enum dso_binary_type type)
 {
-	enum dso_binary_type type;
+	struct dso_data_entry *entry;
+	enum dso_data_status status = DSO_DATA_STATUS_UNKNOWN;
+
+	down_read(&dso__data(dso)->lock);
+	entry = dso_data__find_entry(dso, type);
+	if (entry)
+		status = entry->status;
+	up_read(&dso__data(dso)->lock);
+
+	return status;
+}
+
+static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
+			       enum dso_binary_type type, int *fd)
+	__cond_acquires(true, &dso__data_open_lock)
+{
+	struct dso_data_entry *entry;
+	enum dso_data_status status;
 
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
+	down_read(&dso__data(dso)->lock);
+	status = entry->status;
+	up_read(&dso__data(dso)->lock);
+	if (status == DSO_DATA_STATUS_ERROR)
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
@@ -1074,14 +1193,9 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by)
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
@@ -1091,13 +1205,17 @@ static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
 
 	node = perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_prog->id);
 	if (!node || !node->info_linear) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		down_write(&dso__data(dso)->lock);
+		entry->status = DSO_DATA_STATUS_ERROR;
+		up_write(&dso__data(dso)->lock);
 		return -1;
 	}
 
 	/* jited_prog_insns is only valid if bpil_offs_to_addr() converted it */
 	if (!(node->info_linear->arrays & (1UL << PERF_BPIL_JITED_INSNS))) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		down_write(&dso__data(dso)->lock);
+		entry->status = DSO_DATA_STATUS_ERROR;
+		up_write(&dso__data(dso)->lock);
 		return -1;
 	}
 
@@ -1112,30 +1230,39 @@ static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
 	return size;
 }
 
-static int bpf_size(struct dso *dso)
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
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		down_write(&dso__data(dso)->lock);
+		entry->status = DSO_DATA_STATUS_ERROR;
+		up_write(&dso__data(dso)->lock);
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
 
@@ -1144,17 +1271,29 @@ dso_cache__free(struct dso *dso)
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
+static struct dso_cache *
+__dso_cache__find_locked(struct dso_data_entry *entry, u64 offset)
 {
-	const struct rb_root *root = &dso__data(dso)->cache;
+	const struct rb_root *root = &entry->cache;
 	struct rb_node * const *p = &root->rb_node;
 	const struct rb_node *parent = NULL;
 	struct dso_cache *cache;
 
-	down_read(&dso__data(dso)->lock);
 	while (*p != NULL) {
 		u64 end;
 
@@ -1167,18 +1306,28 @@ static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
 		else if (offset >= end)
 			p = &(*p)->rb_right;
 		else
-			goto out;
+			return cache;
 	}
-	cache = NULL;
-out:
+	return NULL;
+}
+
+static struct dso_cache *__dso_cache__find(struct dso *dso,
+					   struct dso_data_entry *entry,
+					   u64 offset)
+{
+	struct dso_cache *cache;
+
+	down_read(&dso__data(dso)->lock);
+	cache = __dso_cache__find_locked(entry, offset);
 	up_read(&dso__data(dso)->lock);
 	return cache;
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
@@ -1236,25 +1385,27 @@ static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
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
+		down_write(&dso__data(dso)->lock);
+		entry->status = DSO_DATA_STATUS_ERROR;
+		up_write(&dso__data(dso)->lock);
+		ret = entry->fd;
 		goto out;
 	}
 
-	ret = pread(dso__data(dso)->fd, data, DSO__DATA_CACHE_SIZE, offset);
+	ret = pread(entry->fd, data, DSO__DATA_CACHE_SIZE, offset);
 out:
 	mutex_unlock(&dso__data_open_lock);
 	return ret;
@@ -1262,7 +1413,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 
 static struct dso_cache *dso_cache__populate(struct dso *dso,
 					     struct machine *machine,
-					     enum dso_binary_type type,
+					     struct dso_data_entry *entry,
 					     u64 offset, ssize_t *ret)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
@@ -1275,14 +1426,14 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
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
@@ -1292,7 +1443,7 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 	cache->offset = cache_offset;
 	cache->size   = *ret;
 
-	old = dso_cache__insert(dso, cache);
+	old = dso_cache__insert(dso, entry, cache);
 	if (old) {
 		/* we lose the race */
 		free(cache);
@@ -1304,23 +1455,23 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 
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
 
@@ -1333,7 +1484,7 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
  * by cached data. Writes update the cache only, not the backing file.
  */
 static ssize_t cached_io(struct dso *dso, struct machine *machine,
-			 enum dso_binary_type type, u64 offset,
+			 struct dso_data_entry *entry, u64 offset,
 			 u8 *data, ssize_t size, bool out)
 {
 	ssize_t r = 0;
@@ -1342,7 +1493,7 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	do {
 		ssize_t ret;
 
-		ret = dso_cache_io(dso, machine, type, offset, p, size, out);
+		ret = dso_cache_io(dso, machine, entry, offset, p, size, out);
 		if (ret < 0)
 			return ret;
 
@@ -1363,32 +1514,66 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 }
 
 static int file_size(struct dso *dso, struct machine *machine,
-		     enum dso_binary_type type)
+		     enum dso_binary_type type,
+		     struct dso_data_entry **entry_out, u64 *size_out)
 {
 	int ret = 0;
 	struct stat st;
+	struct dso_data_entry *entry;
+	enum dso_data_status status;
+	u64 size;
 
 	mutex_lock(&dso__data_open_lock);
 
+	entry = dso_data__get_entry(dso, type);
+	if (!entry) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	down_read(&dso__data(dso)->lock);
+	status = entry->status;
+	size = entry->file_size;
+	up_read(&dso__data(dso)->lock);
+
+	if (status == DSO_DATA_STATUS_ERROR) {
+		ret = -1;
+		goto out;
+	}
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
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
-		ret = dso__data(dso)->fd;
+	if (entry->fd < 0) {
+		down_write(&dso__data(dso)->lock);
+		entry->status = DSO_DATA_STATUS_ERROR;
+		up_write(&dso__data(dso)->lock);
+		ret = entry->fd;
 		goto out;
 	}
 
-	if (fstat(dso__data(dso)->fd, &st) < 0) {
+	if (fstat(entry->fd, &st) < 0) {
 		ret = -errno;
 		pr_err("dso cache fstat failed: %m\n");
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		down_write(&dso__data(dso)->lock);
+		entry->status = DSO_DATA_STATUS_ERROR;
+		up_write(&dso__data(dso)->lock);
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
@@ -1396,24 +1581,51 @@ static int file_size(struct dso *dso, struct machine *machine,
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
+	enum dso_data_status status = DSO_DATA_STATUS_UNKNOWN;
+
+	down_read(&dso__data(dso)->lock);
+	entry = dso_data__find_entry(dso, type);
+	if (entry) {
+		size = entry->file_size;
+		status = entry->status;
+	}
+	up_read(&dso__data(dso)->lock);
 
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
+	if (status == DSO_DATA_STATUS_ERROR)
 		return -1;
+
+	if (entry && size) {
+		*entry_out = entry;
+		*size_out = size;
+		return 0;
+	}
+
 #ifdef HAVE_LIBBPF_SUPPORT
 	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
-		return bpf_size(dso);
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
@@ -1425,28 +1637,76 @@ void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type __maybe_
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
+	if (out && size) {
+		struct dso_cache *cache;
+		ssize_t r = 0, ret;
+
+		down_read(&dso__data(dso)->lock);
+		entry = dso_data__find_entry(dso, type);
+		if (entry && entry->status != DSO_DATA_STATUS_ERROR &&
+		    entry->file_size) {
+			if (offset > entry->file_size || offset + size < offset) {
+				up_read(&dso__data(dso)->lock);
+				return -1;
+			}
+			while (size) {
+				cache = __dso_cache__find_locked(entry, offset);
+				if (!cache)
+					break;
+				ret = dso_cache__memcpy(cache, offset, data,
+							size, true);
+				if (!ret) {
+					up_read(&dso__data(dso)->lock);
+					return r;
+				}
+				if (WARN_ON_ONCE(ret > size)) {
+					up_read(&dso__data(dso)->lock);
+					return -1;
+				}
+				r += ret;
+				data += ret;
+				offset += ret;
+				size -= ret;
+			}
+			up_read(&dso__data(dso)->lock);
+			if (!size)
+				return r;
+			ret = cached_io(dso, machine, entry, offset, data, size,
+					true);
+			return ret < 0 ? ret : r + ret;
+		}
+		up_read(&dso__data(dso)->lock);
+	}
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
@@ -1463,9 +1723,6 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size)
 {
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return -1;
-
 	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
 				      offset, data, size, true);
 }
@@ -1604,20 +1861,13 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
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
 
@@ -1655,9 +1905,6 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 {
 	u8 *data = (u8 *)data_in; /* cast away const to use same fns for r/w */
 
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return -1;
-
 	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
 				      offset, data, size, false);
 }
@@ -1944,10 +2191,8 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		refcount_set(&dso->refcnt, 1);
 		data = &dso->data;
 		init_rwsem(&data->lock);
-		data->cache = RB_ROOT;
-		data->fd = -1;
-		data->status = DSO_DATA_STATUS_UNKNOWN;
 		INIT_LIST_HEAD(&data->open_entry);
+		INIT_LIST_HEAD(&data->entries);
 	}
 	return res;
 }
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 562f0e849463a641..a812914f4855c769 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -305,12 +305,9 @@ struct dso_cache {
 
 struct dso_data {
 	struct rw_semaphore lock;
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
@@ -945,7 +942,7 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 
-void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
+int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
 off_t dso__data_size(struct dso *dso, struct machine *machine);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size);
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 969f7f64f37d9b61..954dff2659f7c0a2 100644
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
2.56.1.987.g2ec0ab4260-goog

