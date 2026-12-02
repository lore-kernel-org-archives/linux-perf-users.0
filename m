Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194904;
	b=NFlz4td/6BpRh8AX//YVTiEnmDHKoiyxlSS7NykZJq1t15fdm/2OBTPKjl2/rj3K92sc
	 3rgM7K76uu72H0gDvH8fFbOnXqVsf+CUtQ9NLxFbaTYRXQadW2s7GM1SyKl+vdzwLpQZ4
	 6Vqf7r0E1Yg/HiKxhS+FudI3HfHZDnwRQj/rKye0Nl6AR2esJVI2LYMmdQNo/P+lWCWbs
	 69LHenGjTyLUw3WZzSHKlYs3ahscWeFIQ6AVSXWkmATQPlVaackdggTtQCZT8ryuB8IAP
	 oWC+RTF+RZj2a5jsMUxN4SZrAEbH+7EzIR3FcUuclE2LY//y5e+X5f/o/NmHNJydi1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j5T4X4kbuKi85O6sShgLEavtpViHEj4eSfzQUCJ7wBY=;
	b=gj9q6rro4Q15mmzf2948JYp0DEDzonl/DNI/TsFBo1y1U6mHvWEre4H0IlXDfjwU5W+o
	 drCvKrxfSpbxZj8K81391Zr4pGKvEQcG9RI5xZKO5jAzq4Dl8aN5loehrUGANSfIHskYh
	 tH7f+3yLohvkoWLsgh9ConJkFh065HonI3LAyPjG97LMFEQHN9+mLX/mOfaQ+2PRjsNd2
	 /QdK+20ugo6Kk+Ya/hqWSK5lW+h2/8po+yKgbThS3PWi1QjeqtJe3ZrZMy3SjSoDLbXE0
	 tQam+ed7i5JnI19IVymH+tJm34VBokcEEU1Re7FJ3yK2m66O3SwK/C/5QMjzE1pD+XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KqelFgJE;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B84606A322
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 07:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17B84606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KqelFgJE
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385c497bf94so1199675eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 23:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796194903; x=1796799703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j5T4X4kbuKi85O6sShgLEavtpViHEj4eSfzQUCJ7wBY=;
        b=KqelFgJExrW/2EsHA9Z3UXClQOR57Sk1xmZU3fBIuDq4WPiVZFxXOp9+n0DMf6ZrtM
         f8IwUvw3sD7UZPBkRIUvqVwx1Lwxw8h3JrNh9tXlEjTqEcU64upNoiLZbxlgpz6QTGgm
         HzrpGrrLbLkd2aufQ3qY8QMUxpWuElZgjHM4yaeJbXytKo9auj1RF9JTeqEbWeyPeObb
         /qqdfsEVDhDPIfxMo8nZxzgAweKs6xocslnr82/EIy0uFSngjhngW5FFcXTkEvyWJVhk
         f2Jpj366Qy2Em7WbDh9VAWb2PEqPcVPusYGlyI17mod5Pum13ctm6Norbn6cj1IeK/M4
         QJ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194903; x=1796799703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j5T4X4kbuKi85O6sShgLEavtpViHEj4eSfzQUCJ7wBY=;
        b=Kx4siAK007P69KROmwnzb2HNq3n2qs965g+M52AN+bFjLjbHHA0NrkbTfkhv8enH5b
         hR4ZLR9iIHvW9JmF/5z9B01Yu3b/V75s5bz7/p9YMXrM81GWv4Fvo/IW4ZNuEUpLdtXI
         wMqAFRWDrbIbfnv5NHVSl3JD6NmidvewSNoPhDM39mKar4DrVtylfhustagL5N5FVql5
         GD077iOomyzGL2Csc96LIM+7GLFGPHI2UECmjR0VowY1hVoTc80ecdhs/ABYVuv251Ul
         JpLUA8KqwVJVD7FiLGEJvdOyINqPLRDCwzS7fzV4oNJYt8IAUoFPBpwxlNlBsqmkXcvd
         CK2A==
X-Forwarded-Encrypted: i=1; AL+hErHoaHvo/S18CmjWJTkoE8DSmlc2EjoUIUG2JMVEaoER1sIM4Bgd+xrOhwm3M1RjhvWWg6+gMnYv4xU2ld3hJjxk@vger.kernel.org
X-Gm-Message-State: APuU4Z/TkS5XWr6nl5RQ1i5I6xPT0IuBBvA/B6SWJmHiXhc4ETENh4hK
	KhjD3DFSZAOrkbC8nBuqwdEM4Q3uhUy9L2VvhsibwLYptH8KPWgrYMz/Jv3e/7rpR+U=
