Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455054;
	b=zTNEwxh/o9snES8GCtI/Dfk5riPy+enXaS5BYY6Kem2bdZjHeCTfWa01XafQO3+dqkXd
	 iJ1sz6s8D3hRVaswReotWy7lcJwIRcXLrTEH+u21VXpeIsPffclgKAT4YBovkqHe5HoZY
	 W4x73NbEjtPzJ2lAoo08zGzDLsu++uSkJEA2V5zMEjuS2m578a//iSemPU37iv/WItVnt
	 0s7MdRSpuTnfbxY9+2I0bB46ygjD+ED+1DklHnTA8FDuJDIQ+lIMxi1t6DNERO+umWseG
	 36eCX7Ho6SOcmzVpVT/GZESXIAUPNKmcSMWJk0gphZPtNx1eY8RSozJARFVwldS7d/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=erOoWm2vUgZQ5KOHNskfiRMKb2qHDSOjyxRiI4NFLN4=;
	b=rbblFfo4DGio+bg2RTwM+UFNqs6a3Fz0vLKlZk+0non+MfCkte0ceE/5Bg3EE87sSom8
	 mkr4U1CcZn1oLG6DASAsqxYJyN7OXpoN9Lti/UlWSOABye0wC29Vo6rRfrvo1hSkpBcIS
	 /2tNDB3Ah1wfSdPr3UExCdkzPWf+I5zVpCi67BqjVQLu86oYVRb3qjHonmnMYrkFxAOBI
	 4/6B/8QKzhjjDgsBPY0DtW1RVl6rRuy0VV6W6EXLsFxtNVU4+2jIiZMo3yMhPTy+VhcTU
	 mkLb+WNvsNViLy8QPVfVRrB4euySlYylNZuV+8R74s0THcKUoCf/F3ddsBv4Kmih1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxjBPwuR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8620F6077036;
	Wed, 16 Dec 2026 21:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxjBPwuR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09BB61F01568;
	Wed, 16 Dec 2026 21:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455054;
	bh=erOoWm2vUgZQ5KOHNskfiRMKb2qHDSOjyxRiI4NFLN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gxjBPwuRDiL92pwy65wm/cTd6690PfgvUy22GZ89KtvknoOG1ovy9nI6ACy9hbM/o
	 x0y//jC3wAZbir4XP11fmAtehpIIam2qG1zRi15U7RZb221yussx2XrLIurruE2Chq
	 /WMH28gCoc718xqeSZsNoCjikG5MRnDXiccICMHmlYPm6HUMkHaBw4gsgSgJtmJkVC
	 6p4G+xKteq6g/YcyGu0dSiBXV4+/u3FFWXH7C/r9EZ8Mu88MhiGH0+t+KFXdsPdFXP
	 XLY+itNohXr2pbL8ax7/El/TCIWcDDGiQiNf9t0cI8Pcuo6fx3Yj5UeaP9bc5R44bK
	 VoNxUF7sRkcfA==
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
Subject: [PATCH v7 27/29] perf symbols: Use dso data cache in dso__load_symbol_names()
Date: Wed, 16 Dec 2026 13:03:55 -0800
Message-ID: <20261216210357.1287996-28-namhyung@kernel.org>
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

Replace the per-lookup open(), pread(), close() sequence in
dso__load_symbol_names() with dso__data_read_offset_locked(), reading
dso__symtab_type(dso) once and passing it down.  Check
dso__data_size_locked() once upfront so an open failure does not retry
across all symbols, and bound buffer growth in read_name_at() to
SSIZE_MAX / 2 so size stays non-negative when passed to ssize_t readers.

Because callers of dso__load_symbol_names() hold dso__lock(dso), using
the locked DSO data helpers keeps dso__symtab_type(dso) protected
without adding a separate mutex to struct dso, while keeping the symbol
table file descriptor and read pages cached per binary type without
interfering with dso__binary_type(dso).

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/symbol-elf.c | 125 ++++++++++++++++++++++-------------
 1 file changed, 79 insertions(+), 46 deletions(-)

diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
index 3aaef6630c5354da..9558a5234b23c242 100644
--- a/tools/perf/util/symbol-elf.c
+++ b/tools/perf/util/symbol-elf.c
@@ -2,6 +2,7 @@
 #include <fcntl.h>
 #include <stdio.h>
 #include <errno.h>
