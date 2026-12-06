Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597256;
	b=C6Ofxy7+U6UDBH7py3b92DUFzHBphwxkW4Rmq7g9iQkDPfKWu/CshMX5lc24sHN74Tlh
	 GBiBoIj6+f/xYmziC8OEwLIBCg+huTfHp4EsuupJYHed+7SKUHAWOhHTmUrNrNyEfV5nG
	 Ig59PgDlXv/cjuxVrc8Ql80kCnw66UD9IrjEqaizXKHpM6Yt/DdZym7IH70kq+srGH59D
	 AATBmfum6l5wYXHz5KCxA91hrh+pvC658hjVauRI9q4IMwY6DOeVFXGONtnW4+EZ3fRWL
	 1beGJnfUt/NyZGD5zmktXfVlP6X7X9gaSIIXZfW/yqNyeZEnOH5fq/A2XtATW5aX3GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pS+OC8yxtAc4cqrIpLITP2AnbKdDfyCNe7eKwUQ0xVg=;
	b=ZqeUORjuqXeecVbt+z+U8IFXBwr0r8OgtX7rl1hIikV9Cs/G3ypnYCaIWx+Np2Ufyoze
	 Lzt9LZqplYE5o9g/FmH/+wlqFSnM0Zav37IXxV9MdkOFzauxOOUipvNRA3ZCacYhcE+2F
	 5edpbMOi3KMIsvVQEdlb4ZEYR+ltzJAJnNDTFN+JyfAgi/LLpV45OnHGURmaGWg32ceXm
	 kklSbYOPGwmMpWXzlimzAi8j+NPvIA1PG7SnbFNy2w3cbkjNo+xfjCF3jpPhmltbwL/LD
	 kjlwmcWmfF3MYvjPB8PcpJUYhi7u4pT5Ct/OYXdwJ3nYFHXhcnsGu7PCfpHcNcxd/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDIQgYcO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906CA60A2609;
	Sun,  6 Dec 2026 22:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDIQgYcO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 165F21F00A12;
	Sun,  6 Dec 2026 22:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597256;
	bh=pS+OC8yxtAc4cqrIpLITP2AnbKdDfyCNe7eKwUQ0xVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gDIQgYcOPnkwMo2gEG3J29+HM/Y4/HFlD+AHNRs9pZA+gY3Vbg2jEBxfGpRgPlB2k
	 6WKDuUK8r0RNCp2dUn7ly46sdFIm2YgPe3ANrO9vy/1fqavC7kRprfYCVnO4P11yV4
	 bKvYoU0p58yP+OnOLzHMgN9vHfBRzMnEsumCAgg7nwR4ZeIxVuBHKdbS4mf8/fWRgs
	 GICJO1cQX9r6PkY/TwER8VGYYboYWu8SN68mLpd2hq8vdbyhjz26wIZdFxDbhBn7hK
	 7ZHT1jTcE/qYsJNlzAfQkXmYP0iSR9qO2kFBWagrShoSOTXQDSuFasXuDU2PYg61lR
	 8JsVjg9YmKOsQ==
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
Subject: [PATCH v1 07/21] perf dso: Pass binary type to internal dso data helpers
Date: Sun,  6 Dec 2026 14:47:17 -0800
Message-ID: <20261206224731.3306351-8-namhyung@kernel.org>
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

Pass enum dso_binary_type to __open_dso(), open_dso(),
try_to_open_dso(), and the internal file/cache helpers instead of
assuming dso__binary_type(dso).

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 82 ++++++++++++++++++++++++++-----------------
 1 file changed, 49 insertions(+), 33 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index ec23ad09fa38be06..ab82d8e26e9df433 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -686,7 +686,8 @@ void dso__put_filename(struct dso *dso __maybe_unused, char *filename, bool deco
 	free(filename);
 }
 
