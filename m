Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272996;
	b=SHkOe95cDvw2ax7EjaMSP1RDFuq5MY4og4o1bOAfH3v4D6D1LxRp/Q2d617hatJUYxYu
	 P/mJfHQR8Ji7veR4+L3PUhp3quaLWaAqyO2itsiV4d+46k2TAzGsMnBO7tzW0AsucddZM
	 v6cxVUUJ4hoHlg8q7hcuOjA5Ahg6ksi5zWcmEAmWjdnaxBBmw0dBq0moer7o1j2WgLSrR
	 ayK+knfT8WINFZqZPhdS/8wWTiYTIcOBTkjfb5yfWjlGbsU5h911L9SQ7meAeIT4cXsQv
	 tQvJ7MaW616YLSYYaiVJW1dxZgJOVF1QMzYUKr960wenLjG+67Cx1u0CRq6T0flPj2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Hd27IAIuID30mbKrxqz2/29+TFFEndgP2nSQx5ZfI0I=;
	b=0qw2OXCWzoStSQfGXa5esgjmaazm7I+FPZ457COPTeYLWO9TOzxN3jizteNpbBajJmd4
	 vJkJ/Ezabyzo4NAjSRHNHK6OBiAYyPET1tDORa/MIzWnCGCkDKXIrNdIRfy2VdkHv1tbV
	 GocDtscPljYled5DW5YK2wo/i8PAlRqgJ4lyhFgXfZ13IyA+jCVnA026Adt/+AeePFb2/
	 C4Y7DmX0HYS1kDSgmSe1YNuYU5zVn6t1M74Xt8F4G8jhHfakaob4vH/o59iv5pSANLZcA
	 WTYe5N8VCguIQaBszNGSmStMGTODyczfRaA23mf0GVuYLO6+yKF67YQcjwv1L6BRrow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ymr1aXM6;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09D860A2603
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F09D860A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ymr1aXM6
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso5436778eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272995; x=1797877795; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hd27IAIuID30mbKrxqz2/29+TFFEndgP2nSQx5ZfI0I=;
        b=Ymr1aXM6KtFu2mySjbfRY3WlWilYMOcds3H5LQ1wawcFa3WI98fnF1KWtDrL68/3uR
         FbnLvl+1Lqrxh6pVFmX5+w2NqNg5QJ1+Eq1A1URrMWhuqbXFWZ8g/6pDbX6fd5DbQ1QY
         A+01FiHtMzWmOhidOZX8E7HWrs6QdfA3o6YQKonURKlyJ3rITG1wZL1ExAfB+NKO3p4M
         0iLztt2LAb1YxobsmDtofhRSqOK37/gTLhtOTSeCORuxQGjqLavHBBuqVr3ZPLtJtn1K
         KSLlM747uflHuh0HZf0pNa8ZVGZWlHxHiaTUPAa65qgV71AvtH7To3Z78Sp4S7D2w2om
         QRyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272995; x=1797877795;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hd27IAIuID30mbKrxqz2/29+TFFEndgP2nSQx5ZfI0I=;
        b=X+165LspX8RpEi2DUYiP+1Cib91feqRJFVm/o8H2dxLeAczmhG0RseYXHWU8QVciqy
         mhOQDd6Kx1muXyVWcvZuSBXVev16sr7mFiggcd+b0c1esuzQ5MxLTpfv+fTahNkA5dov
         aGPRC2NV1P/+1G/JpyYC6ItOoTy9fVYD2nXhQVRT5KKT/bz4sJiZLqBmQwr8KXD9citP
         IbAkwf2136N7Fy2F5xzQaCklSxTF4r5qBA/8EWEk2Z+2Fo03oOFLx1e9kbp4v1hjySi7
         Rrd9Wn/k4vIANnBZWbLwS7J7vcLu3AkyQkbNyx0vBnm7XVDWSbsXqVEsiXD6fC6jttJx
         jw/w==
X-Gm-Message-State: AB4q+uH+cmi4YqgG7QTnuW9gRv0W06G8O2OHxOlWOZhBEDphdhq1RVIa
	r+c+CpfiAXNfnPqJTYtgJ/m/BAg7Ar0uVhR1oCh5/1FMqFiubXsew/7bcqjLtsF23akzMn8AjIt
	cTc6oqzkIiQ==
