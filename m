Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549438;
	b=mYRVrhUzSUa7uC72BE1DR9wXCUGXe5cAIlzjFq4hcyCaCh3z/BeGkjzneuAyFq5Ch7th
	 iCelPIkmuB5BkRjinLIfJeAmX1DvSo1vAzClsLrrfPwj8uyEFlVE45qUApfRwuerEQ/Pl
	 hQCJygEK/iXZAG8/wM3egPDN3mR49d8mb2PZoPryOT+QneQlRwuAXKrKKv6Hf1n4zEOQr
	 px0lc3r9YlKpxdDmwdZ2Mey720KXbxiBCEwHoZjOUvknCyhb8DigPxx4jyXaGD/dcVNcj
	 TViJolrRRrYO1UZIL/ivvGUIK6PCvGXqQ9/MqrY2gUOk73ULMldZpIXfjuAT00EnuOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xfcIIOtT5M9UJ5umWTba96MFVYeZvvHXjfG6A3KBNd0=;
	b=VvAaqvvh2g++9JrH8bGq4PlI7JY+x4vXR7uDrDHV6ZemNqZrr2Y2lD5KCr2ZiX+NdFse
	 7XBTdUM+8zOWZy6hbj6v2++Pu1y/QdaFM6SOhjMSQj98zWkRPfn5qigvVM2cJXtg8Bb8r
	 BVvLg54iqlDcqW13w/xN1eNs/Orn55tlfJZ7WzjIsKOfYvFbgSChh3sP7tc71UUDXLnKG
	 h7uJPngne0Dv7BgTSkgQZYAzzbhSP6qlJ+MJuIud9NUe2UPvXR+2amU+A+4hcez3/ljOH
	 Gfah+8blh5JDXmTAhs0tN9C90i0WHdV6I7HGxD8Lb4lmBjmSrHtAubAV0dOoxTjV1HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPX1193d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE59960A3821;
	Thu, 17 Dec 2026 23:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPX1193d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1C5B1F00AF9;
	Thu, 17 Dec 2026 23:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549438;
	bh=xfcIIOtT5M9UJ5umWTba96MFVYeZvvHXjfG6A3KBNd0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FPX1193d29/s+x1wwNEwe+awX2tZtt7ANgtP1bSVmlFRDa8Mho1q2aPg/oiBrbWny
	 Uf0V/bmJKFCuPB5FNd/Y1FUKd8FKNqnSQ+QwcyVkfN88eo6GtPj8r0FZjHWAdn8aB4
	 Sg6UDM6dej5/bnG8G6EHJeCUeVNgkrLyi6ukucWRDOsVwEK/DxsFrK4WwiIsCwydla
	 FLUEyJJknGH5QE+XAKPhu7dck4hIPaJTqbnryMJ+HtvWXVS8eXOdqan4Sk0KZuMOJN
	 0ks0rHyX5JGLIjPnLaJ7Plx+nXs0lJo3Zc++HP3jDy5oSHTL3x5T/DmCQ+hNTTKlX7
	 Y1qyNMZkqK8EQ==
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
Subject: [PATCH v8 17/19] perf symbols: Use dso data cache in dso__load_symbol_names()
Date: Thu, 17 Dec 2026 15:17:01 -0800
Message-ID: <20261217231703.1736290-18-namhyung@kernel.org>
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

Replace the per-lookup open(), pread(), close() sequence in
dso__load_symbol_names() with dso__data_read_offset_locked(), reading
dso__symtab_type(dso) once and passing it down.  Check
dso__data_size_locked() once upfront so an open failure does not retry
across all symbols, and bound buffer growth in read_name_at() to
SSIZE_MAX / 2 so size stays non-negative when passed to ssize_t readers.

Bulk loads read each remaining name only once before the DSO switches
to eager names, so read them directly through the cached file
descriptor with dso__data_pread_locked() instead of filling the DSO data
cache with 4 KiB pages for every 32 KiB refill.  Stop at the first
-EMFILE so a single call does not use up the open retries of the entry.

