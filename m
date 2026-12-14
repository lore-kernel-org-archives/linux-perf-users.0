Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272994;
	b=hRUlJbTDii+0+Reeiloq0AL9ntz6qn+9oa83WEILBtKfhFMpqPSnqYiMPh4XyVsQwm2k
	 oZhNlNSPzPu46r9eaBitBlwYoFaAMSVBfmTR6k3/scR0s2CqNP2VxeU3XrZr7JzNEhnXU
	 YVG4ZaR4YJOao7cEk0B2ifG0TlT3vUBhBUEmKkBgDC9zvW4vyIy3onWuwFhBcX0qyI8is
	 lkzg6/4mlw4ptjyeW00LoQG4wV7JWbO0fyYYiBFgp0OVMJXJs+V7/akEpyuKooLuKjRML
	 OK+lV3EFEW13ErUxzqzpSGOxJI7Qhg3uzBoSgJOAj5UpZu7bHqLiks3DGRbEcsU9uig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/LUm0e2PTFEb25U0gqSSHAIkyFhTstmL5yloM5R/HKU=;
	b=16iGiZ16NmUtX21aw67jlNWIYjjgi1ya+o2MwvgYiOU6tgJ0fzQybSyooIXvLisMoeEV
	 RB7WfHw0GqlqOzC4Ifj4EdqEhuoBRBI9z4mX7+Y0N2H7JvToTD93NL8p/qYkO4UnjjynK
	 /39bAtf6cm0hp804xx/KKC4g1Mi0xRKQUM+UCbZ3dWixQyl6bB34rejGmPA54xid0krsQ
	 TT5gfnO0XSAVgb48XijqQ44sMMdGZlxHkKGPQ/ilETSEXNZzxIVFCM+g0nMhBOurIj/n4
	 S5SN8+VC0DNBy1MB1NXjnha/9TfKiu7WVWSI8TA/334aEFzt8Kwc25O9iwiV+dSDntg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kNuCvxwM;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D78760A2603
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D78760A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kNuCvxwM
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so181459eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272993; x=1797877793; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/LUm0e2PTFEb25U0gqSSHAIkyFhTstmL5yloM5R/HKU=;
        b=kNuCvxwMBU5zimtJ+oC4WFQLSUfyZN7HQ8pgVLgFr5xiyfoTth22iTSOZbL6xLA4uO
         A8IudBcQXEQs4qjq89hEWoRCQ+0IDXqVngWf3sNZgx6udc2y+ThcRGUphvW3ThNgTHHv
         4klSWQvKyEC3Ldw1HPFqY7GJmbaS7j8tISFTudj0odbvhgNYdtqNQLV57LbxkRPcfvrW
         Z0NgpBwig98haOE/l6FRnIZi26jldiAgIIE64ijTFNplMj9mN4vCLbatQRy3+ImWHdO5
         m50JsAZ87J33o6f0Ee6WvtkIYUdDZx99hFsVkYc37JSWFOh51yVwgraxZk0zAlXtXLgR
         6vaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272993; x=1797877793;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/LUm0e2PTFEb25U0gqSSHAIkyFhTstmL5yloM5R/HKU=;
        b=uOS1wuLwP0WyglzyAsU+9XdVujucyJ+GJmTZbVZzBw23q7FXOqiMT5p7FCsFjt8XFB
         XFe9yKyVI25+D8e5XZ/HVG6M+9gc5k7wu7VdRSBuiSS77klnZGryS2d3tm9htAsHGHlp
         M9usGpn3YSMX3uIUVNopbDo7K0bQ6HGwId83nMumDkTur4uQkFLTVLGxgn9F+VNiE/Bx
         QRM28EHM5zMZX/x2KeklnhM0uV/yBwcqzX18d6P1LIVTwcz7VQ3ChSXYMwc8eyBAHUlw
         yNztFmH+vooqHD7kT+8B9Wo2uDZp6Fp/qIzYK7PYQyoQ6gRw6NFC/WVMao7aMtCryemc
         gH+Q==
X-Gm-Message-State: APuU4Z+WaJ5mLg1skP2FqFeK1LKbTmktvr0mkyl5bHRVA2Si9WLfhfjC
	712j3Puj4j8qYdJQ4m5HSVpqCe/K+AlP2f0vd5+wIjVPzHHjuu1i6WSkfT+u6zZL6mPhKMCynDp
	tdEIUroZv3Q==
