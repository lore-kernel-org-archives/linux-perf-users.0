Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385638;
	b=zFbX9jDHFMtpXLh3RYAGjgFCQk/tmvHn9RS5oBx9JqopG/go7c6HG+7eqRY/cdeGIiTd
	 vSMPKNY4sBUsCCmo3+Dgc447lIgnIEjOmS1SN09igZ5aVH7WVLd/swPvULjaJdy6cLheF
	 6qBY5aiNFbx7CWzBoFAnL3m/t/nlGgRYA4RWd4+yGl+1hNxCQexP3VapmgtkLqGtvWhUU
	 64xFk7UaiG05jYsqQ6e4ztFd26KDAxsWk8E6GKlBy8m1juxkGObLwnzP+m2FEKvObjMVu
	 MNECYyK8VRKgLVLombks/Nek2SXYzjNaeghkpuvKuhp+wo5iN8/Du26/L57pOsHagXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=r+P0cFOXH/WPgx7LpCH8OSGOPrAoUyWf7kLKvIrF6FY=;
	b=yyvpm0T4OTJ/lndZVruZj/3z/VzdSy7J1LGVzoTQWeTg5JYmMvZygKf8K01zgZIVbB0s
	 ggT652adUIXv9oK5im+HZS70gGqAu2EAGLxWCvgHaTq00vGVtVNxfD8Jg7zLbeebgRVM8
	 6yIc0yLA9w0N6eHEYR9uF1ZJo3DvbFC80dQEghKwAfK593j7HEYkikppKUwDNUREURv0d
	 I4pLwESuMQpEt2o41yKqtT5dwYlY04868DBgekGQVAAALpwsbmDY62DGbfD7J5ylVY6O5
	 1OssFteyeB1pnRIzFkqneKp/LDIY3ggXRzz/kTbwkZ0ElRY7frrn8XfZaMtPQ5zO3Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nk4yBlvg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D819606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nk4yBlvg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28D041F00936;
	Wed, 16 Dec 2026 01:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385637;
	bh=r+P0cFOXH/WPgx7LpCH8OSGOPrAoUyWf7kLKvIrF6FY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nk4yBlvghKZx1QhbZosNu6rjSDkALquPu7UHVsLqshrl4e4QUwxEbPC18AgZn4Cei
	 UEx1GJLlVDKTd7jAb3ZgddymQPwej0heULcqKFfFmzQlhFOwtT+CkDbUP/HRFMlvd5
	 aSDXGmb8dIp/ENZPWW6hHqWHFDHS0cNijqSg190Vaxyco7HkwzGcOrWK4QNqhjuVrN
	 A5YB1wHx+HkaqroUU1mSrYt5nytjBMvmajj3a0XpieaxVZh9EitnCHkoBW19r/nta+
	 wYccWowmYrmBWmMgm53Dx7Qu5oyhe+qlYC8Aeob87E1uqpdbztF8KItN68oWHO2gyq
	 Wfr+gGFfdLpsA==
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
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Leo Yan <leo.yan@linux.dev>,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v4 2/6] perf test: Exercise the x86 operand parser
Date: Tue, 15 Dec 2026 22:46:51 -0300
Message-ID: <20261216014655.26066-3-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216014655.26066-1-acme@kernel.org>
References: <20261216014655.26066-1-acme@kernel.org>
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

Add tests/annotate-parse.c for the operand parser behind perf annotate
(mov_ops): the split of the operand list, the printed form, multi-reg
detection inside a memory reference, a non-first %gs: operand,
unbalanced-parens refusal, and that a non-x86 arch sharing mov_ops keeps
the plain two-operand split.

The three-operand cases come first, verbatim from vmlinux: the parser
assumes a "source, target" pair, so a memory source that is not the
first operand must still land in the source slot.  (The parser fix is
the previous commit; this commit is tests only, placed after it so no
bisect step runs a known-failing suite. No PMU needed -- mov_ops is
exported.)

The vmlinux used is kernel 7.1.3-200.fc44.x86_64,
BuildID[sha1]=dd1a91e1fbce7bc4c3135a70028cb0cc1ccc3fdb;
fetch it by build-id and call the result vmlinux:

  $ debuginfod-find debuginfo dd1a91e1fbce7bc4c3135a70028cb0cc1ccc3fdb

