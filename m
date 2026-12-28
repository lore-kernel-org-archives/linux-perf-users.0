Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437434;
	b=1mGY26WES5Wj7j6KtecpRcGVHoHulqXQ1/embAa9hlbbOGpKUzTz+2xUjpXt338nfYQk
	 xuBX2Ap+sVIL3TTueENOtQAa1xrk8Lib5JNyuCwMJrfn8GOmtKe50/KC/8P3hsgJjAAN3
	 /ytOYfhKR6ii7U7obS9Hk76+shVlAylXq7zPA6iku1lbMxC6ipdXxgbQOOPQUbgciSXAH
	 1GJbvxwIeHVgs4Xj/0vhikQSPdphMhfiME8dVdbPyo0uhVUOXXWdf+DxR84l2TZuy384C
	 jN+sKWHje03aasy3P8p2xY1lP+DOqSaTlqM7l6MjsuMaz156HG2Aygu/dZgt70ynpTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437434;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ekZYlU7MxufNPQRA0MWxLPmjxcHZOq0jDtWVs5xcORs=;
	b=SN1770WWXyPc3ytA4/V1sNipIX5MV4fkgPQtwD4MVn7m3GHB5qVTBKSS7ueEszUQ34qn
	 fQyiPvgT8r8DjLUbaBpmKCQWMgNRLHRdZ3IQGIRf4ssVTb84tv2NHDyufJxmFmeEY/SyE
	 sSUZAkNwKIJ7KMec9Rrxn5B7Fpwv1ROtTGlLJ7kjUlOVv63ud2eCMMTjxiwE1eLM5+C0i
	 SVxoHYEB+V0rCQCBLYjZp+3SXT4+wnSEtkH+40B4yKXlAq15kzI0Wax3YZS/wY3RjNkGB
	 ia1kIkjiy6gNtFgHvvaV6kbbTlzaldfn3mO0WVfsjqbnQAly8QIfu2/3RwI8G2X+6cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA69606A685
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 05:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA69606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f2384e6587so1790243b3a.1
        for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 21:57:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437433; x=1799042233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekZYlU7MxufNPQRA0MWxLPmjxcHZOq0jDtWVs5xcORs=;
        b=IAStzCRou9qwewsXBXeQUvAqWZf2lo2j9D//PMsc0YLsTcGvS0c3woDezTxLyVQK6l
         +W0jf2HsSloPNOKFsgAeurDVByAMo3K3ywU8GzIZ7Ny8ntTEfcgxZ/JoDdMvEjR2GcX7
         epmkMJmegTIu4xQmWT5PHQQ4zx28ZUXOe9jFsvY7ZzzVeaTuNucRX6TWeEebgf5OhtRd
         gpY7jiQerXWtyjEUg4s6fwghqx2fHCO6Tw/szLbGoFf33s6+82p+udkCm1pqe2K2+Yag
         /fas/UbhmhS304NOUEgbWkPfXVv75sxTQgPSOK7t9Kf4TfshUdsT0iSYWF2rtKr8PwfV
         GPsA==
X-Forwarded-Encrypted: i=1; AL+hErEVzbsNDdJ/ncF7GOj3sO5L4JTQLwOrns/eHFWuU2achsWOg6p58yp1tPETLmmI8uemgZQ5mHlhfSfwbjfzutch@vger.kernel.org
X-Gm-Message-State: AB4q+uFNRlnm2sPvb3OBpG0u06fk8EvB1aX/IZfKK6/VPMtmBmbFfMbI
	dhUySCdLMl6gFNmbO6xFZm8psIxp78z2VBiizeWi4IUJmT6UGZ6czTPm
X-Gm-Gg: AZFdTZfA9eyl1Lerb766t8KB7lvnmAWr/k7yCtjZ2Avyb3FtY1BljGOnnFq0Dtq5zuF
	/PpVnSm350PhogdEHfK6TAYClJSKp4UGmK2CWMdlZTm4kxNwsHX1b+Izi0NGbIKyai4MG5TPBt8
	6+8rGW1foU8yj9caZjIbli/0tjIC1t0HKPXihzFPR4Fb9uJPf1eQ5iz52N5RTr0xMNcL5aHNtLM
	f9GxJfWSV+Miajzutvmqfq/9Bo2x20cs2BLtrUDBuDGicfO/xP89RJ8+JAnWx73Wcri/ZMjKEKU
	o7kXeIxwLysl7/cMNci5VLvyp4XnAXh2s0G+G5NWLmPwzw1XoMERxVeDb7Lmqkvw9JzYvHm9XcK
	3m4dB9Kd1DL+RGMvph4pKSxoPSdjAqUlM2l//KhCha7+Pk1hCGoF9CCOhuVdlalE8po0wYIMAVN
	gITgo5g4PlTHFLuFvjYecVtuSilEF1qdeoPrFhmOXpLlDkO8A6857sHRSz18i2QFZQ+ZlpCgr+j
	xCdBm3Bia7KfgAltcp2DSi8ubnmYHhIgPatXtEjZ5VSiqUEX1pHwnQNuczf+2OYZrywzq/z1DLD
	7DWKScP9/1/uoXh/rwhG2aMg4pEXBhWV38mdW3caU4OGrGwV3nXgzeka6uyZd7W8P5X0kdDIRPl
	P4kHJCS1Avu0Y2yJ0y1YeFw==
