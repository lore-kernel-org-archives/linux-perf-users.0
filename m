Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400453;
	b=VT+CysZt3sDFxGdfvrhrGB4GyV1++K+rE7wPB0oaem5/In2YkV+Qa6qOHTm7GUPjq/5+
	 dSvd4s2BXZLjtEocPQD0exL7AMtCXJnubA3SYRaO9nUIlpoTtCVY8sAXBJf5xIexDxXo6
	 sqUAUkLOU4uB+XAjuoFmQII9Ie98eUKTMJHJNjJh+wCqppUSBg6WPMAdfgeGqpbbARFk2
	 4mZ2bkKqdRfh1TKpbnaLmNb9jboRr0C8eo3KBzJ0y2QVYbPfinAR2Sp7YuVrOYYJX2GRF
	 QZKvgozwSddBzOvYphu7mVujkr4A6bPV5HGs1oJhIAQv9m2TiI5vGW//jIM8/IvzUbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=LfCB2NpPV4dGghgYOMWHf1uSh3ANsQAn0C/A9qwGloQ=;
	b=Xl48PeqW+SsvfBy1KlsABqufxEwOUylRunML5NH+bGRYKYEhlfs30LvaiwAitSlCDRgK
	 LRyg4V6mDSB8pOEcC/0XD7egwxl4OwU+WbZLaPHMsMTLWir2VziIi6EioixrB/0ew+1Lm
	 HK4A8u46zarbHLYcWqwcHYZa3WqcYYmkEGSOfm6ypmrD6wnGsydrylxH9MVvIGlv1N02i
	 esFY7JAq2xTSr+rSiFO1UcYHCXHK4s+Vxlq9qSX1p7fo/77GrGsQoWqG2fsuGGSdP2ELB
	 Mf3KNbIlo8ZoIB79HwvZuIIkR4NQIdYSLrlQNYYuZWNHxlklWCzbaFYSlM1C6UCPRnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W9EHU0rF;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD4D606A337
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD4D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W9EHU0rF
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57fbeb95fe9so1734174b6e.3
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400451; x=1798005251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LfCB2NpPV4dGghgYOMWHf1uSh3ANsQAn0C/A9qwGloQ=;
        b=W9EHU0rF1dwpbWYHE+VMwAhv70L2b17Y+En9RxGKkaG/IS1Hg0zTIRxz24x9/H7BWf
         xLIayqp7NDZ3uLmQBWFKMUjIMdd081KM1zkHq8JYZ2XjpKD9yuI8uyEldf/rFsq49BHv
         fG0kXOfeEsVDuYXN/wOTKZWVyQhCsPhcI7axdKbav4sgQD1ty3TGs0UrDjbIXknuYxAF
         t95d8HCp87eM0xgCF39Re0ri48iUNh7TEntGidNaFRNegHjnRQYptjSgnm4Ixhs+4nJv
         QnuwdZOGeIo4UQxuIDdQyk/9oUruioaWlRdyj2CtK8FUMIhJBPyJ5/smkF1Q2xBi/AgV
         U0Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400451; x=1798005251;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfCB2NpPV4dGghgYOMWHf1uSh3ANsQAn0C/A9qwGloQ=;
        b=L7SlyTNofBJRp3jSoZ8XoYu/xpy/4HfLwoSaZJm8k71+ixr4kD5d0q1SGW8onQ6w7m
         bPuNSuauxgEmbPI1rBEFuB+ROWack0yGXMzGrg+QnVWgaKT8XIjjjHjDIoYc9YdyBkvQ
         C1iep+fcv/Zv9SzVA56Uz+sJUPNx4lOV9n8DU1oawtDXIpRV4V+r4n7TgfD/iOQ1MENs
         kfd++FSL2WWbltIz12gvxnF+xNUvIg7Mo86scetI4UopLCvOa5xD2nyhhdci0A4mUQ6W
         6vQ4b5ocAQCdQmHbqwOE21e6uOXeknSmwcxdYgJBI+wCMV00qQwu4VBI9kfWUEULOakK
         mVZA==