X-Received: from dybun13.prod.google.com ([2002:a05:7300:f3cd:b0:383:9b3f:7909])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:fa08:b0:387:2d4d:596e
 with SMTP id 5a478bee46e88-389fc99d93fmr8772684eec.38.1797272994699; Mon, 14
 Dec 2026 10:29:54 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:18 -0800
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
Message-ID: <20261214182919.602130-15-irogers@google.com>
Subject: [PATCH v13 14/15] perf symbol: Avoid per-symbol pread() for bulk and
 alias lazy names
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Lazy symbol loading previously called read_name_at() (at least one
pread() syscall and heap allocation per symbol) in three places that
touch many symbols at once:
1. Bulk promotion via dso__named_symbols() -> dso__load_symbol_names()
   (used by dso__sort_by_name(), perf probe --funcs, etc.), causing
   O(N) pread() syscalls on large binaries.
2. dso__load_alias_names() during dso__load_sym(), where unstripped
   shared libraries and -rdynamic binaries insert matching .symtab and
   .dynsym entries for every exported symbol, triggering two pread()s,
   heap allocations, and demangle calls per exported symbol and leaving
   every surviving exported symbol permanently eager in memory.
3. dso__load_ifunc_names() during dso__load_sym().

Fix all three:
- In read_symbol_names(), when more than one lazy symbol needs loading,
  sort the lazy symbol pointers by ascending name_off and read through
  a 32 KiB sequential pread() buffer (falling back to read_name_at()
  for names exceeding 32 KiB or on allocation failure), demangling
  directly from the buffer without an extra strdup()/free().
- In dso__load_sym(), collect syms_ss's already-loaded .strtab/.dynstr
  Elf_Data buffers via symsrc__collect_strtabs():
  - Deduplicate exact lazy duplicates (matching end, type, binding,
    arch_sym, and raw ELF name) in place for non-IFUNC groups so
    surviving exported symbols remain lazy with zero pread(),
    allocation, or demangling. Groups containing STT_GNU_IFUNC are kept
    intact so symbols__fixup_duplicate() preserves exact ifunc_alias
    propagation order.
  - Resolve true distinct aliases and IFUNC names directly from the
    in-memory Elf_Data string tables without pread().
- Add a unit test in tools/perf/tests/symbol-lazy.c exercising bulk
  reads across multiple 32 KiB refills, non-monotonic offsets, and a
  >32 KiB symbol name.

Release-build A/B benchmarks (taskset -c 0, warm page cache, comparing
this commit against its parent):

1. perf bench internals symbols -i 15 -n 0 (RSS in KB; pread64 over 1
   load+sort iteration via strace -c):

  Target / Mode           Load      Load RSS  Sort      Sort RSS  pread64
  ----------------------  --------  --------  --------  --------  -------
  perf (15k .symtab, 864 .dynsym):
    eager                  4.02 ms    77,200   1.71 ms    77,264        2
    lazy before            2.10 ms    77,020  10.31 ms    77,916   13,829
    lazy after             1.84 ms    77,076   5.01 ms    78,484       18
  unstripped C++ .so (10k exported syms in both .symtab & .dynsym):
    eager                 19.01 ms    78,952   3.14 ms    78,952        2
    lazy before           21.51 ms    78,436   0.67 ms    78,436   40,015
    lazy after             2.58 ms    77,624   5.01 ms    78,072       20
  libclang-cpp.so.21.1 (46,844 .dynsym):
    eager                 42.28 ms    88,160   6.44 ms    88,160        2
    lazy before           10.48 ms    82,624  99.88 ms    91,136   48,666
    lazy after             8.64 ms    83,196  35.40 ms    87,440      132
  libLLVM.so.21.1 (56,234 .dynsym):
    eager                 50.98 ms    89,596  10.13 ms    90,044        2
    lazy before           11.59 ms    82,140  71.45 ms    91,772   59,621
    lazy after             9.47 ms    83,668  45.02 ms    93,972      127

  On the unstripped C++ shared library, in-memory Elf_Data duplicate
  removal cuts lazy DSO load time by 8.3x (21.51 -> 2.58 ms), reduces
  load Max RSS by 812 KB, and cuts pread64 calls by 2,000x (40,015 ->
  20) because exported symbols stay lazy instead of being eagerly
  pread() and demangled twice in dso__load_alias_names().