X-Received: from dlbay9.prod.google.com ([2002:a05:7022:6609:b0:1b6:1f27:7f68])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:7e85:b0:1b7:8073:c15e
 with SMTP id a92af1059eb24-1b78073c5b6mr314115c88.17.1797272992977; Mon, 14
 Dec 2026 10:29:52 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:17 -0800
In-Reply-To: <20261214182919.602130-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182919.602130-14-irogers@google.com>
Subject: [PATCH v13 13/15] perf symbol: Cache and validate symtab file when
 loading lazy names
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

dso__load_symbol_names() previously rebuilt the path via
dso__get_filename() and called open(filename, O_RDONLY | O_CLOEXEC) on
every lazy symbol lookup without verifying that the reopened file still
matched the ELF binary opened by symsrc__init(). This caused two
problems:
1. For DSO_BINARY_TYPE__DEBUGLINK binaries, dso__get_filename() called
   filename__read_debuglink() on every distinct symbol lookup, opening,
   mmapping, and scanning the runtime ELF sections just to rediscover
   the .debug path.
2. When profiling an unprivileged binary from a privileged perf session
   (such as perf top), replacing the path with a symlink to a
   privileged file, a device node, or a FIFO could read unrelated bytes
   at stored name_off offsets, trigger open-time device side effects, or
   block indefinitely while holding dso__lock(dso). In addition,
   __dso__get_filename() did not verify is_regular_file() on the
   dso__filename_with_chroot() fallback path.

Address both issues:
- Validate is_regular_file() on the chroot fallback in
  __dso__get_filename().
- Record (st_dev, st_ino) from fstat() in symsrc__init() when the symbol
  table comes from a regular file.
- Cache the opened symtab path and (st_dev, st_ino) in a lazily
  allocated struct dso_lazy_symtab on struct dso (freed when promoted
  to eager in dso__named_symbols(), evicted in dso__shrink(), or
  deleted in __dso__delete()).
- In dso__load_symbol_names(), reuse the cached path directly and open
  via O_PATH | O_CLOEXEC first, validate S_ISREG and matching
  (st_dev, st_ino) via fstat(), then reopen the validated inode via
  /proc/self/fd/<fd> with O_RDONLY | O_CLOEXEC and re-check fstat()
  before issuing any pread(), eliminating path-swap TOCTOU races and
  FIFO/device open hazards without needing O_NONBLOCK.
- Add a unit test in tools/perf/tests/symbol-lazy.c verifying symlink
  and FIFO replacements are rejected cleanly without hanging.

Fixes: c8c4b74cabee ("perf symbols: Add lazy symbol names")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/symbol-lazy.c | 126 +++++++++++++++++++++++++++++++++
 tools/perf/util/dso.c          |  31 +++++++-
 tools/perf/util/dso.h          |  20 ++++++
 tools/perf/util/symbol-elf.c   |  90 ++++++++++++++++++++---
 tools/perf/util/symbol.c       |   1 +
 tools/perf/util/symsrc.h       |   4 ++
 6 files changed, 261 insertions(+), 11 deletions(-)

diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-lazy.c
index 8bba54bf345b..b98fe604098f 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -10,9 +10,11 @@
 #include <string.h>
 #include <sys/mman.h>
 #include <sys/resource.h>
+#include <sys/stat.h>
 #include <unistd.h>
 #include <linux/kernel.h>
 
+#include "copyfile.h"
 #include "debug.h"
 #include "dso.h"
 #include "env.h"
@@ -628,6 +630,129 @@ static int test__symbol_lazy_parity(struct test_suite *test __maybe_unused,
 	return ret;
 }
 
