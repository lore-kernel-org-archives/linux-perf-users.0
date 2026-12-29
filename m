Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526199;
	b=bbyi75BOSpGGz26LVbJnE7eK6G0UHKrlrKFLzkhTld32SmgZMVsbbG2r+ByP/CFRwpcK
	 2V8u+0BJMA2peI6VCSRVP1vmpMt43pIxk31rFZcUkCDr3mEYHMWxDCIdqjxZB3bPVfInv
	 ztT9RqL6cl5H4/Q16kLRDTDxt0D9qPMpAj0w1ycMM4FV24hKrADw+Gr0g5Zr6eUm1uGkQ
	 AEyhpmNltRmTw8cWD+W4oIwwNe3t3BVW9/YoPWolWaBF7GRQu5M7ekD7Xqf8PJfsouzmq
	 /5iX20oh7Uw2GCBOyZaJM2d5+8BS1dFKLkwqbvoOewDJBgkJX/eDAiIfMfvQopLOKNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526199;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zxMcJSYErSahq7WkGKu7v/YarRLm2hSyqJYm77+N4FM=;
	b=aOe7uraJLAOFeUu40zK3WbvyL2ojbKMRpb4KqSZLpTxkNiM5r2PbXajN0SAuNXU+es2G
	 AddGV1l6QqXp2QEv/hfQwakjWw9TSm5JriOYGo/ULKz9aXpmZqkhickelDhf/EscPxKEo
	 xkL0V65N9UmO+EuLYvhQw2Zt3oeT1EzD76o3ZCWWglxu+RoRZyr83YlIZKlbMcVeHVtys
	 ltbuZ7rppcIqVkAtyjum4D8K33k/WMmG543vs+nVm39psbKqmJ66YAElWNQI3rN8GbXeW
	 UruGC/Ubz3qzhp1pLOXs9AjQ208iNL+9m5pvrAzwXGyhWmMYnX/e0F7gMNnvCCCVJcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D02606A686
	for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 06:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D02606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1ded16011so3121530a12.1
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 22:36:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526198; x=1799130998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxMcJSYErSahq7WkGKu7v/YarRLm2hSyqJYm77+N4FM=;
        b=qkDa8yvyIbMWp4x6d15Dr+Jz78pQrNFckHLeb0J9qOqHuQutjBlmKulak+dP9Z/Ifr
         X4CD+1/vCtxjKrW0PTHvXbVu5Op1g+1zSSuR6ldkB+BdhRvoSxTpwMEOCeYlJC0r2Ohg
         11aI8ENFmlgSU63UjFtLmj+XOmdTBCGESql4dw2D/FNdyD58KilBw/eCWQQAWAgc30gY
         m4P4lG9k7WorFq0zgrSJ/gx05LRopHpvv42yqDibbJhQJ6g7n+vqw8VusxYIHnBCVr0h
         8w61+5oJxUk2sVtMnBLuWFaLBq21tyzZXYIONj7T8pbdrqhK+zv7/hn5iuoDywbtsRSs
         WLeQ==
X-Forwarded-Encrypted: i=1; AL+hErHeflKoYbo6vFWn7TMYa8lFj+FsTsDvB4leZ/ccwufP1ew8Rp4yB9F4XnYE4wr0izaVeV/TrjUiWjFeHOvRmJot@vger.kernel.org
X-Gm-Message-State: AB4q+uEXDpEYzGVNZu4yvSR84daNte1A3Pw3jsuir7Yd3/sdk03tmfAy
	pI7ur6lmCtXdYM09vdyCNsFblVOWKDZZPzJC60uO1L36OVwD3oC3NgGr
X-Gm-Gg: AZFdTZdhMK16NYV7CDPYGthIza3uvUQzWcaA3mjwMD5w4RLnfLGRsaNiFnKMcLJwMsG
	FoXOnuB43d+CXJ4QLeGOl3XUcWQsGwSCBwBDyCHhZrsP9jW/jFnOxWs+a36eU+lK6GbSDsIYbJG
	lmIOaHBhOZBvGMSlMGgi87syDF+gY71VMzkvn0c9ypn8mr/WxoVirBMvmizzlTAFUob1QtB2EaG
	8NJM9UvattvLonle5AD0NPchA4Mj0pOZbrp8YjtiGgIH3R/xldvu5igsakMY8v+wwTDsvnftIaB
	hyITy7zqelfZYSHjoMKAVS73HIPjZzq5PFTLROvOwZUP3scm97PWvuW5WmtcPl+w63wN2W1AKRS
	S/490iF7PuNTDgIBINW2VN9iat/LgloONLugfuK/Zigu78NZs2K7ARFr9PZXA8XvmyDDvRPqqq2
	+7dZYqXGXG4qh8op3L41LkmeTte5SEGZbrCWhWfjlTNHjEcywc8OYdN69eOxukzOgPw3E+ehBwY
	4QVL4pCL3CqSMAWPMrLEjGh7V7s1/eIisTOqcGFWuReGIDVpSGlk7L+41xGjpaT4ht7CyI6wplF
	7zak6xganEuMWBtfvNZJkSKJ4Ho097fl7gtEKICvjk/oJr6INHq2pZbU0D0x5KFxKlIsQTcTmY7
	K
