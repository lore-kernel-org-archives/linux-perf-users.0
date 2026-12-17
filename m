Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549427;
	b=u/wEB63aH+xOJ8Md8WV1QQ6aAwrmrIw0aJycUyQXEBBdzJgznG+bW4RIT/Tyja3ILdOZ
	 gxIVX0q2pTorZe/d3tqa8mt5R3crncfVlU8BYRStb2YKAQzppkwJYe476F9wjBaczIyp1
	 Pi3DGphaqCK6GEyzdG58SolyMS+jBXQjLEKMHxfrqrQpLv5QBPVyHIs0KNeww+kvhtt4B
	 QuCHgxumCAnDywuUycOWHSfJt6c8om+nkFprZGtoxEAYNjLJ5ddFnAtoFEz8209c+sB3l
	 99TCgKXjGXmJaICeTHAWUWJb0oHVYbI792PA0K2B0zJYDpRVkJ7KoBrwHeO1SUccteg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E8SUIUytZOfRQc2ObPl3Y8Jd1YQsPMkxoTtgTHIjKJs=;
	b=BB0uyc2VhdMX8iEJxoQ0u6rONnNLFlOa5dBMq7kCuxQMC/ELfDCxIh5EPHs2hvVX0aRb
	 3ETBhdKCOvKf9GkiD4IDr3pYUz1nb8Wv7qhFTH6qQjrJiUvQt6R7xq6zFtToe3NfAjw1i
	 GyhOVf1QNfEhCJPWyjH9EnVskeCsfPOgKlpsF3ty5njz/PHPUUax7lDdZTxX80emM7zGG
	 zOy58dA6zmng9ufqTH5k7QOimwxeBQbRhj7KMdq7SdhgD+gOTk2nTlFHhBzGL1/VHH2zi
	 4TL4Bo0K4tEbiWGV80LjqkMZzP90QOqYxlLwDLoKDAMdDvjTN9XIGFMdsjf9C7AIu/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPg9YjFU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB90606A331;
	Thu, 17 Dec 2026 23:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPg9YjFU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6444F1F000DD;
	Thu, 17 Dec 2026 23:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549426;
	bh=E8SUIUytZOfRQc2ObPl3Y8Jd1YQsPMkxoTtgTHIjKJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WPg9YjFUdUHElhEq36BLZwS+/VOYYER7Hmk8W5CsauKwT5Z+zm+O+5kTyNdgDIz67
	 DWxPRxys+SL+bbstPh1mWCa27l/J4WM6bAUTza4ur90Y8EAPd211Da+Kvz7YW7sRJr
	 ZX8CasETjDjH6/L5OYM8nr4bd2waPayDS6xHsDDDCrOgsxQRih32zyTcVtdUVcUf6g
	 tTgNplnSfghdv3ZcO0GdE8VPH770R+7iTf2uC5LHxH17wQuNjtwDvi6T4cTXmJbNds
	 5xZQl9Ng1pva9kCS37Pv0MVoO9d01afBk6SeROOuvvsMgtXeEUCa2xY3bQsHYJYLsF
	 qhR4hC4Oc34oA==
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
Subject: [PATCH v8 01/19] perf dso: Track DSO data status per binary type using bitmasks
Date: Thu, 17 Dec 2026 15:16:45 -0800
Message-ID: <20261217231703.1736290-2-namhyung@kernel.org>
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

Currently struct dso_data stores a single int status field across the
DSO.  When tracking open/error status independently per enum
dso_binary_type, a single field can conflate failures on one binary type
(e.g., runtime binary) with another (e.g., debuginfo or symtab).