X-Gm-Gg: AZFdTZdnniz1nuRw44ZHNxSLpDoBSXbpnCHHk+TFzRn/TvDSW2+0svA4MltYxrnLR13
	Vs8DWBbyImVIOpeu4tBtW/21hjK76ScbB8luxFl2RvdK9bW28bY35/LluCEASdW/YejjQKyV/qG
	8dS6bLMr6WWf1bNkyFRDrXyowlf7mF7qgdE/asL+OtsZx+mVWEL+/KCnGemNM1d+henO9zNSxCT
	mp3X7hNesiyxoKEROhq/FdK5zlPOVlpeSf0fEcZRNIkKF5DHms9g1SJEMS5EAsT9GnZYyepx5/p
	IV+4mK3odNQbuUvdwxBAFRJu5D7EeLK3jJJsC7o2Wa0bcM07cF4xpDiPyAQoMPh3sddbNLOPqzY
	sbypWWFNoIQxHWcJThGnUP7qKHOT77kxSiLrMLcEpkJbd6LdJpsLGuZBolcft85e9YlI18eo1wT
	m+bGTkXWbxgEvJYNk4eZFlQvt7iMP3cXAy6OL2Pt29+oCEbewaycJvMkRLAthDYW2zCjtjKsCoe
	tJ25sYDcpKkAX8iuWQA9iYvf8YXW3fcuLalgTRhnVNc9Rn6gDY9aWAPCBmoZVxNuP9sgyFKaNwa
	INfpHpbqUvJce9Uc7QUwj7eyAUb4msfukjOpZuHNEWZ6+16vGYwGxmtgADe8dZD3l3HkbIkDtRq
	kMk9UqA==
X-Received: by 2002:a05:7300:6d03:b0:375:b560:a323 with SMTP id 5a478bee46e88-3856c0ce045mr54057709eec.1.1796194902896;
        Tue, 01 Dec 2026 23:01:42 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.01.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:01:42 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 03/10] riscv: sse: mask events during shutdown and kexec
Date: Wed,  2 Dec 2026 15:00:07 +0800
Message-ID: <20261202070003.42491-15-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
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

SSE delivery is independent of normal S-mode interrupts. Firmware may also
retain an event registration until Linux explicitly unregisters it. A hart
must therefore stop accepting SSE events before Linux stops servicing the
registered handler.

Mask SSE on the local hart before panic stop, CPU stop, restart, poweroff,
and crash shutdown paths. This prevents firmware from entering Linux-owned
handler state after the corresponding CPU or kernel context is no longer
valid.

A crash kernel cannot identify or take ownership of registrations
inherited from the crashed kernel. Reject a later normal kexec while such
SSE state may still exist, rather than transferring unknown firmware state
to another kernel.

The restriction is deliberately based on firmware SSE availability, not
CONFIG_RISCV_SBI_SSE or registrations made by the crash kernel. Disabling
SSE in the crash kernel does not establish that registrations left by the
crashed kernel are absent. Consequently, normal kexec from a crash kernel
is also rejected when firmware advertises SSE but no registrations were
actually left behind. This conservative restriction remains until a safe
way to establish or clear inherited firmware state is available.

Use a common shutdown helper for halt and poweroff, which already
perform the same operations in the same order.

Link: https://lore.kernel.org/r/as7-3PbWDxygadnJ@hu-himchau-blr.qualcomm.com/
Link: https://lore.kernel.org/r/0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.dev/
Reviewed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/kernel/machine_kexec.c | 11 +++++++++++
 arch/riscv/kernel/reset.c         | 27 ++++++++++++++++++++++-----
 arch/riscv/kernel/smp.c           | 17 +++++++++++++++++
 3 files changed, 50 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/kernel/machine_kexec.c b/arch/riscv/kernel/machine_kexec.c
index 738df176ff6f..24e7affae70b 100644
--- a/arch/riscv/kernel/machine_kexec.c
+++ b/arch/riscv/kernel/machine_kexec.c
@@ -14,10 +14,13 @@
 #include <asm/set_memory.h>	/* For set_memory_x() */
 #include <linux/compiler.h>	/* For unreachable() */
 #include <linux/cpu.h>		/* For cpu_down() */
+#include <linux/crash_dump.h>
 #include <linux/reboot.h>
 #include <linux/interrupt.h>
 #include <linux/irq.h>
 
