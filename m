Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443508;
	b=3S/972O/1g2iBx/WPDU5WhNoheFKYd19MVRWoAxD60Ix+icaTZZiG714rejzcnnPLvi4
	 3SA2lV07RuuBJu53/nSUZsSWiUpmcXtysgwRdvaiSeXb1no2czpX0mPSTLm81G7kwLziw
	 BLY6Ycx/1KZfhlzwggV/QqV7kWKd2ZcErsKGU2rixG/HH/swXX+PLcdBCnGET44BBL3Gc
	 luvqp2N7l4mEwTr6p1TkjiQMCxLckFiWiMNKbENoxuUcFx1G7oCUsKwK9ocJe+Jwd9OYn
	 mk7In/JFVcXpC2a80UFFKOwSmkT/em3OfhmVHkjpb1gucZAC8BqppRpQ3HvT4IHk5zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bj2Yv5tPbHxUPQZBXmp6fokfT1dLRukJJs2lO5bxXUo=;
	b=MrORAi7C2L/wzenGFM429ST7/zjH3DyiLG5ZZGZf0Nct2VuupVmQYPOhCX2BNZTJzbEX
	 Fl7A6KZplLNH6DUlHo6hQPqV5I+hHJrSz++LOpDUVIdCzabiCbanyoaRK57cny94rHWHR
	 dcKcowEnGo6hIUwXz+dneBPOJMPiyBFIimMJ2OqlHQBZNxSobRbQXHhE0o3Cps/xlUY9X
	 Mqg9TNA0RlXX89OLETI8IeHViMI0HYG6GVg9LgfpLdJy2WJdowLOIfXc+Ynk3ZVCipDLO
	 G6aDIXdSYe+mrBWWNied9sZzM1ixulZy2IvU4pVcf6kv2Xxtb0FD1HC2QL9zoZmV+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxsAErGN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F3860A2608;
	Wed, 16 Dec 2026 17:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxsAErGN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D204C1F01807;
	Wed, 16 Dec 2026 17:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443508;
	bh=bj2Yv5tPbHxUPQZBXmp6fokfT1dLRukJJs2lO5bxXUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OxsAErGNdW//97YejzcR31ClsipcAtFs8O2QRcIKiZvRhFjqKKiUqPpdI1fcTQRiN
	 wB9+gcNMXu+UKWX/M47ZVNMV6xd2QHus2PGE/Cej2GiavCNICWaLycyIcLmQwT7Hqo
	 079btbYOx4W63WGDkKVf+ylkZ2I7MyzO0JVkfQYjLwN0AWXTEk0xFDF5Wiemq2R+RG
	 2sIV9g77wICGvu8tes1x9X4M8xFbwxlKPwgJQLyNLDtYj5opxz9Tw08hlqSVt6+mIl
	 QSTw/nuJKMxao/yVOFJ783YGUKAoOc3MLsUH9rmOYBNB1yCkjKYsXJHMMNlziYLl0O
	 B5WudsCe5oHOw==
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
Subject: [PATCH v6 10/29] perf dso: Pass binary type to internal dso data helpers
Date: Wed, 16 Dec 2026 09:51:21 -0800
Message-ID: <20261216175141.1175133-11-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216175141.1175133-1-namhyung@kernel.org>
References: <20261216175141.1175133-1-namhyung@kernel.org>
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
assuming dso__binary_type(dso).  Remove __dso__find_binary_type() from
try_to_open_dso() and resolve the binary type at the outer entry points
(dso__data_get_fd(), dso__data_size(), dso__data_read_offset(), and
dso__data_write_cache_offs()) in preparation for per-binary-type DSO
data caches.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 82 ++++++++++++++++++++++++++-----------------
 1 file changed, 49 insertions(+), 33 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 0d8ef26a5135b2ab..47a8182ce26268fa 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -692,7 +692,8 @@ void dso__put_filename(struct dso *dso __maybe_unused, char *filename, bool deco
 	free(filename);
 }
 
-static int __open_dso(struct dso *dso, struct machine *machine)
+static int __open_dso(struct dso *dso, struct machine *machine,
+		      enum dso_binary_type type)
 	__must_hold(&dso__data_open_lock)
 {
 	int fd = -EINVAL;
@@ -702,7 +703,7 @@ static int __open_dso(struct dso *dso, struct machine *machine)
 	mutex_lock(dso__lock(dso));
 
 	name = dso__get_filename(dso, machine ? machine->root_dir : "", &decomp,
-				 dso__binary_type(dso));
+				 type);
 	if (name) {
 		fd = do_open(name);
 	} else {
@@ -719,25 +720,28 @@ static int __open_dso(struct dso *dso, struct machine *machine)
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
 
@@ -996,7 +1000,8 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
 	return ret;
 }
 
