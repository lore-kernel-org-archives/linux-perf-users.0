Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138051;
	b=hOFfjUPhAo6ToOe8HgYkR5GvgENmQ8T0dkuNyZnGMxq00AQ87TnJE2WUlAXs69xqrFZr
	 0caa4ahsRZ+QP7ZCydgm4qCV1V4M651yn9Hg6per5zuWFMkVupF8pUfgxTmxwfAP1MYnR
	 Psd6dP39s8cf2eP/kxSIAmcLsU/5Fv1BDKUIQr3vJZNEYXt/Z3zIrfsW+jUL2HF1EpFCT
	 iUYh4KtW6qyTKWAw7DDZyM/8WpScYrCKuDFono0UpyEtNwpbxs9Q/EZweH4nPjUrjkNZ7
	 MHrwYnkeKc+PbmY0PVpVOBLHRL6E9+YZFjYy+7eXmUg7bM4i6QdTdpkD9myyfjbzGNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138051;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=p7Yl/yjOMhXKwbo3smuaznUGh07k/RSsu14YEl1DtQM=;
	b=wK/hx8GfBGoo8WqLV1gexN09KJ7LyO4Q0s3x4DTr9QqNLVHOoKXzDpFKyqFwagVcD+9a
	 Us5qLrLZLvhDzV6GdU2JWe0XaeanHC7Rpjnuiuwl3Ov3cf4J2JUO8LCTlFmM5ROqFTmJa
	 lfXoeJQAyu5kQT5JeKX6kgeTzvnhD4LnSeVgYjkzSVM4jmtqWQ5fcECjVuHpoME7PbkWW
	 HZUrALWnMQaL+MRipJOVQbXkjm7mYLkeGhMC4k22IjkIni2ltlxLJykXYvrNwkeWCYKeZ
	 eNCbxSO06CCFENo7LKdjGKmEpcyb79IjT3dAsUNb+nOBy4iA39LF9vN7ZkPMGc5xiXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="Z/wS+bUV";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D82606A33E;
	Thu, 24 Dec 2026 18:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D82606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z/wS+bUV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A54791A1BEF;
	Thu, 24 Dec 2026 18:47:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 71B74608A0;
	Thu, 24 Dec 2026 18:47:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 32FC411550168;
	Thu, 24 Dec 2026 19:47:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138047; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=p7Yl/yjOMhXKwbo3smuaznUGh07k/RSsu14YEl1DtQM=;
	b=Z/wS+bUVSGcZ3zUpmwlja78o2CI2h1J8x2SYb68G2q7AzXPVm4RBLqUcHjefNsswx5cbLt
	6P/fWBHOoE9KIJ4ULhvaUalLYYz4FDlSA3Bh1l4LGjesmUatNhKakjgyODvu6AQaQFLbOw
	JZovAnH0hclg+q20FRnRMQ+u1+/rugtF3hjHMZfjsproaH2LlMKwJEqQRxMuW5Z9yX+Gpe
	P5lt1mSVoL0dwUvowyGEC1ZguQIcMAFF8WM5prT+nH0bUHeSWTgfPtjWGDxeXctqBCkwwC
	fZLxfvh5nUDOUQyvyrmCPrw87M3/8wzqbw2GoOBzueFSgBSkJjo/3oLC+cvEvA==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:45 +0100
Subject: [PATCH v2 15/33] MIPS: send the ptrace FCSR SIGFPE on return to
 user mode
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-rt-mips-preempt-rt-v2-15-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 John Crispin <john@phrozen.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Huacai Chen <chenhuacai@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Paul Cercueil <paul@crapouillou.net>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 "Maciej W. Rozycki" <macro@orcam.me.uk>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

