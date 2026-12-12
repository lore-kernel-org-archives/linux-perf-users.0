Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052670;
	b=d7yEWqtgmL3brmUBmU3V7sUlOHPLGzhUa07sNiBCycN8kua7acFtsGOeWQQwcq19gAQS
	 r/cBsfC4XynSW1mm/4KxehaELZj4msp+nnWfTnjCoRHAE7P8y1S1tGP7Vpr7BklNEW4gk
	 9I+TqqeV0NhmitGO7uDV3WhMwiF8eRnYMVMI1AjSTTQPQYKrE2p7ZGfFlAQ05OHW/veYB
	 pmoH+2X9HMBxWHOlB0aJ8IjOCf+2wU2GEkMyhpCJgaLRB8K0ZiLFDEtoGFd/aEvxOsAIa
	 I09uMNNkHR8fLX0at1l+PHXfDTU3RSEoyV6MvrPuukyAJv2I50O+pI3tHOBdFJCz62g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3rPbFkfNXCg1kqLIuDew6GeYSFzJlCfWnsPrYBNgkVE=;
	b=Ya0ZnvqFI8pJqNzHW9Ei+Qju4B9LQEiG4+BKFAxBxVTfiQde2+VpKDOhxOLs8+DSkU/0
	 gvz1knaKalRKroYarjqs6XO8JEMF2VFrkgeZAusy8SJF5AuqCU58RQwxJY7XWRVj+uoTM
	 ikTu66tlesiIzZCYZk61iykf3dX46kt9aKtqUxiZ1niWMxCrvLkH6V5PvUf/csVBdyXXB
	 NR5h2RMpcQ8NgMrPqeeuk6g8qh27N/tPvG1ArXYMlEF0OYJcKAsPQUBUSGazf70j7B2Me
	 IBW/taRjxiR6uARAgeRHVmnNGUHzRzU4TJhk3ruyphwykx3FNPK5NQPVPBlEe6QQiuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcTHIrH8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109F460A6F77;
	Sat, 12 Dec 2026 05:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcTHIrH8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56CCE1F01576;
	Sat, 12 Dec 2026 05:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052669;
	bh=3rPbFkfNXCg1kqLIuDew6GeYSFzJlCfWnsPrYBNgkVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dcTHIrH8xbrI/mECAzt4IL+V9w6MDJwP24rODdC6rIGcvaH7VPoX6sDvf9k8TmR92
	 GCCrYSgc4SMenbtPFG0Q2kRZNPXD/sC+t6dYr1+WngIbpIWAA5Vg7qnX5CrgXmokDp
	 9bf0B44zxoCSR2XMocc+/YaoSqLzjuJZRAMcr/9hv1pNcRRL6aWrOFGflyBJLup3fm
	 QPuVJMMdUPh08fNM+VW2UV7tPqAsXCtTDEv/iCkLTy8L4ENMyVmJs+/UitxZ6+zNpk
	 QRPQGwZAbwJ2j+ZLBBDEf0AFCPp82OBlJ5un+vJTdirpi3i72PiOEAij/v97aMMiBD
	 3vKyZVi1+bbaQ==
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
Subject: [PATCH v3 22/26] perf dso: Add locked variants of dso__data_size() and dso__data_read_offset()
Date: Fri, 11 Dec 2026 21:17:31 -0800
Message-ID: <20261212051736.195902-23-namhyung@kernel.org>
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

With dso__lock(dso) ordered before dso__data_open_lock, callers that
already hold dso__lock(dso) can use the DSO data cache directly as long
as opening does not try to re-acquire dso__lock(dso).

Add try_to_open_dso_locked() (keeping filename resolution, EMFILE
retries, and open inside a single mount namespace enter/exit cycle),
thread a try_open callback through the internal DSO data size and cache
I/O helpers, and expose dso__data_size_locked() and
dso__data_read_offset_locked() for callers holding dso__lock(dso) (such
as dso__load_symbol_names()).

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 146 ++++++++++++++++++++++++++++++++++--------
 tools/perf/util/dso.h |   7 ++
 2 files changed, 128 insertions(+), 25 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 3a66dd20ddaebdce..1bfe604b6d0d2660 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1062,6 +1062,47 @@ static int register_open_fd(struct dso *dso, struct dso_data_entry *entry, int f
 	return set_open_status(dso, entry, fd);
 }
 
