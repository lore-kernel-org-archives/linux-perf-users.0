Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253995;
	b=sExp5ZkNj2e98ntY7H2cocSs0uBUiRVI7r5POq3i4VCp0ltEpCA7ZbpALg0tHLROV0ck
	 eOzGR4zhKi57WFm51vihBiHb0LDw8urfsFdfid4mON1NtB1oWapfaLnHXfULkCJ/CvDFR
	 6X0/TuwO7eH9tSC4SXphHYw7NBQOE5yCrJViWHmEWy1nGMlbnUndvhbPVtD+ZuztDQgMA
	 vo6/uR6Tw84wv3XgGmoSiieR/uQHA9iCcN8hfAvxyEx+YG1dEoPp3Wkd1p41mMMTy12g1
	 XXQmK+lL40lOxdTW2+EoLhaRs7G90lTKgGt39b0sAwrW4olbrDs8QeqAJZjoOlnPHbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253995;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pWjX5DVG7XSCsh/EKmKt03WUAu4BSaDvh5OPc3C+QdU=;
	b=syEmIYN4J3Lg3ugegyPOglD937Pf2yeGczJTM6qj0M9UDLwnrhRdGwWwJPip7/3YhH3V
	 Q6zkbCHU1K0V/l6O+lipaXGtR9opkKfCVl4so8T61nrTSET2t/DqJQJ7xTgOd3ITkAGZG
	 w+MloTwI/8g6NhsRPNzF0g8jHt9d3048DTt/5i6f5zw3z/4EPsj3ScWHgUyG/q/El3T8J
	 t9CAUiClkTNz0rwode1vtJAIRsUAXgeDXJInOH9LK1LECsAKHFrzqPlTZrctaa5ibYLhU
	 nRpFCDl/SNJyEQOBtQMU/w68y7dBrryMnm7ETmAABOLG6efQqe3qjta2oDgzWFdPHdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYLJG9YH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86884606A33E;
	Mon, 14 Dec 2026 13:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYLJG9YH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797253995;
	b=SioH4IqVSzdBoqQRuhwEMaz9HhViogO6/X/adyzlgbulAWRA2X1Bd8+Q0HVWZqbaNcSn
	 fYuWJ8uv7KyI9mtGG0Mo/LkkC/jHZZJmvv8hv7qp9NovCojEA+3EUT3JIsEGpyjx9NBmE
	 oTqcfe8PoC4OwBsL2Joh6jfZVboyMgz9fkI4rp+jspJxerDv2VegoVv8jMRFCkaaIUBUp
	 uhj6spJcfZPBbiLEvxugXVgf2vCQOHeYqPxz53MfaHfdrITtaMZ2gePHF8uZ1Vjl8PYWI
	 ME+wV2Xplc0NjjexzaaB32Eb280/SN0nQfIqcwmxX4KAc9EOdEQnoc6Thc5ibesS10g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797253995;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pWjX5DVG7XSCsh/EKmKt03WUAu4BSaDvh5OPc3C+QdU=;
	b=XQue8Qo0Glp6i01ockRqDN8EaaBV+kGPLmIuMaJxx6P0hj7DRXopSMDh72HwIZ+CJtAU
	 lwsPWKnrZ+iOCS+TYa6nRmY6NY0oe3VU7ZAd6+IizhIv3qkuM/KDITMxEnf+JyA+Hj5jZ
	 fVYiHfu0UT7xAZh+txuRJCmkks6bztuL5lC1G3D8xetpsUtOdl9O217E4gPnCnvG2aCVv
	 jSl/655RlKLQwLFn0TBYUA+Q0Gdul9VKwOuQ1NXfxxF8N+KxubPv62lLHyZpFOMobq18J
	 onL1CJ3sIbh0KhsW9vplPBch76ha1Zg9+PXxFZPDr8ULlhg8PuXLqwd5Ng9F8DtCELw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 828B91F01566;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253995;
	bh=pWjX5DVG7XSCsh/EKmKt03WUAu4BSaDvh5OPc3C+QdU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HYLJG9YHJeuKpf/m7n6kIJ96DVPslQTLzOWtOb3/sdV1XNEviMyrxAfJJH0hGa5IJ
	 LHrrPTA88PLe5WNKJRvBB0/c8Ptozj8bII06nlpAmL1pVhhEC8eh95z7LQVaIi1owk
	 xmcVQ86JUIAIFPpuu5OPWav/Dx+iIKt5zPjOqduAW6PAJsKAPgVgvWBlD++mh9uKH3
	 6Hecdm36Gf681HmBkgKksrGYPPy/ajmZxGDGB6qY9ZhbJfjZoOMcb9KYzbuqNeiBtK
	 8U67Bz93ZtrlBP5UHk69hHLGvxF/x5G2AwzroDg4+icuyfWg7TxUuutp8e5PZUCon5
	 YKlZCmpoG7NHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C93053BA6;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