-static void try_to_open_dso(struct dso *dso, struct machine *machine)
+static void try_to_open_dso(struct dso *dso, struct machine *machine,
+			    enum dso_binary_type type)
 	__must_hold(&dso__data_open_lock)
 {
 	struct dso_data *dso_data = dso__data(dso);
@@ -1004,8 +1009,7 @@ static void try_to_open_dso(struct dso *dso, struct machine *machine)
 	if (dso_data->fd >= 0)
 		return;
 
-	__dso__find_binary_type(dso);
-	dso_data->fd = open_dso(dso, machine);
+	dso_data->fd = open_dso(dso, machine, type);
 
 	if (dso_data->fd >= 0)
 		dso_data->status = DSO_DATA_STATUS_OK;
@@ -1035,13 +1039,17 @@ bool dso__data_is_open(struct dso *dso, enum dso_binary_type type __maybe_unused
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
@@ -1230,7 +1238,7 @@ static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
 }
 
 static ssize_t file_read(struct dso *dso, struct machine *machine,
-			 u64 offset, char *data)
+			 enum dso_binary_type type, u64 offset, char *data)
 {
 	ssize_t ret;
 
@@ -1240,7 +1248,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	 * dso__data(dso)->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine);
+	try_to_open_dso(dso, machine, type);
 
 	if (dso__data(dso)->fd < 0) {
 		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
@@ -1256,6 +1264,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 
 static struct dso_cache *dso_cache__populate(struct dso *dso,
 					     struct machine *machine,
+					     enum dso_binary_type type,
 					     u64 offset, ssize_t *ret)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
@@ -1268,14 +1277,14 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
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
@@ -1297,21 +1306,23 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 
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
 
@@ -1324,7 +1335,8 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
  * by cached data. Writes update the cache only, not the backing file.
  */
 static ssize_t cached_io(struct dso *dso, struct machine *machine,
-			 u64 offset, u8 *data, ssize_t size, bool out)
+			 enum dso_binary_type type, u64 offset,
+			 u8 *data, ssize_t size, bool out)
 {
 	ssize_t r = 0;
 	u8 *p = data;
@@ -1332,7 +1344,7 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	do {
 		ssize_t ret;
 
-		ret = dso_cache_io(dso, machine, offset, p, size, out);
+		ret = dso_cache_io(dso, machine, type, offset, p, size, out);
 		if (ret < 0)
 			return ret;
 
@@ -1352,7 +1364,8 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	return r;
 }
 
-static int file_size(struct dso *dso, struct machine *machine)
+static int file_size(struct dso *dso, struct machine *machine,
+		     enum dso_binary_type type)
 {
 	int ret = 0;
 	struct stat st;
@@ -1363,7 +1376,7 @@ static int file_size(struct dso *dso, struct machine *machine)
 	 * dso__data(dso)->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine);
+	try_to_open_dso(dso, machine, type);
 
 	if (dso__data(dso)->fd < 0) {
 		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
@@ -1384,7 +1397,8 @@ static int file_size(struct dso *dso, struct machine *machine)
 	return ret;
 }
 
-static int dso__data_file_size(struct dso *dso, struct machine *machine)
+static int __dso__data_file_size(struct dso *dso, struct machine *machine,
+				 enum dso_binary_type type)
 {
 	if (dso__data(dso)->file_size)
 		return 0;
@@ -1392,10 +1406,10 @@ static int dso__data_file_size(struct dso *dso, struct machine *machine)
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
@@ -1413,7 +1427,7 @@ void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type __maybe_
  */
 off_t dso__data_size(struct dso *dso, struct machine *machine)
 {
-	if (dso__data_file_size(dso, machine))
+	if (__dso__data_file_size(dso, machine, dso__find_binary_type(dso)))
 		return -1;
 
 	/* For now just estimate dso data size is close to file size */
@@ -1421,10 +1435,10 @@ off_t dso__data_size(struct dso *dso, struct machine *machine)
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
@@ -1434,7 +1448,7 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 	if (offset + size < offset)
 		return -1;
 
-	return cached_io(dso, machine, offset, data, size, out);
+	return cached_io(dso, machine, type, offset, data, size, out);
 }
 
 /**
@@ -1454,7 +1468,8 @@ ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
 		return -1;
 
-	return data_read_write_offset(dso, machine, offset, data, size, true);
+	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
+				      offset, data, size, true);
 }
 
 static enum dso_swap_type dso_swap_type__from_elf_data(unsigned char eidata)
@@ -1597,7 +1612,7 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
 	 * dso__data(dso)->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine);
+	try_to_open_dso(dso, machine, dbt);
 	fd = dso__data(dso)->fd;
 	if (fd >= 0)
 		e_machine = dso__read_e_machine_endian(dso, fd, e_flags, is_big_endian);
@@ -1645,7 +1660,8 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
 		return -1;
 
-	return data_read_write_offset(dso, machine, offset, data, size, false);
+	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
+				      offset, data, size, false);
 }
 
 /**
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