+typedef int (*try_open_fn)(struct dso *dso, struct machine *machine,
+			   struct dso_data_entry *entry);
+
+static int try_to_open_dso_locked(struct dso *dso, struct machine *machine,
+				  struct dso_data_entry *entry)
+	__must_hold(dso__lock(dso))
+	__must_hold(&dso__data_open_lock)
+{
+	struct nscookie nsc;
+	bool nsenter = dso_binary_type__needs_ns(entry->type);
+	bool decomp = false;
+	char *name;
+	int fd;
+
+	if (entry->fd >= 0)
+		return 0;
+
+	if (nsenter)
+		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
+	errno = 0;
+	name = dso__get_filename(dso, machine ? machine->root_dir : "",
+				 &decomp, entry->type);
+	if (name) {
+		do {
+			fd = do_open_once(name);
+			if (fd != -EMFILE || !dso__data_open_cnt)
+				break;
+			close_first_dso(NULL);
+		} while (1);
+	} else {
+		fd = errno ? -errno : -ENOENT;
+	}
+	dso__put_filename(dso, name, decomp);
+	if (nsenter)
+		nsinfo__mountns_exit(&nsc);
+
+	if (fd >= 0)
+		return register_open_fd(dso, entry, fd);
+	return set_open_status(dso, entry, fd);
+}
+
 static int try_to_open_dso(struct dso *dso, struct machine *machine,
 			   struct dso_data_entry *entry)
 	__must_hold(&dso__data_open_lock)
@@ -1388,7 +1429,8 @@ static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
 }
 
 static ssize_t file_read(struct dso *dso, struct machine *machine,
-			 struct dso_data_entry *entry, u64 offset, char *data)
+			 struct dso_data_entry *entry, u64 offset, char *data,
+			 try_open_fn try_open)
 {
 	ssize_t ret;
 
@@ -1398,7 +1440,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	ret = try_to_open_dso(dso, machine, entry);
+	ret = try_open(dso, machine, entry);
 	if (ret < 0)
 		goto out;
 
@@ -1411,7 +1453,8 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 static struct dso_cache *dso_cache__populate(struct dso *dso,
 					     struct machine *machine,
 					     struct dso_data_entry *entry,
-					     u64 offset, ssize_t *ret)
+					     u64 offset, ssize_t *ret,
+					     try_open_fn try_open)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
 	struct dso_cache *cache;
@@ -1430,7 +1473,8 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 	if (entry->type == DSO_BINARY_TYPE__OOL)
 		*ret = DSO__DATA_CACHE_SIZE;
 	else
-		*ret = file_read(dso, machine, entry, cache_offset, cache->data);
+		*ret = file_read(dso, machine, entry, cache_offset, cache->data,
+				 try_open);
 
 	if (*ret <= 0) {
 		free(cache);
@@ -1454,21 +1498,24 @@ static struct dso_cache *dso_cache__find(struct dso *dso,
 					 struct machine *machine,
 					 struct dso_data_entry *entry,
 					 u64 offset,
-					 ssize_t *ret)
+					 ssize_t *ret,
+					 try_open_fn try_open)
 {
 	struct dso_cache *cache = __dso_cache__find(dso, entry, offset);
 
-	return cache ? cache : dso_cache__populate(dso, machine, entry, offset, ret);
+	return cache ? cache : dso_cache__populate(dso, machine, entry, offset,
+						   ret, try_open);
 }
 
 static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
 			    struct dso_data_entry *entry, u64 offset,
