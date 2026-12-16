Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400845;
	b=XJolPlPsSUVLx4/YshctE9IYi600uWGYLIHygmSK+o3d3A8eM5sVY1kOgCWbN9l/SHSC
	 taRXAU+Kw+ubFYA07VHbNd+YYjXUN+GCExzG+Bku/wt35Y8oP6ZIy5McOHLGCDh0nnfoD
	 8cZHgg86rRKT70Ui/KkBuxocJdlH0WCwak86tFWhiwoN3JBqDEDtMHd5xOy/h/0kq8yLb
	 jT0ygeJnF6Dq2y4C+rS0tXHEEokuZHAv/HPOw5KsdMTyjNcqNxTRE3oSnWcZhiOVIvvz9
	 /6Kh1TGWGIBq1wYu6XPqwRzTXElt8W4b/3gXSude0Up2XZXOdPigWjE9Iq3MAEZNzLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ldkFPvlohFmf5Aug3HnzXPiK3bc2mnbqyy80Q9FnDZQ=;
	b=SiGSm2KL2wZE2m8HElUVr6FVJmQ4REhuSgNTQRsFTY4AkRZOe24cyaUSvPxMfSzM7DQP
	 ru8gUOZci4naAUmC6pvjjcZxHmERW8eIsSKrxgbLQk+J4Zau1ezt1GlnNAT8bN61Qna8I
	 PG+EF4qJ0xoAbFLdEPnXtPYyJu9ZI7Q72FI7GAgo0zhKwjid3EIiV1OxrLZcTDajDgls3
	 7fKzs7tBCICTmF/yVtbX2EQBnOYKBky0k3Cf78LkgykZm/YAvUYDVUDXhrDIbmU/GaIIM
	 YqR9Q2hP4VUWHYQqe9ZbbVlIHoIQLz4b7O/OnWN8REYNDmVpE+jokgyCa7hSM7K4Jgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCKhkuQx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63F060A6F46;
	Wed, 16 Dec 2026 06:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCKhkuQx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECDC61F01567;
	Wed, 16 Dec 2026 06:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400845;
	bh=ldkFPvlohFmf5Aug3HnzXPiK3bc2mnbqyy80Q9FnDZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cCKhkuQx2nhdo7SH1JHLy48uCB2w3P6hybiECkBjOrotQBze1pkm29OzC/C7j9Xt2
	 7ZzjRq/bfCzDLogPMF5JKGia1p/N563E9rBdilLUqdvAPjKxLPFfR+OrnZ2m+VXWVs
	 2b67a+XS1Evhz51qkNvN4XxhODCynRaVfbGKajqeoU/dtVEd2t4MsNY7O1x/hAc+rH
	 jebwBUYe7qDfoc0W+pH1oTAlQ/rvyZxA5IYyKjwMR8u43Yq1sCdceNfLRWlPvQhzTH
	 A+64rUgUT1JzIJpELuO6wR6EVf5PYjD1FJ9/WtgSgDX7g/GK1pdvfhT0tMQfL9rbDr
	 vHP7LDwoAjwcQ==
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
Subject: [PATCH v5 24/29] perf dso: Add locked variants of dso__data_size() and dso__data_read_offset()
Date: Tue, 15 Dec 2026 22:00:25 -0800
Message-ID: <20261216060030.1035826-25-namhyung@kernel.org>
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

With dso__lock(dso) ordered before dso__data_open_lock, callers that
already hold dso__lock(dso) can use the DSO data cache directly via
try_to_open_dso_locked().

Thread a try_open callback through the internal DSO data size and cache
I/O helpers, and expose dso__data_size_locked() and
dso__data_read_offset_locked() for callers holding dso__lock(dso) (such
as dso__load_symbol_names()).

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 110 ++++++++++++++++++++++++++++++++----------
 tools/perf/util/dso.h |   7 +++
 2 files changed, 91 insertions(+), 26 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index f3e9edd27987e074..5725093d2d3c1d91 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1048,6 +1048,9 @@ static int register_open_fd(struct dso *dso, struct dso_data_entry *entry, int f
 	return set_open_status(dso, entry, fd);
 }
 
+typedef int (*try_open_fn)(struct dso *dso, struct machine *machine,
+			   struct dso_data_entry *entry);
+
 static int try_to_open_dso_locked(struct dso *dso, struct machine *machine,
 				  struct dso_data_entry *entry)
 	__must_hold(dso__lock(dso))