When ptrace leaves an enabled Cause bit pending in a tracee's FCSR,
switch_to() sends the SIGFPE from __schedule(), with the rq lock held
and IRQs disabled. This takes a sleeping lock on PREEMPT_RT.

    BUG: sleeping function called from invalid context at kernel/locking/spinlock_rt.c:48
    in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid: 0, name: swapper/2
    preempt_count: 2, expected: 0
    RCU nest depth: 0, expected: 0
    locks held by swapper/2/0: 1, on CPU#2:
     #0: a80000082296f558 (&sighand->siglock){+.+.}-{3:3}, at: force_sig_info_to_task+0x30/0x190
    irq event stamp: 138656
    hardirqs last  enabled at (138655): [<a8000008081c45b0>] tick_nohz_idle_exit+0x128/0x4a0
    hardirqs last disabled at (138656): [<a800000808f5aeb4>] __schedule+0xc8c/0x16a0
    softirqs last  enabled at (0): [<a80000080805ea08>] copy_process+0xba8/0x2670
    softirqs last disabled at (0): [<0000000000000000>] 0x0
    Preemption disabled at:
    [<a800000808021c5c>] arch_dup_task_struct+0x24/0x178
    CPU: 2 UID: 0 PID: 0 Comm: swapper/2 Not tainted 7.4.0-rc3-00136-g8d77f07ba554 #12 PREEMPT_RT
    Hardware name: Mobile EyeQ5 MP5 Evaluation board
    Stack : [snipped]
    Call Trace:
    [<a800000808027c64>] show_stack+0x6c/0x170
    [<a800000808018030>] dump_stack_lvl+0x90/0xf0
    [<a8000008080bdddc>] __might_resched+0x2bc/0x338
    [<a800000808f6ae20>] rt_spin_lock+0x88/0x358
    [<a800000808082a10>] force_sig_info_to_task+0x30/0x190
    [<a800000808082d68>] force_sig_fault_to_task+0x98/0xc8
    [<a800000808f5b444>] __schedule+0x121c/0x16a0
    [<a800000808f5bbbc>] schedule_idle+0x1c/0x90
    [<a8000008080f520c>] cpu_startup_entry+0x34/0x38
    [<a800000808035eec>] start_secondary+0x10c/0x160
    [<a8000008080384a4>] mips_cps_core_boot+0x84/0x98

Switch to using a thread flag, set in ptrace_setfcr31() and sent on
return to user mode, in do_notify_resume().

Note the init_fp_ctx() which was missing in the compat codepath;
this isn't worth a separate commit.

Fixes: 5a1aca4469fd ("MIPS: Fix FCSR Cause bit handling for correct SIGFPE issue")
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/include/asm/ptrace.h      |  1 +
 arch/mips/include/asm/switch_to.h   | 22 ----------------------
 arch/mips/include/asm/thread_info.h |  4 +++-
 arch/mips/kernel/process.c          |  5 +++++
 arch/mips/kernel/ptrace.c           |  9 ++++++---
 arch/mips/kernel/ptrace32.c         |  3 ++-
 arch/mips/kernel/signal.c           | 31 ++++++++++++++++++++++++++++++-
 7 files changed, 47 insertions(+), 28 deletions(-)