-static int __open_dso(struct dso *dso, struct machine *machine)
+static int __open_dso(struct dso *dso, struct machine *machine,
+		      enum dso_binary_type type)
 	__must_hold(&dso__data_open_lock)
 {
 	int fd = -EINVAL;
@@ -696,7 +697,7 @@ static int __open_dso(struct dso *dso, struct machine *machine)
 	mutex_lock(dso__lock(dso));
 
 	name = dso__get_filename(dso, machine ? machine->root_dir : "", &decomp,
-				 dso__binary_type(dso));
+				 type);
 	if (name) {
 		fd = do_open(name);
 	} else {
@@ -713,25 +714,28 @@ static int __open_dso(struct dso *dso, struct machine *machine)
 static void check_data_close(void);
 
 /**
- * dso_close - Open DSO data file
+ * open_dso - Open DSO data file
  * @dso: dso object
+ * @machine: machine object
+ * @type: binary type of DSO data file
  *
  * Open @dso's data file descriptor and updates
  * list/count of open DSO objects.
  */
-static int open_dso(struct dso *dso, struct machine *machine)
+static int open_dso(struct dso *dso, struct machine *machine,
+		    enum dso_binary_type type)
 	__must_hold(&dso__data_open_lock)
 {
 	int fd;
 	struct nscookie nsc;
-	bool nsenter = dso_binary_type__needs_ns(dso__binary_type(dso));
+	bool nsenter = dso_binary_type__needs_ns(type);
 
 	if (nsenter) {
 		mutex_lock(dso__lock(dso));
 		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
 		mutex_unlock(dso__lock(dso));
 	}
-	fd = __open_dso(dso, machine);
+	fd = __open_dso(dso, machine, type);
 	if (nsenter)
 		nsinfo__mountns_exit(&nsc);
 
@@ -984,7 +988,8 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
 	return ret;
 }
 
-static void try_to_open_dso(struct dso *dso, struct machine *machine)
+static void try_to_open_dso(struct dso *dso, struct machine *machine,
+			    enum dso_binary_type type)
 	__must_hold(&dso__data_open_lock)
 {
 	struct dso_data *dso_data = dso__data(dso);
@@ -992,8 +997,7 @@ static void try_to_open_dso(struct dso *dso, struct machine *machine)
 	if (dso_data->fd >= 0)
 		return;
 
-	__dso__find_binary_type(dso);
-	dso_data->fd = open_dso(dso, machine);
+	dso_data->fd = open_dso(dso, machine, type);
 
 	if (dso_data->fd >= 0)
 		dso_data->status = DSO_DATA_STATUS_OK;
@@ -1023,13 +1027,17 @@ bool dso__data_is_open(struct dso *dso, enum dso_binary_type type __maybe_unused
  */
 bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 {
+	enum dso_binary_type type;
+
 	*fd = -1;
 	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
 		return false;
 
+	type = dso__find_binary_type(dso);
+
 	mutex_lock(&dso__data_open_lock);
 
-	try_to_open_dso(dso, machine);
+	try_to_open_dso(dso, machine, type);
 
 	*fd = dso__data(dso)->fd;
 	if (*fd >= 0)
@@ -1214,7 +1222,7 @@ static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
 }
 
 static ssize_t file_read(struct dso *dso, struct machine *machine,
-			 u64 offset, char *data)
+			 enum dso_binary_type type, u64 offset, char *data)
 {
 	ssize_t ret;
 
@@ -1224,7 +1232,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	 * dso__data(dso)->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine);
+	try_to_open_dso(dso, machine, type);
 
 	if (dso__data(dso)->fd < 0) {
 		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
@@ -1240,6 +1248,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 
 static struct dso_cache *dso_cache__populate(struct dso *dso,
 					     struct machine *machine,
+					     enum dso_binary_type type,
 					     u64 offset, ssize_t *ret)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
@@ -1252,14 +1261,14 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 		return NULL;
 	}
 #ifdef HAVE_LIBBPF_SUPPORT
-	if (dso__binary_type(dso) == DSO_BINARY_TYPE__BPF_PROG_INFO)
+	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
 		*ret = bpf_read(dso, cache_offset, cache->data);
 	else
 #endif
-	if (dso__binary_type(dso) == DSO_BINARY_TYPE__OOL)
+	if (type == DSO_BINARY_TYPE__OOL)
 		*ret = DSO__DATA_CACHE_SIZE;
 	else
-		*ret = file_read(dso, machine, cache_offset, cache->data);
+		*ret = file_read(dso, machine, type, cache_offset, cache->data);
 
 	if (*ret <= 0) {
 		free(cache);
@@ -1281,21 +1290,23 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 
 static struct dso_cache *dso_cache__find(struct dso *dso,
 					 struct machine *machine,
+					 enum dso_binary_type type,
 					 u64 offset,
 					 ssize_t *ret)
 {
 	struct dso_cache *cache = __dso_cache__find(dso, offset);
 
-	return cache ? cache : dso_cache__populate(dso, machine, offset, ret);
+	return cache ? cache : dso_cache__populate(dso, machine, type, offset, ret);
 }
 
 static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
-			    u64 offset, u8 *data, ssize_t size, bool out)
+			    enum dso_binary_type type, u64 offset,
+			    u8 *data, ssize_t size, bool out)
 {
 	struct dso_cache *cache;
 	ssize_t ret = 0;
 
-	cache = dso_cache__find(dso, machine, offset, &ret);
+	cache = dso_cache__find(dso, machine, type, offset, &ret);
 	if (!cache)
 		return ret;
 
@@ -1308,7 +1319,8 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
  * by cached data. Writes update the cache only, not the backing file.
  */
 static ssize_t cached_io(struct dso *dso, struct machine *machine,
-			 u64 offset, u8 *data, ssize_t size, bool out)
+			 enum dso_binary_type type, u64 offset,
+			 u8 *data, ssize_t size, bool out)
 {
 	ssize_t r = 0;
 	u8 *p = data;
@@ -1316,7 +1328,7 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	do {
 		ssize_t ret;
 
-		ret = dso_cache_io(dso, machine, offset, p, size, out);
+		ret = dso_cache_io(dso, machine, type, offset, p, size, out);
 		if (ret < 0)
 			return ret;
 
@@ -1336,7 +1348,8 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	return r;
 }
 
-static int file_size(struct dso *dso, struct machine *machine)
+static int file_size(struct dso *dso, struct machine *machine,
+		     enum dso_binary_type type)
 {
 	int ret = 0;
 	struct stat st;
@@ -1347,7 +1360,7 @@ static int file_size(struct dso *dso, struct machine *machine)
 	 * dso__data(dso)->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine);
+	try_to_open_dso(dso, machine, type);
 
 	if (dso__data(dso)->fd < 0) {
 		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
@@ -1368,7 +1381,8 @@ static int file_size(struct dso *dso, struct machine *machine)
 	return ret;
 }
 
-static int dso__data_file_size(struct dso *dso, struct machine *machine)
+static int __dso__data_file_size(struct dso *dso, struct machine *machine,
+				 enum dso_binary_type type)
 {
 	if (dso__data(dso)->file_size)
 		return 0;
@@ -1376,10 +1390,10 @@ static int dso__data_file_size(struct dso *dso, struct machine *machine)
 	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
 		return -1;
 #ifdef HAVE_LIBBPF_SUPPORT
-	if (dso__binary_type(dso) == DSO_BINARY_TYPE__BPF_PROG_INFO)
+	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
 		return bpf_size(dso);
 #endif
-	return file_size(dso, machine);
+	return file_size(dso, machine, type);
 }
 
 void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type __maybe_unused,
@@ -1397,7 +1411,7 @@ void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type __maybe_
  */
 off_t dso__data_size(struct dso *dso, struct machine *machine)
 {
-	if (dso__data_file_size(dso, machine))
+	if (__dso__data_file_size(dso, machine, dso__find_binary_type(dso)))
 		return -1;
 
 	/* For now just estimate dso data size is close to file size */
@@ -1405,10 +1419,10 @@ off_t dso__data_size(struct dso *dso, struct machine *machine)
 }
 
 static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
-				      u64 offset, u8 *data, ssize_t size,
-				      bool out)
+				      enum dso_binary_type type, u64 offset,
+				      u8 *data, ssize_t size, bool out)
 {
-	if (dso__data_file_size(dso, machine))
+	if (__dso__data_file_size(dso, machine, type))
 		return -1;
 
 	/* Check the offset sanity. */
@@ -1418,7 +1432,7 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 	if (offset + size < offset)
 		return -1;
 
-	return cached_io(dso, machine, offset, data, size, out);
+	return cached_io(dso, machine, type, offset, data, size, out);
 }
 
 /**
@@ -1438,7 +1452,8 @@ ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
 		return -1;
 
-	return data_read_write_offset(dso, machine, offset, data, size, true);
+	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
+				      offset, data, size, true);
 }
 
 static enum dso_swap_type dso_swap_type__from_elf_data(unsigned char eidata)
@@ -1581,7 +1596,7 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
 	 * dso__data(dso)->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine);
+	try_to_open_dso(dso, machine, dbt);
 	fd = dso__data(dso)->fd;
 	if (fd >= 0)
 		e_machine = dso__read_e_machine_endian(dso, fd, e_flags, is_big_endian);
@@ -1629,7 +1644,8 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
 		return -1;
 
-	return data_read_write_offset(dso, machine, offset, data, size, false);
+	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
+				      offset, data, size, false);
 }
 
 /**
-- 
2.56.1.987.g2ec0ab4260-goog