X-Received: by 2002:a17:90b:3f87:b0:3b9:58e1:d521 with SMTP id 98e67ed59e1d1-3bbbb45558bmr15350352a91.32.1798437433073;
        Sun, 27 Dec 2026 21:57:13 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:12 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
Date: Mon, 28 Dec 2026 13:56:41 +0800
Message-Id: <20261228055646.13626-3-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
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

On arm64 virtualized guests, arch/arm64 falls back to
asm-generic/kvm_para.h where kvm_check_and_clear_guest_paused() always
returns false. When a VM or vCPU is paused by the host (e.g., hypervisor
overcommit, live migration, or QMP stop/SIGSTOP), guest stall detectors
that consult kvm_check_and_clear_guest_paused() can emit false-positive
softlockup, RCU CPU stall, or workqueue stall warnings upon resume
(Scenario S2).

Provide an arm64-specific asm/kvm_para.h and implement
kvm_check_and_clear_guest_paused() in arch/arm64/kernel/paravirt.c
using the standard SMCCC PV_TIME_ST stolen-time clock. Track per-CPU
stolen-time deltas under local_irq_save() with guest-execution decay
against a threshold of max(2 * watchdog_thresh / 5, 1s) (matching one
watchdog sample_period so split checks across softlockup, workqueue, and
RCU stall callers neither lose heavy steal bursts nor accumulate low
trickle steal indefinitely). When a pause is detected, reset the
softlockup, workqueue, clocksource, RCU CPU stall, hung-task, and local
NMI touch state. (Asymmetric single-vCPU pauses still checked remotely
by an unpaused buddy CPU or PMU cycle counter remain governed by their
respective detector paths.) On bare metal or without PV_TIME_ST,
static_branch_unlikely() short-circuits with zero hot-path overhead.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 arch/arm64/include/asm/kvm_para.h |  32 +++++++++
 arch/arm64/include/asm/paravirt.h |   7 ++
 arch/arm64/kernel/paravirt.c      | 110 ++++++++++++++++++++++++++++++
 3 files changed, 149 insertions(+)
 create mode 100644 arch/arm64/include/asm/kvm_para.h

diff --git a/arch/arm64/include/asm/kvm_para.h b/arch/arm64/include/asm/kvm_para.h
new file mode 100644
index 000000000000..68c6c2ec341a
--- /dev/null
+++ b/arch/arm64/include/asm/kvm_para.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_ARM64_KVM_PARA_H
+#define _ASM_ARM64_KVM_PARA_H
+#define _ASM_GENERIC_KVM_PARA_H
+
+#include <uapi/asm-generic/kvm_para.h>
+
+#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
+bool kvm_check_and_clear_guest_paused(void);
+#else
+static inline bool kvm_check_and_clear_guest_paused(void)
+{
+	return false;
+}
+#endif
+
+static inline unsigned int kvm_arch_para_features(void)
+{
+	return 0;
+}
+
+static inline unsigned int kvm_arch_para_hints(void)
+{
+	return 0;
+}
+
+static inline bool kvm_para_available(void)
+{
+	return false;
+}
+
+#endif /* _ASM_ARM64_KVM_PARA_H */
diff --git a/arch/arm64/include/asm/paravirt.h b/arch/arm64/include/asm/paravirt.h
index cb037e742372..331dc61f8214 100644
--- a/arch/arm64/include/asm/paravirt.h
+++ b/arch/arm64/include/asm/paravirt.h
@@ -6,6 +6,13 @@
 
 int __init pv_time_init(void);
 
+#if IS_ENABLED(CONFIG_KUNIT) && defined(CONFIG_PARAVIRT_TIME_ACCOUNTING)
+u64 arm64_pv_steal_thresh_ns(unsigned int thresh_sec);
+bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
+				u64 *last_steal, u64 *last_mono,
+				u64 *accum_ns, bool *inited, u64 thresh_ns);
+#endif
+
 #else
 
 #define pv_time_init() do {} while (0)
diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
index ef77fcab7f61..7fec876b9c37 100644
--- a/arch/arm64/kernel/paravirt.c
+++ b/arch/arm64/kernel/paravirt.c
@@ -9,10 +9,17 @@
 #define pr_fmt(fmt) "arm-pv: " fmt
 
 #include <linux/arm-smccc.h>
+#include <linux/clocksource.h>
 #include <linux/cpuhotplug.h>
+#include <linux/cpumask.h>
+#include <linux/irqflags.h>
+#include <linux/ktime.h>
+#include <linux/rcupdate.h>
 #include <linux/export.h>
 #include <linux/io.h>
 #include <linux/jump_label.h>
