Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455046;
	b=UeWeil3k1Vtojn26ZaXDXN7CG4o2a5uyryznVZtn/bvS207yEVJ2SgKkcrFhc/n7f6Gx
	 RSWxIiAjLubOI6TPDElUCJEPP1+BaR4xUh+/blURC4P2q2qznqWQfjgRgfwCGrZoME37X
	 a6kZKK/DXCHrfQOz32dtJRJ7qxCYVFTASSk7elx5b/JoecodIwnMO/w1TWxEX+3jaeV/S
	 Y9lFNV//SjApkodF9j8pTMx3c8WiXIgbatXOmIaULowJWV3ZXpZyt+8r39jTylPdBQa3i
	 Ik6SM+01aNXsbLzO56CiYYJOobIvhjckDh+P4ZhMV84LtNHBNbfbzr6jSwMjYjorcMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m3YSOPFczZ3NXOD+QWyb7Rgt3L4alReQqG+Sj9eoIec=;
	b=cq7z5Ug2djmq7IrcdIGlkOQQOhBvcQlhV1UDZ7z2yihRv+pTTu4bJXSh6Gu1hs8le2Jq
	 sJ/7HgoB2jQziPaNQX0J7v5PQAV79btUI97GhL+iqgn4ZT5eCujwfrnDoP09wCuu+1WOM
	 +X/8QjmIU/d/wh+VWJCxvQ0gC17xgrwUMSQYnVWD/N5lahf/qV4MoXK6dS/KMVIZKyQkq
	 RHQHDTGC7D31EYjazHMzfD36ViNUIfeZ+UOjvjks1VrMjIerIQdjr3SLskGtqe5mltoB/
	 TAmFQDPGhLCCxxCK/nTtioF1Ej9hBIFcGq4Fib/o08Wy3F+FwPJ5EEzq0+T+sLHieCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mp2uERmq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0866072A3D;
	Wed, 16 Dec 2026 21:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mp2uERmq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAD611F01801;
	Wed, 16 Dec 2026 21:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455046;
	bh=m3YSOPFczZ3NXOD+QWyb7Rgt3L4alReQqG+Sj9eoIec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mp2uERmqcFYBkzcpctsoA5LCJfo1edlEpliIjXPQK+/TjI0VEpMlqDTyYYdRFDOwq
	 7ok1xD5SqfCJVWEPb/xW1+QOJMhaIXYkcLqX/+jVwJLhVnBgE0YFhOicOPJz7VvEZZ
	 em4CWSyVmCa6gzLnRzTUueC079ZleKfJoktCWdF21JUgxih6j+1xM2yYGxtcQ9l0G3
	 On9jdc9i03QgEJM1H0ZCOhC1JXqipmVsQfG5kDJYX+z0NwiYOfnRlKZ05kYe3k3weG
	 AZpjJ/2Q3EvIXncQL3jjejLmIWMP5Q8DtcQm7RQ1/eotKeHHPL0skjs2KchTs+Vejx
	 knxqGxdZYruog==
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
Subject: [PATCH v7 11/29] perf dso: Track DSO data status per binary type using bitmasks
Date: Wed, 16 Dec 2026 13:03:39 -0800
Message-ID: <20261216210357.1287996-12-namhyung@kernel.org>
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

Currently struct dso_data stores a single int status field across the
DSO.  When tracking open/error status independently per enum
dso_binary_type, a single field can conflate failures on one binary type
(e.g., runtime binary) with another (e.g., debuginfo or symtab).

Replace dso_data->status with u32 status_ok and status_error bitmasks
indexed by enum dso_binary_type, updated with __ATOMIC_RELAXED atomic
bit operations in dso_data__set_status() and read locklessly in
dso__data_status().  Remove the redundant upfront status checks in
dso__data_read_offset() and dso__data_write_cache_offs(), checking
per-type status inside data_read_write_offset() and dso__data_get_fd()
after resolving the binary type instead.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 90 +++++++++++++++++++++++++++++--------------
 tools/perf/util/dso.h |  3 +-
 2 files changed, 64 insertions(+), 29 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 47a8182ce26268fa..749eebfb09943d69 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1000,6 +1000,36 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
 	return ret;
 }
 
+static void dso_data__set_status(struct dso *dso, enum dso_binary_type type,
+				 enum dso_data_status status)
+{
+	u32 bit;
+
+	_Static_assert(DSO_BINARY_TYPE__NOT_FOUND < 32,
+		       "DSO binary types must fit in 32-bit status masks");
+
+	if ((unsigned int)type >= 32)
+		return;
+
+	bit = 1U << type;
+	if (status == DSO_DATA_STATUS_ERROR) {
+		__atomic_fetch_or(&dso__data(dso)->status_error, bit,
+				  __ATOMIC_RELAXED);
+		__atomic_fetch_and(&dso__data(dso)->status_ok, ~bit,
+				   __ATOMIC_RELAXED);
+	} else if (status == DSO_DATA_STATUS_OK) {
+		__atomic_fetch_or(&dso__data(dso)->status_ok, bit,
+				  __ATOMIC_RELAXED);
+		__atomic_fetch_and(&dso__data(dso)->status_error, ~bit,
+				   __ATOMIC_RELAXED);
+	} else {
+		__atomic_fetch_and(&dso__data(dso)->status_ok, ~bit,
+				   __ATOMIC_RELAXED);
+		__atomic_fetch_and(&dso__data(dso)->status_error, ~bit,
+				   __ATOMIC_RELAXED);
+	}
+}
+
 static void try_to_open_dso(struct dso *dso, struct machine *machine,
 			    enum dso_binary_type type)
 	__must_hold(&dso__data_open_lock)