-			    u8 *data, ssize_t size, bool out)
+			    u8 *data, ssize_t size, bool out,
+			    try_open_fn try_open)
 {
 	struct dso_cache *cache;
 	ssize_t ret = 0;
 
-	cache = dso_cache__find(dso, machine, entry, offset, &ret);
+	cache = dso_cache__find(dso, machine, entry, offset, &ret, try_open);
 	if (!cache)
 		return ret;
 
@@ -1482,7 +1529,8 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
  */
 static ssize_t cached_io(struct dso *dso, struct machine *machine,
 			 struct dso_data_entry *entry, u64 offset,
-			 u8 *data, ssize_t size, bool out)
+			 u8 *data, ssize_t size, bool out,
+			 try_open_fn try_open)
 {
 	ssize_t r = 0;
 	u8 *p = data;
@@ -1490,7 +1538,8 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	do {
 		ssize_t ret;
 
-		ret = dso_cache_io(dso, machine, entry, offset, p, size, out);
+		ret = dso_cache_io(dso, machine, entry, offset, p, size, out,
+				   try_open);
 		if (ret < 0)
 			return ret;
 
@@ -1512,7 +1561,8 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 
 static int file_size(struct dso *dso, struct machine *machine,
 		     enum dso_binary_type type,
-		     struct dso_data_entry **entry_out, u64 *size_out)
+		     struct dso_data_entry **entry_out, u64 *size_out,
+		     try_open_fn try_open)
 {
 	int ret = 0;
 	struct stat st;
@@ -1548,7 +1598,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	ret = try_to_open_dso(dso, machine, entry);
+	ret = try_open(dso, machine, entry);
 	if (ret < 0)
 		goto out;
 
@@ -1574,7 +1624,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 static int __dso__data_file_size(struct dso *dso, struct machine *machine,
 				 enum dso_binary_type type,
 				 struct dso_data_entry **entry_out,
-				 u64 *size_out)
+				 u64 *size_out, try_open_fn try_open)
 {
 	struct dso_data_entry *entry;
 	u64 size = 0;
@@ -1601,7 +1651,7 @@ static int __dso__data_file_size(struct dso *dso, struct machine *machine,
 	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
 		return bpf_size(dso, type, entry_out, size_out);
 #endif
-	return file_size(dso, machine, type, entry_out, size_out);
+	return file_size(dso, machine, type, entry_out, size_out, try_open);
 }
 
 void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
@@ -1629,23 +1679,49 @@ off_t dso__data_size(struct dso *dso, struct machine *machine,
 		     enum dso_binary_type type)
 {
 	struct dso_data_entry *entry;
-	u64 size;
+	u64 size = 0;
 
-	if (__dso__data_file_size(dso, machine, type, &entry, &size))
+	if (__dso__data_file_size(dso, machine, type, &entry, &size,
+				  try_to_open_dso))
 		return -1;
 
 	/* For now just estimate dso data size is close to file size */
 	return size;
 }
 
+/**
+ * dso__data_size_locked - Return dso data size with dso__lock() held
+ * @dso: dso object
+ * @machine: machine object
+ * @type: binary type of DSO data file
+ *
+ * Same as dso__data_size(), for callers already holding dso__lock(@dso).
+ *
+ * Return: dso data size
+ */
+off_t dso__data_size_locked(struct dso *dso, struct machine *machine,
+			    enum dso_binary_type type)
+	__must_hold(dso__lock(dso))
+{
+	struct dso_data_entry *entry;
+	u64 size = 0;
+
+	if (__dso__data_file_size(dso, machine, type, &entry, &size,
+				  try_to_open_dso_locked))
+		return -1;
+
+	return size;
+}
+
 static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 				      enum dso_binary_type type, u64 offset,
-				      u8 *data, ssize_t size, bool out)
+				      u8 *data, ssize_t size, bool out,
+				      try_open_fn try_open)
 {
-	struct dso_data_entry *entry;
-	u64 fsize;
+	struct dso_data_entry *entry = NULL;
+	u64 fsize = 0;
 
-	if (__dso__data_file_size(dso, machine, type, &entry, &fsize))
+	if (__dso__data_file_size(dso, machine, type, &entry, &fsize, try_open))
 		return -1;
 
 	/* Check the offset sanity. */
@@ -1655,7 +1731,7 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 	if (offset + size < offset)
 		return -1;
 
-	return cached_io(dso, machine, entry, offset, data, size, out);
+	return cached_io(dso, machine, entry, offset, data, size, out, try_open);
 }
 
 /**
@@ -1674,8 +1750,28 @@ ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      enum dso_binary_type type,
 			      u64 offset, u8 *data, ssize_t size)
 {
-	return data_read_write_offset(dso, machine, type,
-				      offset, data, size, true);
+	return data_read_write_offset(dso, machine, type, offset, data, size,
+				      true, try_to_open_dso);
+}
+
+/**
+ * dso__data_read_offset_locked - Read data from dso file offset with dso__lock() held
+ * @dso: dso object
+ * @machine: machine object
+ * @type: binary type of DSO data file
+ * @offset: file offset
+ * @data: buffer to store data
+ * @size: size of the @data buffer
+ *
+ * Same as dso__data_read_offset(), for callers already holding dso__lock(@dso).
+ */
+ssize_t dso__data_read_offset_locked(struct dso *dso, struct machine *machine,
+				     enum dso_binary_type type,
+				     u64 offset, u8 *data, ssize_t size)
+	__must_hold(dso__lock(dso))
+{
+	return data_read_write_offset(dso, machine, type, offset, data, size,
+				      true, try_to_open_dso_locked);
 }
 
 static enum dso_swap_type dso_swap_type__from_elf_data(unsigned char eidata)
@@ -1861,8 +1957,8 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 {
 	u8 *data = (u8 *)data_in; /* cast away const to use same fns for r/w */
 
-	return data_read_write_offset(dso, machine, type,
-				      offset, data, size, false);
+	return data_read_write_offset(dso, machine, type, offset, data, size,
+				      false, try_to_open_dso);
 }
 
 /**
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 12680071a49d25a7..5ef212eb039a561a 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -948,9 +948,16 @@ void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
 off_t dso__data_size(struct dso *dso, struct machine *machine,
 		     enum dso_binary_type type);
+off_t dso__data_size_locked(struct dso *dso, struct machine *machine,
+			    enum dso_binary_type type)
+	__must_hold(dso__lock(dso));
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      enum dso_binary_type type,
 			      u64 offset, u8 *data, ssize_t size);
+ssize_t dso__data_read_offset_locked(struct dso *dso, struct machine *machine,
+				     enum dso_binary_type type,
+				     u64 offset, u8 *data, ssize_t size)
+	__must_hold(dso__lock(dso));
 uint16_t dso__read_e_machine_endian(struct dso *optional_dso, int fd, uint32_t *e_flags,
 				    bool *is_big_endian);
 static inline uint16_t dso__read_e_machine(struct dso *optional_dso, int fd, uint32_t *e_flags)
-- 
2.56.1.987.g2ec0ab4260-goog