X-Received: by 2002:a17:90b:3844:b0:3bc:ce5b:1f0c with SMTP id 98e67ed59e1d1-3bcce5b20b9mr5008a91.17.1798526197936;
        Mon, 28 Dec 2026 22:36:37 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm22178098b3a.21.2026.12.28.22.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:36:37 -0800 (PST)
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
Subject: [PATCH v4 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
Date: Tue, 29 Dec 2026 14:36:02 +0800
Message-Id: <20261229063607.31193-3-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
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
returns false. When a vCPU experiences severe host CPU starvation or
preemption steal bursts, guest stall detectors that consult
kvm_check_and_clear_guest_paused() can emit false-positive softlockup,
RCU CPU stall, or workqueue stall warnings upon resume.

Provide a standalone arch/arm64/include/uapi/asm/kvm_para.h and
arch/arm64/include/asm/kvm_para.h, and implement
kvm_check_and_clear_guest_paused() in arch/arm64/kernel/paravirt.c
under CONFIG_PARAVIRT when SMCCC PV_TIME_ST is active (pv_time_active).
Initialize per-CPU stolen-time baselines before publishing reg->kaddr
under local_irq_save() during CPU online (and clear reg->kaddr before
resetting state on teardown) so hotplug IRQs cannot poison the
baseline, and periodically refresh baselines at most once per second
during normal execution from para_steal_clock() so unpolled/nohz_full
CPUs do not accumulate stale steal time. Cap the pause threshold
against both watchdog and RCU CPU stall timeouts, detect pause bursts
when a single interval loses at least thresh_ns of steal time with less
than 1.5x thresh_ns of run time (or consecutive intervals sustain >75%
steal up to thresh_ns) while rejecting sustained moderate overcommit.
Because ARM64 KVM updates PV_TIME_ST stolen_time on vCPU guest entry
(KVM_REQ_RECORD_STEAL), matching x86 PVCLOCK_GUEST_STOPPED per-vCPU
semantics, touch local watchdog state (softlockup, workqueue, and NMI
watchdogs), call rcu_cpu_stall_reset(), and return true when the local
vCPU observes a host pause burst. On bare metal or hypervisors without
PV_TIME_ST, static_branch_unlikely(&paravirt_steal_enabled) and
pv_time_active short-circuit with zero hot-path overhead.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 arch/arm64/include/asm/kvm_para.h      |  32 +++
 arch/arm64/include/asm/paravirt.h      |   9 +
 arch/arm64/include/uapi/asm/Kbuild     |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h |  11 +
 arch/arm64/kernel/paravirt.c           | 287 ++++++++++++++++++++++++-
 5 files changed, 329 insertions(+), 12 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h

diff --git a/arch/arm64/include/asm/kvm_para.h b/arch/arm64/include/asm/kvm_para.h
new file mode 100644
index 000000000000..deeba755d013
--- /dev/null
+++ b/arch/arm64/include/asm/kvm_para.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_ARM64_KVM_PARA_H
+#define _ASM_ARM64_KVM_PARA_H
+
+#include <linux/types.h>
+#include <uapi/asm/kvm_para.h>
+
+#ifdef CONFIG_PARAVIRT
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
index cb037e742372..ea2b44ce5a0b 100644
--- a/arch/arm64/include/asm/paravirt.h
+++ b/arch/arm64/include/asm/paravirt.h
@@ -4,8 +4,17 @@
 
 #ifdef CONFIG_PARAVIRT
 
+#include <linux/types.h>
+
 int __init pv_time_init(void);
 
+#if IS_ENABLED(CONFIG_KUNIT)
+u64 arm64_pv_steal_thresh_ns(unsigned int thresh_sec);
+bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
+				u64 *last_steal, u64 *last_mono,
+				u64 *accum_ns, bool *inited, u64 thresh_ns);
+#endif
+
 #else
 
 #define pv_time_init() do {} while (0)
