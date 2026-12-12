Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052671;
	b=qhXGeYhx3g725wH7+59FJ6x6hayCa5L7XdVfP+q5Dqf91TIySqmfvfDgdJisDiqt8CHT
	 MNHeVLQxV+5LuwfclpcLbyOwd9FUJNRCzZ2V8n95M0DG04zYXzaG0Oy2PzC1xBU0VxOPq
	 p7gz7DUpuoQubhgGmK9XBa1Zo9dqwRNqG27Pk2T1CoSQX43nJ0xe1YdJAPem1BKmVp/Q9
	 gK2EXdEoehYfO5CSA+iTWtw451oEZVZvglGJNo9fw+I9ZSfCEMHQ769n1gYECaWIV0kIY
	 4sZfxUsrhNfFu7rOBYefFPKTJ+MYyy6RyC9vw0nKvQsuBziKxT53Qnkm81Jpw9smQqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GyoHsg4Yvz8kEU6I7iJbyXVX6TJWZCfT6TwZK7RLw8s=;
	b=peye7t8i3E5oyzhBxoc+SXVTIhEL73RotAatrd9xKLVk9wkolBHRu9dzWsCKcaQ3zqdx
	 /bN9Jms1dfKxVbfHw2D7PffuKOG8ZStnwqCeOdP3lirD1j1Q60bxr2s9fx2sHJUCuptBt
	 lHGVzgSRaJ6aLcd+l4hhdHOdmTbsZVlaB9a+zjT6XNEaXhlzgkzVq3LKiyJyzbRQMWO0r
	 jKfLcHyG4cfla6waS3Gp9nVs1f8pNlS0uXwgHaK+mzfS+GnoJnN6OBfkm7P4KS/x+qd/U
	 qDX3lt4Q8o0S2gb6GlYch4crHgN2E+CDCfYwsyOnhQg94P4ppa5JxqCLNBiL7UmoyUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiqafyHO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA7E606B4CD;
	Sat, 12 Dec 2026 05:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiqafyHO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AAC61F01564;
	Sat, 12 Dec 2026 05:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052670;
	bh=GyoHsg4Yvz8kEU6I7iJbyXVX6TJWZCfT6TwZK7RLw8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JiqafyHORxbKmaOV1/3uckseNRHxs+frgqxg5+70euG48tcGC4wXlw7V4ubhbzND3
	 FamXhUP4M4GV2pjlkKhWHV4vsk6Q8l/0psrMUh+UACOyLNxjCEYI/Qcn5oo9em1oGd
	 6cDRXBsQUyOhCbXT/NFbgCOkSSeZ4lzpNbn4OdXFKUm3wYbzlvwC8HndImExRHZS7s
	 pxgFsg96c+5Y5oYVh4LnfB9i74D1xuL6XuuVo+FjTraTgptBnd9uyG5K+EGMmF9v5b
	 75w+1DRAWlUiqw0WR1kDmIgzMjpxYy8NS5l5aK3aby8B/pYQk7A1LU3QSB7lj8XEfT
	 zh8TuqOE7dhUg==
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
Subject: [PATCH v3 24/26] perf symbols: Use dso data cache in dso__load_symbol_names()
Date: Fri, 11 Dec 2026 21:17:33 -0800
Message-ID: <20261212051736.195902-25-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261212051736.195902-1-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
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
across all symbols.

Because callers of dso__load_symbol_names() hold dso__lock(dso), using
the locked DSO data helpers keeps dso__symtab_type(dso) protected
without adding a separate mutex to struct dso, while keeping the symbol
table file descriptor and read pages cached per binary type without
interfering with dso__binary_type(dso).

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/symbol-elf.c | 79 +++++++++++++++++++++++-------------
 1 file changed, 50 insertions(+), 29 deletions(-)

diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
index e623fb04cfbacaa6..21eaffc5522f7304 100644
--- a/tools/perf/util/symbol-elf.c
+++ b/tools/perf/util/symbol-elf.c
@@ -1633,11 +1633,31 @@ static int dso__process_kernel_symbol(struct dso *dso, struct map *map,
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
@@ -1648,7 +1668,7 @@ static char *read_name_at(int fd, u64 off)
 		if (!tmp)
 			break;
 		buf = tmp;
-		n = pread(fd, buf, size, off);
+		n = read_name(dso, type, fd, off, buf, size);
 		if (n > 0 && memchr(buf, '\0', n))
 			return buf;
 	}
@@ -1656,7 +1676,9 @@ static char *read_name_at(int fd, u64 off)
 	return NULL;
 }
 
-static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size_t nr)
+static int read_symbol_names(struct dso *dso, enum dso_binary_type type, int fd,
+			     struct symbol **syms, size_t nr,
+			     read_name_fn read_name)
 {
 	int err = 0;
 
@@ -1665,7 +1687,7 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
 
 		if (!symbol__needs_lazy_name(syms[i]))
 			continue;
-		name = read_name_at(fd, syms[i]->name_off);
+		name = read_name_at(dso, type, fd, syms[i]->name_off, read_name);
 		if (!name) {
 			pr_debug("%s: cannot read the symbol name at %#" PRIx64 "\n",
 				 dso__long_name(dso), syms[i]->name_off);
@@ -1683,15 +1705,14 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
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
@@ -1700,17 +1721,11 @@ void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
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
@@ -1722,7 +1737,8 @@ void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
  * symbols__fixup_duplicate() compares the names of symbols at the same
  * address only when their size, type and binding tie. Load those names.
  */
-static int dso__load_alias_names(struct dso *dso, int fd)
+static int dso__load_alias_names(struct dso *dso, enum dso_binary_type type,
+				 int fd)
 {
 	struct symbols *symbols = dso__symbols(dso);
 	unsigned int i, end, a, b;
@@ -1740,7 +1756,9 @@ static int dso__load_alias_names(struct dso *dso, int fd)
 				};
 
 				if (symbol__choice_needs_names(pair[0], pair[1]))
-					err = read_symbol_names(dso, fd, pair, 2);
+					err = read_symbol_names(dso, type, fd,
+								pair, 2,
+								read_name_bytes_fd);
 			}
 		}
 	}
@@ -1749,7 +1767,8 @@ static int dso__load_alias_names(struct dso *dso, int fd)
 }
 
 /* PLT synthesis names IRELATIVE slots after IFUNC symbols. Load those names. */
-static int dso__load_ifunc_names(struct dso *dso, int fd)
+static int dso__load_ifunc_names(struct dso *dso, enum dso_binary_type type,
+				 int fd)
 {
 	struct symbols *symbols = dso__symbols(dso);
 	int err = 0;
@@ -1759,15 +1778,17 @@ static int dso__load_ifunc_names(struct dso *dso, int fd)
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
@@ -2207,10 +2228,10 @@ int dso__load_sym(struct dso *dso, struct map *map, struct symsrc *syms_ss,
 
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
2.56.1.987.g2ec0ab4260-goog

