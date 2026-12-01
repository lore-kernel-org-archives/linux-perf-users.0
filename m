Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166179;
	b=nrfHdzImyF//zdlTpKdOpJfEQDwr4yAR/WI2JGkO/ft7mvW0mcQZ63fQ1dutp382XkZy
	 RMu7sFiBRIHaGk1bAji6+taXaaXnK6wRVYLpmC7ApjVtWA7JEI5FfMG05GCdsruwOwJvG
	 m/KuBaQXomjJTdVI3hfJtOkZ68bOjuMFiSqh51UH3i9jxPBPvyy+ATO770biXh22eciCy
	 SBMoWjs7lwh1kXuyQWIHO1YY2b+aWdvitsvk2lLvypqBY8tdZlYzp1YhwdLdFa0uW0+el
	 9ztDsQ824/mKDqeZJ9v3gqpHzFrJNX/lyK+MUvEJ754SMd5NiLgBwwDAYFB868itOKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166179;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dxsFlB0m5BGAR3J+X6sxzSW6TLGAgfsFswfveQbd8GE=;
	b=zpu/fBzBXHI02pGJErbgBTFa2D2bmXw8iUISq6x3PgihSaMxeMD97KnbUR9lfVFS88Hb
	 YkLTpMMqs12+VQ3NZFboXVSrFb8aLdLSNqhf6nbPXPjzbqhXmH6bECMX2Di6keznFXT2b
	 wxJiBlxcysZTIDeNHmeZv5DcbgELQvHoBJR3GOokegnvPiNJQqajGe1ueLnNR7b5Xhsh1
	 /6BQo01l4i40XX/0SSxqSyP4oNV1rWyuUm1w+55JlvUEeWvavr6daOh3tX5ogCgOQVXQc
	 QXQIu1LBU84RtdzxoTC7se+n8KkGwuaHXygJ2zLKx0LhSsJ0lZoVDvyvaA/2DWNCxdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W3Z/Htjd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAB4606A322;
	Tue,  1 Dec 2026 23:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3Z/Htjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10A11F00893;
	Tue,  1 Dec 2026 23:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166178;
	bh=dxsFlB0m5BGAR3J+X6sxzSW6TLGAgfsFswfveQbd8GE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W3Z/HtjdBDqvBVKU1fa180aGNayB1spZJ5SVKDg8FyGwzD4WQjW9TW+gOdJZFHEiH
	 e5wTUf7CgZOYMX7PfdkFMddiLK1oJDqc8GwK5f+dhnQnMumGs3R/C6T/aIa9yzUDvX
	 ERWRpCu85ICammkIq2Hf9XTMxR37cc3I4xrTGmHD6pAROGkhfjds1XcJ4KefJdeHz1
	 QKmcDrxguSVk1EsJ1JBE94f6/JIPJNp7MiX71DjEPf5p8qdhJ37+d5qS3F34yrz7ah
	 LjIg5noJ9Nmc5eAUbA+iRkuisnMyirRJ+U1McLnSBuFMgG+4vi9w5mqE0MRHA7LM8t
	 +T8OKw2JwVFhQ==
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
Subject: [PATCH bpf-next v3 3/3] selftests/bpf: Run stacktrace_ips raw_tp, tp and fentry tests on arm64
Date: Tue,  1 Dec 2026 15:02:47 -0800
Message-ID: <20261201230247.73877-4-andrii@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261201230247.73877-1-andrii@kernel.org>
References: <20261201230247.73877-1-andrii@kernel.org>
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
perf_fetch_caller_regs() regs. Now that the arm64 unwinder no longer
reports the caller twice for such regs, run these subtests on arm64 as
well, where kernel stacks are always unwound through frame records.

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