+#include <limits.h>
 #include <stdlib.h>
 #include <string.h>
 #include <unistd.h>
@@ -1633,22 +1634,44 @@ static int dso__process_kernel_symbol(struct dso *dso, struct map *map,
 	return 0;
 }
 
-static char *read_name_at(int fd, u64 off)
+typedef ssize_t (*read_name_fn)(struct dso *dso, enum dso_binary_type type,
+				int fd, u64 off, char *buf, size_t size);
+
+static ssize_t read_name_bytes_fd(struct dso *dso __maybe_unused,
+				  enum dso_binary_type type __maybe_unused,
+				  int fd, u64 off, char *buf, size_t size)
+{
+	return pread(fd, buf, size, off);
+}
+
+static ssize_t read_name_bytes_cache(struct dso *dso, enum dso_binary_type type,
+				     int fd __maybe_unused, u64 off,
+				     char *buf, size_t size)
+	__must_hold(dso__lock(dso))
+{
+	return dso__data_read_offset_locked(dso, /*machine=*/NULL, type, off,
+					    (u8 *)buf, size);
+}
+
+static char *read_name_at(struct dso *dso, enum dso_binary_type type, int fd,
+			  u64 off, read_name_fn read_name)
 {
 	char small[256], *buf = NULL, *tmp;
 	size_t size = sizeof(small);
-	ssize_t n = pread(fd, small, size, off);
+	ssize_t n = read_name(dso, type, fd, off, small, size);
 
 	if (n > 0 && memchr(small, '\0', n))
 		return strdup(small);
 
 	while (n == (ssize_t)size) {
+		if (size > (size_t)SSIZE_MAX / 2)
+			break;
 		size *= 2;
 		tmp = realloc(buf, size);
 		if (!tmp)
 			break;
 		buf = tmp;
-		n = pread(fd, buf, size, off);
+		n = read_name(dso, type, fd, off, buf, size);
 		if (n > 0 && memchr(buf, '\0', n))
 			return buf;
 	}
@@ -1672,8 +1695,10 @@ static int load_raw_symbol_name(struct dso *dso, struct symbol *sym, const char
 	return 0;
 }
 
-static int read_symbol_names_unbuffered(struct dso *dso, int fd,
-					struct symbol **syms, size_t nr)
+static int read_symbol_names_unbuffered(struct dso *dso,
+					enum dso_binary_type type, int fd,
+					struct symbol **syms, size_t nr,
+					read_name_fn read_name)
 {
 	int err = 0;
 
@@ -1682,7 +1707,7 @@ static int read_symbol_names_unbuffered(struct dso *dso, int fd,
 
 		if (!symbol__needs_lazy_name(syms[i]))
 			continue;
-		name = read_name_at(fd, syms[i]->name_off);
+		name = read_name_at(dso, type, fd, syms[i]->name_off, read_name);
 		if (!name) {
 			pr_debug("%s: cannot read the symbol name at %#" PRIx64 "\n",
 				 dso__long_name(dso), syms[i]->name_off);
@@ -1711,8 +1736,10 @@ static int cmp_sym_name_off(const void *a, const void *b)
 	return 0;
 }
 
-static int load_buffered_lazy_name(struct dso *dso, int fd, struct symbol *sym,
-				   char *buf, u64 *buf_off, size_t *buf_len)
+static int load_buffered_lazy_name(struct dso *dso, enum dso_binary_type type,
+				   int fd, struct symbol *sym, char *buf,
+				   u64 *buf_off, size_t *buf_len,
+				   read_name_fn read_name)
 {
 	u64 off;
 	const char *raw = NULL;
@@ -1731,10 +1758,12 @@ static int load_buffered_lazy_name(struct dso *dso, int fd, struct symbol *sym,
 		size_t filled = 0;
 
 		while (filled < LAZY_NAME_READ_BUF_SIZE) {
-			ssize_t n = pread(fd, buf + filled,
-					  LAZY_NAME_READ_BUF_SIZE - filled,
-					  off + filled);
+			ssize_t n;
 
+			errno = 0;
+			n = read_name(dso, type, fd, off + filled,
+				      buf + filled,
+				      LAZY_NAME_READ_BUF_SIZE - filled);
 			if (n < 0) {
 				if (errno == EINTR)
 					continue;
@@ -1756,7 +1785,9 @@ static int load_buffered_lazy_name(struct dso *dso, int fd, struct symbol *sym,
 		*buf_len = filled;
 		if (!raw) {
 			if (filled == LAZY_NAME_READ_BUF_SIZE)
-				return read_symbol_names_unbuffered(dso, fd, &sym, 1);
+				return read_symbol_names_unbuffered(dso, type, fd,
+								    &sym, 1,
+								    read_name);
 
 			pr_debug("%s: cannot read the symbol name at %#" PRIx64 "\n",
 				 dso__long_name(dso), off);
@@ -1767,7 +1798,9 @@ static int load_buffered_lazy_name(struct dso *dso, int fd, struct symbol *sym,
 	return load_raw_symbol_name(dso, sym, raw);
 }
 
-static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size_t nr)
+static int read_symbol_names(struct dso *dso, enum dso_binary_type type, int fd,
+			     struct symbol **syms, size_t nr,
+			     read_name_fn read_name)
 {
 	struct symbol **sorted;
 	char *buf;
@@ -1782,14 +1815,16 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
 	if (lazy_cnt == 0)
 		return 0;
 	if (lazy_cnt < LAZY_NAME_BULK_MIN)
-		return read_symbol_names_unbuffered(dso, fd, syms, nr);
+		return read_symbol_names_unbuffered(dso, type, fd, syms, nr,
+						    read_name);
 
 	sorted = malloc(lazy_cnt * sizeof(*sorted));
 	buf = malloc(LAZY_NAME_READ_BUF_SIZE);
 	if (!sorted || !buf) {
 		free(sorted);
 		free(buf);
-		return read_symbol_names_unbuffered(dso, fd, syms, nr);
+		return read_symbol_names_unbuffered(dso, type, fd, syms, nr,
+						    read_name);
 	}
 
 	for (size_t i = 0; i < nr; i++) {
@@ -1799,8 +1834,8 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
 	qsort(sorted, lazy_cnt, sizeof(*sorted), cmp_sym_name_off);
 
 	for (size_t i = 0; i < lazy_cnt; i++) {
-		if (load_buffered_lazy_name(dso, fd, sorted[i], buf,
-					    &buf_off, &buf_len) < 0)
+		if (load_buffered_lazy_name(dso, type, fd, sorted[i], buf,
+					    &buf_off, &buf_len, read_name) < 0)
 			err = -1;
 	}
 
@@ -1810,15 +1845,14 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
 }
 
 /*
- * A name that cannot be read becomes "[unknown]". The file name is built
- * again and opened in perf's mount namespace, so lazy names must only be
- * created for a symbol table file that perf opened there by that name.
+ * A name that cannot be read becomes "[unknown]". Reading via the DSO data
+ * cache opens the file in perf's mount namespace unless dso_binary_type
+ * requires nsenter, so lazy names must only be created for a symbol table
+ * file that perf opened there by that name.
  */
 void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
 {
-	char *filename;
-	bool decomp;
-	int fd = -1;
+	enum dso_binary_type type;
 	size_t i;
 
 	/* Another thread can load the names before the caller takes the lock. */
@@ -1827,17 +1861,11 @@ void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
 	if (i == nr)
 		return;
 
-	filename = dso__get_filename(dso, "", &decomp, dso__symtab_type(dso));
-	if (filename)
-		fd = open(filename, O_RDONLY | O_CLOEXEC);
-	if (fd >= 0) {
-		read_symbol_names(dso, fd, syms, nr);
-		close(fd);
-	} else {
+	type = dso__symtab_type(dso);
+	if (dso__data_size_locked(dso, /*machine=*/NULL, type) < 0)
 		pr_debug("%s: cannot open the symbol table file\n", dso__long_name(dso));
-	}
-	if (filename)
-		dso__put_filename(dso, filename, decomp);
+	else
+		read_symbol_names(dso, type, /*fd=*/-1, syms, nr, read_name_bytes_cache);
 
 	for (i = 0; i < nr; i++) {
 		if (symbol__needs_lazy_name(syms[i]))
@@ -1916,8 +1944,8 @@ static const char *symsrc_strtabs__name(const struct symsrc_strtabs *st, u64 off
 	return NULL;
 }
 
-static int load_lazy_sym_from_strtabs(struct dso *dso, int fd,
-				      const struct symsrc_strtabs *st,
+static int load_lazy_sym_from_strtabs(struct dso *dso, enum dso_binary_type type,
+				      int fd, const struct symsrc_strtabs *st,
 				      struct symbol *sym)
 {
 	const char *raw;
@@ -1929,7 +1957,8 @@ static int load_lazy_sym_from_strtabs(struct dso *dso, int fd,
 	if (raw)
 		return load_raw_symbol_name(dso, sym, raw);
 
-	return read_symbol_names_unbuffered(dso, fd, &sym, 1);
+	return read_symbol_names_unbuffered(dso, type, fd, &sym, 1,
+					    read_name_bytes_fd);
 }
 
 #define LAZY_ALIAS_STACK_ENTRIES 16
@@ -2074,8 +2103,8 @@ static unsigned int dedup_lazy_alias_group(const struct symsrc_strtabs *st,
  * their names resident, and load names from memory only for distinct aliases
  * whose size, type, and binding tie in symbols__fixup_duplicate().
  */
-static int dso__load_alias_names(struct dso *dso, int fd,
-				 const struct symsrc_strtabs *st)
+static int dso__load_alias_names(struct dso *dso, enum dso_binary_type type,
+				 int fd, const struct symsrc_strtabs *st)
 {
 	struct symbols *symbols = dso__symbols(dso);
 	unsigned int i, end, write_idx = 0;
@@ -2133,7 +2162,8 @@ static int dso__load_alias_names(struct dso *dso, int fd,
 				int rank = symbol__attr_rank(sym);
 
 				if (rank < 0 || rank_cnt[rank] >= 2 || has_neg_len)
-					err = load_lazy_sym_from_strtabs(dso, fd, st, sym);
+					err = load_lazy_sym_from_strtabs(dso, type,
+									 fd, st, sym);
 			}
 		}
 	}
@@ -2149,8 +2179,8 @@ static int dso__load_alias_names(struct dso *dso, int fd,
 }
 
 /* PLT synthesis names IRELATIVE slots after IFUNC symbols. Load those names. */
-static int dso__load_ifunc_names(struct dso *dso, int fd,
-				 const struct symsrc_strtabs *st)
+static int dso__load_ifunc_names(struct dso *dso, enum dso_binary_type type,
+				 int fd, const struct symsrc_strtabs *st)
 {
 	struct symbols *symbols = dso__symbols(dso);
 	int err = 0;
@@ -2160,15 +2190,16 @@ static int dso__load_ifunc_names(struct dso *dso, int fd,
 		struct symbol *pos = symbols->symbols[i];
 
 		if (symbol__type(pos) == STT_GNU_IFUNC || symbol__ifunc_alias(pos))
-			err = load_lazy_sym_from_strtabs(dso, fd, st, pos);
+			err = load_lazy_sym_from_strtabs(dso, type, fd, st, pos);
 	}
 	up_read(&symbols->lock);
 	return err;
 }
 
 /*
- * dso__load_symbol_names() builds the file name again and opens it in perf's
- * mount namespace. At load time, perf opened the same file there if it is in
+ * dso__load_symbol_names() reads through the DSO data cache, which opens
+ * the file in perf's mount namespace unless dso_binary_type requires
+ * nsenter.  At load time, perf opened the same file there if it is in
  * the build-id cache or if the DSO needs no namespace switch, unless perf
  * found it through the chroot fallback.
  */
@@ -2612,10 +2643,12 @@ int dso__load_sym(struct dso *dso, struct map *map, struct symsrc *syms_ss,
 
 			symsrc__collect_strtabs(syms_ss, &strtabs);
 			if (!symbol_conf.allow_aliases &&
-			    dso__load_alias_names(dso, syms_ss->fd, &strtabs))
+			    dso__load_alias_names(dso, syms_ss->type,
+						  syms_ss->fd, &strtabs))
 				return -1;
 			symbols__fixup_duplicate(dso__symbols(dso));
-			if (dso__load_ifunc_names(dso, syms_ss->fd, &strtabs))
+			if (dso__load_ifunc_names(dso, syms_ss->type,
+						  syms_ss->fd, &strtabs))
 				return -1;
 		} else {
 			symbols__fixup_duplicate(dso__symbols(dso));
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

