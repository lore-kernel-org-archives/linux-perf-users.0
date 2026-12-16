Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379847;
	b=XflNlO4wjaCr125WXRg9T9LpcMMFgAHB2pj0A5/qoZ3xk5EBMNWvd4l2hML/l713dpjD
	 M/jFLuJpp873Sc+wg0EPeDvf5eU9AhHRpqtizSGMcH/I1cS4Ciq0dVGPnaufyWTHE7UWV
	 FaZnDg5lG4f7j+Aoix6p3d9S9Vsq1L7WRxYOJjSRRTI2OxvErsFwPJoZ5Wn1MaUPV7zBN
	 J7I1aPieaQxcyfGKJ1xq3S++qSU/MOH3/4QS/SMxDbXyVywDmyoIIVURwXvDw0xEYXKNk
	 KlBO+mknz6uCTP/EKIryFmjHFZ4kW7vbC1/eKDSX7AldXAz76q75Xb40dyQM95awzAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bc6tVtRWL8e9q1JRv5BV2iloT7ASlUW6ti1KyJwG+QE=;
	b=OT5KZHoZ8oTshl1EZZa4JpezwGZdwkIU06TuPz7FhMymEEuQjzEoDTXujz1fpNtQYc+9
	 ksAQIxQr7JiHNld1qVAu0e50Kdbc5MWd+SEAK/mPl4jMz3t9+YE11dCnhJ13I5QcSp4yL
	 95DcZrB17y56nZMIfv1VRRxW7dH/JEkdeAiiF7091MdKblLCcSvecVRW7mOhguDHTwRwG
	 VbsVkTLsYYMzgvp/slqTgSnd0AcY39XqyyREvHV0alxmWY6B2EoL2bEu/K4hLaVX6DNGI
	 bK+3mto/vkPOOSFS+2+euzkqMH+PC+ugVKYXkq7GAHNaFdzNQv69s6DN96bHyRYUJzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D3i/U/5P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F77606A31D;
	Wed, 16 Dec 2026 00:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3i/U/5P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6F61F01562;
	Wed, 16 Dec 2026 00:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379846;
	bh=bc6tVtRWL8e9q1JRv5BV2iloT7ASlUW6ti1KyJwG+QE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D3i/U/5PGu+5AbS8UwyJNC8kl9/sdxUvYeAlY/w3+nRDnFop2tfX1j0+m0PNjIgG0
	 2GKwwXkDbQpPk1KvJAE/t9ZJjeMYl4B4aw1MHZssRvVD1WgirG0mlsIBvg9FQuSUO+
	 QwJJfXWB/eu2h0r4kLejmRs8RhqU425+qNnnLQ0a8KrJm2Ftw0Viki4YG4PXybX7Kg
	 A1ldujnkwJvs0DmWXqqRanVfOlqNKp6o5h18QTX6nFIG9UCSjwvOKEbXYjZW73r8zY
	 NpTnceK2sZ9F6kkDL2dLxHC34aVoxmBKzG+WS0Fz70n6zm+kWbUETn83sMStamLAdP
	 qxC2nrGw2BQMg==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Leo Yan <leo.yan@linux.dev>,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v3 1/6] perf annotate-data: Split three operand x86 instructions on their last operand
Date: Tue, 15 Dec 2026 21:10:30 -0300
Message-ID: <20261216001035.571700-2-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216001035.571700-1-acme@kernel.org>
References: <20261216001035.571700-1-acme@kernel.org>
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

From: Arnaldo Carvalho de Melo <acme@redhat.com>

mov__parse() splits the operand list on the first separator, i.e. it
assumes the two operand "source, target" form, so with three operands,
as in "imul $0x3e8,0x8a8(%rbx),%rax", the memory operand (a source)
lands in the target slot: update_insn_state_x86() then takes it as the
destination, so dst->mem_ref/reg1 hold the source register and the
destination register's type is not updated or invalidated from it.

When what follows the split still has a separator, the destination is
the last operand: every source stays in the source slot and
extract_reg_offset() looks for the memory reference among the sources,
the %gs: lookup likewise. The comment symbol substitutes for just the
RIP-relative operand so the printed line keeps its sibling sources.
(Tests are the next commit.)

The re-split assumes AT&T operand order, so gate it on arch__is_x86():
x86's AT&T syntax gives the source-first order (and destination) this
expects.

Alpha and sparc also assign &mov_ops and keep the plain two-operand
split.  check_multi_regs() stopping at the closing char is
arch-independent and stays ungated.

