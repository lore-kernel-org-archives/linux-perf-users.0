Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279657;
	b=MuTCxfQUZB3sHYz76ZyhBOp7Cx3lIgk6tqLw5/8JCM1duDVvpKU/c0JqCVqe4kbO/0NX
	 anwenXZj9FN3KQBMmnQOVyGysDr3qDrj8au17evq6CjCYy/aEISMObRkPnesWcx2SGoP1
	 BIYANwAa6YCX70r9SChAtNsoSE/B3PLRlF+yhKGBCx4zFqsYJ88UYxofEfhpEpvMlzaJJ
	 QPXAvqdgYGF48OLK7nEFY4uopA7qS6JsqC/cX8V2D1Yx220xAbn0BF7N6RDSNNK2uNJmM
	 sGwRwxqHHe1WvpGIdb8KO29wk9HYQIKIRj7wmWA1sRk17SDkKxKoXQ2DHfRl+3TGAPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vBa2LoiHOC2KUzAPtZVR+UUBl+9h4HXK3vbl3+RRPeU=;
	b=Bamb/N7UyDDhHMho60pq16wtm9PogA4Y54QBcKWyyrWYBLoMyDL1IZCdou6Uv4X6dl2V
	 N1JYTRYR4t/EDr8J+8Yj+DOkApZR2farcTg5jIISeKH2Ho/Ch5xsRwBFGbEatQZdt5SpP
	 NCzncIiNUxxkLowFy/jKe8jDFcWhENxd4kjFNdxKA0Wmqm1wmzulcyTGGx95oYoDwmw3H
	 4yzTNJO3Dn/L3S1pAsBgsR8ioCpVtVmV/LeI9uFGw9gXP4tJTD2HpT5Akqe7qSz8MLUaH
	 CdWLYQuMimO7Drkiy8VqDaDHf6gRWCez/jUYdbkHkomjvKpkHYD9RJlxgcH1miCo9UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odaA3Rt+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E51606A31F;
	Mon, 14 Dec 2026 20:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odaA3Rt+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 554E11F01564;
	Mon, 14 Dec 2026 20:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279657;
	bh=vBa2LoiHOC2KUzAPtZVR+UUBl+9h4HXK3vbl3+RRPeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=odaA3Rt+G8umKNZpo9+cC8TFFL3v8WuoZ1jOJQDUsQ7r11cf2g468aksB97E34YhA
	 CI8CkcGKVpOuy1U8iR4/mmZVGgPiscZplE1dt+nejb8z9y/HrPLYdXVW9EIvv4JCo0
	 k0BugD2pxcjMaZkjsR6XvKO0ri34oC2suZLyUYxJTSLdMglxTmu9aMsm53VT9MRPl5
	 RZlF5PzsqPj4CTzTb9/qSEQEP3AmTYBb5DJZ0H0hHEMRVMlhQx38kgoSBRcVK4vaJC
	 /+FHZbde0NcIovJMFvvKxzU4SDilHFhWlvlntvDZTvrPio8mdqz7gdjSPozWTYRAv8
	 qIQPNTMBkkyEg==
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
Subject: [PATCH bpf-next v4 2/3] selftests/bpf: Add stacktrace_ips test for tracepoint
Date: Mon, 14 Dec 2026 12:20:48 -0800
Message-ID: <20261214202049.2647021-3-andrii@kernel.org>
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

Add a tp subtest that checks the stack captured by bpf_get_stack()
from a tracepoint program, recorded only for the test's own process.
Depending on static calls and inlining, the stack may or may not have
__traceiter_bpf_testmod_test_read in front of bpf_testmod_test_read,
so accept both. Also check that the entry after it differs: x86
kernels without commit 6d08340d1e35 ("Revert "perf/x86: Always store
regs->ip in perf_callchain_kernel()"") report the tracepoint's caller
twice.

Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
---
 .../selftests/bpf/prog_tests/stacktrace_ips.c | 54 +++++++++++++++++++
 .../selftests/bpf/progs/stacktrace_ips.c      | 13 +++++
 2 files changed, 67 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/stacktrace_ips.c b/tools/testing/selftests/bpf/prog_tests/stacktrace_ips.c
