Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888974;
	b=pq/Rq9pCypXQLjEzCtWKXwgJ0uWpBM0AGK/9F1nu2EcEJ+DjjRgRfue4XuodoDVgTDfI
	 6PXmeeKwueaDqM2HKcIltQPWpk4AQlQPPvAyk4CkFH9VNDPmTmEOWok648EzcbmouiNOz
	 sCkxCRYVCuWJm3RvjpY2KhayYkwiHiDFd+qvsotD8mr8CdRFG/rKOSCadBwj1eP7JigOO
	 UT4cLBXzfWHglFaFqwTBqwT1KYJ397E990NQo2nmA7bzl7RPVU84qgwhCxB+KS5MiE2zS
	 X0mrGs4wRLgAmXpn8V0lh3k7T/uXcpLZipC+MAd+cPsAy6nhdhDNGyVeQl7jYtPoVLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FYXsDKPdRy+dsZtXajC/SPtO6uz2kxDar7sXSWVAgQY=;
	b=siO5Q7fmLCcOT+wXKSixi3qqJl+7HKzqDIhj1mFDv+1BvOglLo2VU5HW1bdUDSo0obR6
	 Tulpv+TKyGP+jtSjIXVDKsHCORZQi1BYIitQ9XbsW6UHDWo6UVvkjXlJaSHr0b8bIq54Q
	 qa86U+g42gQaDCzeAQbwWzW/sOg//wnGNVhajAgEfyk5WADp6w+q/Z5OC9mwgsPFh/LfC
	 hAEBol5jPz20UB2DdiMTPVe1DgYiiOBbwAb3thNDuCETiiYimgBzfiquvP+iNFDopufhU
	 AJeqGLIORFA0v58SVaLS+nqigDEce0Evgw8PwPCenOluTmiYOZWYqvyW4wS9rtmNSlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nW37W1Da;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E03460A261B;
	Thu, 10 Dec 2026 07:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nW37W1Da
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99341F00A04;
	Thu, 10 Dec 2026 07:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888974;
	bh=FYXsDKPdRy+dsZtXajC/SPtO6uz2kxDar7sXSWVAgQY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nW37W1DaVKYBLranwYrAtyhHzZhmr2VDNIIOwMig1mY9umO/5tLkOcPmizCxn7+4H
	 LwNCtQpADe8yg8tpAQIqY6tsvZKXnZK7T9T9NBrNXHryqBSXgojIyHkzGYZtMZN7p5
	 3RqxBuhClyWYQcxBoT/n49h+rQr0JW2nmggMRP22OmnLSptLDNLx1bWMghUUABjVHW
	 +JNOvXCEJFJH9xg09+fWEP/fmF7YolzP3MnoO/Lo1wLwSEybidlFGbKg1VMwJaziFf
	 A/5/amFJ/qd5SAJqOyZuxoAK9oqxaUPNOWe5AbEfEZ4+lUPvfVPQ8+OGfEXoNs9+hV
	 rZCGG8Ihn02Ew==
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
Subject: [PATCH v2 10/26] perf dso: Pass binary type to internal dso data helpers
Date: Wed,  9 Dec 2026 23:49:10 -0800
Message-ID: <20261210074926.84472-11-namhyung@kernel.org>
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

Pass enum dso_binary_type to __open_dso(), open_dso(),
try_to_open_dso(), and the internal file/cache helpers instead of
assuming dso__binary_type(dso).  Remove __dso__find_binary_type() from
try_to_open_dso() and resolve the binary type at the outer entry points
(dso__data_get_fd(), dso__data_size(), dso__data_read_offset(), and
dso__data_write_cache_offs()) in preparation for per-binary-type DSO
data caches.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
---
 tools/perf/util/dso.c | 82 ++++++++++++++++++++++++++-----------------
 1 file changed, 49 insertions(+), 33 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 9b826f199e268322..c067644b7be5bd38 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -688,7 +688,8 @@ void dso__put_filename(struct dso *dso __maybe_unused, char *filename, bool deco
 	free(filename);
 }
 
-static int __open_dso(struct dso *dso, struct machine *machine)
+static int __open_dso(struct dso *dso, struct machine *machine,
+		      enum dso_binary_type type)
 	__must_hold(&dso__data_open_lock)
 {
 	int fd = -EINVAL;
@@ -698,7 +699,7 @@ static int __open_dso(struct dso *dso, struct machine *machine)
 	mutex_lock(dso__lock(dso));
 
 	name = dso__get_filename(dso, machine ? machine->root_dir : "", &decomp,
-				 dso__binary_type(dso));
+				 type);
 	if (name) {
 		fd = do_open(name);
 	} else {
@@ -715,25 +716,28 @@ static int __open_dso(struct dso *dso, struct machine *machine)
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
 
@@ -991,7 +995,8 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
 	return ret;
 }
 