Reproduce with the test commit (2/6) applied. The vmlinux used is kernel
7.1.3-200.fc44.x86_64, BuildID[sha1]=dd1a91e1fbce7bc4c3135a70028cb0cc1ccc3fdb;
fetch it by build-id and call the result vmlinux:

  $ debuginfod-find debuginfo dd1a91e1fbce7bc4c3135a70028cb0cc1ccc3fdb

  $ objdump -d vmlinux --start-address=0xffffffff8129d2d6 \
        --stop-address=0xffffffff8129d2e1
  ffffffff8129d2d6 <tpm1_get_timeouts.cold>:
  ffffffff8129d2d6: 48 69 83 a8 08 00 00  imul $0x3e8,0x8a8(%rbx),%rax
  ffffffff8129d2dd: e8 03 00 00
  $
  $ addr2line -e vmlinux -f -C 0xffffffff8129d2d6
  tpm1_get_timeouts
  .../drivers/char/tpm/tpm1-cmd.c:452
  *
  $ perf test -v 'annotate instruction operand parsing'
  74.1: x86 mov_ops operand parsing: Ok
  74.2: x86 mov_ops %gs segment operand: Ok
  74.3: non-x86 mov_ops keeps two-operand split: Ok
  $

Before this patch the same run fails 74.1 with source "$0x3e8" for
"$0x3e8,0x8a8(%rbx),%rax" (see 2/6): the memory source sat in the target
slot, so the imul invalidation in update_insn_state_x86() hit the source
pointer register (dst->reg1) instead of the destination.

With the x86 gate forced on for the sparc stub, 74.3 fails instead
(source "$0x3e8,0x8(%rdx)", target "%rax").

Fixes: 4f903455befa257c ("perf annotate-data: Add update_insn_state()")
Cc: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/util/annotate-arch/annotate-x86.c |  44 ++++++-
 tools/perf/util/disasm.c                     | 117 ++++++++++++++++++-
 2 files changed, 153 insertions(+), 8 deletions(-)

diff --git a/tools/perf/util/annotate-arch/annotate-x86.c b/tools/perf/util/annotate-arch/annotate-x86.c
index 37554c04a798f187..1f71e1851d2f72d2 100644
--- a/tools/perf/util/annotate-arch/annotate-x86.c
+++ b/tools/perf/util/annotate-arch/annotate-x86.c
@@ -889,6 +889,34 @@ static void update_insn_state_x86(struct type_state *state,
 }
 #endif
 
