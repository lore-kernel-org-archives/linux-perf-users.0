Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194064;
	b=Rax+ergcQOt9lMjLn4HdI5Gi39lt5/9btZQObCl5iaMx/yTvmwvhHm4lR+H6Mj8+wL1f
	 cwlID2GCbx3O6xX9d260fe4m/5rmrFUKOFTlwn9SCcLWYrXm0ryO0ifbfKI+Zr0LOnJqD
	 Huyt16jq/Dtct2W8lmZJAUgGnoBQPlrRRAe8aW7MezfCOgUNPRlGFpxWuH27IapuOPeT3
	 ccIhjKzBwO2qe4CbKJFknvoV3AICjG08n8/KogOkfN6B5BxfJ3V1zU0uh8vP2Lm//P5qN
	 tkCeHscUT2rknNdV7wBjowHLsrqVtm5gNBLQiLYfVDNhQOEyqaEiNtunMPYpdIupvIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194064;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YiiP9weYOP2jvx35VMzFu3BKXBQ5G4OUS1g9YxLU5NM=;
	b=MTngRCCFXxzn8rMqWr4OmCLykLdDO9JXCWIBYOGhxB2KXRf6K2NfHz6qR7PCDtETcNtU
	 URBOl3p1Lkvc8UarCH7dsYEhdJlm1WjNFWX6TSYbus65GqFqAWlNJsXl3AYcUca9RfUD2
	 VwtU8sfsobSHSSZ8LGfGWbXp7uLHcW+wr/K3qq2bjtp3yhG1CG0JJ0kf+Yx9iF+KPtij7
	 VcP5RLcnRdXRM5+cVrN+tU4LQEE0/yWmm93KiF6Eso6Y+ZkrQDJXnPqkNleskIlDSagAv
	 nlfD1ai0Ud7sWwdJ+Kn5kc1EhU0sQ6QdqX2v/4vh20xRusQ+leuOg5D32qSW/Ln8K+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NK+DXUTT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07AB606A338;
	Sun, 13 Dec 2026 20:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NK+DXUTT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643741F01568;
	Sun, 13 Dec 2026 20:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194064;
	bh=YiiP9weYOP2jvx35VMzFu3BKXBQ5G4OUS1g9YxLU5NM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NK+DXUTTRiOJxf6eMkSJgyWgXtjyJRHi9eBbSOsLJqyxjcSO6do6LHpSdByCKVDMh
	 JyFPB/anNAYLxK4VNB/9GJWHhtI+YWGmmvDxTlpI44KBfw6XPJdlloiXyBW8k3TTY3
	 R2ani+aKKcSVyfJ+OFfNrrwDw36WbOcHjwOQBKKYaW2WON8pp/U6nIfIyL26esqwni
	 g9DooR264XWBCcgG8ANyKCAomUoTx6NOmQe67GocNhmTY8Seh+pdMjQu7/BC7kVsV2
	 aiJQMNILqcQKPQ8D1poFstAW+hZoQMYrFHi7Bwo1lXE8kGbvW34XzHkrCtF+EyPcdn
	 N2vYpX+9TdFHg==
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
Subject: [PATCH v1 4/8] perf annotate-data: Split three operand x86 instructions on their last operand
Date: Sun, 13 Dec 2026 17:33:50 -0300
Message-ID: <20261213203354.18620-5-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213203354.18620-1-acme@kernel.org>
References: <20261213203354.18620-1-acme@kernel.org>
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
in the target slot and its access is counted as a store.

When what follows the split still has a separator, the destination is
the last operand: every source stays in the source slot and
extract_reg_offset() looks for the memory reference among the sources.
Add a test for the split (mov_ops is exported, no PMU needed).

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/Build                       |   1 +
 tools/perf/tests/annotate-parse.c            | 147 +++++++++++++++++++
 tools/perf/tests/builtin-test.c              |   1 +
 tools/perf/tests/tests.h                     |   1 +
 tools/perf/util/annotate-arch/annotate-x86.c |  31 ++++
 tools/perf/util/disasm.c                     |  58 ++++++++
 6 files changed, 239 insertions(+)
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
index 0000000000000000..5e8a8a3b01335896
--- /dev/null
+++ b/tools/perf/tests/annotate-parse.c
@@ -0,0 +1,147 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Tests for the instruction operand parser behind 'perf annotate'.
+ */
+#include "tests.h"
+#include "util/debug.h"
+#include "util/disasm.h"
+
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
+	return 0;
+}
+
+static struct test_case tests__annotate_parse[] = {
+	TEST_CASE("x86 mov_ops operand parsing", mov_ops_parse),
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
index 37554c04a798f187..e49823d2159167ee 100644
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
diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
index 724e819f93201b74..3089fc575df41e41 100644
--- a/tools/perf/util/disasm.c
+++ b/tools/perf/util/disasm.c
@@ -611,6 +611,25 @@ static bool check_multi_regs(const struct arch *arch, const char *op)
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
 static int mov__parse(const struct arch *arch, struct ins_operands *ops,
 		      struct map_symbol *ms __maybe_unused,
 		      struct disasm_line *dl __maybe_unused)
@@ -664,6 +683,43 @@ static int mov__parse(const struct arch *arch, struct ins_operands *ops,
 
 	ops->target.multi_regs = check_multi_regs(arch, ops->target.raw);
 
+	/*
+	 * AT&T lists sources before the destination, so with three or more
+	 * operands a read-only memory operand lands in the target slot and is
+	 * taken as a store: re-split keeping every source in the source slot.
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
 
@@ -673,6 +729,8 @@ static int mov__parse(const struct arch *arch, struct ins_operands *ops,
 
 	return 0;
 
+out_free_target:
+	zfree(&ops->target.raw);
 out_free_source:
 	zfree(&ops->source.raw);
 	return -1;
-- 
2.56.0