@@ -1396,7 +1399,8 @@ static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
 }
 
 static ssize_t file_read(struct dso *dso, struct machine *machine,
-			 struct dso_data_entry *entry, u64 offset, char *data)
+			 struct dso_data_entry *entry, u64 offset, char *data,
+			 try_open_fn try_open)
 {
 	ssize_t ret;
 
@@ -1406,7 +1410,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	ret = try_to_open_dso(dso, machine, entry);
+	ret = try_open(dso, machine, entry);
 	if (ret < 0)
 		goto out;
 
@@ -1419,7 +1423,8 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 static struct dso_cache *dso_cache__populate(struct dso *dso,
 					     struct machine *machine,
 					     struct dso_data_entry *entry,
-					     u64 offset, ssize_t *ret)
+					     u64 offset, ssize_t *ret,
+					     try_open_fn try_open)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
 	struct dso_cache *cache;
@@ -1438,7 +1443,8 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 	if (entry->type == DSO_BINARY_TYPE__OOL)
 		*ret = DSO__DATA_CACHE_SIZE;
 	else
-		*ret = file_read(dso, machine, entry, cache_offset, cache->data);
+		*ret = file_read(dso, machine, entry, cache_offset, cache->data,
+				 try_open);
 
 	if (*ret <= 0) {
 		free(cache);
@@ -1462,21 +1468,24 @@ static struct dso_cache *dso_cache__find(struct dso *dso,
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
 
@@ -1490,7 +1499,8 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
  */
 static ssize_t cached_io(struct dso *dso, struct machine *machine,
 			 struct dso_data_entry *entry, u64 offset,
-			 u8 *data, ssize_t size, bool out)
+			 u8 *data, ssize_t size, bool out,
+			 try_open_fn try_open)
 {
 	ssize_t r = 0;
 	u8 *p = data;
@@ -1498,7 +1508,8 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	do {
 		ssize_t ret;
 
-		ret = dso_cache_io(dso, machine, entry, offset, p, size, out);
+		ret = dso_cache_io(dso, machine, entry, offset, p, size, out,
+				   try_open);
 		if (ret < 0)
 			return ret;
 
@@ -1520,7 +1531,8 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 
 static int file_size(struct dso *dso, struct machine *machine,
 		     enum dso_binary_type type,
-		     struct dso_data_entry **entry_out, u64 *size_out)
+		     struct dso_data_entry **entry_out, u64 *size_out,
+		     try_open_fn try_open)
 {
 	int ret = 0;
 	struct stat st;
@@ -1554,7 +1566,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	ret = try_to_open_dso(dso, machine, entry);
+	ret = try_open(dso, machine, entry);
 	if (ret < 0)
 		goto out;
 
@@ -1578,7 +1590,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 static int __dso__data_file_size(struct dso *dso, struct machine *machine,
 				 enum dso_binary_type type,
 				 struct dso_data_entry **entry_out,
-				 u64 *size_out)
+				 u64 *size_out, try_open_fn try_open)
 {
 	struct dso_data_entry *entry;
 	u64 size = 0;
@@ -1602,7 +1614,7 @@ static int __dso__data_file_size(struct dso *dso, struct machine *machine,
 	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
 		return bpf_size(dso, type, entry_out, size_out);
 #endif
-	return file_size(dso, machine, type, entry_out, size_out);
+	return file_size(dso, machine, type, entry_out, size_out, try_open);
 }
 
 int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
@@ -1632,21 +1644,47 @@ off_t dso__data_size(struct dso *dso, struct machine *machine,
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
 
 	if (size < 0)
 		return -1;
@@ -1688,13 +1726,13 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 			if (!size)
 				return r;
 			ret = cached_io(dso, machine, entry, offset, data, size,
-					true);
+					true, try_open);
 			return ret < 0 ? ret : r + ret;
 		}
 		up_read(&dso__data(dso)->lock);
 	}
 
-	if (__dso__data_file_size(dso, machine, type, &entry, &fsize))
+	if (__dso__data_file_size(dso, machine, type, &entry, &fsize, try_open))
 		return -1;
 
 	/* Check the offset sanity. */
@@ -1704,7 +1742,7 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 	if (offset + size < offset)
 		return -1;
 
-	return cached_io(dso, machine, entry, offset, data, size, out);
+	return cached_io(dso, machine, entry, offset, data, size, out, try_open);
 }
 
 /**
@@ -1723,8 +1761,28 @@ ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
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
@@ -1910,8 +1968,8 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 {
 	u8 *data = (u8 *)data_in; /* cast away const to use same fns for r/w */
 
-	return data_read_write_offset(dso, machine, type,
-				      offset, data, size, false);
+	return data_read_write_offset(dso, machine, type, offset, data, size,
+				      false, try_to_open_dso);
 }
 
 /**
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 5fc9f2759e706bb5..01c7265d25d63774 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -951,9 +951,16 @@ void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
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
2.98.0.rc1.278.g4ba0cf19fe-goog

