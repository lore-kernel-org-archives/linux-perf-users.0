Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272987;
	b=aYTwZkFZeJltz9/NJa1vgBkwKHNv6gvVlyuzUILWYoP5Nj6JWgb2STMdtyweEFIQ5Q9W
	 DCUG74ps0dV4TEQlgR6s6piANQ+YUjbe0wj7Ma36JkoLCHBeAf+tRvGg2IWxq1fQFQVFW
	 OGozftnCTbr9nADWmVHHc9QPn9o/svfm3EBWukd5sZ2Gl+70lipPfGJBGthGVyzxDVIJ9
	 8JBI4y0hrtcnooXomYWeJLUbHSQqUgGzgWSZz/XA8xMm5l2Ufp1fOUNl9tVSbD04FHQsW
	 oTXMTkq66vAYlllnrdsV73aQdj67Lygz0l1ciB7GJNo7eT+o4t9cORIfHCZYZzo7KEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3AS1cog1MBz7/lZAsjd8gnSoWYYs6C2yTjpChYWscRQ=;
	b=dXmfv/LcK5d6uPj24TsTJDUscgm0KM7U0JAx/l2xincMzrIv1wGJpFZ4xfL2l2Z6W25x
	 YZwqI+aiShG74VfQCu1h36NXQ52Utb6eIhSklyNRq/2LNHwi8Kprs64r51FmZsXWUEEV4
	 ZuM9c3I1qlYDK8kW/w5XeOj5eLdZTHx7a+1VOoeV4sf7o1f7FugfYXdM5OUtiJRXSU1Q+
	 /FGNXPGvZBEQjGhu8mm9aFSL20gGSPfW0Qv1pFkH8pz9AlkqFcI7WXV1dsINTtGieuaNA
	 RRhpU1vHhG8xtMtVxts1RMl7DFkQYzfSdMGhIUa7wQt9+FYc2tmV7b9qd2c/8Az3eTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AGxy5zRX;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A29606A33F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A29606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AGxy5zRX
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4ea2c058e67so4906564b6e.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272985; x=1797877785; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AS1cog1MBz7/lZAsjd8gnSoWYYs6C2yTjpChYWscRQ=;
        b=AGxy5zRXZM+gmCb7bpfHXLccPhV2WtlgFgtEQeLk6vZ7ItVJHolvoQqN+uFYJGmK80
         Nq10B6SQTw+QNxAiRyCNcR+BoBFWQzSUVx7I0xBpcCRVlTg2iFxMIkFGHljZPwaqDvW6
         fIWt8OwqaKYHCq268two/li5HouvB6MSolWdtzhXbhnh61rScJF7pHlrkQhHHfbJBwdQ
         nMsPrpwR/OLe4yX8f6Z9tPTX9XKHAyZ6bcVPeTZK0jdHcC/NAg3PPFyiLc4hyv6YEAqh
         SdpQwz+lPeKtufwD6QhIEnFNnkUPsO4lhjeg2HStLUJjwJ4xpF2gxtu2HUogF3Xq6OY7
         /vig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272985; x=1797877785;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3AS1cog1MBz7/lZAsjd8gnSoWYYs6C2yTjpChYWscRQ=;
        b=qzuAVZYVP8W4otCuMQtJCMAduSNCWX8OQAYPkBVSH7FJRbIMYu2crV+8dOga3RGRY1
         sOASYH2S4PC+uuSS25NcBwib9usMV79de3h8inSu0qaBfNMJJ+3eg3psmAUqXbNlrST/
         paa1Mmlc+NoAgBcBAfPkfeJgDQbIH+g3ueKZ3pjV0oc08nWHnzcSfQ+QiuVOqTnBKqgb
         uerPmS0i8zL0oY75axfHZ8EKWXybl6Wysdd7oXmP6eCzuGijrtkczAiagNv4FPxfzVBt
         ZRR5Iy/oFDIB7QkxCo6+KLo8EzZaLCCbWEcCLQPBNcFED+huSJZ6b14MGTtdroKdMYM+
         OnxQ==
