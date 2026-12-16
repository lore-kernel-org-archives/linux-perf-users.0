Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400422;
	b=irFCvYjtCleQO4FocxhuFzv2Mgm4LBolG9WRDodSzJCvWC073qjzhjrxgARWGpaL9ljp
	 Wfphc/oBaRSgMF3hSQJD6wuZvGjYFVbVxQrT2thC9hCble3aQC6OqQeL/zLKrjbt9v8eg
	 k+fZEZmUGiKKLZG7oJnpVlotqI5K9Jcct6DhJ5Qpq+r5rim2kgf+83lE38V6dXZtgk4Ik
	 0qeD+KklHAUfljuND9GgfUWYWQiQZqUnnQhvmuVLcXi1ZFkA32e70e8GzoQlRZVHrk/L/
	 ycsuM+RjbkMq9qyixc1xZBGRYNaVEhFylIZO/BtSU8Kk464taTmVpDuodBShiz5n/zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+ywY/dvP7nBZYPnP+6s+CElTO8HzN+GIsqOYybelj0Q=;
	b=4CyCeUep1mH18yjm7TxVAhYSZo0fbwEA+SC3tRNJZl6ls1V+m6m0E/u4TOpmzyx6KaQS
	 oTLtS0ICoKu0VS11U35woPFhbiV/eDasSJvuQehCQU5xxbvpuRUWeCAGce/7ZyQjRpYqc
	 vQihj/NhC2V2UmIxV3dEAMzq+DU18ZnXR2E8KyJ7ybhWO4g8+NWhh6Q+eV4lFM8dLTQ5O
	 6e801cYUF4veYjCtqQHAopdZTqHrDSosEGwj4UprIrL7D3cqD8Z2PAv7Wv1LLmpTONPhj
	 5xjy+45VXnbLri/FFOUXcX4QFQqCWnjxPUDSOVvSaFD+W1IGuiwFidgCHRzLIoybDyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K+t8hQk4;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD85606A32F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD85606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K+t8hQk4
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso2222544eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400420; x=1798005220; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ywY/dvP7nBZYPnP+6s+CElTO8HzN+GIsqOYybelj0Q=;
        b=K+t8hQk4kXPbue4VvedIUOad/sj+AqfLKPxqO8JCZ0AaFZcdg2QJaZ3knkPqwACvTJ
         dZ88DmYR0nGUMU1BPE3X9rYcr6cfjjKQzHbbAyDmfxq0x5BiSYMwagibtwwp94pevarA
         l+tl5Hjh/fAl6PgH1sMe5Mbpo18oqe+Vv5+FH90rCgu/yVSch/pUBciVuG2cNQjJ4L0A
         z67IlDmLO5KDvt5Oz4KirsB5IkTVB/w9HcffT0p9pCxNVmcEWalw771Oc+TURp2rOH0E
         d7KieNSyUcbI3iUErcrz3qcCgECgzePDGDWX/Nn1FnXasjEAFyfGi2wWXUkGjdlHSrN2
         8qkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400420; x=1798005220;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ywY/dvP7nBZYPnP+6s+CElTO8HzN+GIsqOYybelj0Q=;
        b=LTfMdPZ7a+0Pf4B/H50XPVO4cGSOjiZL5w3QhcYoiNYcBlHyMkuihy/YYMhI9HpxxH
         ReQZFBdzwySEIyaBjFZwFNic8K0LjiBi5SmpyW4sMpkSJ49JpkIN6CPGZRxahApJqLR8
         2E46zj2x40NTHvnQN667XT7YV2nTGKsV10BK7qaFxLjRrmfG0jsahGHTIsb2XqoiON3H
         qK0ZQVCMOKG9Z/1KB9rexr/1RweiCsib6r+JoHf/ufGvsor9lpvhpyvYT4c9mRHDXDnp
         pFW/Wg4DCtn6+Q4DjOx726qANGNp55YAeCUIGuUJ7zZ/Cd6FsDHEEhoB2vKO/k49L8D9
         QA/Q==
X-Gm-Message-State: AB4q+uHiJ6X1xSH4FTqOQ1SZXIzOqejXUa8UpHqlHZLv9kW/eCuvnljf
	ZtuCMJYDspDXuopziYtgECS0CTIBHT+WZjXuOneRZJWBEEiNvqXDaHs8lwFOq4MCWHdxsTgM2Cq
	OeJB9h403AQ==