diff --git a/arch/mips/include/asm/ptrace.h b/arch/mips/include/asm/ptrace.h
index ef72c46b5568..fbfd08cff7fd 100644
--- a/arch/mips/include/asm/ptrace.h
+++ b/arch/mips/include/asm/ptrace.h
@@ -131,6 +131,7 @@ extern int ptrace_setregs(struct task_struct *child,
 
 extern int ptrace_getfpregs(struct task_struct *child, __u32 __user *data);
 extern int ptrace_setfpregs(struct task_struct *child, __u32 __user *data);
+extern void ptrace_setfcr31(struct task_struct *child, u32 value);
 
 extern int ptrace_get_watch_regs(struct task_struct *child,
 	struct pt_watch_regs __user *addr);
diff --git a/arch/mips/include/asm/switch_to.h b/arch/mips/include/asm/switch_to.h
index d6ccd5344021..746aa68108ee 100644
--- a/arch/mips/include/asm/switch_to.h
+++ b/arch/mips/include/asm/switch_to.h
@@ -80,26 +80,6 @@ do {									\
 		ll_bit = 0;						\
 } while (0)
 
-/*
- * Check FCSR for any unmasked exceptions pending set with `ptrace',
- * clear them and send a signal.
- */
-#ifdef CONFIG_MIPS_FP_SUPPORT
-# define __sanitize_fcr31(next)						\
-do {									\
-	unsigned long fcr31 = mask_fcr31_x(next->thread.fpu.fcr31);	\
-	void __user *pc;						\
-									\
-	if (unlikely(fcr31)) {						\
-		pc = (void __user *)task_pt_regs(next)->cp0_epc;	\
-		next->thread.fpu.fcr31 &= ~fcr31;			\
-		force_fcr31_sig(fcr31, pc, next);			\
-	}								\
-} while (0)
-#else
-# define __sanitize_fcr31(next) do { (void) (next); } while (0)
-#endif
-
 /*
  * For newly created kernel threads switch_to() will return to
  * ret_from_kernel_thread, newly created user threads to ret_from_fork.
@@ -110,8 +90,6 @@ do {									\
 do {									\
 	__mips_mt_fpaff_switch_to(prev);				\
 	lose_fpu_inatomic(1, prev);					\
-	if (tsk_used_math(next))					\
-		__sanitize_fcr31(next);					\
 	if (cpu_has_dsp) {						\
 		__save_dsp(prev);					\
 		__restore_dsp(next);					\
diff --git a/arch/mips/include/asm/thread_info.h b/arch/mips/include/asm/thread_info.h
index 2707dad260dd..094d566e44b6 100644
--- a/arch/mips/include/asm/thread_info.h
+++ b/arch/mips/include/asm/thread_info.h
@@ -114,6 +114,7 @@ register unsigned long current_stack_pointer __asm__("sp");
 #define TIF_NOTIFY_RESUME	5	/* callback before returning to user */
 #define TIF_UPROBE		6	/* breakpointed or singlestepping */
 #define TIF_NOTIFY_SIGNAL	7	/* signal notifications exist */
+#define TIF_FCSR_SIGFPE		8	/* ptrace left SIGFPE pending in FCSR */
 #define TIF_RESTORE_SIGMASK	9	/* restore signal mask in do_signal() */
 #define TIF_USEDFPU		16	/* FPU was used by this task this quantum (SMP) */
 #define TIF_MEMDIE		18	/* is terminating due to OOM killer */
@@ -139,6 +140,7 @@ register unsigned long current_stack_pointer __asm__("sp");
 #define _TIF_NOTIFY_RESUME	(1<<TIF_NOTIFY_RESUME)
 #define _TIF_UPROBE		(1<<TIF_UPROBE)
 #define _TIF_NOTIFY_SIGNAL	(1<<TIF_NOTIFY_SIGNAL)
+#define _TIF_FCSR_SIGFPE	(1<<TIF_FCSR_SIGFPE)
 #define _TIF_USEDFPU		(1<<TIF_USEDFPU)
 #define _TIF_NOHZ		(1<<TIF_NOHZ)
 #define _TIF_FIXADE		(1<<TIF_FIXADE)
@@ -164,7 +166,7 @@ register unsigned long current_stack_pointer __asm__("sp");
 /* work to do on interrupt/exception return */
 #define _TIF_WORK_MASK		\
 	(_TIF_SIGPENDING | _TIF_NEED_RESCHED | _TIF_NOTIFY_RESUME |	\
-	 _TIF_UPROBE | _TIF_NOTIFY_SIGNAL)
+	 _TIF_UPROBE | _TIF_NOTIFY_SIGNAL | _TIF_FCSR_SIGFPE)
 /* work to do on any return to u-space */
 #define _TIF_ALLWORK_MASK	(_TIF_NOHZ | _TIF_WORK_MASK |		\
 				 _TIF_WORK_SYSCALL_EXIT |		\
diff --git a/arch/mips/kernel/process.c b/arch/mips/kernel/process.c
index a3101f2268c6..4887dafffdc7 100644
--- a/arch/mips/kernel/process.c
+++ b/arch/mips/kernel/process.c
@@ -129,6 +129,11 @@ int copy_thread(struct task_struct *p, const struct kernel_clone_args *args)
 	clear_tsk_thread_flag(p, TIF_USEDFPU);
 	clear_tsk_thread_flag(p, TIF_USEDMSA);
 	clear_tsk_thread_flag(p, TIF_MSA_CTX_LIVE);
+#ifdef CONFIG_MIPS_FP_SUPPORT
+	/* A SIGFPE left pending in FCSR by ptrace is for the parent only. */
+	clear_tsk_thread_flag(p, TIF_FCSR_SIGFPE);
+	p->thread.fpu.fcr31 &= ~mask_fcr31_x(p->thread.fpu.fcr31);
+#endif
 
 #ifdef CONFIG_MIPS_MT_FPAFF
 	clear_tsk_thread_flag(p, TIF_FPUBOUND);