index da42b00e3d1f..a03d4c10c469 100644
--- a/tools/testing/selftests/bpf/prog_tests/stacktrace_ips.c
+++ b/tools/testing/selftests/bpf/prog_tests/stacktrace_ips.c
@@ -137,6 +137,58 @@ static void test_stacktrace_ips_raw_tp(void)
 	stacktrace_ips__destroy(skel);
 }
 
+static void test_stacktrace_ips_tp(void)
+{
+	__u64 traceiter_addr, read_addr, *ips;
+	struct stacktrace_ips *skel;
+	struct ksyms *ksyms = NULL;
+	struct ksym *ksym;
+	int i;
+
+	skel = stacktrace_ips__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "stacktrace_ips__open_and_load"))
+		return;
+
+	if (!skel->kconfig->CONFIG_UNWINDER_ORC) {
+		test__skip();
+		goto cleanup;
+	}
+
+	skel->bss->my_pid = getpid();
+
+	skel->links.tp_test = bpf_program__attach(skel->progs.tp_test);
+	if (!ASSERT_OK_PTR(skel->links.tp_test, "bpf_program__attach"))
+		goto cleanup;
+
+	trigger_module_test_read(1);
+
+	ksyms = load_kallsyms_local();
+	if (!ASSERT_OK_PTR(ksyms, "load_kallsyms_local"))
+		goto cleanup;
+	traceiter_addr = ksym_get_addr_local(ksyms, "__traceiter_bpf_testmod_test_read");
+	read_addr = ksym_get_addr_local(ksyms, "bpf_testmod_test_read");
+
+	/*
+	 * Depending on static calls and inlining, __traceiter_bpf_testmod_test_read
+	 * may or may not be in front of bpf_testmod_test_read.
+	 */
+	ips = skel->bss->tp_ips;
+	ksym = ksym_search_local(ksyms, ips[0]);
+	if (!ASSERT_OK_PTR(ksym, "ksym_search_local"))
+		goto cleanup;
+	i = ksym->addr == traceiter_addr ? 1 : 0;
+
+	ksym = ksym_search_local(ksyms, ips[i]);
+	if (!ASSERT_OK_PTR(ksym, "ksym_search_local"))
+		goto cleanup;
+	ASSERT_EQ(ksym->addr, read_addr, "stack_cmp");
+	ASSERT_NEQ(ips[i], ips[i + 1], "stack_dup");
+
+cleanup:
+	free_kallsyms_local(ksyms);
+	stacktrace_ips__destroy(skel);
+}
+
 static void test_stacktrace_ips_kprobe(bool retprobe)
 {
 	LIBBPF_OPTS(bpf_kprobe_opts, opts,
@@ -238,6 +290,8 @@ static void __test_stacktrace_ips(void)
 		test_stacktrace_ips_kprobe_multi(true);
 	if (test__start_subtest("raw_tp"))
 		test_stacktrace_ips_raw_tp();
+	if (test__start_subtest("tp"))
+		test_stacktrace_ips_tp();
 	if (test__start_subtest("kprobe"))
 		test_stacktrace_ips_kprobe(false);
 	if (test__start_subtest("kretprobe"))
diff --git a/tools/testing/selftests/bpf/progs/stacktrace_ips.c b/tools/testing/selftests/bpf/progs/stacktrace_ips.c
index 6830f2978613..df10ef3cb14d 100644
--- a/tools/testing/selftests/bpf/progs/stacktrace_ips.c
+++ b/tools/testing/selftests/bpf/progs/stacktrace_ips.c
@@ -53,6 +53,19 @@ int rawtp_test(void *ctx)
 	return 0;
 }
 
+__u64 tp_ips[128];
+int my_pid;
+
+SEC("tp/bpf_testmod/bpf_testmod_test_read")
+int tp_test(void *ctx)
+{
+	if (bpf_get_current_pid_tgid() >> 32 != my_pid)
+		return 0;
+
+	bpf_get_stack(ctx, tp_ips, sizeof(tp_ips), 0);
+	return 0;
+}
+
 SEC("fentry/bpf_testmod_stacktrace_test")
 int fentry_test(struct pt_regs *ctx)
 {
-- 
2.53.1-Meta

