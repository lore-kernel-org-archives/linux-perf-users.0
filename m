Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998057;
	b=Hd5e0Vwau0NhhTAm2ZadDn52GWjFIFx6VGpi7FGxFXw31EHVsM10eLohg6Us2oXGq8kz
	 vm+SpIUBveNBeqFBtIaWUAYUFTH6BCswa9ZZC++s5OcWwjGGZgeoxkhHiq6m6K31N6LeX
	 MKdyR67BuYI4isgwJ0irgA4mdOPgvXP7MOQ/e6DoiJVdo7OykntP/545VaQXxs7HU06dL
	 Kuz5MqIXQUEHJntgLN0Y6yojJTxzWQHYARL4U8Ot+X27WMyehYpHMVAexBWOivUhKc3yx
	 9qNCmCTgnNFYVZhT5YaHPf3ZFXtQagIerVLq5qcJEO/ZkN5IKuDlyB/75dM3pZ3CTqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=n22IDb12a0q7t4jbem/1O1eA+E/s+tPO/qS8MqcGnWA=;
	b=QCCGfunLqrQpcpDpwAbL6aZ11n+9gDcvcZCsWg8AikDHdYI7DYgM+EDp+yAcnYBPRwOu
	 IMRpbontVTJeLh/hbpSAVUpy8Y3KwSE2m6wd4xHGukW9RDDAnqVWHvftg5PxaIwtUGOx1
	 UhgIXFHWKNb0MeWCHN/hOPj4+CCZrVgk2Z70eBkqU+eBUivbiuLu8+2jlD4eHMI0SHkAk
	 /XLznzNNkajbLGBfWzacdBp2f0rssp2hSPtIrOIoghX/ywiqUeU3Ze/9wmbgPPq+iwkrH
	 go9Hjlg+M2mJRvZ0/ZXH46q+oGxjDBCRPYid4weTzYD5dj9RZ5Hwbr5f7auYwkDOKzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkBg0vgH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF1C60A2615;
	Mon, 30 Nov 2026 00:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkBg0vgH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADCB31F00931;
	Mon, 30 Nov 2026 00:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998057;
	bh=n22IDb12a0q7t4jbem/1O1eA+E/s+tPO/qS8MqcGnWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dkBg0vgHKDZJlh6bfUnJe1euFzXZUkXHvJgIyMQ15JC/Ug+ajgU7UJjgMaboA8gGO
	 lWKhS6OGwJuF0N/5wiJgOEMFpaze+QzPnG7YbwPgHoB3uvh3K3ZnIvhoBMyyBMwvZF
	 /4zyKOmsDVr18jN7IOGJyClGh+RfriDQPNP+m3Sr3g6XgWCnXgH/h5Be0hT2SuqzyQ
	 tJmYrkfsEGBZ++7WFxu4Ms/9l4nPgBa1+TllB23yYJ03FQsA23YveCmq73Q6+fy3Kz
	 bp/814fOuDz+F3404qvHJNTAFztQmtJm++V1k1m6pXZCKBS8sgYR9el0p+bm92scnq
	 H6ZulL5yeiUFw==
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
	Athira Rajeev <atrajeev@linux.ibm.com>
Subject: [PATCH v5 09/11] perf tools: Only enter mount namespace if necessary
Date: Sun, 29 Nov 2026 16:20:43 -0800
Message-ID: <20261130002045.1964237-10-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130002045.1964237-1-namhyung@kernel.org>
References: <20261130002045.1964237-1-namhyung@kernel.org>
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

Add dso_binary_type__needs_ns() to distinguish DSO binary and debuginfo
types that reside inside the target process's mount namespace from
host-side paths.

Gate mount namespace entry in open_dso(), dso__find_binary_type_locked(),
dso__find_dbginfo_type(), __dso__read_symbol(), debuginfo__new(),
symbol__disassemble(), and symbol__disassemble_capstone_powerpc() using
dso_binary_type__needs_ns(), and use __dso__get_filename() in
dso__find_binary_type_locked() and dso__find_dbginfo_type() to avoid
empty mount namespace entries for non-DEBUGLINK candidates that fail to
build a filename.

Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/capstone.c  |  8 +++--
 tools/perf/util/debuginfo.c | 19 ++++++----
 tools/perf/util/disasm.c    |  8 ++++-
 tools/perf/util/dso.c       | 71 ++++++++++++++++++++++++++++++-------
 tools/perf/util/dso.h       | 34 ++++++++++++++++++
 5 files changed, 118 insertions(+), 22 deletions(-)

