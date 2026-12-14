Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797208402;
	b=L7V6E5rtJnTZiyUcasi1s3n66KbzjwUMq0tsCrGv7pSXpGtIzfybO741DnVXKdXzDHRH
	 mfbGhC5Z32UOlPv/XQL4ExrVhdgPQlAaC3naw4FZnhpJSHrshU7uYDGnA68fGPh+KrTdV
	 hl3acbwpt6l0Y0cRcKCkr/aSc0WTVaDpzEZu6wKrLmo8wTJI3G8abiNsgxKBd2Ac6uwQ0
	 59vS+qnIBJ1mDZQIaDw0fL4gZJOMzO9jOASVRdxLamZFaVq6U55DZ3O2NlznA2pyLLRP6
	 J2ME5Hv/YFuzyLDHAUsASXF46G7cr+BydyAdP9dEUB6hOmMNGpymdgLkI2fiqm3q/4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797208402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VpeLnRb5TzTa+LLVTenjS2GY/XpVzDtM2R+SgWXBmrI=;
	b=QXDP0yHjol9d/5Bwndx4URhOkfOXmGMxbgGPV8b8EXiUlKRJpXA3Y2udvZ8zKQ+h1a5y
	 1mEaKq52xajsy/6DjUEZWKGPs3kRMbo8TZdjSDXDCh09+UT/ga+sF9MySuanThph2gZEy
	 NzAoQE/4j/ZdRF/fXZPGy6KpdhT6uniAOAu0PxrjfkUhNtbsov/ugpBBTz1YFPmrSr1ws
	 6HDj+34JcxQ47NtJ7b/2aU88DI9q1OrbKXD+tNKsa3D6KFaywE9OyhOLyVkWO1uMl7VXg
	 x+DuLo60rpk3pFJynXhI9YYwLwTEvDxHy9UVdPY/tNc2ekKZfQNCSm8OXSmLxDLfXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXB6htIi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED69606A31D;
	Mon, 14 Dec 2026 00:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXB6htIi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E4F1F01563;
	Mon, 14 Dec 2026 00:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797208401;
	bh=VpeLnRb5TzTa+LLVTenjS2GY/XpVzDtM2R+SgWXBmrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SXB6htIifdZdpNZdus6zl2Zm57k7TRNCbKRbGuc5hcNNeKoMYsy35R+WaT7XfifWJ
	 HbJ/sCVnursmxBGTKuXAxcI6TvaJZO5ikHFuIsR7doMZJ+G0u2B5FuSrYhqWIHh/Li
	 GVTnlC5JvrYeevJwWSfkUp6GKuNvzb9HNBKNu9NIw/QHdB1EKY8hNd/6KJZenTscwJ
	 22lm3LUd+QcKsPvW+Ggmi0GaaOhHI3kPQJy2Z5D2Cjw0T6JVuaYA4wOgnDaz4r77So
	 JWM46OCNVIOP2FgWizc0WJTa40qaN38QChzwqQM3h0OueEn7OcNCjCc7TN00ahz0iT
	 kJLHPcWdIhhNQ==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>,
	linux-perf-users@vger.kernel.org
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Leo Yan <leo.yan@linaro.org>,
	linux-kernel@vger.kernel.org,
	Thomas Richter <tmricht@linux.ibm.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v2 1/5] perf annotate-data: Split three operand x86 instructions on their last operand
Date: Sun, 13 Dec 2026 21:33:01 -0300
Message-ID: <20261214003305.17578-2-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214003305.17578-1-acme@kernel.org>
References: <20261214003305.17578-1-acme@kernel.org>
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

mov__parse() splits the operand list on the first separator, i.e. it
assumes the two operand "source, target" form, so with three operands,
as in "imul $0x3e8,0x8(%rdx),%rax", the memory operand (a source) lands
in the target slot: update_insn_state_x86() then takes it as the
destination, so dst->mem_ref/reg1 hold the source register and the
destination register's type is not updated or invalidated from it.

When what follows the split still has a separator, the destination is
the last operand: every source stays in the source slot and
extract_reg_offset() looks for the memory reference among the sources.
The comment symbol substitutes for just the RIP-relative operand so
the printed line keeps its sibling sources.  Add tests for the split,
the multi-operand source slot and the printed form (mov_ops is
exported, no PMU needed).