diff --git a/arch/mips/kernel/ptrace.c b/arch/mips/kernel/ptrace.c
index 17dc7249b8ca..384521e074f5 100644
--- a/arch/mips/kernel/ptrace.c
+++ b/arch/mips/kernel/ptrace.c
@@ -343,10 +343,10 @@ static int gpr64_set(struct task_struct *target,
 
 /*
  * Poke at FCSR according to its mask.  Set the Cause bits even
- * if a corresponding Enable bit is set.  This will be noticed at
- * the time the thread is switched to and SIGFPE thrown accordingly.
+ * if a corresponding Enable bit is set.  This will be noticed on
+ * return to user mode and SIGFPE thrown accordingly.
  */
-static void ptrace_setfcr31(struct task_struct *child, u32 value)
+void ptrace_setfcr31(struct task_struct *child, u32 value)
 {
 	u32 fcr31;
 	u32 mask;
@@ -354,6 +354,9 @@ static void ptrace_setfcr31(struct task_struct *child, u32 value)
 	fcr31 = child->thread.fpu.fcr31;
 	mask = boot_cpu_data.fpu_msk31;
 	child->thread.fpu.fcr31 = (value & ~mask) | (fcr31 & mask);
+
+	if (mask_fcr31_x(child->thread.fpu.fcr31))
+		set_tsk_thread_flag(child, TIF_FCSR_SIGFPE);
 }
 
 int ptrace_getfpregs(struct task_struct *child, __u32 __user *data)
diff --git a/arch/mips/kernel/ptrace32.c b/arch/mips/kernel/ptrace32.c
index afcf27a877cb..8b5b8134755c 100644
--- a/arch/mips/kernel/ptrace32.c
+++ b/arch/mips/kernel/ptrace32.c
@@ -230,7 +230,8 @@ long compat_arch_ptrace(struct task_struct *child, compat_long_t request,
 			break;
 		}
 		case FPC_CSR:
-			child->thread.fpu.fcr31 = data;
+			init_fp_ctx(child);
+			ptrace_setfcr31(child, data);
 			break;
 #endif /* CONFIG_MIPS_FP_SUPPORT */
 		case PC:
diff --git a/arch/mips/kernel/signal.c b/arch/mips/kernel/signal.c
index 4a10f18a8806..388cb226456c 100644
--- a/arch/mips/kernel/signal.c
+++ b/arch/mips/kernel/signal.c
@@ -32,6 +32,7 @@
 #include <linux/bitops.h>
 #include <asm/cacheflush.h>
 #include <asm/fpu.h>
+#include <asm/fpu_emulator.h>
 #include <asm/sim.h>
 #include <asm/ucontext.h>
 #include <asm/cpu-features.h>
@@ -861,11 +862,37 @@ static void handle_signal(struct ksignal *ksig, struct pt_regs *regs)
 	signal_setup_done(ret, ksig, 0);
 }
 
+static bool send_fcr31_sig(struct pt_regs *regs)
+{
+#ifdef CONFIG_MIPS_FP_SUPPORT
+	unsigned long fcr31;
+
+	if (!test_and_clear_thread_flag(TIF_FCSR_SIGFPE))
+		return false;
+
+	fcr31 = mask_fcr31_x(current->thread.fpu.fcr31);
+	if (!fcr31)
+		return false;
+
+	current->thread.fpu.fcr31 &= ~fcr31;
+	force_fcr31_sig(fcr31, (void __user *)regs->cp0_epc, current);
+	return true;
+#else
+	return false;
+#endif
+}
+
 static void do_signal(struct pt_regs *regs)
 {
 	struct ksignal ksig;
+	bool signr;
 
-	if (get_signal(&ksig)) {
+	/* A tracer may write FCSR while get_signal() is stopped. */
+	do {
+		signr = get_signal(&ksig);
+	} while (send_fcr31_sig(regs) && !signr);
+
+	if (signr) {
 		/* Whee!  Actually deliver the signal.	*/
 		handle_signal(&ksig, regs);
 		return;
@@ -908,6 +935,8 @@ asmlinkage void do_notify_resume(struct pt_regs *regs, void *unused,
 
 	user_exit();
 
+	send_fcr31_sig(regs);
+
 	if (thread_info_flags & _TIF_UPROBE)
 		uprobe_notify_resume(regs);
 

-- 
2.56.1