Because callers of dso__load_symbol_names() hold dso__lock(dso), using
the locked DSO data helpers keeps dso__symtab_type(dso) protected
without adding a separate mutex to struct dso, while keeping the symbol
table file descriptor and read pages cached per binary type without
interfering with dso__binary_type(dso).

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/symbol-elf.c | 156 ++++++++++++++++++++++++-----------
 1 file changed, 106 insertions(+), 50 deletions(-)

diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
index 3aaef6630c5354da..5ffb00c7cb3a5b70 100644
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
@@ -1633,25 +1634,59 @@ static int dso__process_kernel_symbol(struct dso *dso, struct map *map,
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
+static ssize_t read_name_bytes_direct(struct dso *dso, enum dso_binary_type type,
+				      int fd __maybe_unused, u64 off,
+				      char *buf, size_t size)
+	__must_hold(dso__lock(dso))
+{
+	return dso__data_pread_locked(dso, /*machine=*/NULL, type, off,
+				      (u8 *)buf, size);
+}
+
+static char *read_name_at(struct dso *dso, enum dso_binary_type type, int fd,
+			  u64 off, read_name_fn read_name, int *err_out)
 {
 	char small[256], *buf = NULL, *tmp;
 	size_t size = sizeof(small);
-	ssize_t n = pread(fd, small, size, off);
+	ssize_t n = read_name(dso, type, fd, off, small, size);
 
+	*err_out = 0;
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
+	if (n < 0)
+		*err_out = (int)n;
 	free(buf);
 	return NULL;
 }
@@ -1672,21 +1707,27 @@ static int load_raw_symbol_name(struct dso *dso, struct symbol *sym, const char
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
 
 	for (size_t i = 0; i < nr; i++) {
 		char *name, *demangled;
+		int read_err;
 
 		if (!symbol__needs_lazy_name(syms[i]))
 			continue;
-		name = read_name_at(fd, syms[i]->name_off);
+		name = read_name_at(dso, type, fd, syms[i]->name_off, read_name,
+				    &read_err);
 		if (!name) {
 			pr_debug("%s: cannot read the symbol name at %#" PRIx64 "\n",
 				 dso__long_name(dso), syms[i]->name_off);
-			err = -1;
+			err = read_err ?: -1;
+			if (read_err == -EMFILE)
+				break;
 			continue;
 		}
 		demangled = dso__demangle_sym(dso, /*kmodule=*/0, name);
@@ -1711,8 +1752,10 @@ static int cmp_sym_name_off(const void *a, const void *b)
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
@@ -1731,17 +1774,19 @@ static int load_buffered_lazy_name(struct dso *dso, int fd, struct symbol *sym,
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
-				if (errno == EINTR)
+				if (n == -EINTR || (n == -1 && errno == EINTR))
 					continue;
 				*buf_len = 0;
 				pr_debug("%s: cannot read the symbol name at %#" PRIx64 "\n",
 					 dso__long_name(dso), off);
-				return -1;
+				return (int)n;
 			}
 			if (n == 0)
 				break;
@@ -1756,7 +1801,9 @@ static int load_buffered_lazy_name(struct dso *dso, int fd, struct symbol *sym,
 		*buf_len = filled;
 		if (!raw) {
 			if (filled == LAZY_NAME_READ_BUF_SIZE)
-				return read_symbol_names_unbuffered(dso, fd, &sym, 1);
+				return read_symbol_names_unbuffered(dso, type, fd,
+								    &sym, 1,
+								    read_name);
 
 			pr_debug("%s: cannot read the symbol name at %#" PRIx64 "\n",
 				 dso__long_name(dso), off);
@@ -1767,7 +1814,9 @@ static int load_buffered_lazy_name(struct dso *dso, int fd, struct symbol *sym,
 	return load_raw_symbol_name(dso, sym, raw);
 }
 
-static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size_t nr)
+static int read_symbol_names(struct dso *dso, enum dso_binary_type type, int fd,
+			     struct symbol **syms, size_t nr,
+			     read_name_fn read_name, read_name_fn bulk_read_name)
 {
 	struct symbol **sorted;
 	char *buf;
@@ -1782,14 +1831,16 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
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
+						    bulk_read_name);
 	}
 
 	for (size_t i = 0; i < nr; i++) {
@@ -1799,9 +1850,14 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
 	qsort(sorted, lazy_cnt, sizeof(*sorted), cmp_sym_name_off);
 
 	for (size_t i = 0; i < lazy_cnt; i++) {
-		if (load_buffered_lazy_name(dso, fd, sorted[i], buf,
-					    &buf_off, &buf_len) < 0)
-			err = -1;
+		int ret = load_buffered_lazy_name(dso, type, fd, sorted[i], buf,
+						  &buf_off, &buf_len,
+						  bulk_read_name);
+		if (ret < 0) {
+			err = ret;
+			if (ret == -EMFILE)
+				break;
+		}
 	}
 
 	free(buf);
@@ -1810,15 +1866,14 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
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
@@ -1827,17 +1882,13 @@ void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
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
+		read_symbol_names(dso, type, /*fd=*/-1, syms, nr,
+				  read_name_bytes_cache,
+				  read_name_bytes_direct);
 
 	for (i = 0; i < nr; i++) {
 		if (symbol__needs_lazy_name(syms[i]))
@@ -1916,8 +1967,8 @@ static const char *symsrc_strtabs__name(const struct symsrc_strtabs *st, u64 off
 	return NULL;
 }
 
-static int load_lazy_sym_from_strtabs(struct dso *dso, int fd,
-				      const struct symsrc_strtabs *st,
+static int load_lazy_sym_from_strtabs(struct dso *dso, enum dso_binary_type type,
+				      int fd, const struct symsrc_strtabs *st,
 				      struct symbol *sym)
 {
 	const char *raw;
@@ -1929,7 +1980,8 @@ static int load_lazy_sym_from_strtabs(struct dso *dso, int fd,
 	if (raw)
 		return load_raw_symbol_name(dso, sym, raw);
 
-	return read_symbol_names_unbuffered(dso, fd, &sym, 1);
+	return read_symbol_names_unbuffered(dso, type, fd, &sym, 1,
+					    read_name_bytes_fd);
 }
 
 #define LAZY_ALIAS_STACK_ENTRIES 16
@@ -2074,8 +2126,8 @@ static unsigned int dedup_lazy_alias_group(const struct symsrc_strtabs *st,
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
@@ -2133,7 +2185,8 @@ static int dso__load_alias_names(struct dso *dso, int fd,
 				int rank = symbol__attr_rank(sym);
 
 				if (rank < 0 || rank_cnt[rank] >= 2 || has_neg_len)
-					err = load_lazy_sym_from_strtabs(dso, fd, st, sym);
+					err = load_lazy_sym_from_strtabs(dso, type,
+									 fd, st, sym);
 			}
 		}
 	}
@@ -2149,8 +2202,8 @@ static int dso__load_alias_names(struct dso *dso, int fd,
 }
 
 /* PLT synthesis names IRELATIVE slots after IFUNC symbols. Load those names. */
-static int dso__load_ifunc_names(struct dso *dso, int fd,
-				 const struct symsrc_strtabs *st)
+static int dso__load_ifunc_names(struct dso *dso, enum dso_binary_type type,
+				 int fd, const struct symsrc_strtabs *st)
 {
 	struct symbols *symbols = dso__symbols(dso);
 	int err = 0;
@@ -2160,15 +2213,16 @@ static int dso__load_ifunc_names(struct dso *dso, int fd,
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
@@ -2612,10 +2666,12 @@ int dso__load_sym(struct dso *dso, struct map *map, struct symsrc *syms_ss,
 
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
2.98.0.rc1.299.g237ac43ce3-goog

