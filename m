Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253994;
	b=2DVA84LKuyIl5iNBMAhjR7HX6r7Qwf36fCDHs3g1eGyEIdDdlsVGVR9FN96ZRiwLIcz3
	 HcJL9rCbMFPAxbFQev6COm0I9StQr0pRbTL6KE0L+lEr46PRLltB7kX9kVH7Qn56pDYSF
	 xSKXmTbdtHk0x56p+K3umXxySPNxtpmoZJNXNKjtbaQEuLnnL0ABiM2BsxgC1jy1tUb9p
	 mNmyLFUgFLT3KAIkZJF5SMS1JfgixVSDVGN7RaE7z0+S+BNJ3HxP2PZnpJHa1WL66zJ5T
	 iDnyedy9dyPkN+abKrayqN2cSO0vZuClzobH6SNqHyMxKDMcw8wGJQhvM8PWHk7guwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253994;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=00QiLqGiGi72qZ5p1kvCufJBhi6f7957Ll1/haDcArg=;
	b=Zi3lBaA/S0jhiQSBJrOLjQl1hz5+R2glXVrwQQH8/DbnAWfa0F9R6CBGHTY7nF67yHET
	 lzdo7OLCzWuFOWESvJiGtXGaXkzCvU6lr4NtI2rBf6sucSHiy4Ueg13B3N8hpZF6qHwjt
	 pKWSuFHskDesiQbkiIQZoHaU6s9NKY//3uKMyi9cH9zch9dVhXg6QXTRtueaI+/1cV60j
	 m8/HMHsR2HBjALBetEGT0QW+bEhwC8F10s0suyh/IKrHd8v5sD4b7qefCxmwLjTKo1Afy
	 vYyVaqsGBtY3LeOdGTGociZPa1rEDBT0ZhtCB4X8AldVForJilv/eHD76qp86XLJHcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IOpYP/wI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB23606A32D;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOpYP/wI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797253994;
	b=zefrNrF+cvU7KzOzdketd+fbVOK8MfrI3Ck9bgB2SiK/jB38TxlKKy0XtKs4C7hIa4/c
	 UXEYEwByQRS7yAele1xmycnjGumLuO0NMgUdCVqMaD3szQpIoL1uiAD/lll679q8QriB/
	 iWacYBXQpjeER3zGYiW7P7UhtXox+2fQV3XzeVL8umBRUeCQI7bqnfMc8ZFbXY36pAWQ1
	 cBwxDimaYWH1kQ6hSR085IilD0ioIFPeRHS6Xj1Bh+/zRw/Jc7c0MnGpQUSvObMMvK4An
	 sPaNJbEkolGoOloVd6FuFsWwO+v0dpD7NTLdp9JJYhejwa+N1O+s8m2lgPV/VZu2tiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797253994;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=00QiLqGiGi72qZ5p1kvCufJBhi6f7957Ll1/haDcArg=;
	b=LUOqXvWm+5aT/xTBmy9lb1Z7Da6Pz1UWQZKZwoxB2PveVRwC0daZjWbjCXoXtVNOZ96I
	 Xlnm4w4cB03FlUF/Hw+BU03WKtkaPbI/YCyC1zsr6pyx6th8q5J8yqcq+KZvuGKuAlsqG
	 prq6DEx2jk3QtWcGY9blye6Vrw/s/Pdj+frmmH98CzMTxwK2xRc69CaOSPAO/iV6RyYcF
	 iIaTSkXSVnj5D28VCpzQEd/ou3CrIH1zzIjj0IHXzVMEe4cG9n3+ILX7l8cAUdxIjCqfp
	 SSIy9lGh9D4bItvsNSnO6ZmleQAoHjM8eLzd75nWf9Q6AAAQyp97r5SY+qaphAn8y6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C6E61F01563;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253994;
	bh=00QiLqGiGi72qZ5p1kvCufJBhi6f7957Ll1/haDcArg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IOpYP/wIH9NLdvtKy04HcRPl1Em6DUMSnv2j0h/ZE65pihedoLHmAGLJlj/u8oySD
	 LRGIahX2pbl9mPSyHPPvXG2o/0lfz2rXQtoLhkaeoMok84Omk5eD9l5vKA45gwwhq6
	 bwZl4ZFunE8IAJ41+noEgQhflffmx/MLIlCq4F4PPtsFET2UosojXKWGFm6s0zADaa
	 ZcrWH2hzTCM3gOC3jx3aLAPDED6/juXcTQK79LPmx/70S7ZB3GkSw7qLnM6MHdPQq7
	 aeUmfs+ZmdEAplqNF7OVpwN590WyAs+0z7dMDX2DDi6m8U/ZrOXOBoBjq0D9HXsHZp
	 d259c0wbDYPkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B02A53B8F;
	Mon, 14 Dec 2026 13:13:13 +0000 (UTC)