X-Gm-Message-State: AB4q+uEm3K2wujAjX+pRJH5+TwMXOZdx9YEQiolPGTNgAmdiF0Pbbdxg
	5X96Ripk25AEoiuK97TYSI62xGWukoRh0NK4IT6TB8inyfuChVuUNCGkIC9otQSvvRCl6k26ZBU
	WEQP22UNQXA==
X-Received: from oij15.prod.google.com ([2002:a05:6808:848f:b0:4f3:6b7c:ed41])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1907:b0:580:313b:1e34
 with SMTP id 5614622812f47-582425e2bb9mr962323b6e.32.1797400451063; Tue, 15
 Dec 2026 21:54:11 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:09 -0800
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
Message-ID: <20261216055313.281856-21-irogers@google.com>
Subject: [PATCH v14 20/24] perf test symbols: Add symbol and DSO shrinking tests
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Extend tools/perf/tests/symbols.c with unit tests exercising symbol
table shrinking, DSO shrinking, and unreferenced DSO eviction:
- Verify dso__shrink() on a referenced DSO reclaims auxiliary data
  (symbols_by_name, and when dso__data_read_offset() is supported for
  the target, open DSO data fds and cached pages =E2=80=94 checking both
  pre-shrink population and post-shrink reclamation) while keeping the
  symbol table intact and preserving existing struct symbol pointers.
- Verify dso__next_symbol_by_name() transparently rebuilds
  symbols_by_name after shrinking.
- Verify dsos__shrink() on an unreferenced (refcnt =3D=3D 1) reloadable DSO
  deletes unannotated symbols and transparently reloads them on demand,
  including when lazy symbol loading is enabled.
- Verify dsos__shrink() preserves annotated symbols and inline/srcline
  teardown ordering, and evicts eligible unreferenced DSOs while
  retaining hit, kernel, and build-id DSOs.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/symbols.c | 553 +++++++++++++++++++++++++++++++++++++
 1 file changed, 553 insertions(+)

diff --git a/tools/perf/tests/symbols.c b/tools/perf/tests/symbols.c
index dfda71fc8a70..915ed38b8051 100644
--- a/tools/perf/tests/symbols.c
+++ b/tools/perf/tests/symbols.c
@@ -1,20 +1,31 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/compiler.h>
+#include <linux/list.h>
 #include <linux/string.h>
+#include <linux/zalloc.h>
 #include <sys/mman.h>
 #include <elf.h>
+#include <errno.h>
 #include <inttypes.h>
 #include <limits.h>
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 #include <unistd.h>
+#include "annotate.h"
 #include "debug.h"
 #include "dso.h"
 #include "env.h"
 #include "machine.h"
+#include "srcline.h"
 #include "thread.h"
 #include "symbol.h"
 #include "map.h"
+#include "map_symbol.h"
 #include "util.h"
+#include "vdso.h"
 #include "tests.h"
=20
 struct test_info {
@@ -182,6 +193,526 @@ static int process_subdivided_dso(struct machine *mac=
hine, struct dso *dso)
 	return ret < 0 ? TEST_FAIL : TEST_OK;
 }
