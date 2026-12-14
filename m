Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253996;
	b=ZOTix5DbKRvRabZkKwknD94rfPVSC0TjWeit9tzfUfmG5HGbVIebRLcEh39ZS8Tyir8C
	 T9UkhgmkjemEzJEiJm5aitlmcheTXzHlgE5fIGVGwtmk6y29tgxF3g2XrB3tkte1fzeYy
	 Ipc7eFEiyyc/9OBXx7hM4vDNRpNqSaPVgeXCjCYafWVtYDenpG9y3RHx8Wx40zCm+/Usn
	 +FqYfl6ulxT4LPpVr0oFGJZsPjloNMoZx+v5AgXlmWB5t5aAjpFq0RgLlZGT0lgxVdhxF
	 O2fdsANvZKflJnXndEHHTHqnNERzWa3yNPj54cHLkgKvbgZ5Juwpy9SUZvwyN0vxEUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253996;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UGRySnGT6iZdPiZitJhLWsXn0Mo2oHPR9AdQGeEUaO4=;
	b=vHURwzjkc8eYvNguf0qsHxZuJAiZ8QRMhVwnNiD5iRUiTwL11jHubrQ6z4RXSxZeewGX
	 1xQIujBwdWi++AHPQNdsO9XFZ53j/42Hd+e6sl3P/0O9El0t/1Mgat6v5Kneo4m7xesOD
	 jwPYhwdEp+4C3HwLTFzTbs2XrDtLjKnMpd1BFQQO3zqfxSnD8b3w93b9JpDZjz23oAGGY
	 HxCyVizQSHq2zNAbcRg35CgKSfteLfzuIdNN2mEED3kKZsd50bo8hYX3B7Ola4xJLW1YD
	 g6FwJrHp4BRboAf1bIzwBFGcTZ+s+ilRBlgQGwewW2726n1F0ugg//9W2ifUx7kFeKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAxcRUrW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 554D4606A692;
	Mon, 14 Dec 2026 13:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAxcRUrW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797253996;
	b=kA8D0o11BNQ5Qvm5vAQZtyu0h3adXIIIpHF1SfgEfSYaO5YirPd2s4kWS3iXcyZkm/N8
	 aqh9o+SZZ4LVTjmBrytcxBF5hupVRuRgB8o/j3PlPByZLa//ORa5N0zPYjUOVGyCXw6Ko
	 ID8f5Va2symFWfAeY99TaAnFfBUdz1HPWRolXT1kJ89zgKoGjK/I8GJpWgTeKLgvwSWx2
	 jhaiuyC0Vn//X/XSz0zjIsIvQNuu2BdmhdlXc9axI5ebkiJ64DU7XSQzSUki4s0pqW/St
	 xDy+iXY+57kDuDpngINqHDbXp4lfMNk857+wlNIvUPhRrCov9DPlY0FKu9T95qAmuOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797253996;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UGRySnGT6iZdPiZitJhLWsXn0Mo2oHPR9AdQGeEUaO4=;
	b=js/QaD9Tt0zRogzBppO6VcPpY9I3xUFbw0jssJTktlqUDyN23wdBk+03aikl5GgtyKut
	 8vD0T41/77x0QTTMus3H3ubGmA8c1Xckrc4VLF9PXjxcO7+rRJ55KEB7+Du2kBMFu5n67
	 4x2PmjLpp/+5vNjrjByxMm+skW87JqON4yxlM85DFp0126ocGGuBwKbal9EqVajXR5MOK
	 vT4BfPUHmwpV4SlePuM77tPRFlnz9ZeFv/JSgKeDJtOts0ZQ1mf9o294SRkmP0kNpHADT
	 J0jmGsayDj8DS9RO91wETj8h1cg4G8hxEYswEUt+s5i9JjTs+ltSjuOLPJk20F5rdcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E5D381F00936;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253996;
	bh=UGRySnGT6iZdPiZitJhLWsXn0Mo2oHPR9AdQGeEUaO4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LAxcRUrWJpEK1DzBBFc71gufkxV4FZ0B+qttXJ+kHgRbn3RNfU+untG1XzBEu2ExS
	 6NljeU2GMz0094ECesVT4nYgKiPAgki0ho81BQdvZOjnbAxZyMNdmjJjP+9KE6hO5+
	 3nkZ3i5CY0wbIXZwXoQQOaVj6yvBkLiPilY+rwtjZ/ucGjnLo4t6YZ2c80zq3btWPm
	 4oT1wnREwW6LSabFuiZrRPXd1ffNFrbghpx5VrdNR1oIU1iMSX3TDWEIRwh+o6rbnr
	 NvJbGvZs1FZlwy+3IGx+Gzzs21FPoR5D42hBojfSVPQAXaOI8BkLScRVe3IIlYtIMk
	 vpmqvxA5r5xPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7109A53BAE;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
