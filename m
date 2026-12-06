Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583694;
	b=KPSsUcbBQVhGzk5uomUm1y6IXaSbVhJSE7g/yVMSoIuyqgQ2C+XBByqgHhjFNbqI49BS
	 TyAPsD7VfNwgfe7Vb+PRnEXhAg2097FUHHJ2eGP+42y5keJhOw6X6DBEVmfRGO5re9Po7
	 KUCO7u2jmpgNjuPtXn03NhqdzjpsbTRzxe5Oal3I1m4R78CP4MoNBwYmMXcXgtHNmr8cL
	 ur+ACY8vMYlUfbzkg4nNnNIDMKCztBsHtRBAIDbMX78eQLb+ampzrnFcCSSRcuCLkQ7h8
	 vdNvsAOKGVj2+2TcL1nYgqNQ3q42TrIvUajGd4b0H9FSuRT++vpZOdNDckLG7xVsXfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iZE9LBYFv4ZHskCijDeSR8E3Jh+BC/5VmrW5MQKg6VE=;
	b=acBopbsgTxPeqqm4sBzhG1SBz8Wn0K9fZqSNqap+EBsk2COz0cU5ergFeMAiHJ2R+1xk
	 gqc+uR6mqrmQnjuf8/FqMD/ED/8wV7SCNJ/OWZGSl+U7P798c67vQ1hEO2WzTjFH37Xol
	 ALfYEfcDZKvC+iY1dHjPm41oraZKz4+mhM0wrVvgdzfgomqTEuvuWcVc+3ALDutQcb9A9
	 VYM4GME4/Q5O3Zm9B8Xr5JzmWvUx8cGRinBmx18gRFGb0IhbAsDLeewf/C8gjcnoDej/q
	 OZnOO2xeFjvuhtYv6ChXFs0T/OAV13myN5X1qN/k0qtq/5Ga6MbnfqRxocRIOgQKg9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="NLMp/CNB";
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C558606A321
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C558606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NLMp/CNB
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-702889d6f22so1116660eaf.3
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583693; x=1797188493; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZE9LBYFv4ZHskCijDeSR8E3Jh+BC/5VmrW5MQKg6VE=;
        b=NLMp/CNBmVCyhcKBQ2ZRxzcPCNN0JVtVaV125cSEFZnfk/kjYkeHsjSxEXrR6vcFhs
         opJUqM6OnSbOuTdp1mvbDoUvgAa9ctc0pv2uDorLevxUZli9qfkc+AK8Xo6+XKekAvZb
         m+zd0C644+iZy2DZJUY3uUEstVvrsGX8WsRA7nn91ui2ovrZGahs4VTgN6/FW3EDOnvM
         tC1BWGRvECyUsce0/w91+T09Y+jY+HSc9JMnOLe7biX5fsLdeuAxpVdZxaVmVI+Hq/NC
         Tbt0FlfXQQ3+ob3ztywXfNgWeU1l6h2RolyEYB6jpk53TuwcgLS8Uba2Sl5on8Kdl8qt
         Ql1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583693; x=1797188493;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZE9LBYFv4ZHskCijDeSR8E3Jh+BC/5VmrW5MQKg6VE=;
        b=eEaCrIMc37aWt+WxA3GHCItPnTHS4Vgga88Ecb1BjHAWl6UB/b5Ub0elxUnNPE61Vc
         N5H4cJn48NA/lvN0XJWMotE7cP6/xNj7rYIjeV8dKNBbBorr5j5Lr1EIfb677M0UQQwH
         p+Q94/2avLv+C2KTSyk1MCcNghFF9OZA400eW7ddvk8evmey9ZuSfYuNtozlCb5l6mqh
         cyE67l/GBaO2iZs0WMVIn9DtGJWaWt8SV/RHlgq+Mc99k/vXUB2sVI9pScJHVw+laIQP
         N8GbxZjIlYN8NGKiVO9gWVywPKKxRX2fp/9qWoEe8gzdZ6R4+UOqeHhC8Db9KpuKTr2p
         zgzw==
X-Forwarded-Encrypted: i=1; AL+hErEUhygHZ5IJknHtyxLN3Hpwcpb8OvHPBrD4oE4E4enIeiNGa2/oFkZ+PiZaFrvyP6N2BSbvnOQgW4Eu/Xpo/myl@vger.kernel.org
X-Gm-Message-State: APuU4Z+MUn96PAt2wUxrQPZOVaEtAujt8t74FOwUAbwHAw8kMz6IYHfu
	q2wgASdoy6qzt+2CuCsPFlxJf2L9adAZHeYeLdvLFgi/Km4pfxmoTHOTilB2GEZqFPlrIAgzgfj
	LnfcWwdJdlg==