-static void try_to_open_dso(struct dso *dso, struct machine *machine)
+static void try_to_open_dso(struct dso *dso, struct machine *machine,
+			    enum dso_binary_type type)
 	__must_hold(&dso__data_open_lock)
 {
 	struct dso_data *dso_data = dso__data(dso);
@@ -999,8 +1004,7 @@ static void try_to_open_dso(struct dso *dso, struct machine *machine)
 	if (dso_data->fd >= 0)
 		return;
 
-	__dso__find_binary_type(dso);
-	dso_data->fd = open_dso(dso, machine);
+	dso_data->fd = open_dso(dso, machine, type);
 
 	if (dso_data->fd >= 0)
 		dso_data->status = DSO_DATA_STATUS_OK;
@@ -1030,13 +1034,17 @@ bool dso__data_is_open(struct dso *dso, enum dso_binary_type type __maybe_unused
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
@@ -1225,7 +1233,7 @@ static ssize_t dso_cache__memcpy(struct dso_cache *cache, u64 offset, u8 *data,
 }
 
 static ssize_t file_read(struct dso *dso, struct machine *machine,
-			 u64 offset, char *data)
+			 enum dso_binary_type type, u64 offset, char *data)
 {
 	ssize_t ret;
 
@@ -1235,7 +1243,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	 * dso__data(dso)->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine);
+	try_to_open_dso(dso, machine, type);
 
 	if (dso__data(dso)->fd < 0) {
 		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
@@ -1251,6 +1259,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 
 static struct dso_cache *dso_cache__populate(struct dso *dso,
 					     struct machine *machine,
+					     enum dso_binary_type type,
 					     u64 offset, ssize_t *ret)
 {
 	u64 cache_offset = offset & DSO__DATA_CACHE_MASK;
@@ -1263,14 +1272,14 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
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
@@ -1292,21 +1301,23 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 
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
 
@@ -1319,7 +1330,8 @@ static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
  * by cached data. Writes update the cache only, not the backing file.
  */
 static ssize_t cached_io(struct dso *dso, struct machine *machine,
-			 u64 offset, u8 *data, ssize_t size, bool out)
+			 enum dso_binary_type type, u64 offset,
+			 u8 *data, ssize_t size, bool out)
 {
 	ssize_t r = 0;
 	u8 *p = data;
@@ -1327,7 +1339,7 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	do {
 		ssize_t ret;
 
-		ret = dso_cache_io(dso, machine, offset, p, size, out);
+		ret = dso_cache_io(dso, machine, type, offset, p, size, out);
 		if (ret < 0)
 			return ret;
 
@@ -1347,7 +1359,8 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	return r;
 }
 
-static int file_size(struct dso *dso, struct machine *machine)
+static int file_size(struct dso *dso, struct machine *machine,
+		     enum dso_binary_type type)
 {
 	int ret = 0;
 	struct stat st;
@@ -1358,7 +1371,7 @@ static int file_size(struct dso *dso, struct machine *machine)
 	 * dso__data(dso)->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine);
+	try_to_open_dso(dso, machine, type);
 
 	if (dso__data(dso)->fd < 0) {
 		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
@@ -1379,7 +1392,8 @@ static int file_size(struct dso *dso, struct machine *machine)
 	return ret;
 }
 
-static int dso__data_file_size(struct dso *dso, struct machine *machine)
+static int __dso__data_file_size(struct dso *dso, struct machine *machine,
+				 enum dso_binary_type type)
 {
 	if (dso__data(dso)->file_size)
 		return 0;
@@ -1387,10 +1401,10 @@ static int dso__data_file_size(struct dso *dso, struct machine *machine)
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
@@ -1408,7 +1422,7 @@ void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type __maybe_
  */
 off_t dso__data_size(struct dso *dso, struct machine *machine)
 {
-	if (dso__data_file_size(dso, machine))
+	if (__dso__data_file_size(dso, machine, dso__find_binary_type(dso)))
 		return -1;
 
 	/* For now just estimate dso data size is close to file size */
@@ -1416,10 +1430,10 @@ off_t dso__data_size(struct dso *dso, struct machine *machine)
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
@@ -1429,7 +1443,7 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 	if (offset + size < offset)
 		return -1;
 
-	return cached_io(dso, machine, offset, data, size, out);
+	return cached_io(dso, machine, type, offset, data, size, out);
 }
 
 /**
@@ -1449,7 +1463,8 @@ ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
 		return -1;
 
-	return data_read_write_offset(dso, machine, offset, data, size, true);
+	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
+				      offset, data, size, true);
 }
 
 static enum dso_swap_type dso_swap_type__from_elf_data(unsigned char eidata)
@@ -1592,7 +1607,7 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
 	 * dso__data(dso)->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
 	 */
-	try_to_open_dso(dso, machine);
+	try_to_open_dso(dso, machine, dbt);
 	fd = dso__data(dso)->fd;
 	if (fd >= 0)
 		e_machine = dso__read_e_machine_endian(dso, fd, e_flags, is_big_endian);
@@ -1640,7 +1655,8 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
 		return -1;
 
-	return data_read_write_offset(dso, machine, offset, data, size, false);
+	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
+				      offset, data, size, false);
 }
 
 /**
-- 
2.56.1.987.g2ec0ab4260-goog