Reproduce the failure the previous commit fixes, on the pre-fix
parser (commit fa2e9e0dc1aa2df3 ("perf vendor events arm64: Fix
Tegra410 load average latency") with only these tests applied):

  $ objdump -d vmlinux --start-address=0xffffffff8129d2d6 \
        --stop-address=0xffffffff8129d2e1
  ffffffff8129d2d6 <tpm1_get_timeouts.cold>:
  ffffffff8129d2d6: 48 69 83 a8 08 00 00  imul $0x3e8,0x8a8(%rbx),%rax
  ffffffff8129d2dd: e8 03 00 00
  $
  $ addr2line -e vmlinux -f -C 0xffffffff8129d2d6
  tpm1_get_timeouts
  .../drivers/char/tpm/tpm1-cmd.c:452

That shape is not rare: 433 `imul $imm,mem,%reg` instructions in this
vmlinux:

  $ objdump -d vmlinux | grep -E 'imul.*\$.*,.*\([^)]*\).*%' | wc -l

The RIP-relative shape in hibernation_debug_sleep
(.../kernel/power/hibernate.c:160) is pinned the same way.

  $ tools/perf/perf test -v 'annotate instruction operand parsing'
  FAILED $0x3e8,0x8a8(%rbx),%rax: source "$0x3e8" != "$0x3e8,0x8a8(%rbx)"
  74.1: x86 mov_ops operand parsing: FAILED!
  74.2: x86 mov_ops %gs segment operand: FAILED!

Expected: source "$0x3e8,0x8a8(%rbx)", target "%rax". The pre-fix parser
splits on the first separator, leaving the memory source in the target
slot. 74.3 (the non-x86 gate case) passes there -- no re-split exists
yet -- and fails if the re-split is ungated.

Cc: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/Build            |   1 +
 tools/perf/tests/annotate-parse.c | 292 ++++++++++++++++++++++++++++++
 tools/perf/tests/builtin-test.c   |   1 +
 tools/perf/tests/tests.h          |   1 +
 4 files changed, 295 insertions(+)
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
index 0000000000000000..24b2be3087cac389
--- /dev/null
+++ b/tools/perf/tests/annotate-parse.c
@@ -0,0 +1,292 @@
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
+/* Just enough of an x86 arch for the parser: its e_machine and
+ * the objdump syntax chars.
+ */
+static struct arch arch_x86 = {
+	.name = "x86",
+	.id.e_machine = EM_X86_64,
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
+	/*
+	 * Verbatim three-operand shapes from vmlinux first: the test
+	 * aborts at the first failing case, so a pre-fix run prints the
+	 * kernel failure. tpm1_get_timeouts.cold (tpm1-cmd.c) and
+	 * hibernation_debug_sleep (hibernate.c, RIP-relative).
+	 */
+	OPS("$0x3e8,0x8a8(%rbx),%rax",	"$0x3e8,0x8a8(%rbx)",	"%rax",	false, false),
+	OPS_P("$0x3e8,0x2a7366e(%rip),%ebx # 83c889c0 <pm_test_delay>",
+	      "$0x3e8,0x2a7366e(%rip)", "%ebx", false, false,
+	      "mov  $0x3e8,pm_test_delay,%ebx"),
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
+	memset(&dl, 0, sizeof(dl));
+	dl.ins.name = "imul";
+	dl.ins.ops = &mov_ops;
+	dl.ops.raw = strdup("$0x3e8,%gs:0x1234,%rax");
+
+	/*
+	 * Setup failures must not return early: TEST_ASSERT_VAL() would
+	 * bypass the free((void *)arch) cleanup below.
+	 */
+	err = arch != NULL && arch->extract_op_location != NULL &&
+	      dl.ops.raw != NULL ? 0 : -1;
+	if (err == 0) {
+		err = mov_ops.parse(arch, &dl.ops, NULL, NULL);
+		if (err == 0)
+			err = annotate_get_insn_location(arch, &dl, &loc);
+	} else {
+		pr_debug("FAILED no x86 arch, extract_op_location or out of memory\n");
+	}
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
+/*
+ * The three-operand re-split is x86-only: a non-x86 arch sharing
+ * mov_ops (alpha/sparc) keeps the plain two-operand split. Give
+ * the stub the x86 syntax chars under a sparc name so the test
+ * pins the arch gate, not just the syntax chars.
+ */
+static struct arch arch_nonx86 = {
+	.name = "sparc",
+	.id.e_machine = EM_SPARCV9,
+	.objdump = {
+		.comment_char	= '#',
+		.register_char	= '%',
+		.memory_ref_char = '(',
+		.imm_char	= '$',
+	},
+};
+
+static int test__mov_ops_no_resplit_non_x86(struct test_suite *t __maybe_unused,
+					    int subtest __maybe_unused)
+{
+	struct ins_operands ops = { .raw = strdup("$0x3e8,0x8(%rdx),%rax") };
+	int err;
+
+	TEST_ASSERT_VAL("out of memory", ops.raw != NULL);
+	err = mov_ops.parse(&arch_nonx86, &ops, NULL, NULL);
+	if (err == 0 && (strcmp(ops.source.raw, "$0x3e8") ||
+			 strcmp(ops.target.raw, "0x8(%rdx),%rax"))) {
+		pr_debug("FAILED non-x86 re-split: source \"%s\" target \"%s\"\n",
+			 ops.source.raw, ops.target.raw);
+		err = -1;
+	}
+	zfree(&ops.source.raw);
+	zfree(&ops.source.name);
+	zfree(&ops.target.raw);
+	zfree(&ops.target.name);
+	free(ops.raw);
+
+	TEST_ASSERT_VAL("non-x86 arch must not re-split", err == 0);
+	return 0;
+}
+
+static struct test_case tests__annotate_parse[] = {
+	TEST_CASE("x86 mov_ops operand parsing", mov_ops_parse),
+	TEST_CASE("x86 mov_ops %gs segment operand", mov_ops_gs_segment),
+	TEST_CASE("non-x86 mov_ops keeps two-operand split", mov_ops_no_resplit_non_x86),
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
-- 
2.56.1