diff --git a/arch/arm64/include/uapi/asm/Kbuild b/arch/arm64/include/uapi/asm/Kbuild
index c6d141d7b7d7..517761419999 100644
--- a/arch/arm64/include/uapi/asm/Kbuild
+++ b/arch/arm64/include/uapi/asm/Kbuild
@@ -1,4 +1,2 @@
 # SPDX-License-Identifier: GPL-2.0
 syscall-y += unistd_64.h
-
-generic-y += kvm_para.h
diff --git a/arch/arm64/include/uapi/asm/kvm_para.h b/arch/arm64/include/uapi/asm/kvm_para.h
new file mode 100644
index 000000000000..e6007867d3dc
--- /dev/null
+++ b/arch/arm64/include/uapi/asm/kvm_para.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+#ifndef _UAPI__ARM64_KVM_PARA_H
+#define _UAPI__ARM64_KVM_PARA_H
+
+/*
+ * arm64 currently defines no paravirtualization UAPI constants; keep this
+ * standalone header so <uapi/asm/kvm_para.h> never collides with the kernel
+ * private <asm-generic/kvm_para.h> under LINUXINCLUDE.
+ */
+
+#endif /* _UAPI__ARM64_KVM_PARA_H */
diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
index ef77fcab7f61..e65aa67afe9b 100644
--- a/arch/arm64/kernel/paravirt.c
+++ b/arch/arm64/kernel/paravirt.c
@@ -10,16 +10,27 @@
 
 #include <linux/arm-smccc.h>
 #include <linux/cpuhotplug.h>
+#include <linux/cpumask.h>
+#include <linux/irqflags.h>
+#include <linux/jiffies.h>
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
+#include <linux/sched.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/types.h>
 #include <linux/static_call.h>
 #include <linux/sched/cputime.h>
+#include <linux/workqueue.h>
+#include <kunit/visibility.h>
 
 #include <asm/paravirt.h>
 #include <asm/pvclock-abi.h>
@@ -29,7 +40,22 @@ struct pv_time_stolen_time_region {
 	struct pvclock_vcpu_stolen_time __rcu *kaddr;
 };
 
+struct pv_steal_state {
+	raw_spinlock_t lock;
+	u64 last_steal_ns;
+	u64 last_mono_ns;
+	u64 pause_accum_ns;
+	unsigned long last_refresh_jiffies;
+	bool inited;
+};
+
 static DEFINE_PER_CPU(struct pv_time_stolen_time_region, stolen_time_region);
+static DEFINE_PER_CPU(struct pv_steal_state, pv_steal_state);
+static bool pv_time_active __ro_after_init;
+
+#ifdef CONFIG_RCU_STALL_COMMON
+extern int rcu_cpu_stall_timeout;
+#endif
 
 static bool steal_acc __initdata = true;
 static int __init parse_no_stealacc(char *arg)
@@ -41,7 +67,7 @@ static int __init parse_no_stealacc(char *arg)
 early_param("no-steal-acc", parse_no_stealacc);
 
 /* return stolen time in ns by asking the hypervisor */
