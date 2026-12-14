Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206695;
	b=j8w4jJY5sjJL62QVkQmoAvgSkwB/HB90v2eU32UADnSHkqkZcKuZrpK6IYfmT8pzvv/E
	 V53uEutOUGQfS16S/V8r6ELQ4ZmQRBIoKegbFFohVMwaKFSdHYy7CqgTK4RlJA8wa8j8A
	 47aQNys3aEMlxODHV14++8cCYInxXTMj7tApKGLxIrHrwxnNJs/IJge5iWlWJvHw4tzhK
	 JgnQv9x209yQhK+4qD3MHUo6Ej84MYBo2uCFxurx9M7yB0V9qz0P4AH4Y/BbSvA4UQVVG
	 0zFADQtQU1zZm1wUwoFFlBYrZepxpoKDVzv2snnJhYDX6tgv92jVZt7fEppV884bw1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206695;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Sm32J77fOt3nTNa1xgM+CBwa7TbMMF3cKBc1TfdtUXI=;
	b=xPy2+Y3p0WMVKMvm2QLrfbhep8ou3bZAjHWM8q7xcOEWAohYRd4KwWMOLCqG2JfWxjer
	 q6I5PmY4ERuqt31oPf0ggkmtMmRPxOGdhvkmwWsx1Pl1Ux3jqPNyqvPUoDSXCikoN8ebn
	 4hdWFYb7ZcwP3pQ34i6uaEFJvUiltVVWAWO8qAaV3Jt8Y31i8FcwInjUxcGxherntd+Zh
	 sbWIPOzLIVMLp4TLpi74NwnktDomU2mxK5ZiiqxoCfsKTZbjd+tEMbbsaj1MYWj2LItkQ
	 AzM3FtLmuXfYLdRdwSVreFUkuxB+qwBOdgXsYbVk+GI4qxghi5MKr4vmYnk7w0q/vig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/Ew44Tf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62AA60A2614;
	Mon, 14 Dec 2026 00:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/Ew44Tf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0CA1F01573;
	Mon, 14 Dec 2026 00:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206695;
	bh=Sm32J77fOt3nTNa1xgM+CBwa7TbMMF3cKBc1TfdtUXI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X/Ew44Tfo0Z/WagpNG3CD1xtFFR8a85p2pRaq0oIhV479z8NAESVG8pSBtjQcW000
	 E0+sUYFuBBUoJWVlRhCQwFtKuXchMEcMvZLAoiB0F10abxKV+1FW/JeYCQXPR2JEVq
	 IGzBUa0eKqz6HjihZVu0dG67JcoCc73P46dY6rYyxzzdy1RRPySdGppAYBqxGAUlx6
	 Snd8XLuG35LjumVPzXdhDcRzqs5dD++q13KKV2EAQA23E7AUhef1vquI+5NBEeEYeQ
	 kBEtuT+VyUlzBnasOQEn931zgZvXDoLIIvCamAqIx4DktLVkQyRaIIH+t0b0E5Nzbk
	 Fg7wHAFm9Dg9A==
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
Subject: [PATCH v4 22/26] perf dso: Add locked variants of dso__data_size() and dso__data_read_offset()
Date: Sun, 13 Dec 2026 16:04:16 -0800
Message-ID: <20261214000421.407395-23-namhyung@kernel.org>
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
index 5eb4e140e8796d99..8afc3269ffd4d849 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1033,6 +1033,9 @@ static int register_open_fd(struct dso *dso, struct dso_data_entry *entry, int f
 	return set_open_status(dso, entry, fd);
 }
 
+typedef int (*try_open_fn)(struct dso *dso, struct machine *machine,
+			   struct dso_data_entry *entry);
+
 static int try_to_open_dso_locked(struct dso *dso, struct machine *machine,
 				  struct dso_data_entry *entry)
 	__must_hold(dso__lock(dso))
@@ -1394,7 +1397,8 @@ static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
 }
 
 static ssize_t file_read(struct dso *dso, struct machine *machine,
-			 struct dso_data_entry *entry, u64 offset, char *data)
+			 struct dso_data_entry *entry, u64 offset, char *data,
+			 try_open_fn try_open)
 {
 	ssize_t ret;
 
@@ -1404,7 +1408,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	ret = try_to_open_dso(dso, machine, entry);
+	ret = try_open(dso, machine, entry);
 	if (ret < 0)
 		goto out;
 
@@ -1417,7 +1421,8 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 static struct dso_cache *dso_cache__populate(struct dso *dso,
 					     struct machine *machine,
 					     struct dso_data_entry *entry,
-					     u64 offset, ssize_t *ret)
+					     u64 offset, ssize_t *ret,
+					     try_open_fn try_open)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
 	struct dso_cache *cache;
@@ -1436,7 +1441,8 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 	if (entry->type == DSO_BINARY_TYPE__OOL)
 		*ret = DSO__DATA_CACHE_SIZE;
 	else
-		*ret = file_read(dso, machine, entry, cache_offset, cache->data);
+		*ret = file_read(dso, machine, entry, cache_offset, cache->data,
+				 try_open);
 
 	if (*ret <= 0) {
 		free(cache);
@@ -1460,21 +1466,24 @@ static struct dso_cache *dso_cache__find(struct dso *dso,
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
 
@@ -1488,7 +1497,8 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
  */
 static ssize_t cached_io(struct dso *dso, struct machine *machine,
 			 struct dso_data_entry *entry, u64 offset,
-			 u8 *data, ssize_t size, bool out)
+			 u8 *data, ssize_t size, bool out,
+			 try_open_fn try_open)
 {
 	ssize_t r = 0;
 	u8 *p = data;
@@ -1496,7 +1506,8 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	do {
 		ssize_t ret;
 
-		ret = dso_cache_io(dso, machine, entry, offset, p, size, out);
+		ret = dso_cache_io(dso, machine, entry, offset, p, size, out,
+				   try_open);
 		if (ret < 0)
 			return ret;
 
@@ -1518,7 +1529,8 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 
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
 
@@ -1580,7 +1592,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 static int __dso__data_file_size(struct dso *dso, struct machine *machine,
 				 enum dso_binary_type type,
 				 struct dso_data_entry **entry_out,
-				 u64 *size_out)
+				 u64 *size_out, try_open_fn try_open)
 {
 	struct dso_data_entry *entry;
 	u64 size = 0;
@@ -1607,7 +1619,7 @@ static int __dso__data_file_size(struct dso *dso, struct machine *machine,
 	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
 		return bpf_size(dso, type, entry_out, size_out);
 #endif
-	return file_size(dso, machine, type, entry_out, size_out);
+	return file_size(dso, machine, type, entry_out, size_out, try_open);
 }
 
 int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
@@ -1637,21 +1649,47 @@ off_t dso__data_size(struct dso *dso, struct machine *machine,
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
 
 	if (out && size) {
 		struct dso_cache *cache;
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
index 549a141e7cc7f5f6..04c79799c600b9d1 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -948,9 +948,16 @@ void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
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
2.56.1.987.g2ec0ab4260-goog