diff --git a/tools/perf/util/capstone.c b/tools/perf/util/capstone.c
index 95881f15324aa614..e1de77879c5e5f97 100644
--- a/tools/perf/util/capstone.c
+++ b/tools/perf/util/capstone.c
@@ -649,13 +649,17 @@ int symbol__disassemble_capstone_powerpc(const char *filename __maybe_unused,
 	bool disassembler_style = false;
 	uint16_t e_machine = EM_NONE;
 	bool is_big_endian = false;
+	bool nsenter;
 
 	if (args->options->objdump_path)
 		return -1;
 
-	nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
+	nsenter = dso_binary_type__needs_ns(dso__binary_type(dso));
+	if (nsenter)
+		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
 	fd = open(filename, O_RDONLY);
-	nsinfo__mountns_exit(&nsc);
+	if (nsenter)
+		nsinfo__mountns_exit(&nsc);
 	if (fd < 0)
 		return -1;
 
diff --git a/tools/perf/util/debuginfo.c b/tools/perf/util/debuginfo.c
index db188c397d63880c..d339906c28b41425 100644
--- a/tools/perf/util/debuginfo.c
+++ b/tools/perf/util/debuginfo.c
@@ -17,6 +17,7 @@
 #include "dso.h"
 #include "debug.h"
 #include "debuginfo.h"
+#include "namespaces.h"
 #include "symbol.h"
 
 #ifdef HAVE_DEBUGINFOD_SUPPORT
@@ -93,17 +94,23 @@ static struct debuginfo *__debuginfo__new(const char *path)
 
 struct debuginfo *debuginfo__new(struct dso *dso)
 {
-	struct debuginfo *dinfo;
+	struct debuginfo *dinfo = NULL;
+	struct nscookie nsc;
 	char *path;
 	bool decomp = false;
+	bool nsenter;
 
 	dso__find_dbginfo_type(dso);
+	nsenter = dso_binary_type__needs_ns(dso__dbginfo_type(dso));
+	if (nsenter)
+		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
 	path = dso__get_filename(dso, "", &decomp, dso__dbginfo_type(dso));
-	if (path == NULL)
-		return NULL;
-
-	dinfo = __debuginfo__new(path);
-	dso__put_filename(dso, path, decomp);
+	if (path != NULL) {
+		dinfo = __debuginfo__new(path);
+		dso__put_filename(dso, path, decomp);
+	}
+	if (nsenter)
+		nsinfo__mountns_exit(&nsc);
 	return dinfo;
 }
 
diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
index ca478191813cf46f..5b9bc94be55ef088 100644
--- a/tools/perf/util/disasm.c
+++ b/tools/perf/util/disasm.c
@@ -1499,7 +1499,8 @@ int symbol__disassemble(struct symbol *sym, struct annotate_args *args)
 	bool delete_extract = false;
 	struct kcore_extract kce;
 	enum dso_binary_type dbt;
-	bool decomp = false;
+	struct nscookie nsc;
+	bool decomp = false, nsenter;
 	int err;
 
 	dbt = dso__find_binary_type(dso);
@@ -1507,8 +1508,13 @@ int symbol__disassemble(struct symbol *sym, struct annotate_args *args)
 	if (dbt == DSO_BINARY_TYPE__KALLSYMS)
 		return SYMBOL_ANNOTATE_ERRNO__NO_VMLINUX;
 
+	nsenter = dso_binary_type__needs_ns(dbt);
 	mutex_lock(dso__lock(dso));
+	if (nsenter)
+		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
 	symfs_filename = dso__get_filename(dso, "", &decomp, dbt);
+	if (nsenter)
+		nsinfo__mountns_exit(&nsc);
 	mutex_unlock(dso__lock(dso));
 
 	if (symfs_filename == NULL) {
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index dafd5acd6be41908..5f10238a3097f651 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -575,19 +575,38 @@ char *dso__filename_with_chroot(const struct dso *dso, const char *filename)
 	return filename_with_chroot(nsinfo__pid(nsi), filename);
 }
 
-char *dso__get_filename(struct dso *dso, const char *root_dir, bool *decomp,
-			enum dso_binary_type type)
+static char *__dso__get_filename(struct dso *dso, const char *root_dir,
+				 bool *decomp, enum dso_binary_type type,
+				 struct nscookie *nsc, bool *nsentered)
 {
 	char *name = malloc(PATH_MAX);
+	bool nsenter = nsc && nsentered && dso_binary_type__needs_ns(type);
 
+	if (nsentered)
+		*nsentered = false;
 	*decomp = false;
 
 	if (name == NULL)
 		return NULL;
 
+	/*
+	 * Only DEBUGLINK accesses files when building the filename; defer
+	 * mount namespace entry until after reading the filename for other
+	 * types to skip empty namespace entries.
+	 */
+	if (nsenter && type == DSO_BINARY_TYPE__DEBUGLINK) {
+		nsinfo__mountns_enter(dso__nsinfo(dso), nsc);
+		*nsentered = true;
+	}
+
 	if (dso__read_binary_type_filename(dso, type, root_dir, name, PATH_MAX))
 		goto out;
 
+	if (nsenter && !*nsentered) {
+		nsinfo__mountns_enter(dso__nsinfo(dso), nsc);
+		*nsentered = true;
+	}
+
 	if (!is_regular_file(name)) {
 		struct stat st;
 		char *new_name;
@@ -642,10 +661,23 @@ char *dso__get_filename(struct dso *dso, const char *root_dir, bool *decomp,
 	return name;
 
 out:
+	if (nsentered && *nsentered) {
+		int saved_errno = errno;
+
+		nsinfo__mountns_exit(nsc);
+		*nsentered = false;
+		errno = saved_errno;
+	}
 	free(name);
 	return NULL;
 }
 
+char *dso__get_filename(struct dso *dso, const char *root_dir, bool *decomp,
+			enum dso_binary_type type)
+{
+	return __dso__get_filename(dso, root_dir, decomp, type, NULL, NULL);
+}
+
 void dso__put_filename(struct dso *dso __maybe_unused, char *filename, bool decomp)
 {
 	if (decomp)
@@ -692,9 +724,7 @@ static int open_dso(struct dso *dso, struct machine *machine)
 {
 	int fd;
 	struct nscookie nsc;
-	enum dso_binary_type bt = dso__binary_type(dso);
-	bool nsenter = bt != DSO_BINARY_TYPE__BUILD_ID_CACHE &&
-		       bt != DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO;
+	bool nsenter = dso_binary_type__needs_ns(dso__binary_type(dso));
 
 	if (nsenter) {
 		mutex_lock(dso__lock(dso));
@@ -875,10 +905,14 @@ static int dso__find_binary_type_locked(struct dso *dso)
 	}
 
 	do {
-		dso__set_binary_type(dso, binary_type_data[i++]);
+		struct nscookie nsc;
+		enum dso_binary_type type = binary_type_data[i++];
+		bool nsenter = false;
+
+		dso__set_binary_type(dso, type);
 
 		errno = 0;
-		path = dso__get_filename(dso, "", &decomp, dso__binary_type(dso));
+		path = __dso__get_filename(dso, "", &decomp, type, &nsc, &nsenter);
 		if (path == NULL) {
 			if (errno == EMFILE)
 				goto open_err;
@@ -890,9 +924,11 @@ static int dso__find_binary_type_locked(struct dso *dso)
 		if (!found)
 			saved_errno = errno;
 		dso__put_filename(dso, path, decomp);
+		if (nsenter)
+			nsinfo__mountns_exit(&nsc);
 
 		if (found)
-			return dso__binary_type(dso);
+			return type;
 		else if (saved_errno == EMFILE)
 			goto open_err;
 
@@ -2117,11 +2153,14 @@ static const u8 *__dso__read_symbol(struct dso *dso, const char *symfs_filename,
 	};
 	u8 *code_buf = NULL;
 	int saved_errno;
+	bool nsenter = dso_binary_type__needs_ns(dso__binary_type(dso));
 
-	nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
+	if (nsenter)
+		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
 	fd = open(symfs_filename, O_RDONLY | O_CLOEXEC);
 	saved_errno = errno;
-	nsinfo__mountns_exit(&nsc);
+	if (nsenter)
+		nsinfo__mountns_exit(&nsc);
 	if (fd < 0) {
 		errno = saved_errno;
 		return NULL;
@@ -2242,8 +2281,9 @@ void dso__find_dbginfo_type(struct dso *dso)
 		DSO_BINARY_TYPE__NOT_FOUND,
 	};
 	const enum dso_binary_type *type;
+	struct nscookie nsc;
 	char *path;
-	bool found, decomp = false;
+	bool found, decomp = false, nsenter = false;
 
 	if (dso__dbginfo_type(dso) != DSO_BINARY_TYPE__NOT_FOUND)
 		return;
@@ -2253,12 +2293,15 @@ void dso__find_dbginfo_type(struct dso *dso)
 	dso__set_debuginfo_searched(dso);
 
 	/* Maybe debug info is in the same file with the symbol table */
-	path = dso__get_filename(dso, "", &decomp, dso__symtab_type(dso));
+	path = __dso__get_filename(dso, "", &decomp, dso__symtab_type(dso),
+				   &nsc, &nsenter);
 	if (path) {
 		found = filename__has_section(path, ".debug_info") ||
 			filename__has_section(path, ".zdebug_info");
 
 		dso__put_filename(dso, path, decomp);
+		if (nsenter)
+			nsinfo__mountns_exit(&nsc);
 		if (found) {
 			dso__set_dbginfo_type(dso, dso__symtab_type(dso));
 			return;
@@ -2267,7 +2310,7 @@ void dso__find_dbginfo_type(struct dso *dso)
 
 	/* Otherwise check distro debug locations */
 	for (type = dbginfo_types; *type != DSO_BINARY_TYPE__NOT_FOUND; type++) {
-		path = dso__get_filename(dso, "", &decomp, *type);
+		path = __dso__get_filename(dso, "", &decomp, *type, &nsc, &nsenter);
 		if (path == NULL)
 			continue;
 
@@ -2275,6 +2318,8 @@ void dso__find_dbginfo_type(struct dso *dso)
 			filename__has_section(path, ".zdebug_info");
 
 		dso__put_filename(dso, path, decomp);
+		if (nsenter)
+			nsinfo__mountns_exit(&nsc);
 		if (found)
 			break;
 	}
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index ebd8230b9895dcf1..75483598e093fb1b 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -142,6 +142,40 @@ enum dso_binary_type {
 	DSO_BINARY_TYPE__NOT_FOUND,
 };
 
+static inline bool dso_binary_type__needs_ns(enum dso_binary_type type)
+{
+	switch (type) {
+	case DSO_BINARY_TYPE__SYSTEM_PATH_DSO:
+	case DSO_BINARY_TYPE__SYSTEM_PATH_KMODULE:
+	case DSO_BINARY_TYPE__SYSTEM_PATH_KMODULE_COMP:
+	case DSO_BINARY_TYPE__DEBUGLINK:
+	case DSO_BINARY_TYPE__GNU_DEBUGDATA:
+	case DSO_BINARY_TYPE__FEDORA_DEBUGINFO:
+	case DSO_BINARY_TYPE__UBUNTU_DEBUGINFO:
+	case DSO_BINARY_TYPE__MIXEDUP_UBUNTU_DEBUGINFO:
+	case DSO_BINARY_TYPE__BUILDID_DEBUGINFO:
+	case DSO_BINARY_TYPE__OPENEMBEDDED_DEBUGINFO:
+		return true;
+	case DSO_BINARY_TYPE__KALLSYMS:
+	case DSO_BINARY_TYPE__GUEST_KALLSYMS:
+	case DSO_BINARY_TYPE__VMLINUX:
+	case DSO_BINARY_TYPE__GUEST_VMLINUX:
+	case DSO_BINARY_TYPE__JAVA_JIT:
+	case DSO_BINARY_TYPE__BUILD_ID_CACHE:
+	case DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO:
+	case DSO_BINARY_TYPE__GUEST_KMODULE:
+	case DSO_BINARY_TYPE__GUEST_KMODULE_COMP:
+	case DSO_BINARY_TYPE__KCORE:
+	case DSO_BINARY_TYPE__GUEST_KCORE:
+	case DSO_BINARY_TYPE__BPF_PROG_INFO:
+	case DSO_BINARY_TYPE__BPF_IMAGE:
+	case DSO_BINARY_TYPE__OOL:
+	case DSO_BINARY_TYPE__NOT_FOUND:
+	default:
+		return false;
+	}
+}
+
 enum dso_space_type {
 	DSO_SPACE__USER = 0,
 	DSO_SPACE__KERNEL,
-- 
2.56.1.839.g22a8290db9-goog