From: Keno Fischer via B4 Relay <devnull+keno.chroniton.ai@kernel.org>
Date: Mon, 14 Dec 2026 14:12:54 +0100
Subject: [PATCH 5/5] arm64: hw_breakpoint: Fix ptrace/perf single-step
 sharing state machine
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
Message-Id: <20261214-arm64-hwbp-stepover-v1-5-2f2edb5d42d7@chroniton.ai>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253992; l=6290;
 i=keno@chroniton.ai; s=20261214; h=from:subject:message-id;
 bh=ZAS2tbdLlPgMlG1W/qlPPxiBICMSo0toCtzjN02UJ8M=;
 b=LbgyHx67rNq7VFtaYrdClXSAqGGACKHBYXuNWWODf9pcs8FNKg/ceqD/kYQsYtwBR4xG49Jtb
 jzXjN743d8nDvE1sZoG/mlGAcFF2cL+olXzO3FWjUs7XBPz7wsGSTx4
X-Developer-Key: i=keno@chroniton.ai; a=ed25519;
 pk=KjEiwaNJgeWLS1gEXqQYLmnszRyj3qni2eUBY9tlSNo=
X-Endpoint-Received: by B4 Relay for keno@chroniton.ai/20261214 with
 auth_id=1871
X-Original-From: Keno Fischer <keno@chroniton.ai>
Reply-To: keno@chroniton.ai
Content-Transfer-Encoding: 8bit

From: Keno Fischer <keno@chroniton.ai>

ptrace and perf both use the hardware single-stepping functionality.
There is existing state in place to share the single-step if a perf
break/watchpoint triggers while a ptrace singlestep is in progress,
but this state machine misses the opposite case where the ptrace stop
happens second (e.g. due to a trapping instruction or a signal).
At such a stop, a non-single-stepping ptrace continue would cancel
perf's in-progress single step and thus continue the task with
breakpoints and/or watchpoints disabled. Conversely a PTRACE_SINGLESTEP
from such a stop would not be reported to the ptracer.

