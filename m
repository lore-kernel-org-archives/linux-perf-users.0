Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400426;
	b=ucWTy3cfQM4CG5/OZSprKDCeAM5rbzmb9BoMXW/hBc2grxHfIDQsU6pUk45IsULQbNhk
	 IS8VFQjzLqX9w6hDHXePU2rHgBcGomvpnFR/LZWsVfWTW0oTd0SIIWamb8W1T/8x9OCgQ
	 FJFYI4bmhBYrgPW1piNbSavBOhsWJf+1x0HXxf0iNKNYqCi+CaDhVWQdMQceTIEu6UVZj
	 0j1UnN725rblXMUU8bgHaZozjKfEqAkz8yqyDjxvYUDa0Q1TC0SyUC9zO0/zGG3FoEiEm
	 F63/L7O1PvG2CHweKrmLcS0NosJTi94I3AsrCfauzaEknB0UhwPj5XETbrJTU/p48sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=StzvOSXjo09nuGBk6ih4lXhKffYUh5DDS6lqDG612R4=;
	b=KUhXxjNXMHVbH6NVovVaYM9+aS1+JnCt312R4qoTjAwgoVPTRp2nnFhiLOA4CA3Kma69
	 nB6YxD6dWFwgSN5rTuR350brB3APaFEC19DV3Spj9IW2NXfxZhLtOjDogJT6RyY3wvgA+
	 nLX0KWCVBsMRj8nX0oLuEYNH3kwmT10axi8hQS1RvAFeauGn9LVF8GkBzMAXGeoNgIJPK
	 1ju0ckZdKBr9PtosfcOeN5aeDfl0Vr0j74xoLJ0VWnzlg1+I2pzq2nh1nr+i2sRLIem6l
	 e2ryOGLbjXbr1387YXInG121/vZSh5JrIIMiPz/h2QYaBgFa/ad/95EfYzJYAod0dMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="iY3KYS/B";
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03870606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03870606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iY3KYS/B
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b77be1cc6dso1397168c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400424; x=1798005224; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=StzvOSXjo09nuGBk6ih4lXhKffYUh5DDS6lqDG612R4=;
        b=iY3KYS/BjVWre47RqXcwb/TA4Qv8kDTdrrQhUqBRnMnHOzgood25DUZQ1Gnwq0eP5O
         5OmNumNQprjobbo+pCOVzmWVEfCaI1/CnwxNPC/KFSpy0jnhksZO/elNd8R+7lraJN2y
         GOE8NXITEPOl8SnXvPs0QDuBHEqvsD+UimRNwP8A6OEG6Dad0RYlNrOh/lwA6wGd67RE
         jWXxn2Z1sFDkRGyzGAfby3WYCMFOubDXtVZTi9+KxpKLPueCNdO+3l/rUMPhDAZhASKP
         OxhKmVa8mOZ8ZmuY6BRPEtD8f2hvFuM0Y9tytFkHlh8L9E4O4o8M/sLQ+fhUqHZCKEfg
         BaSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400424; x=1798005224;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StzvOSXjo09nuGBk6ih4lXhKffYUh5DDS6lqDG612R4=;
        b=iamDy6Qr8T2/efJ5g2IVaWTVIr6tOevsVFxQu1ojGHEl5uvJjAxxm7KlLVcoV8XEU8
         7PukaT2d/8Is8acaL+kV8NGftAOO4nTvkq0D21SBwsyQPpxd8pV3pasa5noEmIDHrrJj
         scFy6Y9sKCTWsEQmaQh1cur6CMwWeTCUGHciGSJwngu5cpzDYLCpnTvScxONh+nMriZt
         89vgevYbOwK6LS7Q0JzxBtU4TCSSTKwNnX7hbr6/i16MeE7ZgGJT4/IhWhafF+9Hldj+
         qZCRI5G48hm6yPuIgije9Nw7W5BHQ9cS6GvtNF3Lh6+tKEEl2jTj/x31ctGD5vZAYHLu
         0aJw==
X-Gm-Message-State: AB4q+uE5ut9eq9v+XhGa+4Uc4JjWu5hhVC7D6tZ+egH45Jb+UPT/+pUU
	erxAe54wnpYlit44kzTufBos+OAjyA8SgmLXG7SJT2RKTmg2TZfL0gaAX2UzvkMhZwR2TTxcsNs
	AvNXbKXO8Og==