Fixes: 4f903455befa257c ("perf annotate-data: Add update_insn_state()")
Cc: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/Build                       |   1 +
 tools/perf/tests/annotate-parse.c            | 231 +++++++++++++++++++
 tools/perf/tests/builtin-test.c              |   1 +
 tools/perf/tests/tests.h                     |   1 +
 tools/perf/util/annotate-arch/annotate-x86.c |  44 +++-
 tools/perf/util/disasm.c                     | 113 ++++++++-
 6 files changed, 383 insertions(+), 8 deletions(-)
 create mode 100644 tools/perf/tests/annotate-parse.c

diff --git a/tools/perf/tests/Build b/tools/perf/tests/Build
index ce36ee23a5e9816d..ce66775ec853ca79 100644
--- a/tools/perf/tests/Build
+++ b/tools/perf/tests/Build
@@ -76,6 +76,7 @@ perf-test-y += hwmon_pmu.o
 perf-test-y += tool_pmu.o
 perf-test-y += subcmd-help.o
 perf-test-y += kallsyms-split.o
+perf-test-y += annotate-parse.o
 perf-test-y += namespaces.o
 
 ifeq ($(SRCARCH),$(filter $(SRCARCH),x86 arm arm64 powerpc riscv))
diff --git a/tools/perf/tests/annotate-parse.c b/tools/perf/tests/annotate-parse.c
new file mode 100644
index 0000000000000000..49f947c27f2df86c
--- /dev/null
+++ b/tools/perf/tests/annotate-parse.c
@@ -0,0 +1,231 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Tests for the instruction operand parser behind 'perf annotate'.
+ */
+#include "tests.h"
+#include "util/annotate.h"
+#include "util/debug.h"
+#include "util/disasm.h"
+
+#include <elf.h>
+#include <linux/compiler.h>
+#include <linux/kernel.h>
+#include <linux/zalloc.h>
+#include <stdlib.h>
+#include <string.h>
+
+/* Just enough of an x86 arch for the parser: the objdump syntax chars. */
+static struct arch arch_x86 = {
+	.name = "x86",
+	.insn_suffix = "bwlq",
+	.objdump = {
+		.comment_char	= '#',
+		.register_char	= '%',
+		.memory_ref_char = '(',
+		.imm_char	= '$',
+	},
+};
+
+struct operand_case {
+	const char *raw;
+	const char *source;
+	const char *target;
+	bool source_multi_regs;
+	bool target_multi_regs;
+	const char *printed;
+};
+
+/* mov__scnprintf() renders source and target joined by a comma. */
+#define OPS(_raw, _source, _target, _src_multi, _tgt_multi)		\
+	{ .raw = _raw, .source = _source, .target = _target,		\
+	  .source_multi_regs = _src_multi,				\
+	  .target_multi_regs = _tgt_multi,				\
+	  .printed = "mov  " _source "," _target }
+
+#define OPS_P(_raw, _source, _target, _src_multi, _tgt_multi, _printed)	\
+	{ .raw = _raw, .source = _source, .target = _target,		\
+	  .source_multi_regs = _src_multi,				\
+	  .target_multi_regs = _tgt_multi,				\
+	  .printed = _printed }
+
+static const struct operand_case mov_ops_cases[] = {
+	/* Two operands: split on the only separator. */
+	OPS("%rax,%rbx",		"%rax",		"%rbx",			false, false),
+	OPS("0x8(%rdx),%rax",		"0x8(%rdx)",	"%rax",			false, false),
+	OPS("%rax,0x8(%rdx)",		"%rax",		"0x8(%rdx)",		false, false),
+	/* SIB separators are not operand separators. */
+	OPS("0x8(%rax,%rcx,4),%rdx",	"0x8(%rax,%rcx,4)",	"%rdx",		true,  false),
+	OPS("%rdx,0x8(%rax,%rcx,4)",	"%rdx",		"0x8(%rax,%rcx,4)",	false, true),
+	/*
+	 * Three operands: the memory reference is a source even though it is
+	 * not the first operand, and stays in the source slot with the others.
+	 */
+	OPS("$0x3e8,0x8(%rdx),%rax",		"$0x3e8,0x8(%rdx)",	"%rax",	false, false),
+	OPS("$0x3e8,0x8(%rdx,%rcx,4),%rax",	"$0x3e8,0x8(%rdx,%rcx,4)", "%rax", true, false),
+	/*
+	 * A register operand after the memory reference is not part of its
+	 * addressing mode: multi_regs counts only the regs inside the parens.
+	 */
+	OPS("0x8(%rdx),%xmm1,%xmm0",	"0x8(%rdx),%xmm1",	"%xmm0",	false, false),
+	/* The symbol replaces only the RIP-relative operand. */
+	OPS_P("0x1234(%rip),%xmm1,%xmm0 # 405000 <foo>",
+	      "0x1234(%rip),%xmm1", "%xmm0", false, false,
+	      "mov  foo,%xmm1,%xmm0"),
+	OPS_P("$0x3e8,0x1234(%rip),%rax # 405000 <foo>",
+	      "$0x3e8,0x1234(%rip)", "%rax", false, false,
+	      "mov  $0x3e8,foo,%rax"),
+	/*
+	 * No memory reference, so multi_regs stays false even though the
+	 * re-split left a comma here.
+	 */
+	OPS("$0x3e8,%rdx,%rax",		"$0x3e8,%rdx",	"%rax",			false, false),
+	OPS("%ymm1,%ymm2,%ymm3",	"%ymm1,%ymm2",	"%ymm3",		false, false),
+	/* Here the memory operand really is the destination: stays a store. */
+	OPS("$0x4,%rax,0x8(%rbx)",	"$0x4,%rax",	"0x8(%rbx)",		false, false),
+	/*
+	 * GNU objdump and llvm-objdump differ on the space after the comma,
+	 * both spellings parse the same.
+	 */
+	OPS("$0x3e8, 0x8(%rdx), %rax",	"$0x3e8,0x8(%rdx)",	"%rax",		false, false),
+	OPS("0x8(%rdx), %rax",		"0x8(%rdx)",		"%rax",		false, false),
+};
+
+static int test__mov_ops_parse(struct test_suite *t __maybe_unused, int subtest __maybe_unused)
+{
+	for (size_t i = 0; i < ARRAY_SIZE(mov_ops_cases); i++) {
+		const struct operand_case *c = &mov_ops_cases[i];
+		struct ins_operands ops = { .raw = strdup(c->raw) };
+		int err;
+
+		TEST_ASSERT_VAL("out of memory", ops.raw != NULL);
+
+		err = mov_ops.parse(&arch_x86, &ops, NULL, NULL);
+
+		if (err == 0 && (!ops.source.raw || !ops.target.raw)) {
+			pr_debug("FAILED %s: unparsed operand\n", c->raw);
+			err = -1;
+		}
+
+		if (err == 0 && strcmp(ops.source.raw, c->source)) {
+			pr_debug("FAILED %s: source \"%s\" != \"%s\"\n",
+				 c->raw, ops.source.raw, c->source);
+			err = -1;
+		}
+
+		if (err == 0 && strcmp(ops.target.raw, c->target)) {
+			pr_debug("FAILED %s: target \"%s\" != \"%s\"\n",
+				 c->raw, ops.target.raw, c->target);
+			err = -1;
+		}
+
+		if (err == 0 && ops.source.multi_regs != c->source_multi_regs) {
+			pr_debug("FAILED %s: source multi_regs %d != %d\n",
+				 c->raw, ops.source.multi_regs, c->source_multi_regs);
+			err = -1;
+		}
+
+		if (err == 0 && ops.target.multi_regs != c->target_multi_regs) {
+			pr_debug("FAILED %s: target multi_regs %d != %d\n",
+				 c->raw, ops.target.multi_regs, c->target_multi_regs);
+			err = -1;
+		}
+
+		/* Printing must not depend on where the operand list was split. */
+		if (err == 0) {
+			char bf[256];
+			struct ins ins = { .name = "mov" };
+
+			mov__scnprintf(&ins, bf, sizeof(bf), &ops, 4);
+
+			if (strcmp(bf, c->printed)) {
+				pr_debug("FAILED %s: printed \"%s\" != \"%s\"\n",
+					 c->raw, bf, c->printed);
+				err = -1;
+			}
+		}
+
+		zfree(&ops.source.raw);
+		zfree(&ops.source.name);
+		zfree(&ops.target.raw);
+		zfree(&ops.target.name);
+		free(ops.raw);
+
+		TEST_ASSERT_VAL("wrong operand split", err == 0);
+	}
+
+	/* Unbalanced parens must fail the parse, not crash it. */
+	{
+		struct ins_operands ops = { .raw = strdup("((a),b,c") };
+		int err;
+
+		TEST_ASSERT_VAL("out of memory", ops.raw != NULL);
+		err = mov_ops.parse(&arch_x86, &ops, NULL, NULL);
+		zfree(&ops.source.raw);
+		zfree(&ops.source.name);
+		zfree(&ops.target.raw);
+		zfree(&ops.target.name);
+		free(ops.raw);
+		TEST_ASSERT_VAL("unbalanced parens must not crash", err != 0);
+	}
+
+	return 0;
+}
+
+/*
+ * A %gs: per-CPU operand that is not the first source operand must still
+ * be located as a segment access, as it was when the re-split put it in
+ * the target slot.
+ */
+static int test__mov_ops_gs_segment(struct test_suite *t __maybe_unused, int subtest __maybe_unused)
+{
+	struct e_machine_and_e_flags id = { .e_machine = EM_X86_64 };
+	const struct arch *arch = arch__new_x86(&id, NULL);
+	struct disasm_line dl;
+	struct annotated_insn_loc loc;
+	struct annotated_op_loc *src;
+	int err;
+
+	TEST_ASSERT_VAL("no x86 arch", arch != NULL);
+	TEST_ASSERT_VAL("no extract_op_location", arch->extract_op_location != NULL);
+
+	memset(&dl, 0, sizeof(dl));
+	dl.ins.name = "imul";
+	dl.ins.ops = &mov_ops;
+	dl.ops.raw = strdup("$0x3e8,%gs:0x1234,%rax");
+	TEST_ASSERT_VAL("out of memory", dl.ops.raw != NULL);
+
+	err = mov_ops.parse(arch, &dl.ops, NULL, NULL);
+	if (err == 0)
+		err = annotate_get_insn_location(arch, &dl, &loc);
+
+	/* arch__new_x86() with cpuid == NULL allocates only the struct. */
+	free((void *)arch);
+
+	src = &loc.ops[INSN_OP_SOURCE];
+	if (err == 0 && (src->segment != INSN_SEG_X86_GS ||
+			 src->offset != 0x1234 || !src->imm)) {
+		pr_debug("FAILED %%gs segment: segment %d offset %#x imm %d\n",
+			 src->segment, src->offset, src->imm);
+		err = -1;
+	}
+
+	zfree(&dl.ops.source.raw);
+	zfree(&dl.ops.source.name);
+	zfree(&dl.ops.target.raw);
+	zfree(&dl.ops.target.name);
+	free(dl.ops.raw);
+
+	TEST_ASSERT_VAL("wrong %gs segment location", err == 0);
+	return 0;
+}
+
+static struct test_case tests__annotate_parse[] = {
+	TEST_CASE("x86 mov_ops operand parsing", mov_ops_parse),
+	TEST_CASE("x86 mov_ops %gs segment operand", mov_ops_gs_segment),
+	{ .name = NULL, }
+};
+
+struct test_suite suite__annotate_parse = {
+	.desc = "annotate instruction operand parsing",
+	.test_cases = tests__annotate_parse,
+};
diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index 26e608167d9f468f..e468393d10543859 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -192,6 +192,7 @@ static struct test_suite *generic_tests[] = {
 	&suite__symbols,
 	&suite__symbol_lazy,
 	&suite__util,
+	&suite__annotate_parse,
 	&suite__subcmd_help,
 	&suite__kallsyms_split,
 	&suite__namespaces,
diff --git a/tools/perf/tests/tests.h b/tools/perf/tests/tests.h
index 1cef7de18183cf45..b3583218d8c533ca 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -204,6 +204,7 @@ DECLARE_SUITE(hybrid_merge);
 DECLARE_SUITE(symbols);
 DECLARE_SUITE(symbol_lazy);
 DECLARE_SUITE(util);
+DECLARE_SUITE(annotate_parse);
 DECLARE_SUITE(uncore_event_sorting);
 DECLARE_SUITE(subcmd_help);
 DECLARE_SUITE(kallsyms_split);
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
index 724e819f93201b74..89d9da2e6e1e4051 100644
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
@@ -664,15 +714,70 @@ static int mov__parse(const struct arch *arch, struct ins_operands *ops,
 
 	ops->target.multi_regs = check_multi_regs(arch, ops->target.raw);
 
+	/*
+	 * AT&T lists sources before the destination, so with three or more
+	 * operands a read-only memory operand lands in the target slot and
+	 * is taken as the destination: re-split keeping every source in
+	 * the source slot.
+	 */
+	if (last_operand_separator(ops->target.raw) != NULL) {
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
+	if (last_operand_separator(ops->source.raw) == NULL) {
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
2.56.0