X-Gm-Message-State: APuU4Z/iuzmyxWBMw5Syfp7Xhl7uUZH1I3Xba95ogDZ0WLlpA+IKJuKK
	4cFQ+jHiBOFxYseczbDb5ciMiu4hk7zVHUoLF7nLy44ULatnuhqxRDhpuAAwNT8lachD0URxeD1
	PdJon/3VFMQ==
X-Received: from oicuj16-n1.prod.google.com ([2002:a05:6809:22d0:10b0:57e:8f1c:d9c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c168:b0:4f6:5279:5c75
 with SMTP id 5614622812f47-57fedcd9d3cmr8122482b6e.28.1797272985043; Mon, 14
 Dec 2026 10:29:45 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:13 -0800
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
Message-ID: <20261214182919.602130-10-irogers@google.com>
Subject: [PATCH v13 09/15] perf test symbols: Add symbol and DSO shrinking tests
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Extend tools/perf/tests/symbols.c with unit tests exercising symbol
table shrinking, DSO shrinking, and unreferenced DSO eviction:
- Verify dso__shrink() on a referenced DSO reclaims auxiliary data
  (symbols_by_name, open DSO data fds, cached pages) while keeping the
  symbol table intact and preserving existing struct symbol pointers.
- Verify dso__next_symbol_by_name() transparently rebuilds
  symbols_by_name after shrinking.
- Verify dso__shrink() on an unreferenced (refcnt == 1) reloadable DSO
  deletes unannotated symbols and transparently reloads them on demand,
  including when lazy symbol loading is enabled.
- Verify dso__shrink() preserves annotated symbols and inline/srcline
  teardown ordering, and verify dso__try_evict() evicts eligible
  unreferenced DSOs while retaining hit, kernel, and build-id DSOs.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/symbols.c | 538 +++++++++++++++++++++++++++++++++++++
 1 file changed, 538 insertions(+)

diff --git a/tools/perf/tests/symbols.c b/tools/perf/tests/symbols.c
index dfda71fc8a70..2b28851f0aeb 100644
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
 
 struct test_info {
@@ -182,6 +193,511 @@ static int process_subdivided_dso(struct machine *machine, struct dso *dso)
 	return ret < 0 ? TEST_FAIL : TEST_OK;
 }
 
+static int noop_visit_cb(struct symbol *sym __maybe_unused, void *data __maybe_unused)
+{
+	return 0;
+}
+
+static int test_symbols_shrink(void)
+	__context_unsafe(/* single-threaded white-box test */)
+{
+	struct symbols symbols;
+	struct symbol *sym1, *sym2, *sym3;
+	int ret = TEST_FAIL;
+
+	symbols__init(&symbols);
+
+	sym1 = symbol__new(0x100, 0x50, STB_GLOBAL, STT_FUNC, "sym1");
+	sym2 = symbol__new(0x200, 0x50, STB_GLOBAL, STT_FUNC, "sym2");
+	sym3 = symbol__new(0x300, 0x50, STB_GLOBAL, STT_FUNC, "sym3");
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
+	if (!symbols.symbols_by_name || symbols.allocated <= symbols.cnt) {
+		pr_debug("Expected populated symbols_by_name and excess capacity!\n");
+		goto out;
+	}
+
+	/*
+	 * First shrink: reclaims symbols_by_name and trims excess capacity in
+	 * symbols.symbols while keeping all 3 symbols intact.
+	 */
+	if (symbols__shrink(&symbols) != 2 || symbols.cnt != 3 ||
+	    symbols.allocated != 3 || symbols.symbols_by_name != NULL) {
+		pr_debug("First symbols__shrink failed (cnt=%u, allocated=%u)!\n",
+			 symbols.cnt, symbols.allocated);
+		goto out;
+	}
+
+	/*
+	 * Second shrink with no symbols_by_name and no excess capacity is a no-op.
+	 */
+	if (symbols__shrink(&symbols) != 0 || symbols.cnt != 3) {
+		pr_debug("Second symbols__shrink failed (cnt=%u)!\n", symbols.cnt);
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
+	if (symbols__try_delete_unannotated(&symbols, NULL, NULL) || symbols.cnt != 3) {
+		pr_debug("symbols__try_delete_unannotated deleted annotated table!\n");
+		goto out;
+	}
+	symbol__annotation_delete(sym1);
+	if (symbol__annotated(sym1) ||
+	    !symbols__try_delete_unannotated(&symbols, NULL, NULL) ||
+	    symbols.cnt != 0) {
+		pr_debug("symbols__try_delete_unannotated failed after clearing annotation!\n");
+		goto out;
+	}
+
+	ret = TEST_OK;
+out:
+	symbols__exit(&symbols);
+	return ret;
+}
+
+static int test_dsos_shrink(void)
+	__context_unsafe(/* single-threaded white-box test */)
+{
+	struct dsos dsos;
+	struct dso *dso1 = NULL, *dso2 = NULL, *vdso = NULL;
+	struct dso *hit_dso = NULL, *kern_dso = NULL, *bid_dso = NULL, *ann_dso = NULL;
+	struct symbol *ann_sym = NULL;
+	int ret = TEST_FAIL;
+
+	dsos__init(&dsos);
+
+	dso1 = dsos__findnew_id(&dsos, "/tmp/perf_test_dso1", NULL);
+	dso2 = dsos__findnew_id(&dsos, "/tmp/perf_test_dso2", NULL);
+	vdso = dsos__findnew_id(&dsos, DSO__NAME_VDSO, NULL);
+	hit_dso = dsos__findnew_id(&dsos, "/tmp/perf_test_dso_hit", NULL);
+	kern_dso = dsos__findnew_id(&dsos, "/tmp/perf_test_dso_kern", NULL);
+	bid_dso = dsos__findnew_id(&dsos, "/tmp/perf_test_dso_bid", NULL);
+	ann_dso = dsos__findnew_id(&dsos, "/tmp/perf_test_dso_ann", NULL);
+	if (!dso1 || !dso2 || !vdso || !hit_dso || !kern_dso || !bid_dso || !ann_dso)
+		goto out_put_all;
+
+	dso__set_hit(hit_dso);
+	dso__set_kernel(kern_dso, DSO_SPACE__KERNEL);
+	dso__set_header_build_id(bid_dso, true);
+
+	dso__set_binary_type(ann_dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO);
+	dso__set_symtab_type(ann_dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO);
+	dso__set_loaded(ann_dso);
+	ann_sym = symbol__new(0x1000, 0x100, STB_GLOBAL, STT_FUNC, "ann_sym");
+	if (!ann_sym || !symbol__annotation(ann_sym)) {
+		symbol__delete(ann_sym);
+		goto out_put_all;
+	}
+	symbols__insert(dso__symbols(ann_dso), ann_sym);
+
+	/*
+	 * Keep the caller's active reference on dso1; drop caller references on
+	 * all other DSOs so only dsos holds them (refcnt == 1).
+	 */
+	dso__zput(dso2);
+	dso__zput(vdso);
+	dso__zput(hit_dso);
+	dso__zput(kern_dso);
+	dso__zput(bid_dso);
+	dso__zput(ann_dso);
+
+	/*
+	 * First shrink: dso2 has refcnt == 1 and no symbols, so it is evicted;
+	 * dso1 (refcnt == 2), vdso, hit, kernel, header_build_id, and ann_dso
+	 * (annotated symbol preserved by dso__shrink()) are all retained.
+	 */
+	if (dsos__shrink(&dsos) < 1 || dsos.cnt != 6) {
+		pr_debug("First dsos__shrink failed (cnt=%u)!\n", dsos.cnt);
+		goto out_put_all;
+	}
+
+	ann_dso = dsos__find(&dsos, "/tmp/perf_test_dso_ann", false);
+	if (!ann_dso || !dso__has_symbols(ann_dso) || !dso__loaded(ann_dso)) {
+		pr_debug("dso__shrink did not preserve annotated DSO symbols!\n");
+		goto out_put_all;
+	}
+
+	/* Drop annotation and remaining caller references; both dso1 and ann_dso must evict. */
+	symbol__annotation_delete(ann_sym);
+	dso__zput(ann_dso);
+	dso__zput(dso1);
+
+	if (dsos__shrink(&dsos) < 2 || dsos.cnt != 4) {
+		pr_debug("Second dsos__shrink failed (cnt=%u)!\n", dsos.cnt);
+		goto out_put_all;
+	}
+	vdso = dsos__find(&dsos, DSO__NAME_VDSO, false);
+	hit_dso = dsos__find(&dsos, "/tmp/perf_test_dso_hit", false);
+	kern_dso = dsos__find(&dsos, "/tmp/perf_test_dso_kern", false);
+	bid_dso = dsos__find(&dsos, "/tmp/perf_test_dso_bid", false);
+	if (!vdso || !hit_dso || !kern_dso || !bid_dso) {
+		pr_debug("Expected retained DSO missing after dsos__shrink!\n");
+		goto out_put_all;
+	}
+
+	ret = TEST_OK;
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
+	struct shrink_reload_find_args *args = data;
+
+	if (!args->kept) {
+		args->kept = sym;
+		args->first_start = sym->start;
+		args->max_end = sym->end;
+		return 0;
+	}
+	if (!args->second_name && sym->start >= args->max_end) {
+		args->second_start = sym->start;
+		args->second_name = strdup(sym->name);
+		if (!args->second_name)
+			return -ENOMEM;
+	}
+	if (sym->end > args->max_end)
+		args->max_end = sym->end;
+	return 0;
+}
+
+static int test_dso_shrink_and_reload(struct test_info *ti, char *filename, struct map **map_p)
+	__context_unsafe(/* single-threaded white-box test */)
+{
+	struct shrink_reload_find_args args = {
+		.kept = NULL,
+		.first_start = 0,
+		.second_start = 0,
+		.second_name = NULL,
+		.max_end = 0,
+	};
+	struct map *map = *map_p;
+	struct dso *dso = map__dso(map);
+	struct symbols *syms = dso__symbols(dso);
+	struct symbol *sym, *reloaded;
+	unsigned int initial_cnt;
+
+	if (!dso__can_shrink_symbols(dso) || dso__kernel(dso))
+		return TEST_SKIP;
+	initial_cnt = syms->cnt;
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
+		size_t idx = 0;
+		struct symbol *expected_next = syms->symbols_by_name[1];
+		u8 hdr_byte = 0;
+
+		/* Populate dso data fd and cache so dso__shrink() reclaims them too. */
+		(void)dso__data_read_offset(dso, ti->machine, 0, &hdr_byte, 1);
+
+		if (dso__shrink(dso) == 0 || syms->cnt != initial_cnt ||
+		    syms->symbols_by_name != NULL || dso__data(dso)->fd >= 0) {
+			pr_debug("dso__shrink on referenced DSO failed!\n");
+			free(args.second_name);
+			return TEST_FAIL;
+		}
+		if (dso__next_symbol_by_name(dso, &idx) != expected_next || idx != 1) {
+			pr_debug("dso__next_symbol_by_name failed to rebuild symbols_by_name!\n");
+			free(args.second_name);
+			return TEST_FAIL;
+		}
+		dso__shrink(dso);
+	}
+
+	sym = dso__find_symbol(dso, args.first_start);
+	if (sym != args.kept) {
+		pr_debug("Symbol pointer changed after dso__shrink on referenced DSO!\n");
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
+		struct dso_symbol src = {
+			.dso = dso,
+			.sym = args.kept,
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
+		    dso__symbols(pinned.dso)->cnt != initial_cnt ||
+		    dso__find_symbol(pinned.dso, args.first_start) != pinned.sym) {
+			pr_debug("dso_symbol failed to pin DSO symbols across dsos__shrink!\n");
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
+		inode = zalloc(sizeof(*inode));
+		inlined_sym = new_inline_sym(pinned.dso, pinned.sym, "inlined_helper");
+		srcline = strdup("test.c:1");
+		if (!inode || !inlined_sym || !srcline) {
+			free(inode);
+			if (inlined_sym && symbol__inlined(inlined_sym))
+				symbol__delete(inlined_sym);
+			free(srcline);
+			dso_symbol__exit(&pinned);
+			free(args.second_name);
+			return TEST_FAIL;
+		}
+		inode->addr = args.first_start;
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
+		srcline__tree_insert(dso__srclines(pinned.dso), args.first_start, srcline);
+		dso_symbol__exit(&pinned);
+	}
+
+	if (dsos__shrink(&ti->machine->dsos) == 0) {
+		pr_debug("dsos__shrink did not reclaim unreferenced DSO symbols!\n");
+		free(args.second_name);
+		return TEST_FAIL;
+	}
+
+	if (create_map(ti, filename, map_p) != TEST_OK) {
+		free(args.second_name);
+		return TEST_FAIL;
+	}
+	map = *map_p;
+	dso = map__dso(map);
+	syms = dso__symbols(dso);
+	if (!dso__hit(dso) || syms->cnt != 0 || dso__loaded(dso) ||
+	    inlines__tree_find(dso__inlined_nodes(dso), args.first_start) != NULL ||
+	    srcline__tree_find(dso__srclines(dso), args.first_start) != NULL) {
+		pr_debug("Unreferenced hit DSO state mismatch after dsos__shrink!\n");
+		free(args.second_name);
+		return TEST_FAIL;
+	}
+
+	/* Lookup via map__find_symbol transparently reloads the DSO. */
+	reloaded = map__find_symbol(map, args.second_start);
+	if (!reloaded || strcmp(reloaded->name, args.second_name) != 0) {
+		pr_debug("Failed to reload evicted symbol %s!\n", args.second_name);
+		free(args.second_name);
+		return TEST_FAIL;
+	}
+
+	if (syms->cnt != initial_cnt || syms->sorted_cnt != syms->cnt || !dso__loaded(dso)) {
+		pr_debug("Reloaded symbol table state mismatch (cnt=%u vs %u, sorted_cnt=%u, loaded=%d)!\n",
+			 syms->cnt, initial_cnt, syms->sorted_cnt, dso__loaded(dso));
+		free(args.second_name);
+		return TEST_FAIL;
+	}
+	for (unsigned int i = 1; i < syms->cnt; i++) {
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
+	bool saved_lazy = symbol_conf.lazy_load_symbols;
+	struct test_info ti;
+	struct map *map = NULL;
+	struct dso *dso;
+	struct symbols *syms;
+	struct symbol *sym = NULL, *reloaded;
+	unsigned int initial_cnt;
+	u64 addr = 0;
+	char *expected_name = NULL;
+	int ret = TEST_FAIL;
+
+	symbol_conf.lazy_load_symbols = true;
+
+	ret = init_test_info(&ti);
+	if (ret != TEST_OK) {
+		symbol_conf.lazy_load_symbols = saved_lazy;
+		return ret;
+	}
+
+	ret = create_map(&ti, filename, &map);
+	if (ret != TEST_OK)
+		goto out;
+
+	dso = map__dso(map);
+	if (dso__load(dso, map) <= 0 || !dso__can_shrink_symbols(dso) ||
+	    dso__kernel(dso) || dso__lazy_names(dso) != DSO_LAZY_NAMES__PENDING) {
+		ret = TEST_SKIP;
+		goto out;
+	}
+
+	syms = dso__symbols(dso);
+	initial_cnt = syms->cnt;
+	for (unsigned int i = 0; i < syms->cnt; i++) {
+		addr = syms->symbols[i]->start;
+		sym = map__find_symbol(map, addr);
+		if (sym)
+			break;
+	}
+	if (!sym) {
+		ret = TEST_SKIP;
+		goto out;
+	}
+
+	expected_name = strdup(sym->name);
+	if (!expected_name) {
+		ret = TEST_FAIL;
+		goto out;
+	}
+
+	/* Shrinking while referenced keeps lazy_names pending. */
+	dso__shrink(dso);
+	if (syms->cnt != initial_cnt || dso__lazy_names(dso) != DSO_LAZY_NAMES__PENDING) {
+		pr_debug("Lazy DSO shrink while referenced changed state unexpectedly!\n");
+		ret = TEST_FAIL;
+		goto out;
+	}
+
+	/*
+	 * Evicting an unreferenced hit DSO resets dso->lazy_names to
+	 * DSO_LAZY_NAMES__NONE along with dso->loaded = false.
+	 */
+	dso__set_hit(dso);
+	map__zput(map);
+	if (dsos__shrink(&ti.machine->dsos) == 0) {
+		pr_debug("dsos__shrink did not reclaim lazy DSO symbols!\n");
+		ret = TEST_FAIL;
+		goto out;
+	}
+
+	ret = create_map(&ti, filename, &map);
+	if (ret != TEST_OK)
+		goto out;
+
+	dso = map__dso(map);
+	syms = dso__symbols(dso);
+	if (dso__loaded(dso) || syms->cnt != 0 ||
+	    dso__lazy_names(dso) != DSO_LAZY_NAMES__NONE) {
+		pr_debug("Evicted lazy DSO state mismatch (loaded=%d, cnt=%u, lazy=%d)!\n",
+			 dso__loaded(dso), syms->cnt, dso__lazy_names(dso));
+		ret = TEST_FAIL;
+		goto out;
+	}
+
+	/* Transparent reload restores lazy loading and resolves the symbol name. */
+	reloaded = map__find_symbol(map, addr);
+	if (!reloaded || strcmp(reloaded->name, expected_name) != 0 ||
+	    !dso__loaded(dso) || syms->cnt != initial_cnt ||
+	    dso__lazy_names(dso) != DSO_LAZY_NAMES__PENDING) {
+		pr_debug("Lazy DSO reload mismatch for %s (loaded=%d, cnt=%u/%u, lazy=%d)!\n",
+			 expected_name, dso__loaded(dso), syms->cnt, initial_cnt,
+			 dso__lazy_names(dso));
+		ret = TEST_FAIL;
+		goto out;
+	}
+
+	/*
+	 * Calling dso__next_symbol_by_name() directly on a lazily loaded DSO
+	 * after dso__shrink() must promote lazy names via dso__named_symbols().
+	 */
+	if (syms->cnt >= 2) {
+		size_t idx = 0;
+		struct symbol *next;
+
+		dso__shrink(dso);
+		next = dso__next_symbol_by_name(dso, &idx);
+		if (!next || !next->name || idx != 1 ||
+		    dso__lazy_names(dso) != DSO_LAZY_NAMES__EAGER) {
+			pr_debug("dso__next_symbol_by_name failed on lazy DSO!\n");
+			ret = TEST_FAIL;
+			goto out;
+		}
+	}
+
+	ret = TEST_OK;
+out:
+	free(expected_name);
+	map__put(map);
+	exit_test_info(&ti);
+	symbol_conf.lazy_load_symbols = saved_lazy;
+	return ret;
+}
+
 static int test_file(struct test_info *ti, char *filename)
 {
 	struct map *map = NULL;
@@ -213,6 +729,13 @@ static int test_file(struct test_info *ti, char *filename)
 	/* Module dso is split into many dsos by section */
 	if (ret == TEST_OK && dso__kernel(dso) != DSO_SPACE__USER)
 		ret = process_subdivided_dso(ti->machine, dso);
+
+	if (ret == TEST_OK) {
+		int shrink_ret = test_dso_shrink_and_reload(ti, filename, &map);
+
+		if (shrink_ret != TEST_SKIP)
+			ret = shrink_ret;
+	}
 out_put:
 	map__put(map);
 
@@ -461,6 +984,14 @@ static int test__symbols(struct test_suite *test __maybe_unused, int subtest __m
 	if (ret != TEST_OK)
 		return ret;
 
+	ret = test_symbols_shrink();
+	if (ret != TEST_OK)
+		return ret;
+
+	ret = test_dsos_shrink();
+	if (ret != TEST_OK)
+		return ret;
+
 	ret = init_test_info(&ti);
 	if (ret != TEST_OK)
 		return ret;
@@ -471,6 +1002,13 @@ static int test__symbols(struct test_suite *test __maybe_unused, int subtest __m
 
 	exit_test_info(&ti);
 
+	if (ret == TEST_OK) {
+		int lazy_ret = test_dso_lazy_shrink_and_reload(filename);
+
+		if (lazy_ret != TEST_SKIP)
+			ret = lazy_ret;
+	}
+
 	return ret;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