+#include <asm/sse.h>
+
 /*
  * machine_kexec_prepare - Initialize kexec
  *
@@ -36,6 +39,13 @@ machine_kexec_prepare(struct kimage *image)
 	unsigned int control_code_buffer_sz = 0;
 	int i = 0;
 
+	/* A crash kernel cannot tear down registrations inherited from firmware. */
+	if (is_kdump_kernel() && image->type != KEXEC_TYPE_CRASH &&
+	    riscv_sse_available()) {
+		pr_err("Normal kexec from a crash kernel is unsupported with SSE\n");
+		return -EOPNOTSUPP;
+	}
+
 	/* Find the Flattened Device Tree and save its physical address */
 	for (i = 0; i < image->nr_segments; i++) {
 		if (image->segment[i].memsz <= sizeof(fdt))
@@ -127,6 +137,7 @@ void
 machine_crash_shutdown(struct pt_regs *regs)
 {
 	local_irq_disable();
+	riscv_sse_mask_current_hart();
 
 	/* shutdown non-crashing cpus */
 	crash_smp_send_stop();
diff --git a/arch/riscv/kernel/reset.c b/arch/riscv/kernel/reset.c
index 14eb08a6db85..55482404f6f7 100644
--- a/arch/riscv/kernel/reset.c
+++ b/arch/riscv/kernel/reset.c
@@ -6,9 +6,26 @@
 #include <linux/efi.h>
 #include <linux/reboot.h>
 #include <linux/pm.h>
+#include <linux/smp.h>
 
-static void __noreturn default_power_off(void)
+#include <asm/sse.h>
+
+#ifndef CONFIG_SMP
+void __noreturn panic_smp_self_stop(void)
+{
+	riscv_sse_mask_current_hart();
+	local_irq_disable();
+
+	for (;;)
+		cpu_relax();
+}
+#endif
+
+static void __noreturn riscv_shutdown(void)
 {
+	riscv_sse_mask_current_hart();
+	do_kernel_power_off();
+
 	while (1)
 		wait_for_interrupt();
 }
@@ -18,6 +35,8 @@ EXPORT_SYMBOL(pm_power_off);
 
 void machine_restart(char *cmd)
 {
+	riscv_sse_mask_current_hart();
+
 	/*
 	 * UpdateCapsule() depends on the system being reset via ResetSystem().
 	 */
@@ -30,12 +49,10 @@ void machine_restart(char *cmd)
 
 void machine_halt(void)
 {
-	do_kernel_power_off();
-	default_power_off();
+	riscv_shutdown();
 }
 
 void machine_power_off(void)
 {
-	do_kernel_power_off();
-	default_power_off();
+	riscv_shutdown();
 }
diff --git a/arch/riscv/kernel/smp.c b/arch/riscv/kernel/smp.c
index 07027cfeba4b..5b05243e1deb 100644
--- a/arch/riscv/kernel/smp.c
+++ b/arch/riscv/kernel/smp.c
@@ -22,10 +22,13 @@
 #include <linux/irq.h>
 #include <linux/irq_work.h>
 #include <linux/nmi.h>
+#include <linux/panic.h>
 
 #include <asm/tlbflush.h>
 #include <asm/cacheflush.h>
 #include <asm/cpu_ops.h>
+#include <asm/sbi.h>
+#include <asm/sse.h>
 
 static const char * const ipi_names[] = {
 	[IPI_RESCHEDULE]	= "Rescheduling interrupts",
@@ -66,8 +69,18 @@ int riscv_hartid_to_cpuid(unsigned long hartid)
 	return -ENOENT;
 }
 
+void __noreturn panic_smp_self_stop(void)
+{
+	riscv_sse_mask_current_hart();
+	local_irq_disable();
+
+	for (;;)
+		cpu_relax();
+}
+
 static void ipi_stop(void)
 {
+	riscv_sse_mask_current_hart();
 	set_cpu_online(smp_processor_id(), false);
 	while (1)
 		wait_for_interrupt();
@@ -78,6 +91,7 @@ static atomic_t waiting_for_crash_ipi = ATOMIC_INIT(0);
 
 static inline void ipi_cpu_crash_stop(unsigned int cpu, struct pt_regs *regs)
 {
+	riscv_sse_mask_current_hart();
 	crash_save_cpu(regs, cpu);
 
 	atomic_dec(&waiting_for_crash_ipi);
@@ -241,6 +255,8 @@ void smp_send_stop(void)
 {
 	unsigned long timeout;
 
+	riscv_sse_mask_current_hart();
+
 	if (num_online_cpus() > 1) {
 		cpumask_t mask;
 
@@ -288,6 +304,7 @@ void crash_smp_send_stop(void)
 		return;
 
 	cpus_stopped = 1;
+	riscv_sse_mask_current_hart();
 
 	/*
 	 * If this cpu is the only one alive at this point in time, online or
-- 
2.50.1 (Apple Git-155)