+struct pick_lazy_addrs {
+	u64 addrs[3];
+	size_t nr;
+};
+
+static int pick_lazy_addrs_cb(struct symbol *sym, void *data)
+{
+	struct pick_lazy_addrs *p = data;
+
+	if (p->nr >= ARRAY_SIZE(p->addrs))
+		return 1;
+	if (!symbol__needs_lazy_name(sym) || sym->end <= sym->start)
+		return 0;
+	for (size_t i = 0; i < p->nr; i++) {
+		if (p->addrs[i] == sym->start)
+			return 0;
+	}
+	p->addrs[p->nr++] = sym->start;
+	return p->nr >= ARRAY_SIZE(p->addrs);
+}
+
+/*
+ * Verify dso__load_symbol_names() caches the opened symtab path and validates
+ * (st_dev, st_ino) + S_ISREG via O_PATH so replacing a binary with a symlink
+ * to another file or with a FIFO is rejected without reading unrelated data or
+ * hanging.
+ */
+static int test__symbol_lazy_reopen_validation(struct test_suite *test __maybe_unused,
+					       int subtest __maybe_unused)
+{
+	bool saved_lazy = symbol_conf.lazy_load_symbols;
+	char tmpdir[] = "/tmp/perf-test-lazy-reopen-XXXXXX";
+	char src_path[PATH_MAX], target_path[PATH_MAX], decoy_path[PATH_MAX];
+	struct pick_lazy_addrs pick = {};
+	struct sym_loader l;
+	struct dso *dso;
+	struct symbol *sym;
+	FILE *fp;
+	int ret = TEST_FAIL;
+
+	if (!mkdtemp(tmpdir))
+		return TEST_FAIL;
+
+	perf_exe(src_path, sizeof(src_path));
+	snprintf(target_path, sizeof(target_path), "%s/target", tmpdir);
+	snprintf(decoy_path, sizeof(decoy_path), "%s/decoy", tmpdir);
+
+	if (copyfile(src_path, target_path) < 0) {
+		pr_debug("copyfile %s -> %s failed\n", src_path, target_path);
+		goto out_rmdir;
+	}
+
+	ret = sym_loader__init(&l, target_path, true);
+	if (ret != TEST_OK)
+		goto out_unlink;
+
+	ret = TEST_FAIL;
+	dso = map__dso(l.map);
+	if (dso__symtab_type(dso) != DSO_BINARY_TYPE__SYSTEM_PATH_DSO) {
+		pr_debug("symtab loaded from non-system path (type=%d), skipping\n",
+			 dso__symtab_type(dso));
+		ret = TEST_SKIP;
+		goto out_loader;
+	}
+
+	symbols__visit(dso__symbols(dso), pick_lazy_addrs_cb, &pick);
+	if (pick.nr < 3) {
+		pr_debug("only found %zu lazy symbols in %s\n", pick.nr, target_path);
+		ret = TEST_SKIP;
+		goto out_loader;
+	}
+
+	if (!dso__lazy_symtab(dso) || strcmp(dso__lazy_symtab(dso)->path, target_path) != 0) {
+		pr_debug("lazy_symtab not cached for %s\n", target_path);
+		goto out_loader;
+	}
+
+	/* Baseline lookup succeeds while original file is in place. */
+	sym = dso__find_symbol_nocache(dso, pick.addrs[0]);
+	if (!sym || symbol__needs_lazy_name(sym)) {
+		pr_debug("baseline lazy symbol lookup failed\n");
+		goto out_loader;
+	}
+
+	/* Replace target with a symlink to a different regular file (new inode). */
+	fp = fopen(decoy_path, "wb");
+	if (!fp)
+		goto out_loader;
+	for (int i = 0; i < 4096; i++)
+		fputs("DECOY_SECRET_DATA\n", fp);
+	fclose(fp);
+
+	if (unlink(target_path) || symlink(decoy_path, target_path))
+		goto out_loader;
+
+	sym = dso__find_symbol_nocache(dso, pick.addrs[1]);
+	if (sym) {
+		pr_debug("symlink replacement unexpectedly resolved symbol %s\n", sym->name);
+		goto out_loader;
+	}
+
+	/* Replace target with a FIFO: O_PATH + S_ISREG must reject without hanging. */
+	if (unlink(target_path) || mkfifo(target_path, 0600))
+		goto out_loader;
+
+	sym = dso__find_symbol_nocache(dso, pick.addrs[2]);
+	if (sym) {
+		pr_debug("FIFO replacement unexpectedly resolved symbol %s\n", sym->name);
+		goto out_loader;
+	}
+
+	ret = TEST_OK;
+out_loader:
+	sym_loader__exit(&l);
+out_unlink:
+	unlink(target_path);
+	unlink(decoy_path);
+out_rmdir:
+	rmdir(tmpdir);
+	symbol_conf.lazy_load_symbols = saved_lazy;
+	return ret;
+}
+
 #endif
 
 static struct test_case tests__symbol_lazy[] = {
@@ -637,6 +762,7 @@ static struct test_case tests__symbol_lazy[] = {
 	TEST_CASE("Lazy symbol names loaded concurrently", symbol_lazy_race),
 	TEST_CASE("Lazy and eager symbol parity", symbol_lazy_parity),
 	TEST_CASE("Lazy symbol names after a failed open", symbol_lazy_open_failed),
+	TEST_CASE("Lazy symbol reopen file validation", symbol_lazy_reopen_validation),
 #endif
 	{ .name = NULL, }
 };
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 9253ff4cb31a..d2c762cfab07 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -626,8 +626,10 @@ static char *__dso__get_filename(struct dso *dso, const char *root_dir,
 			goto out;
 
 		new_name = dso__filename_with_chroot(dso, name);
-		if (!new_name)
+		if (!new_name || !is_regular_file(new_name)) {
+			free(new_name);
 			goto out;
+		}
 
 		free(name);
 		name = new_name;
@@ -1968,6 +1970,7 @@ static void __dso__delete(struct dso *dso, bool close_data, bool unannotated)
 	dso__free_a2l_libbfd(dso);
 	dso__free_libdw(dso);
 	dso__free_symsrc_filename(dso);
+	dso__free_lazy_symtab(dso);
 	nsinfo__zput(RC_CHK_ACCESS(dso)->nsinfo);
 	mutex_destroy(dso__lock(dso));
 	RC_CHK_FREE(dso);
@@ -2145,6 +2148,7 @@ size_t dso__shrink(struct dso *dso)
 		    symbols__try_delete_unannotated(dso__symbols(dso),
 						    dso__delete_inlines_and_srclines, dso)) {
 			dso__set_lazy_names(dso, DSO_LAZY_NAMES__NONE);
+			dso__free_lazy_symtab(dso);
 			atomic_store_explicit(&RC_CHK_ACCESS(dso)->loaded, false,
 					      memory_order_release);
 			freed++;
@@ -2536,6 +2540,31 @@ void dso__set_symsrc_filename(struct dso *dso, char *val)
 	dso__set_a2l_fails(dso, 0);
 }
 
+int dso__set_lazy_symtab(struct dso *dso, const char *path, dev_t dev, ino_t ino)
+{
+	struct dso_lazy_symtab *cur = RC_CHK_ACCESS(dso)->lazy_symtab;
+	struct dso_lazy_symtab *ls;
+	size_t len;
+
+	if (!path)
+		return -EINVAL;
+
+	if (cur && cur->dev == dev && cur->ino == ino && !strcmp(cur->path, path))
+		return 0;
+
+	len = strlen(path) + 1;
+	ls = malloc(sizeof(*ls) + len);
+	if (!ls)
+		return -ENOMEM;
+
+	ls->dev = dev;
+	ls->ino = ino;
+	memcpy(ls->path, path, len);
+	free(cur);
+	RC_CHK_ACCESS(dso)->lazy_symtab = ls;
+	return 0;
+}
+
 void dso__find_dbginfo_type(struct dso *dso)
 {
 	static const enum dso_binary_type dbginfo_types[] = {
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 3940bcafe99d..2d9f3561d0f5 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -326,6 +326,12 @@ struct dso_bpf_prog {
 	struct perf_env	*env;
 };
 
+struct dso_lazy_symtab {
+	dev_t		dev;
+	ino_t		ino;
+	char		path[];
+};
+
 struct auxtrace_cache;
 
 DECLARE_RC_STRUCT(dso) {
@@ -349,6 +355,8 @@ DECLARE_RC_STRUCT(dso) {
 	void		 *libdw;
 #endif
 	char		 *symsrc_filename;
+	/* Cached symtab source for lazy symbol name loading, under dso__lock. */
+	struct dso_lazy_symtab *lazy_symtab;
 	struct nsinfo	*nsinfo;
 	struct auxtrace_cache *auxtrace_cache;
 	union { /* Tool specific area */
@@ -660,6 +668,18 @@ static inline void dso__set_lazy_names(struct dso *dso, enum dso_lazy_names lazy
 	RC_CHK_ACCESS(dso)->lazy_names = lazy_names;
 }
 
+static inline const struct dso_lazy_symtab *dso__lazy_symtab(const struct dso *dso)
+{
+	return RC_CHK_ACCESS(dso)->lazy_symtab;
+}
+
+int dso__set_lazy_symtab(struct dso *dso, const char *path, dev_t dev, ino_t ino);
+
+static inline void dso__free_lazy_symtab(struct dso *dso)
+{
+	zfree(&RC_CHK_ACCESS(dso)->lazy_symtab);
+}
+
 static inline struct mutex *dso__lock(struct dso *dso)
 	__returns_ctx_lock(&RC_CHK_ACCESS(dso)->lock)
 {
diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
index e623fb04cfba..a3d453958714 100644
--- a/tools/perf/util/symbol-elf.c
+++ b/tools/perf/util/symbol-elf.c
@@ -4,9 +4,11 @@
 #include <errno.h>
 #include <stdlib.h>
 #include <string.h>
+#include <sys/stat.h>
 #include <unistd.h>
 #include <inttypes.h>
 
+#include <api/fs/fs.h>
 #include "compress.h"
 #include "dso.h"
 #include "libbfd.h"
@@ -1296,6 +1298,8 @@ int symsrc__init(struct symsrc *ss, struct dso *dso, const char *name,
 	GElf_Ehdr ehdr;
 	Elf *elf;
 	int fd;
+	struct stat st;
+	bool decompressed = false;
 
 	if (dso__needs_decompress(dso)) {
 		fd = dso__decompress_kmodule_fd(dso, name);
@@ -1303,6 +1307,7 @@ int symsrc__init(struct symsrc *ss, struct dso *dso, const char *name,
 			return -1;
 
 		type = dso__symtab_type(dso);
+		decompressed = true;
 	} else {
 		fd = open(name, O_RDONLY | O_CLOEXEC);
 		if (fd < 0) {
@@ -1398,6 +1403,15 @@ int symsrc__init(struct symsrc *ss, struct dso *dso, const char *name,
 	ss->ehdr   = ehdr;
 	ss->type   = type;
 	ss->chroot = false;
+	ss->stat_valid = false;
+	ss->dev    = 0;
+	ss->ino    = 0;
+	if (!decompressed && type != DSO_BINARY_TYPE__GNU_DEBUGDATA &&
+	    fstat(fd, &st) == 0 && S_ISREG(st.st_mode)) {
+		ss->dev = st.st_dev;
+		ss->ino = st.st_ino;
+		ss->stat_valid = true;
+	}
 
 	return 0;
 
@@ -1682,15 +1696,62 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
 	return err;
 }
 
+static int open_validated_symtab(const char *path,
+				 const struct dso_lazy_symtab *lazy_symtab)
+{
+	const char *procfs = procfs__mountpoint();
+	char proc_fd[PATH_MAX];
+	struct stat st;
+	int path_fd, fd;
+
+	/*
+	 * Open with O_PATH first so a concurrent swap to a FIFO or device node
+	 * cannot invoke f_op->open() before we verify S_ISREG and (dev, ino).
+	 */
+	path_fd = open(path, O_PATH | O_CLOEXEC);
+	if (path_fd < 0)
+		return -1;
+
+	if (fstat(path_fd, &st) != 0 || !S_ISREG(st.st_mode) ||
+	    (lazy_symtab &&
+	     (st.st_dev != lazy_symtab->dev || st.st_ino != lazy_symtab->ino))) {
+		close(path_fd);
+		return -1;
+	}
+
+	if (snprintf(proc_fd, sizeof(proc_fd), "%s/self/fd/%d",
+		     procfs ?: "/proc", path_fd) >= (int)sizeof(proc_fd)) {
+		close(path_fd);
+		return -1;
+	}
+
+	fd = open(proc_fd, O_RDONLY | O_CLOEXEC);
+	close(path_fd);
+	if (fd < 0)
+		return -1;
+
+	if (fstat(fd, &st) != 0 || !S_ISREG(st.st_mode) ||
+	    (lazy_symtab &&
+	     (st.st_dev != lazy_symtab->dev || st.st_ino != lazy_symtab->ino))) {
+		close(fd);
+		return -1;
+	}
+
+	return fd;
+}
+
 /*
- * A name that cannot be read becomes "[unknown]". The file name is built
- * again and opened in perf's mount namespace, so lazy names must only be
- * created for a symbol table file that perf opened there by that name.
+ * A name that cannot be read becomes "[unknown]". For ELF DSOs loaded via
+ * symsrc__init(), reuse the cached symtab path and verify via fstat() that the
+ * reopened file is still the same regular file (matching st_dev and st_ino)
+ * opened at load time, avoiding both per-lookup debuglink ELF re-parsing and
+ * path-replacement hazards (such as symlinks or FIFOs).
  */
 void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
 {
-	char *filename;
-	bool decomp;
+	const struct dso_lazy_symtab *lazy_symtab = dso__lazy_symtab(dso);
+	char *filename = NULL;
+	bool decomp = false;
 	int fd = -1;
 	size_t i;
 
@@ -1700,9 +1761,13 @@ void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
 	if (i == nr)
 		return;
 
-	filename = dso__get_filename(dso, "", &decomp, dso__symtab_type(dso));
-	if (filename)
-		fd = open(filename, O_RDONLY | O_CLOEXEC);
+	if (lazy_symtab) {
+		fd = open_validated_symtab(lazy_symtab->path, lazy_symtab);
+	} else {
+		filename = dso__get_filename(dso, "", &decomp, dso__symtab_type(dso));
+		if (filename)
+			fd = open_validated_symtab(filename, NULL);
+	}
 	if (fd >= 0) {
 		read_symbol_names(dso, fd, syms, nr);
 		close(fd);
@@ -1775,7 +1840,7 @@ static bool dso__can_reopen_symtab(struct dso *dso, struct symsrc *ss)
 {
 	struct nsinfo *nsi = dso__nsinfo(dso);
 
-	if (ss->chroot)
+	if (ss->chroot || !ss->stat_valid || !ss->name)
 		return false;
 	return (ss->type == DSO_BINARY_TYPE__BUILD_ID_CACHE ||
 		ss->type == DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO ||
@@ -1853,7 +1918,8 @@ dso__load_sym_internal(struct dso *dso, struct map *map, struct symsrc *syms_ss,
 
 	/* Names are read with pread(), so the string table must be stored as is. */
 	if (lazy_allowed && gelf_getshdr(sec, &strshdr) &&
-	    strshdr.sh_type == SHT_STRTAB && !(strshdr.sh_flags & SHF_COMPRESSED))
+	    strshdr.sh_type == SHT_STRTAB && !(strshdr.sh_flags & SHF_COMPRESSED) &&
+	    dso__set_lazy_symtab(dso, syms_ss->name, syms_ss->dev, syms_ss->ino) == 0)
 		lazy_names = true;
 
 	sec_strndx = elf_getscn(runtime_ss->elf, runtime_ss->ehdr.e_shstrndx);
@@ -2128,6 +2194,8 @@ dso__load_sym_internal(struct dso *dso, struct map *map, struct symsrc *syms_ss,
 		dso__set_lazy_names(dso, DSO_LAZY_NAMES__PENDING);
 		pr_debug2("%s: %d %s symbols with lazy names\n", dso__long_name(dso),
 			  nr_lazy, dynsym ? ".dynsym" : ".symtab");
+	} else if (dso__lazy_names(dso) != DSO_LAZY_NAMES__PENDING) {
+		dso__free_lazy_symtab(dso);
 	}
 	return nr;
 out_elf_end:
@@ -2136,6 +2204,8 @@ dso__load_sym_internal(struct dso *dso, struct map *map, struct symsrc *syms_ss,
 	/* The symbols inserted before the error stay in the DSO. */
 	if (nr_lazy)
 		dso__set_lazy_names(dso, DSO_LAZY_NAMES__PENDING);
+	else if (dso__lazy_names(dso) != DSO_LAZY_NAMES__PENDING)
+		dso__free_lazy_symtab(dso);
 	return -1;
 }
 
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index d468daf50ef2..209a3e072b4a 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -1317,6 +1317,7 @@ struct symbols *dso__named_symbols(struct dso *dso)
 			up_read(&symbols->lock);
 		}
 		dso__set_lazy_names(dso, DSO_LAZY_NAMES__EAGER);
+		dso__free_lazy_symtab(dso);
 		mutex_unlock(dso__lock(dso));
 	}
 	return symbols;
diff --git a/tools/perf/util/symsrc.h b/tools/perf/util/symsrc.h
index 94f51dfaef64..22889e3f7080 100644
--- a/tools/perf/util/symsrc.h
+++ b/tools/perf/util/symsrc.h
@@ -4,6 +4,7 @@
 
 #include <stdbool.h>
 #include <stddef.h>
+#include <sys/types.h>
 #include "dso.h"
 
 #ifdef HAVE_LIBELF_SUPPORT
@@ -37,6 +38,9 @@ struct symsrc {
 
 	bool		     adjust_symbols;
 	bool		     is_64_bit;
+	bool		     stat_valid;
+	dev_t		     dev;
+	ino_t		     ino;
 #endif
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