2. perf probe --no-pager -x <bin> --funcs --filter '*' (9-run median):

  Target / Mode           Median    pread64
  ----------------------  --------  -------
  perf (14,027 funcs):
    eager                  26.5 ms        2
    lazy before            34.1 ms   13,343
    lazy after             27.4 ms       19
  libLLVM.so.21.1 (56,175 funcs):
    eager                 105.5 ms        2
    lazy before           129.5 ms   56,105
    lazy after            101.5 ms      127

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/symbol-lazy.c |  72 ++++++-
 tools/perf/util/symbol-elf.c   | 331 ++++++++++++++++++++++++++++++---
 2 files changed, 371 insertions(+), 32 deletions(-)

diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-lazy.c
index b98fe604098f..c5217340ffb9 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -91,7 +91,8 @@ static void lazy_fixture__exit(struct lazy_fixture *f)
  * whose symbol table file is that file. Name i is @len[i] characters long,
  * or has no terminating NUL before the end of the file if @len[i] is 0.
  */
-static int lazy_fixture__init(struct lazy_fixture *f, const size_t *len, size_t nr)
+static int lazy_fixture__init_opts(struct lazy_fixture *f, const size_t *len,
+				   size_t nr, bool reverse_addrs)
 {
 	u64 off = 1;
 	size_t i;
@@ -119,24 +120,25 @@ static int lazy_fixture__init(struct lazy_fixture *f, const size_t *len, size_t
 	dso__set_symtab_type(f->dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO);
 
 	for (i = 0; i < nr; i++) {
-		size_t n = len[i] ?: 32;
+		size_t idx = reverse_addrs ? (nr - 1 - i) : i;
+		size_t n = len[idx] ?: 32;
 		struct symbol *sym;
 
-		f->names[i] = malloc(n + 1);
-		if (!f->names[i])
+		f->names[idx] = malloc(n + 1);
+		if (!f->names[idx])
 			goto out_close;
 		for (size_t j = 0; j < n; j++)
-			f->names[i][j] = 'a' + (i + j) % 26;
-		f->names[i][n] = '\0';
-		if (fwrite(f->names[i], 1, n + !!len[i], fp) != n + !!len[i])
+			f->names[idx][j] = 'a' + (idx + j) % 26;
+		f->names[idx][n] = '\0';
+		if (fwrite(f->names[idx], 1, n + !!len[idx], fp) != n + !!len[idx])
 			goto out_close;
 
-		sym = symbol__new_lazy(LAZY_SYM_START + i * LAZY_SYM_SIZE,
+		sym = symbol__new_lazy(LAZY_SYM_START + idx * LAZY_SYM_SIZE,
 				       LAZY_SYM_SIZE, STB_GLOBAL, STT_FUNC, off);
 		if (!sym)
 			goto out_close;
 		symbols__insert(dso__symbols(f->dso), sym);
-		off += n + !!len[i];
+		off += n + !!len[idx];
 	}
 	dso__set_lazy_names(f->dso, DSO_LAZY_NAMES__PENDING);
 	dso__set_loaded(f->dso);
@@ -152,6 +154,11 @@ static int lazy_fixture__init(struct lazy_fixture *f, const size_t *len, size_t
 	return -1;
 }
 
+static int lazy_fixture__init(struct lazy_fixture *f, const size_t *len, size_t nr)
+{
+	return lazy_fixture__init_opts(f, len, nr, /*reverse_addrs=*/false);
+}
+
 /* Add a lazy symbol at index @i whose name is past the end of the file. */
 static int lazy_fixture__add_unreadable(struct lazy_fixture *f, size_t i)
 {
@@ -753,6 +760,52 @@ static int test__symbol_lazy_reopen_validation(struct test_suite *test __maybe_u
 	return ret;
 }
 
+/*
+ * Exercise buffered bulk read_symbol_names() across multiple 32 KiB read
+ * refills, non-monotonic file offsets, and a name exceeding the 32 KiB buffer.
+ */
+static int test__symbol_lazy_bulk_read(struct test_suite *test __maybe_unused,
+				       int subtest __maybe_unused)
+{
+	bool saved_lazy = symbol_conf.lazy_load_symbols;
+	const size_t nr = 600;
+	size_t *len = NULL;
+	struct lazy_fixture f;
+	struct lazy_walk walk = { .nr_ok = nr, };
+	int ret = TEST_FAIL;
+
+	len = calloc(nr, sizeof(*len));
+	if (!len)
+		return TEST_FAIL;
+
+	for (size_t i = 0; i < nr; i++)
+		len[i] = 100 + (i * 37) % 150;
+	/* Include one symbol name larger than the 32 KiB bulk read buffer (and <= UINT16_MAX). */
+	len[nr / 2] = 40000;
+
+	symbol_conf.lazy_load_symbols = true;
+	if (lazy_fixture__init_opts(&f, len, nr, /*reverse_addrs=*/true))
+		goto out_free;
+
+	/* Trigger bulk promotion via dso__sort_by_name(). */
+	dso__sort_by_name(f.dso);
+	walk.f = &f;
+	dso__for_each_symbol(f.dso, lazy_walk_cb, &walk);
+	if (walk.failed || walk.i != nr) {
+		pr_debug("bulk lazy read verification failed (walk.i=%zu, failed=%d)\n",
+			 walk.i, walk.failed);
+		goto out_exit;
+	}
+
+	ret = TEST_OK;
+out_exit:
+	lazy_fixture__exit(&f);
+out_free:
+	free(len);
+	symbol_conf.lazy_load_symbols = saved_lazy;
+	return ret;
+}
+
 #endif
 
 static struct test_case tests__symbol_lazy[] = {
@@ -763,6 +816,7 @@ static struct test_case tests__symbol_lazy[] = {
 	TEST_CASE("Lazy and eager symbol parity", symbol_lazy_parity),
 	TEST_CASE("Lazy symbol names after a failed open", symbol_lazy_open_failed),
 	TEST_CASE("Lazy symbol reopen file validation", symbol_lazy_reopen_validation),
+	TEST_CASE("Lazy symbol bulk read", symbol_lazy_bulk_read),
 #endif
 	{ .name = NULL, }
 };
diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
index a3d453958714..82b71ad62b34 100644
--- a/tools/perf/util/symbol-elf.c
+++ b/tools/perf/util/symbol-elf.c
@@ -1670,7 +1670,23 @@ static char *read_name_at(int fd, u64 off)
 	return NULL;
 }
 
-static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size_t nr)
+#define LAZY_NAME_READ_BUF_SIZE	(32 * 1024)
+
+static int load_raw_symbol_name(struct dso *dso, struct symbol *sym, const char *raw)
+{
+	char *name = dso__demangle_sym(dso, /*kmodule=*/0, raw);
+
+	if (!name) {
+		name = strdup(raw);
+		if (!name)
+			return -1;
+	}
+	symbol__set_loaded_name(sym, name);
+	return 0;
+}
+
+static int read_symbol_names_unbuffered(struct dso *dso, int fd,
+					struct symbol **syms, size_t nr)
 {
 	int err = 0;
 
@@ -1696,6 +1712,101 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
 	return err;
 }
 
+static int cmp_sym_name_off(const void *a, const void *b)
+{
+	const struct symbol *sa = *(const struct symbol *const *)a;
+	const struct symbol *sb = *(const struct symbol *const *)b;
+
+	if (sa->name_off < sb->name_off)
+		return -1;
+	if (sa->name_off > sb->name_off)
+		return 1;
+	return 0;
+}
+
+static int load_buffered_lazy_name(struct dso *dso, int fd, struct symbol *sym,
+				   char *buf, u64 *buf_off, size_t *buf_len)
+{
+	u64 off;
+	const char *raw = NULL;
+
+	if (!symbol__needs_lazy_name(sym))
+		return 0;
+	off = sym->name_off;
+
+	if (*buf_len > 0 && off >= *buf_off && off - *buf_off < *buf_len) {
+		size_t pos = off - *buf_off;
+
+		if (memchr(buf + pos, '\0', *buf_len - pos))
+			raw = buf + pos;
+	}
+	if (!raw) {
+		ssize_t n = pread(fd, buf, LAZY_NAME_READ_BUF_SIZE, off);
+
+		if (n <= 0) {
+			*buf_len = 0;
+			pr_debug("%s: cannot read the symbol name at %#" PRIx64 "\n",
+				 dso__long_name(dso), off);
+			return -1;
+		}
+		*buf_off = off;
+		*buf_len = n;
+		if (!memchr(buf, '\0', *buf_len)) {
+			if (*buf_len == LAZY_NAME_READ_BUF_SIZE)
+				return read_symbol_names_unbuffered(dso, fd, &sym, 1);
+
+			pr_debug("%s: cannot read the symbol name at %#" PRIx64 "\n",
+				 dso__long_name(dso), off);
+			return -1;
+		}
+		raw = buf;
+	}
+
+	return load_raw_symbol_name(dso, sym, raw);
+}
+
+static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size_t nr)
+{
+	struct symbol **sorted;
+	char *buf;
+	size_t lazy_cnt = 0, idx = 0, buf_len = 0;
+	u64 buf_off = 0;
+	int err = 0;
+
+	for (size_t i = 0; i < nr; i++) {
+		if (symbol__needs_lazy_name(syms[i]))
+			lazy_cnt++;
+	}
+	if (lazy_cnt == 0)
+		return 0;
+	if (lazy_cnt == 1)
+		return read_symbol_names_unbuffered(dso, fd, syms, nr);
+
+	sorted = malloc(lazy_cnt * sizeof(*sorted));
+	buf = malloc(LAZY_NAME_READ_BUF_SIZE);
+	if (!sorted || !buf) {
+		free(sorted);
+		free(buf);
+		return read_symbol_names_unbuffered(dso, fd, syms, nr);
+	}
+
+	for (size_t i = 0; i < nr; i++) {
+		if (symbol__needs_lazy_name(syms[i]))
+			sorted[idx++] = syms[i];
+	}
+	qsort(sorted, lazy_cnt, sizeof(*sorted), cmp_sym_name_off);
+
+	for (size_t i = 0; i < lazy_cnt; i++) {
+		if (load_buffered_lazy_name(dso, fd, sorted[i], buf,
+					    &buf_off, &buf_len) < 0)
+			err = -1;
+	}
+
+	free(buf);
+	free(sorted);
+	return err;
+}
+
 static int open_validated_symtab(const char *path,
 				 const struct dso_lazy_symtab *lazy_symtab)
 {
@@ -1783,38 +1894,205 @@ void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
 	}
 }
 
+struct symsrc_strtab {
+	u64         offset;
+	size_t      size;
+	const char *buf;
+};
+
+struct symsrc_strtabs {
+	struct symsrc_strtab tables[2];
+	size_t nr;
+};
+
+static void symsrc__add_strtab(struct symsrc *ss, u32 sh_link, struct symsrc_strtabs *st)
+{
+	Elf_Scn *sec;
+	GElf_Shdr shdr;
+	Elf_Data *data;
+
+	if (st->nr >= ARRAY_SIZE(st->tables))
+		return;
+
+	sec = elf_getscn(ss->elf, sh_link);
+	if (!sec || !gelf_getshdr(sec, &shdr) ||
+	    shdr.sh_type != SHT_STRTAB || (shdr.sh_flags & SHF_COMPRESSED))
+		return;
+
+	for (size_t i = 0; i < st->nr; i++) {
+		if (st->tables[i].offset == shdr.sh_offset)
+			return;
+	}
+
+	data = elf_getdata(sec, NULL);
+	if (!data || !data->d_buf || !data->d_size)
+		return;
+
+	st->tables[st->nr++] = (struct symsrc_strtab) {
+		.offset = shdr.sh_offset,
+		.size   = data->d_size,
+		.buf    = data->d_buf,
+	};
+}
+
+static void symsrc__collect_strtabs(struct symsrc *ss, struct symsrc_strtabs *st)
+{
+	st->nr = 0;
+	if (ss->symtab)
+		symsrc__add_strtab(ss, ss->symshdr.sh_link, st);
+	if (ss->dynsym)
+		symsrc__add_strtab(ss, ss->dynshdr.sh_link, st);
+}
+
+static const char *symsrc_strtabs__name(const struct symsrc_strtabs *st, u64 off)
+{
+	for (size_t i = 0; i < st->nr; i++) {
+		const struct symsrc_strtab *t = &st->tables[i];
+
+		if (off >= t->offset && off - t->offset < t->size) {
+			size_t pos = off - t->offset;
+
+			if (memchr(t->buf + pos, '\0', t->size - pos))
+				return t->buf + pos;
+			return NULL;
+		}
+	}
+	return NULL;
+}
+
+static int load_lazy_sym_from_strtabs(struct dso *dso, int fd,
+				      const struct symsrc_strtabs *st,
+				      struct symbol *sym)
+{
+	const char *raw;
+
+	if (!symbol__needs_lazy_name(sym))
+		return 0;
+
+	raw = symsrc_strtabs__name(st, sym->name_off);
+	if (raw)
+		return load_raw_symbol_name(dso, sym, raw);
+
+	return read_symbol_names_unbuffered(dso, fd, &sym, 1);
+}
+
+static bool lazy_syms_identical_raw_name(const struct symsrc_strtabs *st,
+					 const struct symbol *a,
+					 const struct symbol *b)
+{
+	const char *raw_a, *raw_b;
+
+	if (!symbol__needs_lazy_name(a) || !symbol__needs_lazy_name(b))
+		return false;
+	if (a->end != b->end ||
+	    symbol__type(a) != symbol__type(b) ||
+	    symbol__binding(a) != symbol__binding(b) ||
+	    a->arch_sym != b->arch_sym)
+		return false;
+
+	raw_a = symsrc_strtabs__name(st, a->name_off);
+	raw_b = symsrc_strtabs__name(st, b->name_off);
+	return raw_a && raw_b && strcmp(raw_a, raw_b) == 0;
+}
+
+static bool group_has_ifunc(struct symbol **syms, unsigned int start, unsigned int end)
+{
+	for (unsigned int k = start; k < end; k++) {
+		if (symbol__type(syms[k]) == STT_GNU_IFUNC)
+			return true;
+	}
+	return false;
+}
+
+static bool group_contains_identical_lazy(const struct symsrc_strtabs *st,
+					struct symbol **syms,
+					unsigned int start, unsigned int end,
+					const struct symbol *sym)
+{
+	for (unsigned int p = start; p < end; p++) {
+		if (lazy_syms_identical_raw_name(st, syms[p], sym))
+			return true;
+	}
+	return false;
+}
+
 /*
- * symbols__fixup_duplicate() compares the names of symbols at the same
- * address only when their size, type and binding tie. Load those names.
+ * Deduplicate identical lazy symbols appearing in both .symtab and .dynsym
+ * directly from the in-memory ELF string tables without demangling or forcing
+ * their names resident, and load names from memory only for distinct aliases
+ * whose size, type, and binding tie in symbols__fixup_duplicate().
  */
-static int dso__load_alias_names(struct dso *dso, int fd)
+static int dso__load_alias_names(struct dso *dso, int fd,
+				 const struct symsrc_strtabs *st)
 {
 	struct symbols *symbols = dso__symbols(dso);
-	unsigned int i, end, a, b;
+	unsigned int i, end, write_idx = 0;
 	int err = 0;
 
 	symbols__sort_read_lock(symbols);
-	for (i = 0; i < symbols->cnt && !err; i = end) {
+	up_read(&symbols->lock);
+
+	down_write(&symbols->lock);
+	for (i = 0; i < symbols->cnt; i = end) {
+		unsigned int group_start = write_idx;
+		bool has_ifunc;
+
 		for (end = i + 1; end < symbols->cnt &&
 		     symbols->symbols[end]->start == symbols->symbols[i]->start; end++)
 			;
-		for (a = i; a < end && !err; a++) {
-			for (b = a + 1; b < end && !err; b++) {
-				struct symbol *pair[2] = {
-					symbols->symbols[a], symbols->symbols[b]
-				};
-
-				if (symbol__choice_needs_names(pair[0], pair[1]))
-					err = read_symbol_names(dso, fd, pair, 2);
+
+		if (end - i == 1 || err) {
+			for (unsigned int k = i; k < end; k++)
+				symbols->symbols[write_idx++] = symbols->symbols[k];
+			continue;
+		}
+
+		/*
+		 * Drop exact duplicates (e.g. an exported symbol present in
+		 * both .symtab and .dynsym with identical attributes and raw
+		 * name) so the surviving symbol stays lazy. Skip groups
+		 * containing an STT_GNU_IFUNC symbol because duplicate
+		 * selection order determines ifunc_alias propagation.
+		 */
+		has_ifunc = group_has_ifunc(symbols->symbols, i, end);
+		for (unsigned int k = i; k < end; k++) {
+			struct symbol *sym = symbols->symbols[k];
+
+			if (!has_ifunc &&
+			    group_contains_identical_lazy(st, symbols->symbols,
+							  group_start, write_idx, sym))
+				symbol__delete(sym);
+			else
+				symbols->symbols[write_idx++] = sym;
+		}
+
+		/* Load names for any remaining aliases that tie on attributes. */
+		for (unsigned int a = group_start; a < write_idx && !err; a++) {
+			for (unsigned int b = a + 1; b < write_idx && !err; b++) {
+				if (!symbol__choice_needs_names(symbols->symbols[a],
+								symbols->symbols[b]))
+					continue;
+				err = load_lazy_sym_from_strtabs(dso, fd, st, symbols->symbols[a]);
+				if (!err)
+					err = load_lazy_sym_from_strtabs(dso, fd, st,
+									 symbols->symbols[b]);
 			}
 		}
 	}
-	up_read(&symbols->lock);
+
+	if (write_idx < symbols->cnt) {
+		symbols->cnt = write_idx;
+		symbols->sorted_cnt = write_idx;
+		symbols->sorted_tail_cnt = 0;
+		zfree(&symbols->symbols_by_name);
+	}
+	up_write(&symbols->lock);
 	return err;
 }
 
 /* PLT synthesis names IRELATIVE slots after IFUNC symbols. Load those names. */
-static int dso__load_ifunc_names(struct dso *dso, int fd)
+static int dso__load_ifunc_names(struct dso *dso, int fd,
+				 const struct symsrc_strtabs *st)
 {
 	struct symbols *symbols = dso__symbols(dso);
 	int err = 0;
@@ -1824,7 +2102,7 @@ static int dso__load_ifunc_names(struct dso *dso, int fd)
 		struct symbol *pos = symbols->symbols[i];
 
 		if (symbol__type(pos) == STT_GNU_IFUNC || symbol__ifunc_alias(pos))
-			err = read_symbol_names(dso, fd, &pos, 1);
+			err = load_lazy_sym_from_strtabs(dso, fd, st, pos);
 	}
 	up_read(&symbols->lock);
 	return err;
@@ -2276,12 +2554,19 @@ int dso__load_sym(struct dso *dso, struct map *map, struct symsrc *syms_ss,
 		bool lazy = (dso__lazy_names(dso) == DSO_LAZY_NAMES__PENDING);
 
 		symbols__fixup_end(dso__symbols(dso), false);
-		if (lazy && !symbol_conf.allow_aliases &&
-		    dso__load_alias_names(dso, syms_ss->fd))
-			return -1;
-		symbols__fixup_duplicate(dso__symbols(dso));
-		if (lazy && dso__load_ifunc_names(dso, syms_ss->fd))
-			return -1;
+		if (lazy) {
+			struct symsrc_strtabs strtabs = {};
+
+			symsrc__collect_strtabs(syms_ss, &strtabs);
+			if (!symbol_conf.allow_aliases &&
+			    dso__load_alias_names(dso, syms_ss->fd, &strtabs))
+				return -1;
+			symbols__fixup_duplicate(dso__symbols(dso));
+			if (dso__load_ifunc_names(dso, syms_ss->fd, &strtabs))
+				return -1;
+		} else {
+			symbols__fixup_duplicate(dso__symbols(dso));
+		}
 		if (kmap) {
 			/*
 			 * We need to fixup this here too because we create new
-- 
2.56.1.987.g2ec0ab4260-goog