-static u64 para_steal_clock(int cpu)
+static u64 __para_steal_clock(int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
@@ -66,18 +92,137 @@ static u64 para_steal_clock(int cpu)
 	return ret;
 }
 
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
+static u64 pv_steal_current_thresh_ns(void)
+{
+	unsigned int thresh_sec = 10;
+	u64 thresh_ns;
+
+#ifdef CONFIG_LOCKUP_DETECTOR
+	{
+		int wthresh = READ_ONCE(watchdog_thresh);
+
+		if (wthresh > 0)
+			thresh_sec = wthresh;
+	}
+#endif
+	thresh_ns = arm64_pv_steal_thresh_ns(thresh_sec);
+#ifdef CONFIG_RCU_STALL_COMMON
+	{
+		int rcu_thresh = clamp(READ_ONCE(rcu_cpu_stall_timeout), 3, 300);
+
+		/*
+		 * Cap thresh_ns below rcu_cpu_stall_timeout so a large
+		 * watchdog_thresh or lowered rcu_cpu_stall_timeout cannot
+		 * cause check_cpu_stall() to miss a full host freeze.
+		 */
+		thresh_ns = min_t(u64, thresh_ns,
+				  max_t(u64, (u64)rcu_thresh * NSEC_PER_SEC / 2,
+					NSEC_PER_SEC));
+	}
+#endif
+	return thresh_ns;
+}
+
+static void pv_steal_maybe_refresh_baseline(int cpu, u64 now_steal)
+{
+	struct pv_steal_state *st;
+	unsigned long flags, now_jiffies = jiffies;
+	u64 now_mono, dt_mono, dt_steal, thresh_ns;
+
+	if (cpu != raw_smp_processor_id())
+		return;
+
+	st = this_cpu_ptr(&pv_steal_state);
+	if (time_before(now_jiffies, READ_ONCE(st->last_refresh_jiffies) + HZ))
+		return;
+
+	if (!raw_spin_trylock_irqsave(&st->lock, flags))
+		return;
+
+	if (!st->inited)
+		goto unlock;
+
+	WRITE_ONCE(st->last_refresh_jiffies, now_jiffies);
+
+	now_mono = ktime_get_mono_fast_ns();
+	if (now_mono < st->last_mono_ns) {
+		st->last_steal_ns = now_steal;
+		st->last_mono_ns = now_mono;
+		st->pause_accum_ns = 0;
+		goto unlock;
+	}
+
+	dt_mono = now_mono - st->last_mono_ns;
+	if (dt_mono < NSEC_PER_SEC)
+		goto unlock;
+
+	if (now_steal < st->last_steal_ns) {
+		/* Steal counter rolled back (e.g. live migration) */
+		st->last_steal_ns = now_steal;
+		st->last_mono_ns = now_mono;
+		st->pause_accum_ns = 0;
+		goto unlock;
+	}
+
+	dt_steal = now_steal - st->last_steal_ns;
+	thresh_ns = pv_steal_current_thresh_ns();
+	/*
+	 * Advance the baseline at most once per second during normal
+	 * execution (<=25% steal and either <500ms stolen or dt_run has
+	 * already exceeded the burst window) so unpolled/nohz_full CPUs
+	 * never latch a stale baseline after a benign preemption while
+	 * still leaving a live pause burst intact.
+	 */
+	if (dt_steal <= (dt_mono >> 2) &&
+	    (dt_steal < (NSEC_PER_SEC >> 1) ||
+	     (dt_mono - dt_steal) >= thresh_ns + (thresh_ns >> 1))) {
+		st->last_steal_ns = now_steal;
+		st->last_mono_ns = now_mono;
+		st->pause_accum_ns = 0;
+	}
+
+unlock:
+	raw_spin_unlock_irqrestore(&st->lock, flags);
+}
+
+static u64 para_steal_clock(int cpu)
+{
+	u64 ret = __para_steal_clock(cpu);
+
+	pv_steal_maybe_refresh_baseline(cpu, ret);
+	return ret;
+}
+
 static int stolen_time_cpu_down_prepare(unsigned int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
+	struct pv_steal_state *st;
+	unsigned long flags;
 
 	reg = this_cpu_ptr(&stolen_time_region);
-	if (!reg->kaddr)
-		return 0;
+	if (reg->kaddr) {
+		kaddr = rcu_replace_pointer(reg->kaddr, NULL, true);
+		synchronize_rcu();
+		memunmap(kaddr);
+	}
 
-	kaddr = rcu_replace_pointer(reg->kaddr, NULL, true);
-	synchronize_rcu();
-	memunmap(kaddr);
+	st = this_cpu_ptr(&pv_steal_state);
+	raw_spin_lock_irqsave(&st->lock, flags);
+	st->pause_accum_ns = 0;
+	st->inited = false;
+	raw_spin_unlock_irqrestore(&st->lock, flags);
 
 	return 0;
 }
@@ -86,7 +231,9 @@ static int stolen_time_cpu_online(unsigned int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
+	struct pv_steal_state *st;
 	struct arm_smccc_res res;
+	unsigned long flags;
 
 	reg = this_cpu_ptr(&stolen_time_region);
 
@@ -99,9 +246,7 @@ static int stolen_time_cpu_online(unsigned int cpu)
 			      sizeof(struct pvclock_vcpu_stolen_time),
 			      MEMREMAP_WB);
 