X-Received: from oabgw10-n1.prod.google.com ([2002:a05:6870:a14a:10b0:4a7:1cc1:e72])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:61a:b0:71b:8112:ff76
 with SMTP id 006d021491bc7-71bf2087d61mr7281817eaf.65.1796583692724; Sun, 06
 Dec 2026 11:01:32 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:49 -0800
In-Reply-To: <20261206190053.3584-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206190053.3584-9-irogers@google.com>
Subject: [PATCH v12 08/12] perf test symbols: Add symbol and DSO shrinking tests
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add unit tests to tools/perf/tests/symbols.c covering symbol and DSO
memory shrinking:
- test_symbols_shrink(): Verify symbols__shrink() reclaims symbols_by_name
  and trims excess capacity while keeping live symbols intact, and verify
  symbols__try_delete_unannotated() respects symbol annotations.
- test_dsos_shrink(): Verify dsos__shrink() evicts unreferenced user DSOs
  while retaining referenced DSOs and vDSOs.
- test_dso_shrink_and_reload(): Verify dso__shrink() on a referenced ELF
  DSO preserves symbol pointers and rebuilds symbols_by_name on demand,
  dso_symbol__copy() pins DSO symbols across dsos__shrink() until
  dso_symbol__exit(), inline/srcline trees are freed safely before
  symbols, and evicted hit DSOs reload transparently on map__find_symbol().
- test_dso_lazy_shrink_and_reload(): Verify shrinking and reloading a DSO
  with symbol_conf.lazy_load_symbols enabled resets dso->lazy_names to
  DSO_LAZY_NAMES__NONE on symbol eviction, restores DSO_LAZY_NAMES__PENDING
  on transparent reload, and promotes lazy names safely via
  dso__next_symbol_by_name().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/symbols.c | 493 +++++++++++++++++++++++++++++++++++++
 1 file changed, 493 insertions(+)

diff --git a/tools/perf/tests/symbols.c b/tools/perf/tests/symbols.c
index dfda71fc8a70..674d08fb7af9 100644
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
@@ -182,6 +193,466 @@ static int process_subdivided_dso(struct machine *machine, struct dso *dso)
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
+	struct dso *dso1, *dso2, *vdso;
+	int ret = TEST_FAIL;
+
+	dsos__init(&dsos);
+
+	dso1 = dsos__findnew_id(&dsos, "/tmp/perf_test_dso1", NULL);
+	dso2 = dsos__findnew_id(&dsos, "/tmp/perf_test_dso2", NULL);
+	vdso = dsos__findnew_id(&dsos, DSO__NAME_VDSO, NULL);
+	if (!dso1 || !dso2 || !vdso) {
+		dso__put(dso1);
+		dso__put(dso2);
+		dso__put(vdso);
+		goto out;
+	}
+
+	/*
+	 * Keep the caller's active reference on dso1; drop caller references on
+	 * dso2 and vdso.
+	 */
+	dso__put(dso2);
+	dso__put(vdso);
+
+	/*
+	 * First shrink: dso2 has refcnt == 1 and no symbols, so it is evicted;
+	 * dso1 (refcnt == 2) and vdso (dso__is_vdso() == true) are retained.
+	 */
+	if (dsos__shrink(&dsos) != 1 || dsos.cnt != 2) {
+		pr_debug("First dsos__shrink failed (cnt=%u)!\n", dsos.cnt);
+		dso__put(dso1);
+		goto out;
+	}
+
+	dso__put(dso1);
+	if (dsos__shrink(&dsos) != 1 || dsos.cnt != 1 || !dso__is_vdso(dsos.dsos[0])) {
+		pr_debug("Second dsos__shrink failed (cnt=%u)!\n", dsos.cnt);
+		goto out;
+	}
+
+	ret = TEST_OK;
+out:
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
@@ -213,6 +684,13 @@ static int test_file(struct test_info *ti, char *filename)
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
 
@@ -461,6 +939,14 @@ static int test__symbols(struct test_suite *test __maybe_unused, int subtest __m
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
@@ -471,6 +957,13 @@ static int test__symbols(struct test_suite *test __maybe_unused, int subtest __m
 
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
2.56.1.915.g69d5ec7298-goog

