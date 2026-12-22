Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972138;
	b=aw6Yp1f2UuoknG5/L73xL43oDM07M5cIxy0GF2spawy5C6G0Dy9pEQAkVEnzZRrV0wFI
	 a25wbmR2PfFbZTuM5E5g0yO+FxYJxvv0hkw8lu5QEOkPJdfvkmb6g+mRzaVFzRuIKDgAM
	 r+kTRIxkPAJBCigSK8M3t4KPYZpWpgMoGxMHE56a4WM5nXVEl2vh+UnoeFQWdkqJi8MII
	 ZT/fgFpmZR8TWEFv6jP64foc9OLi8EZbfNA5EA+/h2f5pJ0AjYbu5iQId8NytjRASYTaI
	 1uh8r8nbCp5blPco6rxyVnRz5Nkr434yjr1Fq/5uQwCceaNUQH5A6Ot5zuELA/vHIEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972138;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vBa2LoiHOC2KUzAPtZVR+UUBl+9h4HXK3vbl3+RRPeU=;
	b=K+QmV5D8n/PKHA8ml/ZQxqv93AQ1Vz/Oif/bWnw5LvrO1jYv18Q4Ya3PUdOFVAmuSXLL
	 QRMFwRRuPQlre1ZkORmv3UY/pxSqIWr9cSVn2MbCpHnwyO22A2UkZ+6JoY6oHFr3pK5jl
	 LUBfl7ipoLs8lKDMjTEtNAXzBJkSkMXOL2As//SKchqRDciIgXnkEoRu/Y/9ZHNDu0afB
	 Zvqw5JxHxBdBawGkPIHSiWaLZB+FX0I8qfDpYW0uMsqIXA5A15/vDBKKXKuIf+4ZcxR1n
	 HJaW8uKz0cjc/Yms53msKoo0l5nTIQ7E0Gx/2vfpNcbwXnj/Ns9F3lC+ZpFHLwChw8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3lY9br4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D90606A337;
	Tue, 22 Dec 2026 20:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3lY9br4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 844F91F000E8;
	Tue, 22 Dec 2026 20:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972138;
	bh=vBa2LoiHOC2KUzAPtZVR+UUBl+9h4HXK3vbl3+RRPeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U3lY9br4+KV5tZ+V8SAB2OAWN1BmiAuV+wyKo5q3WPYYMgalB7Dq4dSICSlpJpL+A
	 bptfOJ28NEjsYjdGnN/25Dqc+BXhumE1x36FNHqohOzvN9kwvYAjOMAzzPUQFbtTC7
	 nh3dc5xbV6e7AcOXnyyh4EUUm8hvfdLHXmfvR6wuUd072Qx32ew34ycRZ5nq37+e1W
	 WjY4+UGhuOTd0Mx+Szl3uYYUnEuuqy0SB3t1HHstzj4KT2HFUDzaDwrvq4GG9+zDQM
	 auXmOKrLUVBkqXrb7i5l6Omb5tSu122rOWvvVXuz2zMXz1yXjTxhU6Elh5cOIpmP2z
	 u9R87aN4Zu2+A==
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
Subject: [PATCH bpf-next v5 3/4] selftests/bpf: Add stacktrace_ips test for tracepoint
Date: Tue, 22 Dec 2026 12:42:05 -0800
Message-ID: <20261222204206.847953-4-andrii@kernel.org>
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