From: Keno Fischer via B4 Relay <devnull+keno.chroniton.ai@kernel.org>
Date: Mon, 14 Dec 2026 14:12:52 +0100
Subject: [PATCH 3/5] arm64: hw_breakpoint: Factor out
 finish_user_step_over()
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
Message-Id: <20261214-arm64-hwbp-stepover-v1-3-2f2edb5d42d7@chroniton.ai>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253992; l=2968;
 i=keno@chroniton.ai; s=20261214; h=from:subject:message-id;
 bh=ZEr6yWfuEX3t57gH8Sb1SNXsDoCHe1nGNmHVgt9EVKQ=;
 b=Ey1fvjUCBHDCnq1/0d2K2xTMiMaRqc6/9+gwxj5ucoLtFq7+qkcs0WDp9YaegemZ2WTWCwNwD
 9vmWtnGPzGwB5bHURvHZLotlsjC5ycA1Nau7/Trj42KPeMf+5h8GLOE
X-Developer-Key: i=keno@chroniton.ai; a=ed25519;
 pk=KjEiwaNJgeWLS1gEXqQYLmnszRyj3qni2eUBY9tlSNo=
X-Endpoint-Received: by B4 Relay for keno@chroniton.ai/20261214 with
 auth_id=1871
X-Original-From: Keno Fischer <keno@chroniton.ai>
Reply-To: keno@chroniton.ai
Content-Transfer-Encoding: 7bit

From: Keno Fischer <keno@chroniton.ai>

Preparatory commit. Move the end of a step over a breakpoint or
watchpoint out of try_step_suspended_breakpoints(), so that the next
commit can also end it outside the single-step exception handler. It
takes a task so that user_fastforward_single_step() can pass its own.
No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Keno Fischer <keno@chroniton.ai>
---
 arch/arm64/kernel/hw_breakpoint.c | 61 +++++++++++++++++++++++++--------------
 1 file changed, 40 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/kernel/hw_breakpoint.c b/arch/arm64/kernel/hw_breakpoint.c
index 6b4891efd8f3..91b2967c71e0 100644
--- a/arch/arm64/kernel/hw_breakpoint.c
+++ b/arch/arm64/kernel/hw_breakpoint.c
@@ -869,6 +869,45 @@ void do_watchpoint(unsigned long addr, unsigned long esr, struct pt_regs *regs)
 }
 NOKPROBE_SYMBOL(do_watchpoint);
 
+/*
+ * Called whenever @task has finished stepping over an instruction for which
+ * we disabled break- and/or watchpoints.
+ * Returns true if the step was only to step over a breakpoint or watchpoint.
+ */
+static bool finish_user_step_over(struct task_struct *task)
+{
+	struct debug_info *debug_info = &task->thread.debug;
+	bool stepping_over = false;
+
+	if (debug_info->bps_disabled) {
+		debug_info->bps_disabled = 0;
+		if (task == current)
+			toggle_bp_registers(AARCH64_DBG_REG_BCR,
+					    DBG_ACTIVE_EL0, 1);
+		stepping_over = true;
+	}
+
+	if (debug_info->wps_disabled) {
+		debug_info->wps_disabled = 0;
+		if (task == current)
+			toggle_bp_registers(AARCH64_DBG_REG_WCR,
+					    DBG_ACTIVE_EL0, 1);
+		stepping_over = true;
+	}
+
+	if (!stepping_over)
+		return false;
+
+	if (debug_info->suspended_step) {
+		debug_info->suspended_step = 0;
+		return false;
+	}
+
+	user_disable_single_step(task);
+	return true;
+}
+NOKPROBE_SYMBOL(finish_user_step_over);
+
 /*
  * Handle single-step exception.
  */
@@ -884,27 +923,7 @@ bool try_step_suspended_breakpoints(struct pt_regs *regs)
 	 * false if we need to handle a single-step.
 	 */
 	if (user_mode(regs)) {
-		if (debug_info->bps_disabled) {
-			debug_info->bps_disabled = 0;
-			toggle_bp_registers(AARCH64_DBG_REG_BCR, DBG_ACTIVE_EL0, 1);
-			handled_exception = true;
-		}
-
-		if (debug_info->wps_disabled) {
-			debug_info->wps_disabled = 0;
-			toggle_bp_registers(AARCH64_DBG_REG_WCR, DBG_ACTIVE_EL0, 1);
-			handled_exception = true;
-		}
-
-		if (handled_exception) {
-			if (debug_info->suspended_step) {
-				debug_info->suspended_step = 0;
-				/* Allow exception handling to fall-through. */
-				handled_exception = false;
-			} else {
-				user_disable_single_step(current);
-			}
-		}
+		handled_exception = finish_user_step_over(current);
 	} else if (*kernel_step != ARM_KERNEL_STEP_NONE) {
 		toggle_bp_registers(AARCH64_DBG_REG_BCR, DBG_ACTIVE_EL1, 1);
 		toggle_bp_registers(AARCH64_DBG_REG_WCR, DBG_ACTIVE_EL1, 1);

-- 
2.53.0


