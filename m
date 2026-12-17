Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549437;
	b=0KxXIEfrsFiHrtWnb33V+z8UDZRr0B2/dmDdW9mOlCRWBvlvWHE0LeXXu0urpn9OIRxq
	 BKKlTnupPFZSgaSs2wUx7HKpnxcrGlnR+TApMSGyamujIyEXRPcRkX6nGpEeRumxpHuwa
	 rnhaxMv/EAbwSi9zrKt5SgCJRHqRV2gZk72UxvW8bvse1ZNSkD/MumEzgrVXuYTN+sB9y
	 ZT7/I6lVeorb+YtZXxjgCtSxTzJ72vm13tq7kaFLwfegtfAFl7oH/Mk7NA46LE9HLA4Uc
	 5SjropIje7paANzprsuGfLspaTivoE3u9ee/ltYwNwf8JAuausrYQPt1MXhosWpxOTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549437;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iyGo/QOvnMoOBV80MdrojqbfTJWAtPHkcU3SGuYnNkk=;
	b=cv3x0c4vSST92YhRTAhdTeU/qLYpmqt0wMOLK0Tnu/jhbWsDtGCGhXWhzv3jcT5Tx14a
	 RcAect6fr7SzlsOkzrMko2W8o9UVeOPlqKIo9Ni52t5bjGwJS8HpKbcFXbBjM9xWRMyf7
	 Yyj2zOps8b60ETAzPidPOtKjpiGf8lFeAddXquDbn414kilBsJaowysITYPNfhe88Ey5u
	 hzJhlDU2P8D4c//WaZkws6xquCWcLy8qZFTNy3gcdC0bhuORfLncTMlqNGhWG9NiZJHPU
	 SgqroTLZpjLt5FONG5rn/SUQnFOEfVt3sO2+X224bYbZ96bnU1vXL6nXQv+HFXYAIDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHrfGp76;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFDC60A2621;
	Thu, 17 Dec 2026 23:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHrfGp76
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 603821F00AF3;
	Thu, 17 Dec 2026 23:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549436;
	bh=iyGo/QOvnMoOBV80MdrojqbfTJWAtPHkcU3SGuYnNkk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GHrfGp76rHqbEiFaYUrNp/9obvQbbnpkzuNgZlNiuCAquEPoJ0I6Zr1UuslS7hhTF
	 4sfzGGFP14Ji/xniKSrPpijhU8NraVGIFv45l1SxmB65yW+EYqzqgeOmhQ5ulUVoOZ
	 4XISnhs379hZY58lWanPaayG2fnt5LfiIzmqya76iD19udqURBQdRYWs5H0H5VNARs
	 1DuQuOWKDUAhVMZfrj1AWKiWcx21txg2MFnu8cqDr1088bp1FaoRpvfk47FdWpD5kd
	 ltMP4fLfKFUvfQfhcMpaOFIbFFltU4KCxHFdgKCN7bdYgj0GYRHKjCL81HACk0uIuk
	 q4Dr4CM/mUinw==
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
Subject: [PATCH v8 14/19] perf dso: Add locked variants of dso__data_size() and dso__data_read_offset()
Date: Thu, 17 Dec 2026 15:16:58 -0800
Message-ID: <20261217231703.1736290-15-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261217231703.1736290-1-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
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

Also add dso__data_pread_locked() to read through the same cached file
descriptor without populating the DSO data cache, for large one-time
reads such as bulk symbol name loading.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 162 +++++++++++++++++++++++++++++++++++-------
 tools/perf/util/dso.h |  11 +++
 2 files changed, 147 insertions(+), 26 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 3f385ad6b6caf4d2..8e47930fea39ec69 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1106,6 +1106,9 @@ static int register_open_fd(struct dso *dso, struct dso_data_entry *entry, int f
 	return set_open_status(dso, entry, fd);
 }
 
+typedef int (*try_open_fn)(struct dso *dso, struct machine *machine,
+			   struct dso_data_entry *entry);
+
 static int try_to_open_dso_locked(struct dso *dso, struct machine *machine,
 				  struct dso_data_entry *entry)
 	__must_hold(dso__lock(dso))
@@ -1459,7 +1462,8 @@ static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
 }
 
 static ssize_t file_read(struct dso *dso, struct machine *machine,
-			 struct dso_data_entry *entry, u64 offset, char *data)
+			 struct dso_data_entry *entry, u64 offset, char *data,
+			 try_open_fn try_open)
 {
 	ssize_t ret;
 
@@ -1469,7 +1473,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	ret = try_to_open_dso(dso, machine, entry);
+	ret = try_open(dso, machine, entry);
 	if (ret < 0)
 		goto out;
 
@@ -1482,7 +1486,8 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 static struct dso_cache *dso_cache__populate(struct dso *dso,
 					     struct machine *machine,
 					     struct dso_data_entry *entry,
-					     u64 offset, ssize_t *ret)
+					     u64 offset, ssize_t *ret,
+					     try_open_fn try_open)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
 	struct dso_cache *cache;
@@ -1501,7 +1506,8 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 	if (entry->type == DSO_BINARY_TYPE__OOL)
 		*ret = DSO__DATA_CACHE_SIZE;
 	else
