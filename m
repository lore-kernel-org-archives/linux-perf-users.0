Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400847;
	b=l2Kv6iuyq70E4BXLK/wHtU5L0RUlx3ZD41+FknBtsihJoLpM4hAC2FOa0WAlwMkgd6BX
	 utTRmWCIwrtT8KPjGIGdoRh8uIw3bdP6yDytqB01BkaaItP0USXBB/eCF+qgr8P8P4Vhx
	 ADKlhhJJcDW2t6ukOUvwzGJvFFGqVDxbs/7653rLPKHbxtXaIbWKOmZvIlapYZrDIw/3t
	 MN7R+Offo+FiaOrGne3XPEP2m+kLlFN9/6Rva+Zq7tg7A5mIzDZg6vWcz2fH14M+9eJjP
	 wHjQfGBtbiaiexS6mtlFRG1TlEiFeEH+NRFCmHvszBACPvx4eWiBxiEoEvSsEISFoYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MP1QSCcF/HGyQoqEKySW7Swy8CezGDERpl9TaMSTK04=;
	b=gcGohCJZfdSvBknwfdSqqs10nTrY8EDtL6opJEC70DGLAV5g7HMNzG4jCX2JfKCOmnP7
	 /kuPDp8XOJ3vUFmsqviBmoydCjZnhzBoGoF3DxblHqq3wWIUvC0PMkTsayVTNFhUK0hMg
	 UbUtKuii4/F9IwZaWRl+zxWUNOeuB2B8hgZX0H+0rclDfAmxGBLcauI0taJsuc6LsoVr+
	 NV+E9bU4ajHHPx4hp7WmiXl0o+jez8Nv5RWVqVvELfDK0LDm54USWzti73R7TCoqFLEu6
	 MMk0rEJ6iL6dLrB0GCGCzB/T3dEbpWZavEMr/Yp4L1LU5M51TjYYCauR3GjXHHvf3rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYyIyDBB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257D960A6F65;
	Wed, 16 Dec 2026 06:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYyIyDBB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 819811F01579;
	Wed, 16 Dec 2026 06:00:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400846;
	bh=MP1QSCcF/HGyQoqEKySW7Swy8CezGDERpl9TaMSTK04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VYyIyDBBxA57owuXTPY1KTA2WFEBCYtlbnpBiZejSjMbk1QZ3yhI31hdeS0JS2QzI
	 kkxlJMdm9wvh/fh/pgqqsJZYmQt40DwPikAz96AJ3GChe8OCDNEzXguXgcP4mu+p1z
	 yZ7GaiZ3HaP675Zgf5rQ8G0Wqm7Ssw/Y+9dxGXBg85ckjS1auKEPyTVxCZjUtK2ZmR
	 b296P6f7pIHX1a44lzAaTBtyhDbsFBOXne3JlNTKoQGUcZ3Qd7iFOYM3pPUc68m01X
	 jMOvyjpzg8oLi2CuReX7Agl1kpOJr3fWSebx77HsNaWrwalz13oT4v4eojNpsTuWcF
	 pz4uGPU1OF5ZQ==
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
Subject: [PATCH v5 27/29] perf symbols: Use dso data cache in dso__load_symbol_names()
Date: Tue, 15 Dec 2026 22:00:28 -0800
Message-ID: <20261216060030.1035826-28-namhyung@kernel.org>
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
 tools/perf/util/symbol-elf.c | 82 +++++++++++++++++++++++-------------
 1 file changed, 53 insertions(+), 29 deletions(-)

diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
index e623fb04cfbacaa6..92f28160c1a1f56a 100644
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
@@ -1656,7 +1679,9 @@ static char *read_name_at(int fd, u64 off)
 	return NULL;
 }
 
-static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size_t nr)
+static int read_symbol_names(struct dso *dso, enum dso_binary_type type, int fd,
+			     struct symbol **syms, size_t nr,
+			     read_name_fn read_name)
 {
 	int err = 0;
 
@@ -1665,7 +1690,7 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
 
 		if (!symbol__needs_lazy_name(syms[i]))
 			continue;
-		name = read_name_at(fd, syms[i]->name_off);
+		name = read_name_at(dso, type, fd, syms[i]->name_off, read_name);
 		if (!name) {
 			pr_debug("%s: cannot read the symbol name at %#" PRIx64 "\n",
 				 dso__long_name(dso), syms[i]->name_off);
@@ -1683,15 +1708,14 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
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
@@ -1700,17 +1724,11 @@ void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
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
@@ -1722,7 +1740,8 @@ void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
  * symbols__fixup_duplicate() compares the names of symbols at the same
  * address only when their size, type and binding tie. Load those names.
  */
-static int dso__load_alias_names(struct dso *dso, int fd)
+static int dso__load_alias_names(struct dso *dso, enum dso_binary_type type,
+				 int fd)
 {
 	struct symbols *symbols = dso__symbols(dso);
 	unsigned int i, end, a, b;
@@ -1740,7 +1759,9 @@ static int dso__load_alias_names(struct dso *dso, int fd)
 				};
 
 				if (symbol__choice_needs_names(pair[0], pair[1]))
-					err = read_symbol_names(dso, fd, pair, 2);
+					err = read_symbol_names(dso, type, fd,
+								pair, 2,
+								read_name_bytes_fd);
 			}
 		}
 	}
@@ -1749,7 +1770,8 @@ static int dso__load_alias_names(struct dso *dso, int fd)
 }
 
 /* PLT synthesis names IRELATIVE slots after IFUNC symbols. Load those names. */
-static int dso__load_ifunc_names(struct dso *dso, int fd)
+static int dso__load_ifunc_names(struct dso *dso, enum dso_binary_type type,
+				 int fd)
 {
 	struct symbols *symbols = dso__symbols(dso);
 	int err = 0;
@@ -1759,15 +1781,17 @@ static int dso__load_ifunc_names(struct dso *dso, int fd)
 		struct symbol *pos = symbols->symbols[i];
 
 		if (symbol__type(pos) == STT_GNU_IFUNC || symbol__ifunc_alias(pos))
-			err = read_symbol_names(dso, fd, &pos, 1);
+			err = read_symbol_names(dso, type, fd, &pos, 1,
+						read_name_bytes_fd);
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
@@ -2207,10 +2231,10 @@ int dso__load_sym(struct dso *dso, struct map *map, struct symsrc *syms_ss,
 
 		symbols__fixup_end(dso__symbols(dso), false);
 		if (lazy && !symbol_conf.allow_aliases &&
-		    dso__load_alias_names(dso, syms_ss->fd))
+		    dso__load_alias_names(dso, syms_ss->type, syms_ss->fd))
 			return -1;
 		symbols__fixup_duplicate(dso__symbols(dso));
-		if (lazy && dso__load_ifunc_names(dso, syms_ss->fd))
+		if (lazy && dso__load_ifunc_names(dso, syms_ss->type, syms_ss->fd))
 			return -1;
 		if (kmap) {
 			/*
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