Replace dso_data->status with _Atomic u32 status_ok and status_error
bitmasks indexed by enum dso_binary_type, updated with stdatomic.h
memory_order_relaxed bit operations in dso_data__set_status() and read
locklessly in dso__data_status().  Remove the redundant upfront status
checks in dso__data_read_offset() and dso__data_write_cache_offs(),
checking per-type status inside data_read_write_offset() and
dso__data_get_fd() after resolving the binary type instead.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 92 ++++++++++++++++++++++++++++++-------------
 tools/perf/util/dso.h |  4 +-
 2 files changed, 67 insertions(+), 29 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 47a8182ce26268fa..617604700c25a6aa 100644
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
+		atomic_fetch_or_explicit(&dso__data(dso)->status_error, bit,
+					 memory_order_relaxed);
+		atomic_fetch_and_explicit(&dso__data(dso)->status_ok, ~bit,
+					  memory_order_relaxed);
+	} else if (status == DSO_DATA_STATUS_OK) {
+		atomic_fetch_or_explicit(&dso__data(dso)->status_ok, bit,
+					 memory_order_relaxed);
+		atomic_fetch_and_explicit(&dso__data(dso)->status_error, ~bit,
+					  memory_order_relaxed);
+	} else {
+		atomic_fetch_and_explicit(&dso__data(dso)->status_ok, ~bit,
+					  memory_order_relaxed);
+		atomic_fetch_and_explicit(&dso__data(dso)->status_error, ~bit,
+					  memory_order_relaxed);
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
 
@@ -1077,13 +1104,26 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by)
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
+	if (atomic_load_explicit(&dso__data(dso)->status_error,
+				 memory_order_relaxed) & bit)
+		return DSO_DATA_STATUS_ERROR;
+	if (atomic_load_explicit(&dso__data(dso)->status_ok,
+				 memory_order_relaxed) & bit)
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
@@ -1093,13 +1133,13 @@ static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
 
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
 
@@ -1114,14 +1154,14 @@ static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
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
 
@@ -1251,7 +1291,7 @@ static ssize_t file_read(struct dso *dso, struct machine *machine,
 	try_to_open_dso(dso, machine, type);
 
 	if (dso__data(dso)->fd < 0) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		ret = dso__data(dso)->fd;
 		goto out;
 	}
@@ -1278,7 +1318,7 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 	}
 #ifdef HAVE_LIBBPF_SUPPORT
 	if (type == DSO_BINARY_TYPE__BPF_PROG_INFO)
-		*ret = bpf_read(dso, cache_offset, cache->data);
+		*ret = bpf_read(dso, type, cache_offset, cache->data);
 	else
 #endif
 	if (type == DSO_BINARY_TYPE__OOL)
@@ -1379,7 +1419,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 	try_to_open_dso(dso, machine, type);
 
 	if (dso__data(dso)->fd < 0) {
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		ret = dso__data(dso)->fd;
 		goto out;
 	}
@@ -1387,7 +1427,7 @@ static int file_size(struct dso *dso, struct machine *machine,
 	if (fstat(dso__data(dso)->fd, &st) < 0) {
 		ret = -errno;
 		pr_err("dso cache fstat failed: %m\n");
-		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
+		dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
 		goto out;
 	}
 	dso__data(dso)->file_size = st.st_size;
@@ -1403,11 +1443,11 @@ static int __dso__data_file_size(struct dso *dso, struct machine *machine,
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
@@ -1438,6 +1478,9 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 				      enum dso_binary_type type, u64 offset,
 				      u8 *data, ssize_t size, bool out)
 {
+	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
+		return -1;
+
 	if (__dso__data_file_size(dso, machine, type))
 		return -1;
 
@@ -1465,9 +1508,6 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size)
 {
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return -1;
-
 	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
 				      offset, data, size, true);
 }
@@ -1657,9 +1697,6 @@ ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 {
 	u8 *data = (u8 *)data_in; /* cast away const to use same fns for r/w */
 
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return -1;
-
 	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
 				      offset, data, size, false);
 }
@@ -1948,7 +1985,6 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		init_rwsem(&data->lock);
 		data->cache = RB_ROOT;
 		data->fd = -1;
-		data->status = DSO_DATA_STATUS_UNKNOWN;
 		INIT_LIST_HEAD(&data->open_entry);
 	}
 	return res;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index a46e7ae4cc204df4..c922b0350b090128 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -6,6 +6,7 @@
 #include <linux/types.h>
 #include <linux/rbtree.h>
 #include <sys/types.h>
+#include <stdatomic.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <linux/bitops.h>
@@ -308,8 +309,9 @@ struct dso_data {
 	struct rb_root	 cache;
 	struct list_head open_entry;
 	int		 fd;
-	int		 status;
 	u32		 status_seen;
+	_Atomic u32	 status_ok;
+	_Atomic u32	 status_error;
 	u64		 file_size;
 #ifdef HAVE_LIBUNWIND_SUPPORT
 	u64		 elf_base_addr;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