-	rcu_assign_pointer(reg->kaddr, kaddr);
-
-	if (!reg->kaddr) {
+	if (!kaddr) {
 		pr_warn("Failed to map stolen time data structure\n");
 		return -ENOMEM;
 	}
@@ -109,15 +254,34 @@ static int stolen_time_cpu_online(unsigned int cpu)
 	if (le32_to_cpu(kaddr->revision) != 0 ||
 	    le32_to_cpu(kaddr->attributes) != 0) {
 		pr_warn_once("Unexpected revision or attributes in stolen time data\n");
+		memunmap(kaddr);
 		return -ENXIO;
 	}
 
+	/*
+	 * Initialize per-CPU pause tracking before publishing reg->kaddr
+	 * with IRQs disabled so a hardirq cannot observe lifetime stolen_time
+	 * against a stale zero baseline.
+	 */
+	st = this_cpu_ptr(&pv_steal_state);
+	raw_spin_lock_irqsave(&st->lock, flags);
+	st->last_steal_ns = le64_to_cpu(READ_ONCE(kaddr->stolen_time));
+	st->last_mono_ns = ktime_get_mono_fast_ns();
+	st->pause_accum_ns = 0;
+	st->last_refresh_jiffies = jiffies;
+	st->inited = true;
+	rcu_assign_pointer(reg->kaddr, kaddr);
+	raw_spin_unlock_irqrestore(&st->lock, flags);
+
 	return 0;
 }
 
 static int __init pv_time_init_stolen_time(void)
 {
-	int ret;
+	int cpu, ret;
+
+	for_each_possible_cpu(cpu)
+		raw_spin_lock_init(&per_cpu(pv_steal_state, cpu).lock);
 
 	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
 				"hypervisor/arm/pvtime:online",
@@ -155,6 +319,7 @@ int __init pv_time_init(void)
 	if (ret)
 		return ret;
 
+	pv_time_active = true;
 	static_call_update(pv_steal_clock, para_steal_clock);
 
 	static_branch_inc(&paravirt_steal_enabled);
@@ -165,3 +330,105 @@ int __init pv_time_init(void)
 
 	return 0;
 }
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
+	/*
+	 * Detect a host pause burst either when a single interval loses at
+	 * least thresh_ns of steal time while getting less than 1.5 * thresh_ns
+	 * of actual run time (giving 50% hrtimer jitter headroom above one
+	 * watchdog sample_period), or when consecutive intervals sustain >75%
+	 * steal and accumulate to thresh_ns (decayed by dt_run). Sustained
+	 * moderate host overcommit (~50%) fails both checks and cannot mask
+	 * genuine stalls.
+	 */
+	if (dt_steal >= thresh_ns && dt_run < thresh_ns + (thresh_ns >> 1)) {
+		*accum_ns = 0;
+		return true;
+	}
+
+	if (dt_steal > dt_mono - dt_mono / 4) {
+		accum = (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
+		accum += dt_steal;
+	} else {
+		accum = (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
+	}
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
+	struct pv_steal_state *st;
+	u64 now_steal, now_mono, thresh_ns;
+	unsigned long flags;
+	bool local_paused;
+	int cpu;
+
+	if (!static_branch_unlikely(&paravirt_steal_enabled) || !pv_time_active)
+		return false;
+
+	thresh_ns = pv_steal_current_thresh_ns();
+
+	local_irq_save(flags);
+	cpu = smp_processor_id();
+	if (!rcu_access_pointer(this_cpu_ptr(&stolen_time_region)->kaddr)) {
+		local_irq_restore(flags);
+		return false;
+	}
+
+	now_mono = ktime_get_mono_fast_ns();
+	now_steal = __para_steal_clock(cpu);
+	st = this_cpu_ptr(&pv_steal_state);
+
+	raw_spin_lock(&st->lock);
+	local_paused = arm64_pv_steal_check_pause(now_steal, now_mono,
+						  &st->last_steal_ns,
+						  &st->last_mono_ns,
+						  &st->pause_accum_ns,
+						  &st->inited, thresh_ns);
+	WRITE_ONCE(st->last_refresh_jiffies, jiffies);
+	raw_spin_unlock(&st->lock);
+
+	/*
+	 * ARM64 KVM updates PV_TIME_ST stolen_time only on vCPU guest entry
+	 * (KVM_REQ_RECORD_STEAL), matching x86 PVCLOCK_GUEST_STOPPED per-vCPU
+	 * semantics. When the local vCPU observes a host pause burst, touch
+	 * its local watchdogs and reset the RCU stall timer.
+	 */
+	if (local_paused) {
+		touch_softlockup_watchdog_sync();
+		wq_watchdog_touch(cpu);
+		touch_nmi_watchdog();
+		rcu_cpu_stall_reset();
+	}
+	local_irq_restore(flags);
+
+	return local_paused;
+}
-- 
2.32.0