Fix this by performing the hardware single-step regardless if either
ptrace or perf want it (and keeping track which state we're in).
The second commit in the series ensured that such perf-only
singlesteps don't accidentally get reported as ptrace singlesteps.

Fixes: 478fcb2cdb23 ("arm64: Debugging support")
Cc: stable@vger.kernel.org
Reported-by: 毛凡 <tybb1992@gmail.com>
Closes: https://lore.kernel.org/all/CACVv+F25oZ3J6-NTT+MVGxrtj=3h=zruOP0onB6Nafq7SdC6Ag@mail.gmail.com/
Signed-off-by: Keno Fischer <keno@chroniton.ai>
---
 arch/arm64/include/asm/debug-monitors.h |  7 +++++++
 arch/arm64/include/asm/processor.h      |  4 ++--
 arch/arm64/kernel/debug-monitors.c      | 14 ++++++++++++--
 arch/arm64/kernel/hw_breakpoint.c       | 29 ++++++++++++++++++++++++-----
 4 files changed, 45 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/include/asm/debug-monitors.h b/arch/arm64/include/asm/debug-monitors.h
index d9ff9fe47167..5fb6178cc5e0 100644
--- a/arch/arm64/include/asm/debug-monitors.h
+++ b/arch/arm64/include/asm/debug-monitors.h
@@ -81,6 +81,7 @@ void kernel_fastforward_single_step(struct pt_regs *regs);
 bool try_step_suspended_breakpoints(struct pt_regs *regs);
 bool hw_breakpoint_step_completed(struct task_struct *task);
 bool hw_breakpoint_step_only(struct task_struct *tsk);
+bool hw_breakpoint_step_set_user(struct task_struct *tsk, bool step);
 #else
 static inline bool try_step_suspended_breakpoints(struct pt_regs *regs)
 {
@@ -96,6 +97,12 @@ static inline bool hw_breakpoint_step_only(struct task_struct *tsk)
 {
 	return false;
 }
+
+static inline bool hw_breakpoint_step_set_user(struct task_struct *tsk,
+					       bool step)
+{
+	return false;
+}
 #endif
 
 bool try_handle_aarch32_break(struct pt_regs *regs);
diff --git a/arch/arm64/include/asm/processor.h b/arch/arm64/include/asm/processor.h
index 481f1999f7c1..2486e6860843 100644
--- a/arch/arm64/include/asm/processor.h
+++ b/arch/arm64/include/asm/processor.h
@@ -107,8 +107,8 @@ extern phys_addr_t arm64_dma_phys_limit;
 
 struct debug_info {
 #ifdef CONFIG_HAVE_HW_BREAKPOINT
-	/* Have we suspended stepping by a debugger? */
-	int			suspended_step;
+	/* Is the step over a breakpoint also a single-step to report? */
+	int			also_user_step;
 	/* Allow breakpoints and watchpoints to be disabled for this thread. */
 	int			bps_disabled;
 	int			wps_disabled;
diff --git a/arch/arm64/kernel/debug-monitors.c b/arch/arm64/kernel/debug-monitors.c
index 222399138902..f17dad067b19 100644
--- a/arch/arm64/kernel/debug-monitors.c
+++ b/arch/arm64/kernel/debug-monitors.c
@@ -382,13 +382,23 @@ void user_enable_single_step(struct task_struct *task)
 {
 	struct thread_info *ti = task_thread_info(task);
 
-	if (!test_and_set_ti_thread_flag(ti, TIF_SINGLESTEP))
+	if (!test_and_set_ti_thread_flag(ti, TIF_SINGLESTEP)) {
 		set_regs_spsr_ss(task_pt_regs(task));
+	} else if (hw_breakpoint_step_only(task)) {
+		/*
+		 * We were already stepping over a hardware
+		 * break/watchpoint. The handling for that runs
+		 * first, so it needs to know that we also want this
+		 * single step.
+		 */
+		hw_breakpoint_step_set_user(task, true);
+	}
 }
 NOKPROBE_SYMBOL(user_enable_single_step);
 
 void user_disable_single_step(struct task_struct *task)
 {
-	clear_ti_thread_flag(task_thread_info(task), TIF_SINGLESTEP);
+	if (!hw_breakpoint_step_set_user(task, false))
+		clear_ti_thread_flag(task_thread_info(task), TIF_SINGLESTEP);
 }
 NOKPROBE_SYMBOL(user_disable_single_step);
diff --git a/arch/arm64/kernel/hw_breakpoint.c b/arch/arm64/kernel/hw_breakpoint.c
index e2b5acb72ec5..d60d1e65d7af 100644
--- a/arch/arm64/kernel/hw_breakpoint.c
+++ b/arch/arm64/kernel/hw_breakpoint.c
@@ -701,7 +701,7 @@ void do_breakpoint(unsigned long esr, struct pt_regs *regs)
 			return;
 
 		if (test_thread_flag(TIF_SINGLESTEP))
-			debug_info->suspended_step = 1;
+			debug_info->also_user_step = 1;
 		else
 			user_enable_single_step(current);
 	} else {
@@ -849,7 +849,7 @@ void do_watchpoint(unsigned long addr, unsigned long esr, struct pt_regs *regs)
 			return;
 
 		if (test_thread_flag(TIF_SINGLESTEP))
-			debug_info->suspended_step = 1;
+			debug_info->also_user_step = 1;
 		else
 			user_enable_single_step(current);
 	} else {
@@ -898,8 +898,8 @@ static bool finish_user_step_over(struct task_struct *task)
 	if (!stepping_over)
 		return false;
 
-	if (debug_info->suspended_step) {
-		debug_info->suspended_step = 0;
+	if (debug_info->also_user_step) {
+		debug_info->also_user_step = 0;
 		return false;
 	}
 
@@ -974,8 +974,27 @@ bool hw_breakpoint_step_only(struct task_struct *tsk)
 	struct debug_info *debug_info = &tsk->thread.debug;
 
 	return (debug_info->bps_disabled || debug_info->wps_disabled) &&
-	       !debug_info->suspended_step;
+	       !debug_info->also_user_step;
 }
+NOKPROBE_SYMBOL(hw_breakpoint_step_only);
+
+/*
+ * ptrace and uprobes must not cancel the step over a breakpoint or
+ * watchpoint, which would leave the task's breakpoints or watchpoints
+ * disabled, only change whether the step is reported as a single-step.
+ * Returns false if @tsk isn't stepping over a breakpoint or watchpoint.
+ */
+bool hw_breakpoint_step_set_user(struct task_struct *tsk, bool step)
+{
+	struct debug_info *debug_info = &tsk->thread.debug;
+
+	if (!debug_info->bps_disabled && !debug_info->wps_disabled)
+		return false;
+
+	debug_info->also_user_step = step;
+	return true;
+}
+NOKPROBE_SYMBOL(hw_breakpoint_step_set_user);
 
 /*
  * Context-switcher for restoring suspended CPU-bound breakpoints.

-- 
2.53.0