X-Received: from dybse9.prod.google.com ([2002:a05:7301:4909:b0:387:2955:ed5b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8189:b0:36a:15cb:30bf
 with SMTP id 5a478bee46e88-38a540d495cmr2480738eec.13.1797400420022; Tue, 15
 Dec 2026 21:53:40 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:58 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-10-irogers@google.com>
Subject: [PATCH v14 09/24] perf symbol: Buffer bulk lazy symbol name reads
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When dso__named_symbols() promotes a DSO with many lazy symbols (used by
dso__sort_by_name(), perf probe --funcs, etc.), read_symbol_names()
previously called read_name_at() once per symbol, issuing O(N) pread()
syscalls and an extra strdup()/free() per demangled symbol.

When at least LAZY_NAME_BULK_MIN (8) lazy symbols need loading in
read_symbol_names() (avoiding 32 KiB buffer allocation and read
amplification for small lookups such as 2-symbol alias pairs), sort the
lazy symbol pointers by ascending name_off and read sequentially through
a 32 KiB pread() buffer (retrying on EINTR and pre-EOF short reads until
a NUL terminator, full buffer, or EOF), demangling directly from the
buffer and falling back to read_name_at() for names exceeding 32 KiB or
on allocation failure.

Add test__symbol_lazy_bulk_read() in tools/perf/tests/symbol-lazy.c
exercising multiple 32 KiB refills, non-monotonic offsets (sorting
symbols by address first so name_off is strictly decreasing before
dso__sort_by_name()), and a >32 KiB symbol name.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/symbol-lazy.c |  92 ++++++++++++++++++++---
 tools/perf/util/symbol-elf.c   | 129 ++++++++++++++++++++++++++++++++-
 2 files changed, 211 insertions(+), 10 deletions(-)

diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-lazy.c
index 8bba54bf345b..cb6c891727a5 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -89,7 +89,8 @@ static void lazy_fixture__exit(struct lazy_fixture *f)
  * whose symbol table file is that file. Name i is @len[i] characters long,
  * or has no terminating NUL before the end of the file if @len[i] is 0.
  */
-static int lazy_fixture__init(struct lazy_fixture *f, const size_t *len, size_t nr)
+static int lazy_fixture__init_opts(struct lazy_fixture *f, const size_t *len,
+				   size_t nr, bool reverse_addrs)
 {
 	u64 off = 1;
 	size_t i;
@@ -117,24 +118,25 @@ static int lazy_fixture__init(struct lazy_fixture *f, const size_t *len, size_t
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
@@ -150,6 +152,11 @@ static int lazy_fixture__init(struct lazy_fixture *f, const size_t *len, size_t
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
@@ -628,6 +635,72 @@ static int test__symbol_lazy_parity(struct test_suite *test __maybe_unused,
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
+	/*
+	 * Sort symbols by address first so symbols->symbols is ordered by
+	 * strictly decreasing name_off (since reverse_addrs=true), ensuring
+	 * read_symbol_names() exercises its offset-sorting qsort() path.
+	 */
+	(void)dso__find_symbol(f.dso, 0);
+	{
+		struct symbols *syms = dso__symbols(f.dso);
+		bool decreasing;
+
+		down_read(&syms->lock);
+		decreasing = syms->cnt == nr &&
+			     syms->symbols[0]->name_off > syms->symbols[nr - 1]->name_off;
+		up_read(&syms->lock);
+		if (!decreasing) {
+			pr_debug("expected non-monotonic name offsets before bulk read\n");
+			goto out_exit;
+		}
+	}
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
@@ -637,6 +710,7 @@ static struct test_case tests__symbol_lazy[] = {
 	TEST_CASE("Lazy symbol names loaded concurrently", symbol_lazy_race),
 	TEST_CASE("Lazy and eager symbol parity", symbol_lazy_parity),
 	TEST_CASE("Lazy symbol names after a failed open", symbol_lazy_open_failed),
+	TEST_CASE("Lazy symbol bulk read", symbol_lazy_bulk_read),
 #endif
 	{ .name = NULL, }
 };
diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
index e623fb04cfba..1da175ed0536 100644
--- a/tools/perf/util/symbol-elf.c
+++ b/tools/perf/util/symbol-elf.c
@@ -1656,7 +1656,24 @@ static char *read_name_at(int fd, u64 off)
 	return NULL;
 }
 
-static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size_t nr)
+#define LAZY_NAME_READ_BUF_SIZE	(32 * 1024)
+#define LAZY_NAME_BULK_MIN	8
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
 
@@ -1682,6 +1699,116 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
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
+		size_t filled = 0;
+
+		while (filled < LAZY_NAME_READ_BUF_SIZE) {
+			ssize_t n = pread(fd, buf + filled,
+					  LAZY_NAME_READ_BUF_SIZE - filled,
+					  off + filled);
+
+			if (n < 0) {
+				if (errno == EINTR)
+					continue;
+				*buf_len = 0;
+				pr_debug("%s: cannot read the symbol name at %#" PRIx64 "\n",
+					 dso__long_name(dso), off);
+				return -1;
+			}
+			if (n == 0)
+				break;
+			if (memchr(buf + filled, '\0', n)) {
+				filled += n;
+				raw = buf;
+				break;
+			}
+			filled += n;
+		}
+		*buf_off = off;
+		*buf_len = filled;
+		if (!raw) {
+			if (filled == LAZY_NAME_READ_BUF_SIZE)
+				return read_symbol_names_unbuffered(dso, fd, &sym, 1);
+
+			pr_debug("%s: cannot read the symbol name at %#" PRIx64 "\n",
+				 dso__long_name(dso), off);
+			return -1;
+		}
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
+	if (lazy_cnt < LAZY_NAME_BULK_MIN)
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
 /*
  * A name that cannot be read becomes "[unknown]". The file name is built
  * again and opened in perf's mount namespace, so lazy names must only be
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