@@ -1010,11 +1040,9 @@ static void try_to_open_dso(struct dso *dso, struct machine *machine,
 		return;
 
 	dso_data->fd = open_dso(dso, machine, type);
-
-	if (dso_data->fd >= 0)
-		dso_data->status = DSO_DATA_STATUS_OK;
-	else
-		dso_data->status = DSO_DATA_STATUS_ERROR;
+	dso_data__set_status(dso, type,
+			     dso_data->fd >= 0 ? DSO_DATA_STATUS_OK :
+						 DSO_DATA_STATUS_ERROR);
 }
 
 bool dso__data_is_open(struct dso *dso, enum dso_binary_type type __maybe_unused)
@@ -1042,10 +1070,9 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 	enum dso_binary_type type;
 
 	*fd = -1;
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return false;
-
 	type = dso__find_binary_type(dso);
+	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
+		return false;
 
 	mutex_lock(&dso__data_open_lock);
 
@@ -1077,13 +1104,24 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by)
 }
 
 enum dso_data_status dso__data_status(struct dso *dso,
-				      enum dso_binary_type type __maybe_unused)
+				      enum dso_binary_type type)
 {
-	return dso__data(dso)->status;
+	u32 bit;
+
+	if ((unsigned int)type >= 32)
+		return DSO_DATA_STATUS_UNKNOWN;
+
+	bit = 1U << type;
+	if (__atomic_load_n(&dso__data(dso)->status_error, __ATOMIC_RELAXED) & bit)
+		return DSO_DATA_STATUS_ERROR;
+	if (__atomic_load_n(&dso__data(dso)->status_ok, __ATOMIC_RELAXED) & bit)
+		return DSO_DATA_STATUS_OK;
+	return DSO_DATA_STATUS_UNKNOWN;
 }
 
 #ifdef HAVE_LIBBPF_SUPPORT
-static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
+static ssize_t bpf_read(struct dso *dso, enum dso_binary_type type,
+			u64 offset, char *data)
 {
 	struct bpf_prog_info_node *node;
 	ssize_t size = DSO__DATA_CACHE_SIZE;
@@ -1093,13 +1131,13 @@ static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
 
 	node = perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_prog->id);
 	if (!node || !node->info_linear) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		return -1;
 	}
 
 	/* jited_prog_insns is only valid if bpil_offs_to_addr() converted it */
 	if (!(node->info_linear->arrays & (1UL << PERF_BPIL_JITED_INSNS))) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		return -1;
 	}
 
@@ -1114,14 +1152,14 @@ static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
 	return size;
 }
 
-static int bpf_size(struct dso *dso)
+static int bpf_size(struct dso *dso, enum dso_binary_type type)
 {
 	struct bpf_prog_info_node *node;
 	struct dso_bpf_prog *dso_bpf_prog = dso__bpf_prog(dso);
 
 	node = perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_prog->id);
 	if (!node || !node->info_linear) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		return -1;
 	}
 
@@ -1251,7 +1289,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	try_to_open_dso(dso, machine, type);
 
 	if (dso__data(dso)->fd < 0) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		ret = dso__data(dso)->fd;
 		goto out;
 	}
@@ -1278,7 +1316,7 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 	}
 #ifdef HAVE_LIBBPF_SUPPORT
 	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
-		*ret = bpf_read(dso, cache_offset, cache->data);
+		*ret = bpf_read(dso, type, cache_offset, cache->data);
 	else
 #endif
 	if (type == DSO_BINARY_TYPE__OOL)
@@ -1379,7 +1417,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 	try_to_open_dso(dso, machine, type);
 
 	if (dso__data(dso)->fd < 0) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		ret = dso__data(dso)->fd;
 		goto out;
 	}
@@ -1387,7 +1425,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 	if (fstat(dso__data(dso)->fd, &st) < 0) {
 		ret = -errno;
 		pr_err("dso cache fstat failed: %m\n");
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		goto out;
 	}
 	dso__data(dso)->file_size = st.st_size;
@@ -1403,11 +1441,11 @@ static int __dso__data_file_size(struct dso *dso, struct machine *machine,
 	if (dso__data(dso)->file_size)
 		return 0;
 
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
+	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
 		return -1;
 #ifdef HAVE_LIBBPF_SUPPORT
 	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
-		return bpf_size(dso);
+		return bpf_size(dso, type);
 #endif
 	return file_size(dso, machine, type);
 }
@@ -1438,6 +1476,9 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 				      enum dso_binary_type type, u64 offset,
 				      u8 *data, ssize_t size, bool out)
 {
+	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
+		return -1;
+
 	if (__dso__data_file_size(dso, machine, type))
 		return -1;
 
@@ -1465,9 +1506,6 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size)
 {
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return -1;
-
 	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
 				      offset, data, size, true);
 }
@@ -1657,9 +1695,6 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 {
 	u8 *data = (u8 *)data_in; /* cast away const to use same fns for r/w */
 
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return -1;
-
 	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
 				      offset, data, size, false);
 }
@@ -1948,7 +1983,6 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		init_rwsem(&data->lock);
 		data->cache = RB_ROOT;
 		data->fd = -1;
-		data->status = DSO_DATA_STATUS_UNKNOWN;
 		INIT_LIST_HEAD(&data->open_entry);
 	}
 	return res;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index a46e7ae4cc204df4..d0b86793a9fb795e 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -308,8 +308,9 @@ struct dso_data {
 	struct rb_root	 cache;
 	struct list_head open_entry;
 	int		 fd;
-	int		 status;
 	u32		 status_seen;
+	u32		 status_ok;
+	u32		 status_error;
 	u64		 file_size;
 #ifdef HAVE_LIBUNWIND_SUPPORT
 	u64		 elf_base_addr;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

