Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400839;
	b=Z0NaX0VAkFN01hBO+PF9G1am+czxPwICL3BaVC9UUa4L3QAgrq4EUWiM76K2uMhrD55L
	 eDjGifngTJMiAONiNbHcfZLSLGRRAOBtqnPtnIfSEsXtCrGINqSwZ0EZAY+RDQpZ0MDeJ
	 0sTpxsbw5ObEj2+LBQdtqJwMDkxETlgxxMEPwD0lMmJfDDrnNIeHvsx4ZfcYwq/C4HYrX
	 8aTGDcGJySQZdmUTWspZPiOFe+Lac8zYcoB2yP1BIKUABFdNNkEfvxflCTlE2nH80OZXX
	 k/JYCzLCgFq9PcIm1DlAy08teDtpfwsGT0K+7Y8cDAHbZpbPHq199TvekNxTFaiVNGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8VFGgalDWbnO/gJBlvRgPuxOAdhMq3FEi3U1DY5aU4I=;
	b=Efd5k7bNI6AlW+tFI1Cg3KI9K+lv9uevUyRqXgCYMIQQQ3vlr15YAF0AuAw/R9d0VWCQ
	 bHh4HUXbSLwW/qMibgFobffETLTWN7gShUYrRbH09fMik3F3AHgkal5PVl+3cjeWI/pEt
	 wnk+YqpKwl/b7C+NgNUdSUkiheA+CABssXHDSdjcoAaQsLcbDLZqIRlXIQtFyfy1RqcjS
	 gmEfv86FtbMTWGUaw1rCpNWnhsVkGf6SLI2ifdDUHz7in2k2HWC3dTT5+cMDzyIIT/Me1
	 Pm083Kz0HO6J4drVDAiY+Uk91IqpWiDryL2gkCP2eTnv763Fo0lAX8rozN6v4FJd+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jof01nqE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131FC60A2616;
	Wed, 16 Dec 2026 06:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jof01nqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44E861F0156D;
	Wed, 16 Dec 2026 06:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400838;
	bh=8VFGgalDWbnO/gJBlvRgPuxOAdhMq3FEi3U1DY5aU4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jof01nqE7+JS9HpMt6Q73RzUosfPxsoaZToD4kX7CMIjPaqNvZlC2vCJh2vLpyiVW
	 Voof1RHTCuKq3hXPJ6MqDnHodgppfSv7oK4/t4S/VhaEQZA632Iout8UP7wzgW7R6p
	 5VeCQbDIJ/oPmCWzX/kVzwmloltZuM5Sa4AjYDI1xIaNt3pF5ouONeXNj4H58pCGNo
	 0qxgUK1H9nN/Lgq5IxekkIiJXV3XYVGc2azfAY1G0/St48ikG+kSjUcKnrnw9qS0XI
	 uYTIHELnNJA5VmrjI0efGZVlGs3Le0ByQBMy2tROuXS+Sp9ozUvxsjzXM/Hh/2/qjQ
	 vcFv/Ekizhn+g==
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
Subject: [PATCH v5 11/29] perf dso: Track DSO data status per binary type using bitmasks
Date: Tue, 15 Dec 2026 22:00:12 -0800
Message-ID: <20261216060030.1035826-12-namhyung@kernel.org>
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
index d3b2061f6e76d3d4..1c480936c1bf1fbe 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -998,6 +998,36 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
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
@@ -1008,11 +1038,9 @@ static void try_to_open_dso(struct dso *dso, struct machine *machine,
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
@@ -1040,10 +1068,9 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 	enum dso_binary_type type;
 
 	*fd = -1;
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return false;
-
 	type = dso__find_binary_type(dso);
+	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
+		return false;
 
 	mutex_lock(&dso__data_open_lock);
 
@@ -1075,13 +1102,24 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by)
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
@@ -1091,13 +1129,13 @@ static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
 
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
 
@@ -1112,14 +1150,14 @@ static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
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
 
@@ -1249,7 +1287,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	try_to_open_dso(dso, machine, type);
 
 	if (dso__data(dso)->fd < 0) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		ret = dso__data(dso)->fd;
 		goto out;
 	}
@@ -1276,7 +1314,7 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 	}
 #ifdef HAVE_LIBBPF_SUPPORT
 	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
-		*ret = bpf_read(dso, cache_offset, cache->data);
+		*ret = bpf_read(dso, type, cache_offset, cache->data);
 	else
 #endif
 	if (type == DSO_BINARY_TYPE__OOL)
@@ -1377,7 +1415,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 	try_to_open_dso(dso, machine, type);
 
 	if (dso__data(dso)->fd < 0) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		ret = dso__data(dso)->fd;
 		goto out;
 	}
@@ -1385,7 +1423,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 	if (fstat(dso__data(dso)->fd, &st) < 0) {
 		ret = -errno;
 		pr_err("dso cache fstat failed: %m\n");
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		goto out;
 	}
 	dso__data(dso)->file_size = st.st_size;
@@ -1401,11 +1439,11 @@ static int __dso__data_file_size(struct dso *dso, struct machine *machine,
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
@@ -1436,6 +1474,9 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 				      enum dso_binary_type type, u64 offset,
 				      u8 *data, ssize_t size, bool out)
 {
+	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
+		return -1;
+
 	if (__dso__data_file_size(dso, machine, type))
 		return -1;
 
@@ -1463,9 +1504,6 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size)
 {
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return -1;
-
 	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
 				      offset, data, size, true);
 }
@@ -1655,9 +1693,6 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 {
 	u8 *data = (u8 *)data_in; /* cast away const to use same fns for r/w */
 
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return -1;
-
 	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
 				      offset, data, size, false);
 }
@@ -1946,7 +1981,6 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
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

