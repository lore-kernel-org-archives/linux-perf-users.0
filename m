Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279660;
	b=TW5kfA+OKa5j5yyNDa1HYukS4fYFsNZuJf7TOCAtUQPhJ2iSBkGYHDH7mVE0vXao06M1
	 7BY+y2/14zHtVaTw/CHxZN7rowN2d3IyfnMatXI6G84GSfHKBcUOh7+Q2EvHsyruxnPrj
	 Sta5whTFf0TzFvmfyeupk2uUkJFAMAQJsCZq3McSRQR1mhC/YYeZ0VLsyq91lr6QwTZVC
	 RLgzYY4XD6ItZuOq0VfI4EoOJD8bU9BQ8efiKsUhCA3FQ4Ny36nXzJxME1O2uvHcxYSUL
	 ZDwKWgMSSsL+ebAvndgSfTPDXQ5kHshvuwqKt15f3CYP/k7ErIgoU+faa8R/c9bCURQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CtnydXUtgGbQKWjCGV9J2b5/jRCjMkmGkqfSzFzcR/8=;
	b=5axFdZ5C6kkTD/1+lcaMrYER0oaQVWLzVGmSueHcWoVIgRBWa3Tc6KGYCixp3HpGDBXz
	 FkJp52Ntm5zORD1Ag5TjI7YinoMoS3BrXEL3F9/Qig14xbUl5vB1cjfBPAqYxJOSnh8jO
	 E+aP6I605xjvRboknE0kgO3cCeimXe7ZryJ8U1clprCuqTaRgjYIM6WtvhytBiAGEcyIf
	 OfowPlY1dTiy0LV6SMNeKkyNyjCv212jr91UXosSOTcCJkqadA0fty8GSX8mUpvyie7Ik
	 a7gn8iu0YS86/fk5QqnrQiejoYOv3JMhzoBwSua7I52hdBFvTE9QZD8ABv++NhURafQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8nZE4Gj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B282E606A31D;
	Mon, 14 Dec 2026 20:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8nZE4Gj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DC0B1F00936;
	Mon, 14 Dec 2026 20:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279660;
	bh=CtnydXUtgGbQKWjCGV9J2b5/jRCjMkmGkqfSzFzcR/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U8nZE4GjbYmgQIC9UVWeDvYjtnVvL1oEvjuUllUoWJqtcvMiIzQ60F67IgusFwJNL
	 BhDPxnSwpRY5S1UOcyBniN5WAxSpgfDVQi73/fFq5P9QtzJxfLNZx8jR0fSGmV2lue
	 +uUon72yHPApe/GnF9xmbHaNjTBdgyglxRGKsqisKgPrim8lNYfuys/mbNtCTZRWIV
	 SriouclhXJjpoqMuxpqKFuwBMBuwNvdRLRMjKmLXj5yyDvNCBcnWmrCdjJFtD3XOku
	 wnK/E27ZItz7ku+l4OjHxVkqxGuqc0VtkZGfGcF3Af7xEFiKdVvunQSPLLw0z87UyI
	 KDtXNYuO+piNA==
From: Andrii Nakryiko <andrii@kernel.org>
To: bpf@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	linux-perf-users@vger.kernel.org,
	peterz@infradead.org,
	jolsa@kernel.org,
	rostedt@goodmis.org,
	Andrii Nakryiko <andrii@kernel.org>
Subject: [PATCH bpf-next v4 3/3] selftests/bpf: Run stacktrace_ips raw_tp, tp and fentry tests on arm64
Date: Mon, 14 Dec 2026 12:20:49 -0800
Message-ID: <20261214202049.2647021-4-andrii@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261214202049.2647021-1-andrii@kernel.org>
References: <20261214202049.2647021-1-andrii@kernel.org>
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
perf_fetch_caller_regs() regs. Now that arm64 perf_callchain_kernel()
no longer reports the caller twice for such regs, run these subtests on
arm64 as well, where kernel stacks are always unwound through frame
records.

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

