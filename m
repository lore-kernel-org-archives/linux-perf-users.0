Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279654;
	b=gRmfbmHyZWlgBPeG8MRGaU9m4o5J0o/LmN4M7YkTwW70fnB1FeqgGWANwiSlFv4G44uL
	 8ve0J62rt0zDKpWjXODsnEpYh4CnxE8YIA3jHBaomNFvowHE+3ngLrVo+25QUIGSIRtLf
	 iGaiHdpmoOjctZdKkBv9+2FgAILVrMDP0DTe0GfGUHuQg1QNMU5nC2AY7cbpbJMo+sw9I
	 GPVyJzLXYHYtTwlRd88banMBg40vpDE8hXhrHs8tKaD09KRgdcYyGvVkJ6D/LeBCjLQx7
	 cVeW5WM4wz3RW2dN/2dkyP/BlN7tQlzqQGQsagHnYhCXchyAuSZZ+R7nrasTS+Bghiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6BhaX4vt33xAKAF7bBAohDFzpgcbRUKAfRrPnJgINUM=;
	b=MhEJ/Vr7oVHDzZHI/QNR9MzF6WyBSlUsFEn+Zi6JYPvHZCkYFk93TimdOufEQgfnduhC
	 9ftirkEzfW9MEKry0C+4/LPCnyoNcryu159vyb5DxknLy7+G2RGeW3NKJo7GsyO0Qz96o
	 207Bxq6HsBAk4Ewg/DqwGUXBuvmGLA4u7V9TdTM7FHPer3qMff+/DX1cHVyMfFTw+1WBH
	 1mroicnREZs+gmEeSA27MIirdTxWLNNZfPEcTYr+G4+XWMoMxEaU8HnkTDE1/DUF/oSAR
	 XtiTrNe0kvw2Eh4CeVPVUIOScdKWD3Z7nsw8Z44VaC6U4iJ11gbxa6IXfs/dKo+Y04Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUGCaBp5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CD5606A324;
	Mon, 14 Dec 2026 20:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUGCaBp5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42D911F01565;
	Mon, 14 Dec 2026 20:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279654;
	bh=6BhaX4vt33xAKAF7bBAohDFzpgcbRUKAfRrPnJgINUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QUGCaBp5V7WegfPwZZtMKYEqrC7MAp9vtZTn3pF2xXmF5KW4X4ici9VWXXuexm2Kk
	 09slpgYvJzBlIrgzbeQ5CdnJxeQbxMIgbdpr8vkIUXvQYEKXrp8vEwDaGuZvU9/fa0
	 upmL4WI7jGH/vPKPPab1L8YfCCNNhjzek9YFb/JaR32hX82yJUtSo0JQi9EIYKFJG0
	 AtpzY55XZGrbr1AxzeCCmy4gIjv+oRMWfK920iILegOsqFLzUoVYkyvrOIqzP1MdY5
	 WNQXyYIcylVlvF6wWSgQUBML57uhF+ts2k+7nJp37ZM6jhE1tcMALBpkMTIDwNhJma
	 VFhaPfPi5+7AA==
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
Subject: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller twice in caller-regs callchains
Date: Mon, 14 Dec 2026 12:20:47 -0800
Message-ID: <20261214202049.2647021-2-andrii@kernel.org>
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

Drop the second entry reported by the unwinder in
perf_callchain_kernel() if it is the same as regs->pc.
perf_arch_fetch_caller_regs() and the unwinder are not changed.

v3 [0] marked these regs with PSR_MODE_EL1t and skipped regs->pc in
kunwind_stack_walk(). PSR_MODE_EL1t has architectural significance and
can't be used as a marker, so the suggestion [1] was to filter out the
duplicate in perf-specific code instead.

  [0] https://lore.kernel.org/bpf/20261201230247.73877-2-andrii@kernel.org/
  [1] https://lore.kernel.org/bpf/ax7K9P47YsNEPQaO@willie-the-truck/

For regs saved on an exception, the first two entries are only the
same if the interrupted instruction is the return address saved in the
frame record at x29: a function that called itself from the same call
site, interrupted at that return address. Such a sample loses one of
the two identical entries.

x86 had the same duplicate entry, fixed by commit 6d08340d1e35
("Revert "perf/x86: Always store regs->ip in perf_callchain_kernel()"").

Fixes: 5b09a094f2fb ("arm64: perf: Fix callchain parse error with kernel tracepoint events")
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
---
 arch/arm64/kernel/perf_callchain.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/perf_callchain.c b/arch/arm64/kernel/perf_callchain.c
index 9b7f26b128b5..ddcf6830b132 100644
--- a/arch/arm64/kernel/perf_callchain.c
+++ b/arch/arm64/kernel/perf_callchain.c
@@ -28,13 +28,30 @@ void perf_callchain_user(struct perf_callchain_entry_ctx *entry,
 	arch_stack_walk_user(callchain_trace, entry, regs);
 }
 
+struct kernel_callchain {
+	struct perf_callchain_entry_ctx *entry;
+	unsigned long leaf;
+	unsigned int nr;
+};
+
+static bool kernel_callchain_trace(void *data, unsigned long pc)
+{
+	struct kernel_callchain *kc = data;
+
+	if (kc->nr++ == 1 && pc == kc->leaf)
+		return true;
+	return callchain_trace(kc->entry, pc);
+}
+
 void perf_callchain_kernel(struct perf_callchain_entry_ctx *entry,
 			   struct pt_regs *regs)
 {
+	struct kernel_callchain kc = { .entry = entry, .leaf = regs->pc };
+
 	if (perf_guest_state()) {
 		/* We don't support guest os callchain now */
 		return;
 	}
 
-	arch_stack_walk(callchain_trace, entry, current, regs);
+	arch_stack_walk(kernel_callchain_trace, &kc, current, regs);
 }
-- 
2.53.1-Meta