=20
+static int noop_visit_cb(struct symbol *sym __maybe_unused, void *data __m=
aybe_unused)
+{
+	return 0;
+}
+
+static int test_symbols_shrink(void)
+	__context_unsafe(/* single-threaded white-box test */)
+{
+	struct symbols symbols;
+	struct symbol *sym1, *sym2, *sym3;
+	int ret =3D TEST_FAIL;
+
+	symbols__init(&symbols);
+
+	sym1 =3D symbol__new(0x100, 0x50, STB_GLOBAL, STT_FUNC, "sym1");
+	sym2 =3D symbol__new(0x200, 0x50, STB_GLOBAL, STT_FUNC, "sym2");
+	sym3 =3D symbol__new(0x300, 0x50, STB_GLOBAL, STT_FUNC, "sym3");
+	if (!sym1 || !sym2 || !sym3) {
+		symbol__delete(sym1);
+		symbol__delete(sym2);
+		symbol__delete(sym3);
+		goto out;
+	}
+
+	symbols__insert(&symbols, sym1);
+	symbols__insert(&symbols, sym2);
+	symbols__insert(&symbols, sym3);
+	symbols__visit_by_name(&symbols, noop_visit_cb, NULL);
+	if (!symbols.symbols_by_name || symbols.allocated <=3D symbols.cnt) {
+		pr_debug("Expected populated symbols_by_name and excess capacity!\n");
+		goto out;
+	}
+
+	/*
+	 * First shrink: reclaims symbols_by_name and trims excess capacity in
+	 * symbols.symbols while keeping all 3 symbols intact.
+	 */
+	if (symbols__shrink(&symbols) !=3D 2 || symbols.cnt !=3D 3 ||
+	    symbols.allocated !=3D 3 || symbols.symbols_by_name !=3D NULL) {
+		pr_debug("First symbols__shrink failed (cnt=3D%u, allocated=3D%u)!\n",
+			 symbols.cnt, symbols.allocated);
+		goto out;
+	}
+
+	/*
+	 * Second shrink with no symbols_by_name and no excess capacity is a no-o=
p.
+	 */
+	if (symbols__shrink(&symbols) !=3D 0 || symbols.cnt !=3D 3) {
+		pr_debug("Second symbols__shrink failed (cnt=3D%u)!\n", symbols.cnt);
+		goto out;
+	}
+
+	/*
+	 * Verify symbols__try_delete_unannotated() skips deletion when any
+	 * symbol has an entry in the annotations hashmap and deletes all
+	 * symbols once unannotated.
+	 */
+	if (!symbol__annotation(sym1) || !symbol__annotated(sym1)) {
+		pr_debug("symbol__annotation(sym1) failed!\n");
+		goto out;
+	}
+	if (symbols__try_delete_unannotated(&symbols, NULL, NULL) || symbols.cnt =
!=3D 3) {
+		pr_debug("symbols__try_delete_unannotated deleted annotated table!\n");
+		goto out;
+	}
+	symbol__annotation_delete(sym1);
+	if (symbol__annotated(sym1) ||
+	    !symbols__try_delete_unannotated(&symbols, NULL, NULL) ||
+	    symbols.cnt !=3D 0) {
+		pr_debug("symbols__try_delete_unannotated failed after clearing annotati=
on!\n");
+		goto out;
+	}
+
+	ret =3D TEST_OK;
+out:
+	symbols__exit(&symbols);
+	return ret;
+}
+
+static int test_dsos_shrink(void)
+	__context_unsafe(/* single-threaded white-box test */)
+{
+	struct dsos dsos;
+	struct dso *dso1 =3D NULL, *dso2 =3D NULL, *vdso =3D NULL;
+	struct dso *hit_dso =3D NULL, *kern_dso =3D NULL, *bid_dso =3D NULL, *ann=
_dso =3D NULL;
+	struct symbol *ann_sym =3D NULL;
+	int ret =3D TEST_FAIL;
+
+	dsos__init(&dsos);
+
+	dso1 =3D dsos__findnew_id(&dsos, "/tmp/perf_test_dso1", NULL);
+	dso2 =3D dsos__findnew_id(&dsos, "/tmp/perf_test_dso2", NULL);
+	vdso =3D dsos__findnew_id(&dsos, DSO__NAME_VDSO, NULL);
+	hit_dso =3D dsos__findnew_id(&dsos, "/tmp/perf_test_dso_hit", NULL);
+	kern_dso =3D dsos__findnew_id(&dsos, "/tmp/perf_test_dso_kern", NULL);
+	bid_dso =3D dsos__findnew_id(&dsos, "/tmp/perf_test_dso_bid", NULL);
+	ann_dso =3D dsos__findnew_id(&dsos, "/tmp/perf_test_dso_ann", NULL);
+	if (!dso1 || !dso2 || !vdso || !hit_dso || !kern_dso || !bid_dso || !ann_=
dso)
+		goto out_put_all;
+
+	dso__set_hit(hit_dso);
+	dso__set_kernel(kern_dso, DSO_SPACE__KERNEL);
+	dso__set_header_build_id(bid_dso, true);
+
+	dso__set_binary_type(ann_dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO);
+	dso__set_symtab_type(ann_dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO);
+	dso__set_loaded(ann_dso);
+	ann_sym =3D symbol__new(0x1000, 0x100, STB_GLOBAL, STT_FUNC, "ann_sym");
+	if (!ann_sym || !symbol__annotation(ann_sym)) {
+		symbol__delete(ann_sym);
+		goto out_put_all;
+	}
+	symbols__insert(dso__symbols(ann_dso), ann_sym);
+
+	/*
+	 * Keep the caller's active reference on dso1; drop caller references on
+	 * all other DSOs so only dsos holds them (refcnt =3D=3D 1).
+	 */
+	dso__zput(dso2);
+	dso__zput(vdso);
+	dso__zput(hit_dso);
+	dso__zput(kern_dso);
+	dso__zput(bid_dso);
+	dso__zput(ann_dso);
+
+	/*
+	 * First shrink: dso2 has refcnt =3D=3D 1 and no symbols, so it is evicte=
d;
+	 * dso1 (refcnt =3D=3D 2), vdso, hit, kernel, header_build_id, and ann_ds=
o
+	 * (annotated symbol preserved by dso__shrink()) are all retained.
+	 */
+	if (dsos__shrink(&dsos) < 1 || dsos.cnt !=3D 6) {
+		pr_debug("First dsos__shrink failed (cnt=3D%u)!\n", dsos.cnt);
+		goto out_put_all;
+	}
+
+	ann_dso =3D dsos__find(&dsos, "/tmp/perf_test_dso_ann", false);
+	if (!ann_dso || !dso__has_symbols(ann_dso) || !dso__loaded(ann_dso)) {
+		pr_debug("dso__shrink did not preserve annotated DSO symbols!\n");
+		goto out_put_all;
+	}
+
+	/* Drop annotation and remaining caller references; both dso1 and ann_dso=
 must evict. */
+	symbol__annotation_delete(ann_sym);
+	dso__zput(ann_dso);
+	dso__zput(dso1);
+
+	if (dsos__shrink(&dsos) < 2 || dsos.cnt !=3D 4) {
+		pr_debug("Second dsos__shrink failed (cnt=3D%u)!\n", dsos.cnt);
+		goto out_put_all;
+	}
+	vdso =3D dsos__find(&dsos, DSO__NAME_VDSO, false);
+	hit_dso =3D dsos__find(&dsos, "/tmp/perf_test_dso_hit", false);
+	kern_dso =3D dsos__find(&dsos, "/tmp/perf_test_dso_kern", false);
+	bid_dso =3D dsos__find(&dsos, "/tmp/perf_test_dso_bid", false);
+	if (!vdso || !hit_dso || !kern_dso || !bid_dso) {
+		pr_debug("Expected retained DSO missing after dsos__shrink!\n");
+		goto out_put_all;
+	}
+
+	ret =3D TEST_OK;
+out_put_all:
+	dso__put(dso1);
+	dso__put(dso2);
+	dso__put(vdso);
+	dso__put(hit_dso);
+	dso__put(kern_dso);
+	dso__put(bid_dso);
+	dso__put(ann_dso);
+	dsos__exit(&dsos);
+	return ret;
+}
+
+struct shrink_reload_find_args {
+	struct symbol *kept;
+	u64 first_start;
+	u64 second_start;
+	char *second_name;
+	u64 max_end;
+};
+
+static int shrink_reload_find_cb(struct symbol *sym, void *data)
+{
+	struct shrink_reload_find_args *args =3D data;
+
+	if (!args->kept) {
+		args->kept =3D sym;
+		args->first_start =3D sym->start;
+		args->max_end =3D sym->end;
+		return 0;
+	}
+	if (!args->second_name && sym->start >=3D args->max_end) {
+		args->second_start =3D sym->start;
+		args->second_name =3D strdup(sym->name);
+		if (!args->second_name)
+			return -ENOMEM;
+	}
+	if (sym->end > args->max_end)
+		args->max_end =3D sym->end;
+	return 0;
+}
+
+static int test_dso_shrink_and_reload(struct test_info *ti, char *filename=
, struct map **map_p)
+	__context_unsafe(/* single-threaded white-box test */)
+{
+	struct shrink_reload_find_args args =3D {
+		.kept =3D NULL,
+		.first_start =3D 0,
+		.second_start =3D 0,
+		.second_name =3D NULL,
+		.max_end =3D 0,
+	};
+	struct map *map =3D *map_p;
+	struct dso *dso =3D map__dso(map);
+	struct symbols *syms =3D dso__symbols(dso);
+	struct symbol *sym, *reloaded;
+	unsigned int initial_cnt;
+
+	if (!dso__can_shrink_symbols(dso) || dso__kernel(dso))
+		return TEST_SKIP;
+	initial_cnt =3D syms->cnt;
+	if (dso__for_each_symbol(dso, shrink_reload_find_cb, &args) < 0)
+		return TEST_FAIL;
+	if (!args.second_name)
+		return TEST_SKIP;
+
+	/*
+	 * While dso is referenced by map (refcnt > 1), dso__shrink() reclaims
+	 * auxiliary buffers (such as symbols_by_name) while keeping all symbols
+	 * and their pointers valid.
+	 */
+	dso__sort_by_name(dso);
+	if (!syms->symbols_by_name || syms->cnt < 2) {
+		free(args.second_name);
+		return TEST_FAIL;
+	}
+	{
+		size_t idx =3D 0;
+		struct symbol *expected_next =3D syms->symbols_by_name[1];
+		u8 hdr_byte =3D 0;
+		bool has_data;
+
+		/*
+		 * Populate dso data fd and cache so dso__shrink() reclaims them
+		 * too. Separate debuginfo ELFs (SHT_NOBITS .text) or non-ELF
+		 * --dso targets do not expose a readable backing binary via
+		 * dso__data_read_offset(), so only assert fd/cache reclamation
+		 * when the read succeeds.
+		 */
+		has_data =3D dso__data_read_offset(dso, ti->machine, 0, &hdr_byte, 1) =
=3D=3D 1;
+		if (has_data &&
+		    (dso__data(dso)->fd < 0 || RB_EMPTY_ROOT(&dso__data(dso)->cache))) {
+			pr_debug("dso__data_read_offset failed to populate fd/cache!\n");
+			free(args.second_name);
+			return TEST_FAIL;
+		}
+
+		if (dso__shrink(dso) < (has_data ? 2U : 1U) ||
+		    syms->cnt !=3D initial_cnt || syms->symbols_by_name !=3D NULL ||
+		    (has_data && (dso__data(dso)->fd >=3D 0 ||
+				  !RB_EMPTY_ROOT(&dso__data(dso)->cache)))) {
+			pr_debug("dso__shrink on referenced DSO failed!\n");
+			free(args.second_name);
+			return TEST_FAIL;
+		}
+		if (dso__next_symbol_by_name(dso, &idx) !=3D expected_next || idx !=3D 1=
) {
+			pr_debug("dso__next_symbol_by_name failed to rebuild symbols_by_name!\n=
");
+			free(args.second_name);
+			return TEST_FAIL;
+		}
+		dso__shrink(dso);
+	}
+
+	sym =3D dso__find_symbol(dso, args.first_start);
+	if (sym !=3D args.kept) {
+		pr_debug("Symbol pointer changed after dso__shrink on referenced DSO!\n"=
);
+		free(args.second_name);
+		return TEST_FAIL;
+	}
+
+	/*
+	 * Verify struct dso_symbol retains a reference on its owning DSO even
+	 * after the map reference is dropped, preventing dsos__shrink() from
+	 * evicting the DSO's symbol table until dso_symbol__exit() is called.
+	 */
+	dso__set_hit(dso);
+	{
+		struct dso_symbol src =3D {
+			.dso =3D dso,
+			.sym =3D args.kept,
+		};
+		struct dso_symbol pinned;
+		struct inline_node *inode;
+		struct symbol *inlined_sym;
+		char *srcline;
+
+		dso_symbol__copy(&pinned, &src);
+		map__zput(*map_p);
+		dsos__shrink(&ti->machine->dsos);
+		if (!dso__loaded(pinned.dso) ||
+		    dso__symbols(pinned.dso)->cnt !=3D initial_cnt ||
+		    dso__find_symbol(pinned.dso, args.first_start) !=3D pinned.sym) {
+			pr_debug("dso_symbol failed to pin DSO symbols across dsos__shrink!\n")=
;
+			dso_symbol__exit(&pinned);
+			free(args.second_name);
+			return TEST_FAIL;
+		}
+
+		/*
+		 * Populate dso->inlined_nodes (referencing both a base symbol
+		 * from dso->symbols and an owned inlined symbol) and
+		 * dso->srclines so dsos__shrink() exercises freeing inlines
+		 * before freeing the underlying symbol table.
+		 */
+		inode =3D zalloc(sizeof(*inode));
+		inlined_sym =3D new_inline_sym(pinned.dso, pinned.sym, "inlined_helper")=
;
+		srcline =3D strdup("test.c:1");
+		if (!inode || !inlined_sym || !srcline) {
+			free(inode);
+			if (inlined_sym && symbol__inlined(inlined_sym))
+				symbol__delete(inlined_sym);
+			free(srcline);
+			dso_symbol__exit(&pinned);
+			free(args.second_name);
+			return TEST_FAIL;
+		}
+		inode->addr =3D args.first_start;
+		INIT_LIST_HEAD(&inode->val);
+		if (inline_list__append(inlined_sym, SRCLINE_UNKNOWN, inode) < 0) {
+			if (symbol__inlined(inlined_sym))
+				symbol__delete(inlined_sym);
+			inline_node__delete(inode);
+			free(srcline);
+			dso_symbol__exit(&pinned);
+			free(args.second_name);
+			return TEST_FAIL;
+		}
+		if (inline_list__append(pinned.sym, SRCLINE_UNKNOWN, inode) < 0) {
+			inline_node__delete(inode);
+			free(srcline);
+			dso_symbol__exit(&pinned);
+			free(args.second_name);
+			return TEST_FAIL;
+		}
+		inlines__tree_insert(dso__inlined_nodes(pinned.dso), inode);
+		srcline__tree_insert(dso__srclines(pinned.dso), args.first_start, srclin=
e);
+		dso_symbol__exit(&pinned);
+	}
+
+	if (dsos__shrink(&ti->machine->dsos) =3D=3D 0) {
+		pr_debug("dsos__shrink did not reclaim unreferenced DSO symbols!\n");
+		free(args.second_name);
+		return TEST_FAIL;
+	}
+
+	if (create_map(ti, filename, map_p) !=3D TEST_OK) {
+		free(args.second_name);
+		return TEST_FAIL;
+	}
+	map =3D *map_p;
+	dso =3D map__dso(map);
+	syms =3D dso__symbols(dso);
+	if (!dso__hit(dso) || syms->cnt !=3D 0 || dso__loaded(dso) ||
+	    inlines__tree_find(dso__inlined_nodes(dso), args.first_start) !=3D NU=
LL ||
+	    srcline__tree_find(dso__srclines(dso), args.first_start) !=3D NULL) {
+		pr_debug("Unreferenced hit DSO state mismatch after dsos__shrink!\n");
+		free(args.second_name);
+		return TEST_FAIL;
+	}
+
+	/* Lookup via map__find_symbol transparently reloads the DSO. */
+	reloaded =3D map__find_symbol(map, args.second_start);
+	if (!reloaded || strcmp(reloaded->name, args.second_name) !=3D 0) {
+		pr_debug("Failed to reload evicted symbol %s!\n", args.second_name);
+		free(args.second_name);
+		return TEST_FAIL;
+	}
+
+	if (syms->cnt !=3D initial_cnt || syms->sorted_cnt !=3D syms->cnt || !dso=
__loaded(dso)) {
+		pr_debug("Reloaded symbol table state mismatch (cnt=3D%u vs %u, sorted_c=
nt=3D%u, loaded=3D%d)!\n",
+			 syms->cnt, initial_cnt, syms->sorted_cnt, dso__loaded(dso));
+		free(args.second_name);
+		return TEST_FAIL;
+	}
+	for (unsigned int i =3D 1; i < syms->cnt; i++) {
+		if (syms->symbols[i - 1]->start > syms->symbols[i]->start) {
+			pr_debug("Reloaded symbols out of order at %u!\n", i);
+			free(args.second_name);
+			return TEST_FAIL;
+		}
+	}
+
+	free(args.second_name);
+	return TEST_OK;
+}
+
+static int test_dso_lazy_shrink_and_reload(char *filename)
+	__context_unsafe(/* single-threaded white-box test */)
+{
+	bool saved_lazy =3D symbol_conf.lazy_load_symbols;
+	struct test_info ti;
+	struct map *map =3D NULL;
+	struct dso *dso;
+	struct symbols *syms;
+	struct symbol *sym =3D NULL, *reloaded;
+	unsigned int initial_cnt;
+	u64 addr =3D 0;
+	char *expected_name =3D NULL;
+	int ret =3D TEST_FAIL;
+
+	symbol_conf.lazy_load_symbols =3D true;
+
+	ret =3D init_test_info(&ti);
+	if (ret !=3D TEST_OK) {
+		symbol_conf.lazy_load_symbols =3D saved_lazy;
+		return ret;
+	}
+
+	ret =3D create_map(&ti, filename, &map);
+	if (ret !=3D TEST_OK)
+		goto out;
+
+	dso =3D map__dso(map);
+	if (dso__load(dso, map) <=3D 0 || !dso__can_shrink_symbols(dso) ||
+	    dso__kernel(dso) || dso__lazy_names(dso) !=3D DSO_LAZY_NAMES__PENDING=
) {
+		ret =3D TEST_SKIP;
+		goto out;
+	}
+
+	syms =3D dso__symbols(dso);
+	initial_cnt =3D syms->cnt;
+	for (unsigned int i =3D 0; i < syms->cnt; i++) {
+		addr =3D syms->symbols[i]->start;
+		sym =3D map__find_symbol(map, addr);
+		if (sym)
+			break;
+	}
+	if (!sym) {
+		ret =3D TEST_SKIP;
+		goto out;
+	}
+
+	expected_name =3D strdup(sym->name);
+	if (!expected_name) {
+		ret =3D TEST_FAIL;
+		goto out;
+	}
+
+	/* Shrinking while referenced keeps lazy_names pending. */
+	dso__shrink(dso);
+	if (syms->cnt !=3D initial_cnt || dso__lazy_names(dso) !=3D DSO_LAZY_NAME=
S__PENDING) {
+		pr_debug("Lazy DSO shrink while referenced changed state unexpectedly!\n=
");
+		ret =3D TEST_FAIL;
+		goto out;
+	}
+
+	/*
+	 * Evicting an unreferenced hit DSO resets dso->lazy_names to
+	 * DSO_LAZY_NAMES__NONE along with dso->loaded =3D false.
+	 */
+	dso__set_hit(dso);
+	map__zput(map);
+	if (dsos__shrink(&ti.machine->dsos) =3D=3D 0) {
+		pr_debug("dsos__shrink did not reclaim lazy DSO symbols!\n");
+		ret =3D TEST_FAIL;
+		goto out;
+	}
+
+	ret =3D create_map(&ti, filename, &map);
+	if (ret !=3D TEST_OK)
+		goto out;
+
+	dso =3D map__dso(map);
+	syms =3D dso__symbols(dso);
+	if (dso__loaded(dso) || syms->cnt !=3D 0 ||
+	    dso__lazy_names(dso) !=3D DSO_LAZY_NAMES__NONE) {
+		pr_debug("Evicted lazy DSO state mismatch (loaded=3D%d, cnt=3D%u, lazy=
=3D%d)!\n",
+			 dso__loaded(dso), syms->cnt, dso__lazy_names(dso));
+		ret =3D TEST_FAIL;
+		goto out;
+	}
+
+	/* Transparent reload restores lazy loading and resolves the symbol name.=
 */
+	reloaded =3D map__find_symbol(map, addr);
+	if (!reloaded || strcmp(reloaded->name, expected_name) !=3D 0 ||
+	    !dso__loaded(dso) || syms->cnt !=3D initial_cnt ||
+	    dso__lazy_names(dso) !=3D DSO_LAZY_NAMES__PENDING) {
+		pr_debug("Lazy DSO reload mismatch for %s (loaded=3D%d, cnt=3D%u/%u, laz=
y=3D%d)!\n",
+			 expected_name, dso__loaded(dso), syms->cnt, initial_cnt,
+			 dso__lazy_names(dso));
+		ret =3D TEST_FAIL;
+		goto out;
+	}
+
+	/*
+	 * Calling dso__next_symbol_by_name() directly on a lazily loaded DSO
+	 * after dso__shrink() must promote lazy names via dso__named_symbols().
+	 */
+	if (syms->cnt >=3D 2) {
+		size_t idx =3D 0;
+		struct symbol *next;
+
+		dso__shrink(dso);
+		next =3D dso__next_symbol_by_name(dso, &idx);
+		if (!next || !next->name || idx !=3D 1 ||
+		    dso__lazy_names(dso) !=3D DSO_LAZY_NAMES__EAGER) {
+			pr_debug("dso__next_symbol_by_name failed on lazy DSO!\n");
+			ret =3D TEST_FAIL;
+			goto out;
+		}
+	}
+
+	ret =3D TEST_OK;
+out:
+	free(expected_name);
+	map__put(map);
+	exit_test_info(&ti);
+	symbol_conf.lazy_load_symbols =3D saved_lazy;
+	return ret;
+}
+
 static int test_file(struct test_info *ti, char *filename)
 {
 	struct map *map =3D NULL;
@@ -213,6 +744,13 @@ static int test_file(struct test_info *ti, char *filen=
ame)
 	/* Module dso is split into many dsos by section */
 	if (ret =3D=3D TEST_OK && dso__kernel(dso) !=3D DSO_SPACE__USER)
 		ret =3D process_subdivided_dso(ti->machine, dso);
+
+	if (ret =3D=3D TEST_OK) {
+		int shrink_ret =3D test_dso_shrink_and_reload(ti, filename, &map);
+
+		if (shrink_ret !=3D TEST_SKIP)
+			ret =3D shrink_ret;
+	}
 out_put:
 	map__put(map);
=20
@@ -461,6 +999,14 @@ static int test__symbols(struct test_suite *test __may=
be_unused, int subtest __m
 	if (ret !=3D TEST_OK)
 		return ret;
=20
+	ret =3D test_symbols_shrink();
+	if (ret !=3D TEST_OK)
+		return ret;
+
+	ret =3D test_dsos_shrink();
+	if (ret !=3D TEST_OK)
+		return ret;
+
 	ret =3D init_test_info(&ti);
 	if (ret !=3D TEST_OK)
 		return ret;
@@ -471,6 +1017,13 @@ static int test__symbols(struct test_suite *test __ma=
ybe_unused, int subtest __m
=20
 	exit_test_info(&ti);
=20
+	if (ret =3D=3D TEST_OK) {
+		int lazy_ret =3D test_dso_lazy_shrink_and_reload(filename);
+
+		if (lazy_ret !=3D TEST_SKIP)
+			ret =3D lazy_ret;
+	}
+
 	return ret;
 }
=20
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