From: Keno Fischer via B4 Relay <devnull+keno.chroniton.ai@kernel.org>
Date: Mon, 14 Dec 2026 14:12:50 +0100
Subject: [PATCH 1/5] arm64: ptrace: Split the pseudo-step out of
 report_syscall_exit()
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-arm64-hwbp-stepover-v1-1-2f2edb5d42d7@chroniton.ai>
References: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
In-Reply-To: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
To: Oleg Nesterov <oleg@redhat.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ada Couprie Diaz <ada.coupriediaz@arm.com>, 
 Robert O'Callahan <robert@ocallahan.org>, Yichao Yu <yyc1992@gmail.com>, 
 =?utf-8?q?=E6=AF=9B=E5=87=A1?= <tybb1992@gmail.com>, 
 Keno Fischer <keno@chroniton.ai>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253992; l=1961;
 i=keno@chroniton.ai; s=20261214; h=from:subject:message-id;
 bh=gIh3BPXG8BzT/MOyeKtcS0jaFc4fd/RcAuFSkwCEHSQ=;
 b=h4MgZsuznqLCJD3b9hhojCSr0g2h4hVZl0i/Qyx3qAytSYqjvun/h0/ap0HvZKDcrvRsqqQ9X
 TVcYRU/Nsf/DeQd8fkWXAZZtdeffmpLi63ezFPpc2vrotGLAXM+qFKc
X-Developer-Key: i=keno@chroniton.ai; a=ed25519;
 pk=KjEiwaNJgeWLS1gEXqQYLmnszRyj3qni2eUBY9tlSNo=
X-Endpoint-Received: by B4 Relay for keno@chroniton.ai/20261214 with
 auth_id=1871
X-Original-From: Keno Fischer <keno@chroniton.ai>
Reply-To: keno@chroniton.ai
Content-Transfer-Encoding: 7bit

From: Keno Fischer <keno@chroniton.ai>

Preparatory commit. The pseudo-step does not need the register save and
the `TIF_SINGLESTEP` check is repeated. Later commits will modify that
condition, so it's better for it to be in one place.
No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Keno Fischer <keno@chroniton.ai>
---
 arch/arm64/kernel/ptrace.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/kernel/ptrace.c b/arch/arm64/kernel/ptrace.c
index 6a0b3a9b6125..673db7aa0141 100644
--- a/arch/arm64/kernel/ptrace.c
+++ b/arch/arm64/kernel/ptrace.c
@@ -2447,19 +2447,18 @@ static void report_syscall_exit(struct pt_regs *regs)
 	int regno;
 
 	saved_reg = ptrace_save_reg(regs, PTRACE_SYSCALL_EXIT, &regno);
-	if (!test_thread_flag(TIF_SINGLESTEP)) {
-		ptrace_report_syscall_exit(regs, 0);
-		regs->regs[regno] = saved_reg;
-	} else {
-		regs->regs[regno] = saved_reg;
+	ptrace_report_syscall_exit(regs, 0);
+	regs->regs[regno] = saved_reg;
+}
 
-		/*
-		 * Signal a pseudo-step exception since we are stepping but
-		 * tracer modifications to the registers may have rewound the
-		 * state machine.
-		 */
-		ptrace_report_syscall_exit(regs, 1);
-	}
+static void report_syscall_exit_step(struct pt_regs *regs)
+{
+	/*
+	 * Signal a pseudo-step exception since we are stepping but
+	 * tracer modifications to the registers may have rewound the
+	 * state machine.
+	 */
+	ptrace_report_syscall_exit(regs, 1);
 }
 
 int syscall_trace_enter(struct pt_regs *regs)
@@ -2495,7 +2494,9 @@ void syscall_trace_exit(struct pt_regs *regs)
 	if (flags & _TIF_SYSCALL_TRACEPOINT)
 		trace_sys_exit(regs, syscall_get_return_value(current, regs));
 
-	if (flags & (_TIF_SYSCALL_TRACE | _TIF_SINGLESTEP))
+	if (flags & _TIF_SINGLESTEP)
+		report_syscall_exit_step(regs);
+	else if (flags & _TIF_SYSCALL_TRACE)
 		report_syscall_exit(regs);
 
 	rseq_syscall(regs);

-- 
2.53.0