+#include <linux/kvm_para.h>
+#include <linux/nmi.h>
 #include <linux/printk.h>
 #include <linux/psci.h>
 #include <linux/reboot.h>
@@ -20,6 +27,8 @@
 #include <linux/types.h>
 #include <linux/static_call.h>
 #include <linux/sched/cputime.h>
+#include <linux/workqueue.h>
+#include <kunit/visibility.h>
 
 #include <asm/paravirt.h>
 #include <asm/pvclock-abi.h>
@@ -30,6 +39,12 @@ struct pv_time_stolen_time_region {
 };
 
 static DEFINE_PER_CPU(struct pv_time_stolen_time_region, stolen_time_region);
+#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
+static DEFINE_PER_CPU(u64, pv_last_steal_ns);
+static DEFINE_PER_CPU(u64, pv_last_mono_ns);
+static DEFINE_PER_CPU(u64, pv_pause_accum_ns);
+static DEFINE_PER_CPU(bool, pv_steal_inited);
+#endif
 
 static bool steal_acc __initdata = true;
 static int __init parse_no_stealacc(char *arg)
@@ -78,6 +93,10 @@ static int stolen_time_cpu_down_prepare(unsigned int cpu)
 	kaddr = rcu_replace_pointer(reg->kaddr, NULL, true);
 	synchronize_rcu();
 	memunmap(kaddr);
+#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
+	this_cpu_write(pv_pause_accum_ns, 0);
+	this_cpu_write(pv_steal_inited, false);
+#endif
 
 	return 0;
 }
@@ -165,3 +184,94 @@ int __init pv_time_init(void)
 
 	return 0;
 }
+
+#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
+VISIBLE_IF_KUNIT u64 arm64_pv_steal_thresh_ns(unsigned int thresh_sec)
+{
+	/*
+	 * Match one watchdog sample_period (2 * watchdog_thresh / 5, 4s at
+	 * default 10s) with a 1s floor so any host pause lasting at least
+	 * one watchdog hrtimer period is caught within a single interval.
+	 */
+	return max_t(u64, (u64)thresh_sec * NSEC_PER_SEC * 2 / 5, NSEC_PER_SEC);
+}
+EXPORT_SYMBOL_IF_KUNIT(arm64_pv_steal_thresh_ns);
+
+VISIBLE_IF_KUNIT bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
+						 u64 *last_steal,
+						 u64 *last_mono,
+						 u64 *accum_ns,
+						 bool *inited, u64 thresh_ns)
+{
+	u64 dt_steal, dt_mono, dt_run, accum;
+
+	if (!*inited || now_steal < *last_steal || now_mono < *last_mono) {
+		*last_steal = now_steal;
+		*last_mono = now_mono;
+		*accum_ns = 0;
+		*inited = true;
+		return false;
+	}
+
+	dt_steal = now_steal - *last_steal;
+	dt_mono = now_mono - *last_mono;
+	dt_run = (dt_mono > dt_steal) ? (dt_mono - dt_steal) : 0;
+	*last_steal = now_steal;
+	*last_mono = now_mono;
+
+	accum = (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
+	accum += dt_steal;
+	if (accum >= thresh_ns) {
+		*accum_ns = 0;
+		return true;
+	}
+
+	*accum_ns = accum;
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(arm64_pv_steal_check_pause);
+
+bool kvm_check_and_clear_guest_paused(void)
+{
+	u64 now_steal, now_mono, thresh_ns;
+	unsigned int thresh_sec = 10;
+	unsigned long flags;
+	bool paused;
+	int cpu;
+
+	if (!static_branch_unlikely(&paravirt_steal_enabled))
+		return false;
+
+#ifdef CONFIG_LOCKUP_DETECTOR
+	thresh_sec = READ_ONCE(watchdog_thresh);
+#endif
+	thresh_ns = arm64_pv_steal_thresh_ns(thresh_sec);
+
+	local_irq_save(flags);
+	cpu = smp_processor_id();
+	now_mono = ktime_get_mono_fast_ns();
+	now_steal = para_steal_clock(cpu);
+	paused = arm64_pv_steal_check_pause(now_steal, now_mono,
+					    this_cpu_ptr(&pv_last_steal_ns),
+					    this_cpu_ptr(&pv_last_mono_ns),
+					    this_cpu_ptr(&pv_pause_accum_ns),
+					    this_cpu_ptr(&pv_steal_inited),
+					    thresh_ns);
+	if (paused) {
+		int c;
+
+		touch_softlockup_watchdog_sync();
+		touch_all_softlockup_watchdogs();
+		for_each_online_cpu(c)
+			wq_watchdog_touch(c);
+		clocksource_touch_watchdog();
+		rcu_cpu_stall_reset();
+		reset_hung_task_detector();
+		touch_nmi_watchdog();
+	}
+	local_irq_restore(flags);
+
+	return paused;
+}
+EXPORT_SYMBOL_GPL(kvm_check_and_clear_guest_paused);
+#endif /* CONFIG_PARAVIRT_TIME_ACCOUNTING */
-- 
2.32.0

