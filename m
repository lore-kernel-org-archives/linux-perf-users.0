Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972141;
	b=SyA7lSuKGb1HNHijPPP/lEn8r1KwvlPMAnNfQGAvuzCv/RZJRpKieoaAYG8hG8h6karl
	 6zYLAmAgaa/y+4WwqxeAEU8kfqUYOmRBQPTPlFwY8NYnK4xjl+ovCwqEt60LvlpDhQkQS
	 jKeFAGHG995P3SlfX3YF7beJGUUzGgih90MJ6Thp0t4eD4PF8inELdHmvQIsU/Yoe5SCo
	 P3WVlYBFm+DePf2PKJ3x+x4vqcTBKghNO60csqQQQVfxzkavL+SacWmMgpQKmwhXPu+nE
	 GwmXSIa/hgYwBVzKATWRKgg+PE5IB4UI7MTJp3Xev8mbwtf+J8ksHnX/CnilN6LQ+aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gtd5TZcpo5FIUISwgDGduByFtcG3juUnPVgLFK4FwAA=;
	b=ObTrliqqvxZSC4ettvhQg5heDKWdfKDdztq+NnYuvcuRsoHtEAMqSnwQLmYGiQMcqneV
	 QDegke80alKJqq4rblfB+l+wtJMbOrwiVjc/UwbXzblrwiHADT9GuQ+lmel0L7lT9gBlC
	 nl8IxfJhQ3NdWB0aquL1Bw/MwQbcANADQb//8oochZIEF9TIVo3WbxfkuvT5YzcwZZMOB
	 QuGBt3ZFe5HSQ9o+5de79xNPODhxSMq6pR4HHrr8jVO2YL4sDQuSa95+uia79NmIuzMat
	 W0PYyJICIgQcFa8nV0FqyELpoSQxw1o4bKJPPskH1zcBPVNbf2KCip0nWe8m06VQMRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIymuXr+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2C1606A333;
	Tue, 22 Dec 2026 20:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIymuXr+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 973611F000E4;
	Tue, 22 Dec 2026 20:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972141;
	bh=gtd5TZcpo5FIUISwgDGduByFtcG3juUnPVgLFK4FwAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jIymuXr+pW791cWRmU6hZxnivpRVktbhIcHCf1+4GntICRvJzePcm1Yrta99hy/gY
	 nLjsDX/SeDiSq5kBYtNO6/8w3lnF6bOED33my9taGGQbJJhxv8qTgThWlCMAmBNiIi
	 v31Cibft8pzpyRlQswgOpWVOW7SX+L5GA8x7wBgK7qPpUaumn9zrtMs/IP1BEhv7yL
	 qM3p/n9CJSOG8h2jDRGBMMeMIHtzilSzMB0vOyf9m07r5sognmUxlbxzMVZj16fEGG
	 Dlhua5Flv++joWtAp4sjyTB1+Mx1V4PbMd17GZpkUES3GIVWgD34ABBAek5In8yADd
	 FskZIS2K/3x+w==
From: Andrii Nakryiko <andrii@kernel.org>
To: bpf@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	linux-perf-users@vger.kernel.org,
	peterz@infradead.org,
	jolsa@kernel.orrg,
	rostedt@goodmis.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	linux-kernel@vger.kernel.org,
	leo.yan@arm.com,
	Andrii Nakryiko <andrii@kernel.org>
Subject: [PATCH bpf-next v5 4/4] selftests/bpf: Run stacktrace_ips raw_tp, tp and fentry tests on arm64
Date: Tue, 22 Dec 2026 12:42:06 -0800
Message-ID: <20261222204206.847953-5-andrii@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261222204206.847953-1-andrii@kernel.org>
References: <20261222204206.847953-1-andrii@kernel.org>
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

The raw_tp, tp and fentry subtests check stacks unwound from
perf_fetch_caller_regs() regs. Now that arm64 no longer reports the
caller twice for such regs, run these subtests on arm64 as well, where
kernel stacks are always unwound through frame records.