-		*ret = file_read(dso, machine, entry, cache_offset, cache->data);
+		*ret = file_read(dso, machine, entry, cache_offset, cache->data,
+				 try_open);
 
 	if (*ret <= 0) {
 		free(cache);
@@ -1525,21 +1531,24 @@ static struct dso_cache *dso_cache__find(struct dso *dso,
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
 
@@ -1553,7 +1562,8 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
  */
 static ssize_t cached_io(struct dso *dso, struct machine *machine,
 			 struct dso_data_entry *entry, u64 offset,
-			 u8 *data, ssize_t size, bool out)
+			 u8 *data, ssize_t size, bool out,
+			 try_open_fn try_open)
 {
 	ssize_t r = 0;
 	u8 *p = data;
@@ -1561,7 +1571,8 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	do {
 		ssize_t ret;
 
-		ret = dso_cache_io(dso, machine, entry, offset, p, size, out);
+		ret = dso_cache_io(dso, machine, entry, offset, p, size, out,
+				   try_open);
 		/* Keep the data already copied from earlier pages. */
 		if (ret < 0)
 			return r ? r : ret;
@@ -1584,7 +1595,8 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 
 static int file_size(struct dso *dso, struct machine *machine,
 		     enum dso_binary_type type,
-		     struct dso_data_entry **entry_out, u64 *size_out)
+		     struct dso_data_entry **entry_out, u64 *size_out,
+		     try_open_fn try_open)
 {
 	int ret = 0;
 	struct stat st;
@@ -1618,7 +1630,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 	 * entry->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	ret = try_to_open_dso(dso, machine, entry);
+	ret = try_open(dso, machine, entry);
 	if (ret < 0)
 		goto out;
 
@@ -1642,7 +1654,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 static int __dso__data_file_size(struct dso *dso, struct machine *machine,
 				 enum dso_binary_type type,
 				 struct dso_data_entry **entry_out,
-				 u64 *size_out)
+				 u64 *size_out, try_open_fn try_open)
 {
 	struct dso_data_entry *entry;
 	u64 size = 0;
@@ -1667,7 +1679,7 @@ static int __dso__data_file_size(struct dso *dso, struct machine *machine,
 	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
 		return bpf_size(dso, type, entry_out, size_out);
 #endif
-	return file_size(dso, machine, type, entry_out, size_out);
+	return file_size(dso, machine, type, entry_out, size_out, try_open);
 }
 
 int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
@@ -1697,21 +1709,47 @@ off_t dso__data_size(struct dso *dso, struct machine *machine,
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
@@ -1757,7 +1795,7 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 			if (!size)
 				return r;
 			ret = cached_io(dso, machine, entry, offset, data, size,
-					true);
+					true, try_open);
 			/* Keep the cached data if a later page fails. */
 			if (ret < 0)
 				return r ? r : ret;
@@ -1766,7 +1804,7 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 		up_read(&dso__data(dso)->lock);
 	}
 
-	if (__dso__data_file_size(dso, machine, type, &entry, &fsize))
+	if (__dso__data_file_size(dso, machine, type, &entry, &fsize, try_open))
 		return -1;
 
 	/* Check the offset sanity. */
@@ -1778,7 +1816,7 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 	if (!size)
 		return 0;
 
-	return cached_io(dso, machine, entry, offset, data, size, out);
+	return cached_io(dso, machine, entry, offset, data, size, out, try_open);
 }
 
 /**
@@ -1797,8 +1835,80 @@ ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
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
+}
+
+/**
+ * dso__data_pread_locked - Read from cached dso fd without filling data cache
+ * @dso: dso object
+ * @machine: machine object
+ * @type: binary type of DSO data file
+ * @offset: file offset
+ * @data: buffer to store data
+ * @size: size of the @data buffer
+ *
+ * Open or reuse the cached file descriptor for @type while holding
+ * dso__lock(@dso) and read directly with pread() without populating the DSO
+ * data cache.  Intended for large one-time reads such as bulk symbol loading.
+ */
+ssize_t dso__data_pread_locked(struct dso *dso, struct machine *machine,
+			       enum dso_binary_type type,
+			       u64 offset, u8 *data, ssize_t size)
+	__must_hold(dso__lock(dso))
+{
+	struct dso_data_entry *entry;
+	ssize_t ret;
+
+	if (size <= 0)
+		return size < 0 ? -1 : 0;
+
+	if (type == DSO_BINARY_TYPE__NOT_FOUND ||
+	    dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
+		return -1;
+
+	mutex_lock(&dso__data_open_lock);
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
+	ret = try_to_open_dso_locked(dso, machine, entry);
+	if (ret < 0)
+		goto out;
+
+	ret = pread(entry->fd, data, size, offset);
+	if (ret < 0)
+		ret = -errno;
+out:
+	mutex_unlock(&dso__data_open_lock);
+	return ret;
 }
 
 static enum dso_swap_type dso_swap_type__from_elf_data(unsigned char eidata)
@@ -1984,8 +2094,8 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 {
 	u8 *data = (u8 *)data_in; /* cast away const to use same fns for r/w */
 
-	return data_read_write_offset(dso, machine, type,
-				      offset, data, size, false);
+	return data_read_write_offset(dso, machine, type, offset, data, size,
+				      false, try_to_open_dso);
 }
 
 /**
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 6bf88afcac34a4ae..0cd17bab84799736 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -966,9 +966,20 @@ void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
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
+ssize_t dso__data_pread_locked(struct dso *dso, struct machine *machine,
+			       enum dso_binary_type type,
+			       u64 offset, u8 *data, ssize_t size)
+	__must_hold(dso__lock(dso));
 uint16_t dso__read_e_machine_endian(struct dso *optional_dso, int fd, uint32_t *e_flags,
 				    bool *is_big_endian);
 static inline uint16_t dso__read_e_machine(struct dso *optional_dso, int fd, uint32_t *e_flags)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