X-Received: from dlbpu9.prod.google.com ([2002:a05:7022:e889:b0:1b5:cb18:96e8])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b148:20b0:185:33ab:4d55
 with SMTP id a92af1059eb24-1b859cca97dmr1648597c88.29.1797400423762; Tue, 15
 Dec 2026 21:53:43 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:59 -0800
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
Message-ID: <20261216055313.281856-11-irogers@google.com>
Subject: [PATCH v14 10/24] perf symbol: Deduplicate and load lazy aliases from
 in-memory strtabs
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

During dso__load_sym(), dso__load_alias_names() and
dso__load_ifunc_names() previously issued pread() syscalls and demangled
names for aliased symbols even though libelf already holds the .strtab
and .dynstr sections in memory. In unstripped shared libraries and
-rdynamic binaries, matching .symtab and .dynsym entries exist for every
exported symbol, triggering two pread()s, heap allocations, and demangle
calls per exported symbol and leaving every surviving exported symbol
permanently eager in memory.

Collect syms_ss's already-loaded .strtab/.dynstr Elf_Data buffers via
symsrc__collect_strtabs():
- Deduplicate exact lazy duplicates (matching end, type, binding,
  arch_sym, and raw ELF name) in place for non-IFUNC groups so surviving
  exported symbols remain lazy with zero pread(), allocation, or
  demangling. Resolve each symbol's raw name and length once from the
  strtabs, using a direct pass for small groups (<= 8) and qsort() for
  larger same-address groups (such as -Wl,--icf=all) so deduplication
  stays O(K log K) while preserving survivor order. Skip groups
  containing STT_GNU_IFUNC so symbols__fixup_duplicate() preserves exact
  ifunc_alias propagation order.
- Add symbol__attr_rank() matching choose_best_symbol_by_attrs() (with
  parity verified in test__symbol_lazy_choice()) and bucket remaining
  aliases in O(K) instead of O(K^2) to resolve true distinct
  attribute-tied aliases and IFUNC names directly from the in-memory
  Elf_Data string tables without pread().

Release-build A/B benchmarks (taskset -c 0, warm page cache, comparing
this commit together with buffered bulk reads against the prior lazy
loader):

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

2. perf --no-pager probe -x <bin> --funcs --filter '*' (9-run median):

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
 tools/perf/tests/symbol-lazy.c |   3 +-
 tools/perf/util/symbol-elf.c   | 325 ++++++++++++++++++++++++++++++---
 tools/perf/util/symbol.c       |  20 ++
 tools/perf/util/symbol.h       |   1 +
 4 files changed, 326 insertions(+), 23 deletions(-)

diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-lazy.c
index cb6c891727a5..0e182838948b 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -51,7 +51,8 @@ static int test__symbol_lazy_choice(struct test_suite *test __maybe_unused,
 				cases[i].type, "b");
 		if (!b ||
 		    symbol__choice_needs_names(a, b) != cases[i].needs_names ||
-		    symbol__choice_needs_names(b, a) != cases[i].needs_names) {
+		    symbol__choice_needs_names(b, a) != cases[i].needs_names ||
+		    (symbol__attr_rank(a) == symbol__attr_rank(b)) != cases[i].needs_names) {
 			pr_debug("case %zu\n", i);
 			ret = TEST_FAIL;
 		}
diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
index 1da175ed0536..3aaef6630c53 100644
--- a/tools/perf/util/symbol-elf.c
+++ b/tools/perf/util/symbol-elf.c
@@ -1845,38 +1845,312 @@ void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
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
+static const char *symsrc_strtabs__name(const struct symsrc_strtabs *st, u64 off,
+					size_t *len_out)
+{
+	for (size_t i = 0; i < st->nr; i++) {
+		const struct symsrc_strtab *t = &st->tables[i];
+
+		if (off >= t->offset && off - t->offset < t->size) {
+			size_t pos = off - t->offset;
+			const char *nul = memchr(t->buf + pos, '\0', t->size - pos);
+
+			if (nul) {
+				if (len_out)
+					*len_out = (size_t)(nul - (t->buf + pos));
+				return t->buf + pos;
+			}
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
+	raw = symsrc_strtabs__name(st, sym->name_off, NULL);
+	if (raw)
+		return load_raw_symbol_name(dso, sym, raw);
+
+	return read_symbol_names_unbuffered(dso, fd, &sym, 1);
+}
+
+#define LAZY_ALIAS_STACK_ENTRIES 16
+#define LAZY_ALIAS_SORT_THRESHOLD 8
+
+struct lazy_alias_entry {
+	struct symbol *sym;
+	const char    *raw;
+	size_t	       len;
+	unsigned int   idx;
+};
+
+static bool lazy_alias_entries_identical(const struct lazy_alias_entry *a,
+					 const struct lazy_alias_entry *b)
+{
+	if (!a->raw || !b->raw || a->len != b->len)
+		return false;
+	if (a->sym->end != b->sym->end ||
+	    symbol__type(a->sym) != symbol__type(b->sym) ||
+	    symbol__binding(a->sym) != symbol__binding(b->sym) ||
+	    a->sym->arch_sym != b->sym->arch_sym)
+		return false;
+	return memcmp(a->raw, b->raw, a->len) == 0;
+}
+
+static int cmp_lazy_alias_entry(const void *va, const void *vb)
+{
+	const struct lazy_alias_entry *a = va;
+	const struct lazy_alias_entry *b = vb;
+	bool a_valid = a->raw != NULL;
+	bool b_valid = b->raw != NULL;
+	int cmp;
+
+	if (a_valid != b_valid)
+		return a_valid ? -1 : 1;
+	if (!a_valid)
+		return a->idx < b->idx ? -1 : (a->idx > b->idx ? 1 : 0);
+
+	if (a->sym->end != b->sym->end)
+		return a->sym->end < b->sym->end ? -1 : 1;
+	if (symbol__type(a->sym) != symbol__type(b->sym))
+		return symbol__type(a->sym) < symbol__type(b->sym) ? -1 : 1;
+	if (symbol__binding(a->sym) != symbol__binding(b->sym))
+		return symbol__binding(a->sym) < symbol__binding(b->sym) ? -1 : 1;
+	if (a->sym->arch_sym != b->sym->arch_sym)
+		return a->sym->arch_sym < b->sym->arch_sym ? -1 : 1;
+	if (a->len != b->len)
+		return a->len < b->len ? -1 : 1;
+
+	cmp = memcmp(a->raw, b->raw, a->len);
+	if (cmp != 0)
+		return cmp;
+
+	return a->idx < b->idx ? -1 : (a->idx > b->idx ? 1 : 0);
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
+static unsigned int dedup_lazy_alias_group(const struct symsrc_strtabs *st,
+					   struct symbol **syms,
+					   unsigned int start,
+					   unsigned int end,
+					   unsigned int write_idx)
+{
+	struct lazy_alias_entry stack_entries[LAZY_ALIAS_STACK_ENTRIES];
+	struct lazy_alias_entry *entries = stack_entries;
+	unsigned int group_len = end - start;
+
+	if (group_len > ARRAY_SIZE(stack_entries)) {
+		entries = malloc(group_len * sizeof(*entries));
+		if (!entries) {
+			for (unsigned int k = start; k < end; k++)
+				syms[write_idx++] = syms[k];
+			return write_idx;
+		}
+	}
+
+	for (unsigned int k = 0; k < group_len; k++) {
+		struct symbol *sym = syms[start + k];
+
+		entries[k].sym = sym;
+		entries[k].idx = start + k;
+		entries[k].len = 0;
+		entries[k].raw = symbol__needs_lazy_name(sym) ?
+				 symsrc_strtabs__name(st, sym->name_off, &entries[k].len) :
+				 NULL;
+	}
+
+	if (group_len <= LAZY_ALIAS_SORT_THRESHOLD) {
+		for (unsigned int k = 0; k < group_len; k++) {
+			bool dup = false;
+
+			if (entries[k].raw) {
+				for (unsigned int p = 0; p < k; p++) {
+					if (syms[start + p] &&
+					    lazy_alias_entries_identical(&entries[p],
+									 &entries[k])) {
+						dup = true;
+						break;
+					}
+				}
+			}
+			if (dup) {
+				symbol__delete(entries[k].sym);
+				syms[start + k] = NULL;
+			}
+		}
+	} else {
+		unsigned int keeper = 0;
+
+		qsort(entries, group_len, sizeof(*entries), cmp_lazy_alias_entry);
+		for (unsigned int k = 1; k < group_len; k++) {
+			if (lazy_alias_entries_identical(&entries[keeper], &entries[k])) {
+				symbol__delete(entries[k].sym);
+				syms[entries[k].idx] = NULL;
+			} else {
+				keeper = k;
+			}
+		}
+	}
+
+	for (unsigned int k = start; k < end; k++) {
+		if (syms[k])
+			syms[write_idx++] = syms[k];
+	}
+
+	if (entries != stack_entries)
+		free(entries);
+	return write_idx;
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
+		if (has_ifunc) {
+			for (unsigned int k = i; k < end; k++)
+				symbols->symbols[write_idx++] = symbols->symbols[k];
+		} else {
+			write_idx = dedup_lazy_alias_group(st, symbols->symbols,
+							   i, end, write_idx);
+		}
+
+		/* Load names for any remaining aliases that tie on attributes. */
+		if (write_idx - group_start > 1 && !err) {
+			unsigned int rank_cnt[16] = {};
+			bool has_neg_len = false;
+
+			for (unsigned int k = group_start; k < write_idx; k++) {
+				int rank = symbol__attr_rank(symbols->symbols[k]);
+
+				if (rank < 0)
+					has_neg_len = true;
+				else
+					rank_cnt[rank]++;
+			}
+			for (unsigned int k = group_start; k < write_idx && !err; k++) {
+				struct symbol *sym = symbols->symbols[k];
+				int rank = symbol__attr_rank(sym);
+
+				if (rank < 0 || rank_cnt[rank] >= 2 || has_neg_len)
+					err = load_lazy_sym_from_strtabs(dso, fd, st, sym);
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
@@ -1886,7 +2160,7 @@ static int dso__load_ifunc_names(struct dso *dso, int fd)
 		struct symbol *pos = symbols->symbols[i];
 
 		if (symbol__type(pos) == STT_GNU_IFUNC || symbol__ifunc_alias(pos))
-			err = read_symbol_names(dso, fd, &pos, 1);
+			err = load_lazy_sym_from_strtabs(dso, fd, st, pos);
 	}
 	up_read(&symbols->lock);
 	return err;
@@ -2333,12 +2607,19 @@ int dso__load_sym(struct dso *dso, struct map *map, struct symsrc *syms_ss,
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
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index c5f4b6ef0af0..d0c99b9a1eed 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -201,6 +201,26 @@ static int choose_best_symbol_by_attrs(const struct symbol *syma,
 	return -1;
 }
 
+/*
+ * Attribute equivalence class for choose_best_symbol_by_attrs() in [0, 15],
+ * or -1 if (s64)(sym->end - sym->start) < 0 (where negative length does not
+ * partition cleanly against zero/positive lengths). Two symbols with
+ * non-negative lengths tie in choose_best_symbol_by_attrs() iff their ranks
+ * are equal.
+ */
+int symbol__attr_rank(const struct symbol *sym)
+{
+	s64 len = sym->end - sym->start;
+
+	if (len < 0)
+		return -1;
+
+	return ((len > 0) << 3) |
+	       ((symbol__type(sym) != STT_NOTYPE) << 2) |
+	       ((symbol__binding(sym) != STB_WEAK) << 1) |
+	       (symbol__binding(sym) == STB_GLOBAL);
+}
+
 bool symbol__choice_needs_names(const struct symbol *syma, const struct symbol *symb)
 {
 	return choose_best_symbol_by_attrs(syma, symb) < 0;
diff --git a/tools/perf/util/symbol.h b/tools/perf/util/symbol.h
index 0e27fa434990..209acb5fe314 100644
--- a/tools/perf/util/symbol.h
+++ b/tools/perf/util/symbol.h
@@ -375,6 +375,7 @@ int arch__compare_symbol_names(const char *namea, const char *nameb);
 int arch__compare_symbol_names_n(const char *namea, const char *nameb,
 				 unsigned int n);
 int arch__choose_best_symbol(struct symbol *syma, struct symbol *symb);
+int symbol__attr_rank(const struct symbol *sym);
 bool symbol__choice_needs_names(const struct symbol *syma, const struct symbol *symb);
 
 enum symbol_tag_include {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