Leave the kprobe, kretprobe, kprobe_multi, kretprobe_multi and fexit
subtests x86-only: on arm64, kprobes at function entry miss the probed
function's caller, and fexit stacks have an extra entry for the traced
function. The kretprobe subtests pass on arm64, but don't use
perf_fetch_caller_regs() regs.

Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
---
 .../selftests/bpf/prog_tests/stacktrace_ips.c     | 15 +++++++++++----
 .../testing/selftests/bpf/progs/stacktrace_ips.c  |  5 +++--
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/stacktrace_ips.c b/tools/testing/selftests/bpf/prog_tests/stacktrace_ips.c
index a03d4c10c469..aee46543f390 100644
--- a/tools/testing/selftests/bpf/prog_tests/stacktrace_ips.c
+++ b/tools/testing/selftests/bpf/prog_tests/stacktrace_ips.c
@@ -2,7 +2,7 @@
 #include <test_progs.h>
 #include "stacktrace_ips.skel.h"
 
-#ifdef __x86_64__
+#if defined(__x86_64__) || defined(__aarch64__)
 static int check_stacktrace_ips(int fd, __u32 key, int cnt, ...)
 {
 	__u64 ips[PERF_MAX_STACK_DEPTH];
@@ -47,6 +47,12 @@ static int check_stacktrace_ips(int fd, __u32 key, int cnt, ...)
 	return err;
 }
 
+/* arm64 always unwinds kernel stacks through frame records */
+static bool unwinder_ok(struct stacktrace_ips *skel)
+{
+	return skel->kconfig->CONFIG_UNWINDER_ORC || skel->kconfig->CONFIG_ARM64;
+}
+
 static void test_stacktrace_ips_kprobe_multi(bool retprobe)
 {
 	LIBBPF_OPTS(bpf_kprobe_multi_opts, opts,
@@ -106,7 +112,7 @@ static void test_stacktrace_ips_raw_tp(void)
 	if (!ASSERT_OK_PTR(skel, "stacktrace_ips__open_and_load"))
 		return;
 
-	if (!skel->kconfig->CONFIG_UNWINDER_ORC) {
+	if (!unwinder_ok(skel)) {
 		test__skip();
 		goto cleanup;
 	}
@@ -149,7 +155,7 @@ static void test_stacktrace_ips_tp(void)
 	if (!ASSERT_OK_PTR(skel, "stacktrace_ips__open_and_load"))
 		return;
 
-	if (!skel->kconfig->CONFIG_UNWINDER_ORC) {
+	if (!unwinder_ok(skel)) {
 		test__skip();
 		goto cleanup;
 	}
@@ -244,7 +250,8 @@ static void test_stacktrace_ips_trampoline(bool retprobe)
 	if (!ASSERT_OK_PTR(skel, "stacktrace_ips__open_and_load"))
 		return;
 
-	if (!skel->kconfig->CONFIG_UNWINDER_ORC) {
+	/* on arm64, fexit stacks also have a frame for the traced function */
+	if ((retprobe && !skel->kconfig->CONFIG_UNWINDER_ORC) || !unwinder_ok(skel)) {
 		test__skip();
 		goto cleanup;
 	}
diff --git a/tools/testing/selftests/bpf/progs/stacktrace_ips.c b/tools/testing/selftests/bpf/progs/stacktrace_ips.c
index df10ef3cb14d..11dfebd4ddb2 100644
--- a/tools/testing/selftests/bpf/progs/stacktrace_ips.c
+++ b/tools/testing/selftests/bpf/progs/stacktrace_ips.c
@@ -19,14 +19,15 @@ struct {
 } stackmap SEC(".maps");
 
 extern bool CONFIG_UNWINDER_ORC __kconfig __weak;
+extern bool CONFIG_ARM64 __kconfig __weak;
 
 /*
- * This function is here to have CONFIG_UNWINDER_ORC
+ * This function is here to have CONFIG_UNWINDER_ORC and CONFIG_ARM64
  * used and added to object BTF.
  */
 int unused(void)
 {
-	return CONFIG_UNWINDER_ORC ? 0 : 1;
+	return CONFIG_UNWINDER_ORC || CONFIG_ARM64 ? 0 : 1;
 }
 
 __u32 stack_key;
-- 
2.53.1-Meta

