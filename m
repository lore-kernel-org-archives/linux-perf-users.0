Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962649;
	b=f8Hre+2wrYB8Yb8jyQ8UP1+/0HFDD9osd7JCSCbDS7SmAE1vmCbdJ5al7i58JGo+U0kC
	 BkhggTWDEnIEvE76qL84oomB1KqzvhjzEdF2b8fu/yKNOdugEzbORvGsK7qg9fVqvtbEp
	 qaOJyYpSwjthTVjrpnkVhoCMZRcQgZ6h3XwowHnon5SXDkSa9wHuAlnQX9QWF/AmJdsdK
	 kjNxzP7kQfC8sjdZNXd/yzNGpxXDPATQGXOATVUJiQizcoBY3QuiNkDbq342TqyrvO7lT
	 rFmfgYYPErb0+Yah7+rRDK3WbYkmsfIvLQ/h+A57RBLor33t2mQ8kYla8egd6MiFnMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=+bdOr0V72RlFWBZdUxpckl4hmU+7XIWAGKQna02oYZc=;
	b=vDSQ7bribZPTablr6TCwONBkhRpVL7CgEf+NUV/O4Q1BFbuV6W5LSJ/tlUHb4/+tjv5r
	 5zw1+93YH1MeR4sLEbFIHUYHynznYmgLiueDNxEmdwzGDnG132MAns8Ddu8wtYJmopQNj
	 f+rKgOnjvalWhKeFnCpUzVHvP6O32nKAyGk7VF6kkXlsKxPpvnzk8oe5wEA10Qf7OTfh+
	 tstXhp+LUExqPxbNAYYZ8nkW8OMPlgVyLy2iHJBVZ4aCduYtA4iRV6hBXOOvxtyqGPcSu
	 xwAMJYWZ7PgZX3yIyvsXguR/oULh3ObKfJ36TA0DrzdWkgvCJA0MIAkDIyxRQKM8MCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upAf7XVP;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16C7606A682
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F16C7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upAf7XVP
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38d03109f4cso1349348eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 10:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962648; x=1798567448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+bdOr0V72RlFWBZdUxpckl4hmU+7XIWAGKQna02oYZc=;
        b=upAf7XVP8AsPsKv+AEp0l55Pi1ux7Ujy0soOO5uaX929C9DjxyfrYc3PmsVZFlkOHL
         HxD5szutj/C7Y6WX9oR/Bh+RofH8hRS/6y/B79NfmfLBu5iCa6ACxlb6V2ynrCFtJH/w
         YzwnHo0nqy8byMrCC7NlEPUKRrNTNuDREaPfHgHr94MjNVuGpIMeyevDwtNNBfBwcbAl
         T4/d9eKUwXxYiWEOP49ZTet4GSwVd6oMqNeKZJ6+aVBCGeBflvRqd7mvDRWtjdV+mk9l
         rs+Q4i8uDCri5yCWo0qYjcPBeY5N4e/8ViXsZWsAUP11jaQHO741lEwGXYf8H0p6RHR9
         wPnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962648; x=1798567448;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+bdOr0V72RlFWBZdUxpckl4hmU+7XIWAGKQna02oYZc=;
        b=IVt9Hoinho6h3MRnVNFNqTkm1/84IiVHNl/iQdF+BVa7VkKW++r86FW6VlQ8UWPP/2
         Dz5WyJ5RYUDSlv14u661nSSkkhEvYcQJJ9O62pRa7ZePv1St8i8oaxjm7ymRs364gIR8
         WS9591kwzry6scgzO6TkaHy4vkCwVYrnOifx4LF82A2wCXVVqvsV6RNiRMM8kvIsWf/f
         GhmDWujipdYJmfEr20LRHo2kuPCIYnFLfZ6TLgCKfnZYBx3UVOX4C1XH7/s8jc6QK7Zh
         ju/1qs07c3j3v3YOt6nh1hidiqqUS4ExN3FWAUl9E/r9qN28dTPwhgAlSA6RaJZ1zXU/
         mAdA==