+/*
+ * With AT&T's sources-before-destination order, the memory reference may
+ * not be the first operand: advance @str to the one that carries it.
+ */
+static const char *skip_to_memory_operand(const char *str)
+{
+	const char *start = str;
+	const char *p;
+	int depth = 0;
+	bool mem = false;
+
+	/* @str always ends in a NUL, the NUL case below is the only way out. */
+	for (p = str; ; p++) {
+		if (*p == '(') {
+			depth++;
+			mem = true;
+		} else if (*p == ')') {
+			if (depth > 0)
+				depth--;
+		} else if (*p == ',' && depth == 0) {
+			if (mem)
+				return start;
+			start = p + 1;
+		} else if (*p == '\0')
+			return mem ? start : str;
+	}
+}
+
 /*
  * Get register number and access offset from the given instruction.
  * It assumes AT&T x86 asm format like OFFSET(REG).
@@ -902,6 +930,9 @@ static int extract_reg_offset(const struct arch *arch, const char *str,
 	if (arch->objdump.register_char == 0)
 		return -1;
 
+	/* With three or more operands the memory operand is not the first. */
+	str = skip_to_memory_operand(str);
+
 	/*
 	 * It should start from offset, but it's possible to skip 0
 	 * in the asm.  So 0(%rax) should be same as (%rax).
@@ -944,13 +975,18 @@ static void extract_op_location_x86(const struct arch *arch,
 		extract_reg_offset(arch, op_str, op_loc);
 	} else {
 		const char *s = op_str;
+		const char *gs;
 		char *p = NULL;
 
-		/* FIXME: Handle other segment registers */
-		if (!strncmp(op_str, "%gs:", 4)) {
+		/*
+		 * FIXME: Handle other segment registers.  With three or
+		 * more operands the %gs: operand may not be the first.
+		 */
+		gs = strstr(op_str, "%gs:");
+		if (gs != NULL) {
 			op_loc->segment = INSN_SEG_X86_GS;
-			op_loc->offset = strtol(op_str + 4, &p, 0);
-			if (p && p != op_str + 4)
+			op_loc->offset = strtol(gs + 4, &p, 0);
+			if (p && p != gs + 4)
 				op_loc->imm = true;
 			return;
 		}
diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
index 724e819f93201b74..0c0fe30c627b66b6 100644
--- a/tools/perf/util/disasm.c
+++ b/tools/perf/util/disasm.c
@@ -9,6 +9,7 @@
 #include <inttypes.h>
 #include <libgen.h>
 #include <regex.h>
+#include <stdio.h>
 #include <stdlib.h>
 #include <unistd.h>
 
@@ -592,7 +593,9 @@ const struct ins_ops lock_ops = {
  */
 static bool check_multi_regs(const struct arch *arch, const char *op)
 {
-	int count = 0;
+	char close_char = arch->objdump.memory_ref_char == '(' ? ')' :
+			  arch->objdump.memory_ref_char == '[' ? ']' : '\0';
+	int count = 0, depth = 0;
 
 	if (arch->objdump.register_char == 0)
 		return false;
@@ -603,14 +606,61 @@ static bool check_multi_regs(const struct arch *arch, const char *op)
 			return false;
 	}
 
-	while ((op = strchr(op, arch->objdump.register_char)) != NULL) {
-		count++;
+	/*
+	 * Only the registers of the memory reference itself count: with
+	 * several operands a following register operand is not part of
+	 * its addressing mode, so stop at the closing char.
+	 */
+	while (*op) {
+		if (*op == arch->objdump.register_char)
+			count++;
+		else if (*op == arch->objdump.memory_ref_char)
+			depth++;
+		else if (depth && *op == close_char && --depth == 0)
+			break;
 		op++;
 	}
 
 	return count > 1;
 }
 
+/* The comma that precedes the last operand, not part of a memory reference. */
+static char *last_operand_separator(char *str)
+{
+	char *last = NULL;
+	int depth = 0;
+
+	for (char *p = str; *p != '\0'; p++) {
+		if (*p == '(')
+			depth++;
+		else if (*p == ')') {
+			if (depth > 0)
+				depth--;
+		} else if (*p == ',' && depth == 0)
+			last = p;
+	}
+
+	return last;
+}
+
+/* Replace only the RIP-relative operand of a multi-operand slot with @sym. */
+static char *operand__compose_name(const char *raw, const char *sym)
+{
+	const char *rip = strstr(raw, "(%rip)"), *start, *end;
+	char *name;
+
+	if (rip == NULL)
+		return NULL;
+
+	for (start = rip; start > raw && start[-1] != ','; start--)
+		;
+	end = rip + strlen("(%rip)");
+
+	if (asprintf(&name, "%.*s%s%s", (int)(start - raw), raw, sym, end) < 0)
+		return NULL;
+	return name;
+}
+
 static int mov__parse(const struct arch *arch, struct ins_operands *ops,
 		      struct map_symbol *ms __maybe_unused,
 		      struct disasm_line *dl __maybe_unused)
@@ -664,15 +714,74 @@ static int mov__parse(const struct arch *arch, struct ins_operands *ops,
 
 	ops->target.multi_regs = check_multi_regs(arch, ops->target.raw);
 
+	/*
+	 * AT&T lists sources before the destination, so with three or more
+	 * operands a read-only memory operand lands in the target slot and
+	 * is taken as the destination: re-split keeping every source in
+	 * the source slot. Gated on arch__is_x86(): x86's AT&T syntax
+	 * gives the source-first order (and destination) this re-split
+	 * expects; alpha/sparc share mov_ops but keep the plain split.
+	 */
+	if (arch__is_x86(arch) &&
+	    last_operand_separator(ops->target.raw) != NULL) {
+		size_t len = strlen(ops->source.raw) + strlen(ops->target.raw) + 2;
+		char *sep, *src, *tgt, *raw;
+
+		raw = malloc(len);
+		if (raw == NULL)
+			goto out_free_target;
+
+		scnprintf(raw, len, "%s,%s", ops->source.raw, ops->target.raw);
+
+		sep = last_operand_separator(raw);
+		if (sep == NULL) {
+			/* Unbalanced parens in the first operand. */
+			free(raw);
+			goto out_free_target;
+		}
+		*sep = '\0';
+
+		src = strdup(raw);
+		tgt = strdup(skip_spaces(sep + 1));
+		free(raw);
+
+		if (src == NULL || tgt == NULL) {
+			zfree(&src);
+			zfree(&tgt);
+			goto out_free_target;
+		}
+
+		zfree(&ops->source.raw);
+		zfree(&ops->target.raw);
+
+		ops->source.raw = src;
+		ops->target.raw = tgt;
+		ops->source.multi_regs = check_multi_regs(arch, ops->source.raw);
+		ops->target.multi_regs = check_multi_regs(arch, ops->target.raw);
+	}
+
 	if (comment == NULL)
 		return 0;
 
 	comment = skip_spaces(comment);
-	comment__symbol(ops->source.raw, comment + 1, &ops->source.addr, &ops->source.name);
+	if (!arch__is_x86(arch) ||
+	    last_operand_separator(ops->source.raw) == NULL) {
+		comment__symbol(ops->source.raw, comment + 1, &ops->source.addr, &ops->source.name);
+	} else {
+		char *sym = NULL;
+
+		comment__symbol(ops->source.raw, comment + 1, &ops->source.addr, &sym);
+		if (sym != NULL) {
+			ops->source.name = operand__compose_name(ops->source.raw, sym);
+			free(sym);
+		}
+	}
 	comment__symbol(ops->target.raw, comment + 1, &ops->target.addr, &ops->target.name);
 
 	return 0;
 
+out_free_target:
+	zfree(&ops->target.raw);
 out_free_source:
 	zfree(&ops->source.raw);
 	return -1;
-- 
2.56.1


