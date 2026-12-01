Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166172;
	b=K4d0Ll6z+eprA73yr77bN6gvVqp1vhNC/9c48eVq9I4zhKkQsP7PLr5L+jTSglPTUBXj
	 FPsiCZY/0GlL2wdGHVZnuhrM8ukiRbRODzOycr54evo1pAdPxku1vihv3YKYTar09HJQd
	 Cs8xVzj3HkuSYZa/GKNJ7AVDVhHmZOAyrhUtLh9IGz2IL+y0qQPyDCu8PUHENuiW0I1II
	 X1eryoYlMhUa3yWlLrnEt5lKtrmpPzde2X0/z/JIxUnbeqjqe6zK/JCnxG64g6o89Wv4g
	 udwLf00eP9/TIxzqRFEhfTM9zndjrJWY3uaZrr6DZPijEkZsX+21JrgONrX8mrq669w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HZZcqDbDwKflXm79fcCn40NKDlJKrXzk0y0pRuq2Uws=;
	b=hbWGG2P2mZzaFjx2V08DWDgfo65cI1Lu9UqMBwal+MUBNWsZ/+PqXIdGNNQZd5MnU1XE
	 OFJRgZ+xSmoC9AQG3xX5xDmKgA5ONEXJKrzQxMUw43SnYiPFxBa3qmsuk3ugfEgecd2cg
	 kpKwMQd+uLhAThq94Sa5HSw5/q9wcubo7jpI2ZnH1QgtEMKsOP0NKBcBVCJmUAPRo7IqJ
	 yonlCQAvfKqhNNcctmBkcuDGbR/1UuvgdqI6j2/D1AB0oiopaeJ2Ez2XvQ+flgyYzEJuI
	 WIuLwbjsHGgd3+1syYMQ4DlYkiaUw8PRkZxJLAFsjAHrfJhcaH4MKL8B4ZZDVB/EcLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJDd3+2N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A52606A31A;
	Tue,  1 Dec 2026 23:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJDd3+2N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B5B1F0089A;
	Tue,  1 Dec 2026 23:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166172;
	bh=HZZcqDbDwKflXm79fcCn40NKDlJKrXzk0y0pRuq2Uws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cJDd3+2N605HNa4HznjEiPEz+p4FLr+hm+fer9V9uL56A1XUJA8/XHIw1wKSatnOg
	 l08Yx4q5UjDg/7yw8vYIv16aOxwrjfzZigygOTL8nKVtcX3uxV4oKmkkr/B2wzOI59
	 HYXKMdbJAOfNlOg4DvsOgcsDyFdUnpbmGx/nUr6tXwdxAO05bSWn+Bgr5k+k+wT/Ky
	 C+HjbuRM7bISbUxDj2u+juOccdeaN1ur9BMeeg4ybVFMBdZ5U/1ZgRWdo5ukW+BXp1
	 PJNDVqxNgjrytkgGHmNNmJZ6MjrxtzHciyH9MXlbrO0ERrHGk1EcGCbOF4jtTz8hbD
	 Vx6q72nZzElsg==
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
	Andrii Nakryiko <andrii@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>
Subject: [PATCH bpf-next v3 1/3] arm64: perf: Don't report the caller twice in caller-regs callchains
Date: Tue,  1 Dec 2026 15:02:45 -0800
Message-ID: <20261201230247.73877-2-andrii@kernel.org>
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

perf_arch_fetch_caller_regs() sets regs->pc to the return address of
the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
that function's own frame record, whose saved LR is that same return
address. The arm64 unwinder reports regs->pc and then unwinds from the
frame record at x29, so the caller shows up twice at the top of every
kernel callchain built from perf_fetch_caller_regs(): tracepoint
events, software events emitted by __perf_sw_event_sched()
(context-switches, cgroup-switches, cpu-migrations), and
bpf_get_stack() and bpf_get_stackid() in tracepoint, raw tracepoint,
tp_btf and fentry/fexit programs. E.g., for a tracepoint program
attached to sched_process_fork:

  __traceiter_sched_process_fork+0x44
  __traceiter_sched_process_fork+0x44
  kernel_clone+0x250
  ...

x86 tells such regs apart in perf_callchain_kernel() with
perf_hw_regs(): perf_arch_fetch_caller_regs() sets regs->flags to 0,
while hardware-saved RFLAGS always has X86_EFLAGS_FIXED set, and
regs->ip is not reported for regs that fail the check.

Mark these regs on arm64 by setting pstate to PSR_MODE_EL1t, which
exceptions taken from the kernel never have (the kernel runs in EL1h,
or EL2h with VHE). For regs with that mode, kunwind_stack_walk() steps
to the frame record at x29 before reporting anything, so the unwind
starts from the LR saved there and regs->pc is not reported.

regs->pstate of software events emitted by __perf_sw_event_sched(),
which BPF perf_event programs see in bpf_perf_event_data::regs, changes
from PSR_MODE_EL1h to PSR_MODE_EL1t.

x86 had the same duplicate entry, fixed by commit 6d08340d1e35
("Revert "perf/x86: Always store regs->ip in perf_callchain_kernel()"").

Fixes: 5b09a094f2fb ("arm64: perf: Fix callchain parse error with kernel tracepoint events")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
---
 arch/arm64/include/asm/perf_event.h | 3 ++-
 arch/arm64/kernel/stacktrace.c      | 6 ++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/perf_event.h b/arch/arm64/include/asm/perf_event.h
index ee45b4e77347..7c5ab65d0590 100644
--- a/arch/arm64/include/asm/perf_event.h
+++ b/arch/arm64/include/asm/perf_event.h
@@ -13,11 +13,12 @@
 #define perf_arch_bpf_user_pt_regs(regs) &regs->user_regs
 #endif
 
+/* PSR_MODE_EL1t marks these regs for kunwind_stack_walk() */
 #define perf_arch_fetch_caller_regs(regs, __ip) { \
 	(regs)->pc = (__ip);    \
 	(regs)->regs[29] = (unsigned long) __builtin_frame_address(0); \
 	(regs)->sp = current_stack_pointer; \
-	(regs)->pstate = PSR_MODE_EL1h;	\
+	(regs)->pstate = PSR_MODE_EL1t;	\
 }
 
 #endif
diff --git a/arch/arm64/kernel/stacktrace.c b/arch/arm64/kernel/stacktrace.c
index 3ebcf8c53fb0..8c79de126116 100644
--- a/arch/arm64/kernel/stacktrace.c
+++ b/arch/arm64/kernel/stacktrace.c
@@ -357,6 +357,12 @@ kunwind_stack_walk(kunwind_consume_fn consume_state,
 		if (task != current)
 			return -EINVAL;
 		kunwind_init_from_regs(&state, regs);
+		/*
+		 * With perf_arch_fetch_caller_regs() the PC is a copy of the
+		 * LR in the frame record at FP. Start from that record.
+		 */
+		if (processor_mode(regs) == PSR_MODE_EL1t && kunwind_next(&state))
+			return -EINVAL;
 	} else if (task == current) {
 		kunwind_init_from_caller(&state);
 	} else {
-- 
2.53.1-Meta