X-Forwarded-Encrypted: i=1; AL+hErEe8xdQt1eYMHLEjodOr0Q9DqIa0XeGbwelB7UZpssAxfvjqIt0MILhYdA0MJzIY+Ya2HW5E2mL9pdwcc4dhDi3@vger.kernel.org
X-Gm-Message-State: AB4q+uEL2sULVp9eEdIpyF60uTpuiU64/fCrDAytBDHArVXQcqiUwh61
	IbONbTqGQAxNU9WM8rpmGYBCx0MLkunf/tqOXmaGVbey2AofoLWHsYz3
X-Gm-Gg: AZFdTZeMyhd86L1Mtr6nG8ybc1EbAuSv4LxSDhU9CfCu7sdazLWc0x/iMsgLw6/+dAs
	PNcJu7Z1wraM0eaBmwN5a0V3n+cBoi6dNQCk7kA+ZnBeHUHoaV1Ol8rYVenDCXVneR9PUdjcOYg
	oI75ibN0U2WdnYMgD2kF38IAOct0MRTbcbWRJGxijVKsOZJ6RqZ6Op2VqPYs2g5csqsmpJ955O7
	bQwqMSuVFKywuVUf2C293iWYptwKfPqczi3crS5/o+QJ2JHOV8uMLaVilTu2xGV3ZzL3J879MX6
	Ob9dj+2TO5FwRcLckydvrT5/CafaLMi5DtgrDCqSSxuLJjOQKY/A3N7nEkvXs89iTYkHB6ZOXc8
	Kxpg6+3lykm5P1TQ4z5yYuQZPmCmR94YvRdOBgzusUKrhb2j3YrmvvIJWqRvx3H7DPAHvxL24Ax
	B8UcPtD14/iUZ2LOErP9WpUWTSHlCN2SgqZJWrUFUfpr2609VAGv4ArMRU6cySa8cv3TMwymxBo
	VMU0CeuJZJ9aB15J4tjtrnq22VeprQSDGwIhWIjwtHyy6tMGHVIqL8gOmz2FyI/dzU+OvQ2Iql/
	pw/1m526aKGISxebKVBUQ4uMeS9MON1dittLANN3eduvO6fGpyNXVP0XYgVZIKS7ub+RlclpfVa
	4tmqHfq8=
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr3969452eec.9.1797962647766;
        Tue, 22 Dec 2026 10:04:07 -0800 (PST)
Received: from BeagleBone.. ([2405:201:26:d876:6e30:2aff:fe07:e443])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm2979989eec.0.2026.12.22.10.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:04:06 -0800 (PST)
From: "Dhruva Gole" <goledhruva@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org
Cc: thepacketgeek@gmail.com,
	goledhruva@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: [PATCH v4 6/6] perf unwind: Don't look up symbols when the caller doesn't want them
Date: Tue, 22 Dec 2026 18:03:59 +0000
Message-ID: <a4e8d45b-cf86-49c3-94f4-88d569992b35@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Mailer: Plainpost/1.0
Content-Transfer-Encoding: 8bit

From: Matthew Wood <thepacketgeek@gmail.com>

Commit 02b2705017d2 ("perf callchain: Allow symbols to be optional when
resolving a callchain") let callers that only need maps, such as
build-id marking in 'perf record' and 'perf inject', resolve callchains
without loading symbols. The DWARF unwinders were left out:
thread__resolve_callchain_unwind() just notes that "Not resolving
symbols with an unwinder isn't currently supported", and both libdw and
libunwind look up the symbol of every frame they visit. The first lookup
in a DSO loads its whole symbol table and demangles every name in it.

On arm64 this happens even for frame pointer callchains, because
get_leaf_frame_caller_aarch64() runs a two frame DWARF unwind for every
sample to recover the leaf function's caller. Since commit 29be60c93d2d
("perf build-id: Mark DSO in sample callchains"), process_buildids()
does that for every sample at the end of 'perf record', so with -a it
loads and demangles the symbol tables of every user binary it sampled.
A C++ binary with a pathological mangled name sent __cxa_demangle() into
exponential time and memory, and

  perf record -a -e cycles:u --call-graph fp -- sleep 2

never finished writing perf.data after the workload exited.

Pass a symbols flag down to the unwinders. When it is false, look up
only the map of each frame and leave entry->ms.sym NULL, which
unwind_entry() already handles just as add_callchain_ip() does for
symbols=false. get_leaf_frame_caller_aarch64() only uses the addresses,
and its caller looks up the leaf frame caller's symbol through
add_callchain_ip() when it wants it, so it never asks for symbols.

The unwinders still need what loading the symbols used to find: the
DSO's build-id and any separate debuginfo. Libdw uses the debug info
search because the unwind tables may live only in a separate file.
It still needs a build-id to find a cached copy of the binary when
the original path is inaccessible, as with binaries in containers.

'perf inject -B' also needs build-ids for the MMAP2 events it writes.
Without a symbol lookup, those build-ids may still be missing.

Libunwind is opt-in and its no-symbol path relies on .gnu_debuglink
for separate debug files. Build-id marking can therefore miss
callers if their unwind tables are only in a file found by build-id.

The dwarf unwind test now unwinds without symbols first, checking on
the caller-first pass that no symbols get loaded, and then checks
that unwinding with symbols returns the same addresses.

Fixes: 02b2705017d2 ("perf callchain: Allow symbols to be optional when resolving a callchain")
Fixes: 29be60c93d2d ("perf build-id: Mark DSO in sample callchains")
Signed-off-by: Matthew Wood <thepacketgeek@gmail.com>
[goledhruva@gmail.com: use the debug file search and explicit build ID reads]
Co-developed-by: Dhruva Gole <goledhruva@gmail.com>
Signed-off-by: Dhruva Gole <goledhruva@gmail.com>
---

Changes since v3 (was patch 2/2):

- Drop dso__load_symsrc() from the no-symbol path. Libdw uses
  dso__find_dbginfo_type() through the lookup added in patch 5, so it
  can still find unwind tables that live in a separate debug file.
- Read a missing build-id before libdw tries the cached binary when
  the original path is unavailable.
- Read a missing build-id before 'perf inject -B' writes an MMAP2
  mapping record. Symbol loading no longer supplies it as a side
  effect.
- Keep libunwind's existing .gnu_debuglink fallback when no symbol
  source is available. With symbols disabled, libunwind can miss
  callers if the unwind tables are in a file found only by build-id.
- Keep the DWARF unwind test's check that unwinding without symbols
  leaves symbol tables unloaded. Compare frame addresses with and
  without symbols, but no longer compare map identity.
- Link to v3 patch 2/2:
https://lore.kernel.org/all/20261030193237.1440673-3-thepacketgeek@gmail.com/

---
 tools/perf/builtin-inject.c                   |  6 ++-
 tools/perf/tests/dwarf-unwind.c               | 51 ++++++++++++++++---
 .../util/arm64-frame-pointer-unwind-support.c |  4 +-
 tools/perf/util/dso.h                         | 11 ++++
 tools/perf/util/machine.c                     |  7 +--
 tools/perf/util/unwind-libdw.c                | 23 +++++++--
 tools/perf/util/unwind-libdw.h                |  1 +
 tools/perf/util/unwind-libunwind.c            | 15 ++++--
 tools/perf/util/unwind.c                      |  7 ++-
 tools/perf/util/unwind.h                      |  8 +--
 10 files changed, 105 insertions(+), 28 deletions(-)

diff --git a/tools/perf/builtin-inject.c b/tools/perf/builtin-inject.c
index 1033a985a138..13f157569025 100644
--- a/tools/perf/builtin-inject.c
+++ b/tools/perf/builtin-inject.c
@@ -1074,10 +1074,14 @@ static int mark_dso_hit(const struct perf_inject *inject,
 	} else if (inject->build_id_style == BID_RWS__MMAP2_BUILDID_LAZY) {
 		if (!map__hit(map)) {
 			const struct build_id null_bid = { .size = 0 };
-			const struct build_id *bid = dso ? dso__bid(dso) : &null_bid;
+			const struct build_id *bid;
 			const char *filename = dso ? dso__long_name(dso) : "";
 			struct evsel *saved_evsel = sample->evsel;
 
+			/* MMAP2 still needs the build-id when symbol loading was skipped. */
+			if (dso)
+				dso__read_build_id(dso);
+			bid = dso ? dso__bid(dso) : &null_bid;
 			map__set_hit(map);
 			/* Creating a new mmap2 event which has an evsel for the mmap event. */
 			sample->evsel = mmap_evsel;
diff --git a/tools/perf/tests/dwarf-unwind.c b/tools/perf/tests/dwarf-unwind.c
index 9ed78d00fb87..8830cf441ec7 100644
--- a/tools/perf/tests/dwarf-unwind.c
+++ b/tools/perf/tests/dwarf-unwind.c
@@ -15,6 +15,7 @@
 #include "map.h"
 #include "symbol.h"
 #include "thread.h"
+#include "dso.h"
 #include "callchain.h"
 
 /* For bsearch. We try to unwind functions in shared object. */
@@ -53,9 +54,32 @@ int test__dwarf_unwind(struct test_suite *test, int subtest);
 
 #define MAX_STACK 8
 
+struct unwind_test_data {
+	unsigned long cnt;
+	u64 ips[MAX_STACK];
+};
+
+static int unwind_entry_no_symbols(struct unwind_entry *entry, void *arg)
+{
+	struct unwind_test_data *data = arg;
+
+	if (data->cnt >= MAX_STACK || entry->ms.sym || !entry->ms.map) {
+		pr_debug("failed: bad entry when unwinding without symbols\n");
+		return -1;
+	}
+	/* Only the first, caller-first pass starts with unloaded symbols. */
+	if (callchain_param.order == ORDER_CALLER && dso__loaded(map__dso(entry->ms.map))) {
+		pr_debug("failed: unwinding without symbols loaded them\n");
+		return -1;
+	}
+	data->ips[data->cnt++] = entry->ip;
+	return 0;
+}
+
 static int unwind_entry(struct unwind_entry *entry, void *arg)
 {
-	unsigned long *cnt = (unsigned long *) arg;
+	struct unwind_test_data *data = arg;
+	unsigned long *cnt = &data->cnt;
 	char *symbol = entry->ms.sym ? entry->ms.sym->name : NULL;
 	static const char *funcs[MAX_STACK] = {
 		"test__arch_unwind_sample",
@@ -85,6 +109,12 @@ static int unwind_entry(struct unwind_entry *entry, void *arg)
 		return -1;
 	}
 
+	if (entry->ip != data->ips[*cnt]) {
+		pr_debug("failed: 0x%" PRIx64 " differs from 0x%" PRIx64 " without symbols\n",
+			 entry->ip, data->ips[*cnt]);
+		return -1;
+	}
+
 	(*cnt)++;
 	pr_debug("got: %s 0x%" PRIx64 ", expecting %s\n",
 		 symbol, entry->ip, funcs[idx]);
@@ -94,7 +124,7 @@ static int unwind_entry(struct unwind_entry *entry, void *arg)
 NO_TAIL_CALL_ATTRIBUTE noinline int test_dwarf_unwind__thread(struct thread *thread)
 {
 	struct perf_sample sample;
-	unsigned long cnt = 0;
+	struct unwind_test_data data = {};
 	int err = -1;
 
 	perf_sample__init(&sample, /*all=*/true);
@@ -103,13 +133,22 @@ NO_TAIL_CALL_ATTRIBUTE noinline int test_dwarf_unwind__thread(struct thread *thr
 		goto out;
 	}
 
-	err = unwind__get_entries(unwind_entry, &cnt, thread,
-				  &sample, MAX_STACK, false);
+	err = unwind__get_entries(unwind_entry_no_symbols, &data, thread, &sample,
+				  MAX_STACK, /*symbols=*/false, /*best_effort=*/false);
+	if (err || data.cnt != MAX_STACK) {
+		pr_debug("unwind without symbols failed\n");
+		err = -1;
+		goto out;
+	}
+
+	data.cnt = 0;
+	err = unwind__get_entries(unwind_entry, &data, thread, &sample,
+				  MAX_STACK, /*symbols=*/true, /*best_effort=*/false);
 	if (err)
 		pr_debug("unwind failed\n");
-	else if (cnt != MAX_STACK) {
+	else if (data.cnt != MAX_STACK) {
 		pr_debug("got wrong number of stack entries %lu != %d\n",
-			 cnt, MAX_STACK);
+			 data.cnt, MAX_STACK);
 		err = -1;
 	}
 
diff --git a/tools/perf/util/arm64-frame-pointer-unwind-support.c b/tools/perf/util/arm64-frame-pointer-unwind-support.c
index 3af8c7a466e0..ea1bdbc951a7 100644
--- a/tools/perf/util/arm64-frame-pointer-unwind-support.c
+++ b/tools/perf/util/arm64-frame-pointer-unwind-support.c
@@ -67,7 +67,9 @@ u64 get_leaf_frame_caller_aarch64(struct perf_sample *sample, struct thread *thr
 		regs->cache_regs[PERF_REG_ARM64_SP] = 0;
 	}
 
-	ret = unwind__get_entries(add_entry, &entries, thread, sample, 2, true);
+	/* The caller can resolve symbols after the leaf caller is known. */
+	ret = unwind__get_entries(add_entry, &entries, thread, sample, 2,
+				  /*symbols=*/false, /*best_effort=*/true);
 	memcpy(regs, &old_regs, sizeof(*regs));
 
 	if (ret || entries.length != 2)
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 04a2f11e3f28..51a723d7e8c2 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -352,6 +352,7 @@ DECLARE_RC_STRUCT(dso) {
 	u8		 bintype_searched:1;
 	u8		 debuginfo_searched:1;
 	u8		 dbginfo_debug_frame_only:1;
+	u8		 build_id_read_tried:1;
 	bool		 sorted_by_name;
 	bool		 loaded;
 	u8		 rel;
@@ -1056,6 +1057,16 @@ static inline void dso__set_dbginfo_debug_frame_only(struct dso *dso)
 	RC_CHK_ACCESS(dso)->dbginfo_debug_frame_only = 1;
 }
 
+static inline bool dso__build_id_read_tried(const struct dso *dso)
+{
+	return RC_CHK_ACCESS(dso)->build_id_read_tried;
+}
+
+static inline void dso__set_build_id_read_tried(struct dso *dso)
+{
+	RC_CHK_ACCESS(dso)->build_id_read_tried = 1;
+}
+
 bool dso__is_object_file(const struct dso *dso);
 
 void dso__free_a2l(struct dso *dso);
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 076d167380f2..24080a7f109e 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -3063,11 +3063,8 @@ static int thread__resolve_callchain_unwind(struct thread *thread,
 	    !sample->user_stack.size)
 		return 0;
 
-	if (!symbols)
-		pr_debug("Not resolving symbols with an unwinder isn't currently supported\n");
-
-	return unwind__get_entries(unwind_entry, cursor,
-				   thread, sample, max_stack, false);
+	return unwind__get_entries(unwind_entry, cursor, thread, sample,
+				   max_stack, symbols, /*best_effort=*/false);
 }
 
 int __thread__resolve_callchain(struct thread *thread,
diff --git a/tools/perf/util/unwind-libdw.c b/tools/perf/util/unwind-libdw.c
index f9328dbf9da0..2ee10913f29c 100644
--- a/tools/perf/util/unwind-libdw.c
+++ b/tools/perf/util/unwind-libdw.c
@@ -89,11 +89,10 @@ static int __report_module(struct addr_location *al, u64 ip,
 	Dwfl_Module *mod;
 	struct dso *dso = NULL;
 	Dwarf_Addr base;
-	/*
-	 * Some callers will use al->sym, so we can't just use the
-	 * cheaper thread__find_map() here.
-	 */
-	thread__find_symbol(ui->thread, PERF_RECORD_MISC_USER, ip, al);
+	if (ui->symbols)
+		thread__find_symbol(ui->thread, PERF_RECORD_MISC_USER, ip, al);
+	else
+		thread__find_map(ui->thread, PERF_RECORD_MISC_USER, ip, al);
 
 	if (al->map)
 		dso = map__dso(al->map);
@@ -135,6 +134,18 @@ static int __report_module(struct addr_location *al, u64 ip,
 	if (!mod) {
 		char filename[PATH_MAX];
 
+		/*
+		 * The cache needs a build-id even without symbols. A failed
+		 * read should not send every frame back to the filesystem.
+		 */
+		if (!ui->symbols) {
+			mutex_lock(dso__lock(dso));
+			if (!dso__build_id_read_tried(dso)) {
+				dso__set_build_id_read_tried(dso);
+				__dso__read_build_id(dso);
+			}
+			mutex_unlock(dso__lock(dso));
+		}
 		if (dso__build_id_filename(dso, filename, sizeof(filename), false))
 			mod = dwfl_report_elf(ui->dwfl, dso__short_name(dso), filename, -1,
 					      base, false);
@@ -408,6 +419,7 @@ int libdw__get_entries(unwind_entry_cb_t cb, void *arg,
 			struct thread *thread,
 			struct perf_sample *data,
 			int max_stack,
+			bool symbols,
 			bool best_effort)
 {
 	struct maps *maps = thread__maps(thread);
@@ -436,6 +448,7 @@ int libdw__get_entries(unwind_entry_cb_t cb, void *arg,
 		.max_stack	= max_stack,
 		.e_machine	= e_machine,
 		.e_flags	= e_flags,
+		.symbols	= symbols,
 		.best_effort    = best_effort
 	};
 
diff --git a/tools/perf/util/unwind-libdw.h b/tools/perf/util/unwind-libdw.h
index 6423bf5a2492..ab37bf5cb105 100644
--- a/tools/perf/util/unwind-libdw.h
+++ b/tools/perf/util/unwind-libdw.h
@@ -22,6 +22,7 @@ struct unwind_info {
 	int			idx;
 	uint32_t		e_flags;
 	uint16_t		e_machine;
+	bool			symbols;
 	bool			best_effort;
 	struct unwind_entry	entries[];
 };
diff --git a/tools/perf/util/unwind-libunwind.c b/tools/perf/util/unwind-libunwind.c
index 6052383e862b..75e55dd2ae5e 100644
--- a/tools/perf/util/unwind-libunwind.c
+++ b/tools/perf/util/unwind-libunwind.c
@@ -619,14 +619,19 @@ void unwind__finish_access(struct maps *maps)
 	libunwind_arch__finish_access(maps);
 }
 
-static int entry(uint64_t ip, struct thread *thread, unwind_entry_cb_t cb, void *arg)
+static int entry(uint64_t ip, struct thread *thread, bool symbols,
+		 unwind_entry_cb_t cb, void *arg)
 {
 	struct unwind_entry e;
 	struct addr_location al;
 	int ret;
 
 	addr_location__init(&al);
-	e.ms.sym = thread__find_symbol(thread, PERF_RECORD_MISC_USER, ip, &al);
+	if (symbols)
+		thread__find_symbol(thread, PERF_RECORD_MISC_USER, ip, &al);
+	else
+		thread__find_map(thread, PERF_RECORD_MISC_USER, ip, &al);
+	e.ms.sym = al.sym;
 	e.ip     = ip;
 	e.ms.map = al.map;
 	e.ms.thread = thread__get(al.thread);
@@ -644,7 +649,7 @@ static int entry(uint64_t ip, struct thread *thread, unwind_entry_cb_t cb, void
 int libunwind__get_entries(unwind_entry_cb_t cb, void *arg,
 			 struct thread *thread,
 			 struct perf_sample *sample, int max_stack,
-			 bool best_effort)
+			 bool symbols, bool best_effort)
 {
 	struct unwind_info *ui;
 	uint64_t first_ip;
@@ -670,7 +675,7 @@ int libunwind__get_entries(unwind_entry_cb_t cb, void *arg,
 
 	if (max_stack == 1) {
 		/* Special case for a single entry. */
-		ret = entry(first_ip, thread, cb, arg);
+		ret = entry(first_ip, thread, symbols, cb, arg);
 		return ret ? (ret == -ENOMEM ? -ENOMEM : 0) : 1;
 	}
 
@@ -692,7 +697,7 @@ int libunwind__get_entries(unwind_entry_cb_t cb, void *arg,
 		int j = callchain_param.order == ORDER_CALLEE ? i : ui->cur_ip - i - 1;
 
 		if (ui->ips[j]) {
-			ret = entry(ui->ips[j], thread, cb, arg);
+			ret = entry(ui->ips[j], thread, symbols, cb, arg);
 			if (ret)
 				break;
 			entries++;
diff --git a/tools/perf/util/unwind.c b/tools/perf/util/unwind.c
index 4ed4b1d55c69..ad63ed61109b 100644
--- a/tools/perf/util/unwind.c
+++ b/tools/perf/util/unwind.c
@@ -10,6 +10,7 @@ int unwind__get_entries(unwind_entry_cb_t cb __maybe_unused, void *arg __maybe_u
 			struct thread *thread __maybe_unused,
 			struct perf_sample *data __maybe_unused,
 			int max_stack __maybe_unused,
+			bool symbols __maybe_unused,
 			bool best_effort __maybe_unused)
 {
 	int ret = 0;
@@ -29,10 +30,12 @@ int unwind__get_entries(unwind_entry_cb_t cb __maybe_unused, void *arg __maybe_u
 	for (size_t i = 0; i < ARRAY_SIZE(symbol_conf.unwind_style); i++) {
 		switch (symbol_conf.unwind_style[i]) {
 		case UNWIND_STYLE_LIBDW:
-			ret = libdw__get_entries(cb, arg, thread, data, max_stack, best_effort);
+			ret = libdw__get_entries(cb, arg, thread, data, max_stack, symbols,
+						 best_effort);
 			break;
 		case UNWIND_STYLE_LIBUNWIND:
-			ret = libunwind__get_entries(cb, arg, thread, data, max_stack, best_effort);
+			ret = libunwind__get_entries(cb, arg, thread, data, max_stack, symbols,
+						     best_effort);
 			break;
 		case UNWIND_STYLE_UNKNOWN:
 		default:
diff --git a/tools/perf/util/unwind.h b/tools/perf/util/unwind.h
index a2d4af694fde..dc611d9b5f49 100644
--- a/tools/perf/util/unwind.h
+++ b/tools/perf/util/unwind.h
@@ -30,19 +30,20 @@ int unwind__option(const struct option *opt, const char *arg, int unset);
 int unwind__get_entries(unwind_entry_cb_t cb, void *arg,
 			struct thread *thread,
 			struct perf_sample *data, int max_stack,
-			bool best_effort);
+			bool symbols, bool best_effort);
 
 #ifdef HAVE_LIBDW_SUPPORT
 int libdw__get_entries(unwind_entry_cb_t cb, void *arg,
 		       struct thread *thread,
 		       struct perf_sample *data, int max_stack,
-		       bool best_effort);
+		       bool symbols, bool best_effort);
 #else
 #include "debug.h"
 static inline int libdw__get_entries(unwind_entry_cb_t cb __maybe_unused, void *arg __maybe_unused,
 				     struct thread *thread __maybe_unused,
 				     struct perf_sample *data __maybe_unused,
 				     int max_stack __maybe_unused,
+				     bool symbols __maybe_unused,
 				     bool best_effort __maybe_unused)
 {
 	pr_warning_once("Error: libdw dwarf unwinding not built into perf\n");
@@ -55,7 +56,7 @@ static inline int libdw__get_entries(unwind_entry_cb_t cb __maybe_unused, void *
 int libunwind__get_entries(unwind_entry_cb_t cb, void *arg,
 			   struct thread *thread,
 			   struct perf_sample *data, int max_stack,
-			   bool best_effort);
+			   bool symbols, bool best_effort);
 int unwind__prepare_access(struct maps *maps, uint16_t e_machine);
 void unwind__flush_access(struct maps *maps);
 void unwind__finish_access(struct maps *maps);
@@ -66,6 +67,7 @@ static inline int libunwind__get_entries(unwind_entry_cb_t cb __maybe_unused,
 					 struct thread *thread __maybe_unused,
 					 struct perf_sample *data __maybe_unused,
 					 int max_stack __maybe_unused,
+					 bool symbols __maybe_unused,
 					 bool best_effort __maybe_unused)
 {
 	pr_warning_once("Error: libunwind dwarf unwinding not built into perf\n");
-- 
2.53.1-Meta

