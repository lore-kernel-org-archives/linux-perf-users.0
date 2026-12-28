Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498547;
	b=CwurNyaNRzk+WEBb1t/DEws6ZUl/CnQXTFl/JQHJFp2jbbYCI+wZi4suSLQkzAdExkBw
	 OwTJXZhgfLICMRZMDJd6rukRqC5MF8kLJ9fHLEwjBl9gajEw0a7GbC4oPRCKkvD0PjMBM
	 ABlbYuSLpgzCMDN9lzhtBbYxwHVJwFjxaM2JqsrujmDTuhoZ28zia+Q1X9wACOIHb6MwJ
	 KK3kuF7PIBjyZM49RV/oW9cj3JSLUU+Mz0bPQtwgRJ6vZdRSw0Kz665g6HI2BTZ4aRlm6
	 TnmlrGEvRQO1Q5M6rwSiE3uJr/SYsKjxYAR5r2PIpuixUfiwvywX3BWEHMhpqybU9OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498547;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cymf14knGa+tA5Je3LLPnhf9C+0BRU+1pnVfPh0/Zbk=;
	b=UlaoQO78j7xVJKHcr5I1Fie039nPx+Aix2vAkwWFYkzNJ5DGRERqqpobXVFtB5oEuD9q
	 vqbMS2UYZBG5duWp44KivKkkfvOlFtV5bBziDuT0IgD+rsB+tZTDCB3iBNEG/D3poP9Jf
	 6/kSjCT6IUnNDY0cNh3P2JDS+jI9Hp+40RbsPI+y+Mt3Sln9ucj0uvVrNW016FNmO4yx1
	 J76N1lGfyWxR7lz3+U/s1crk1Wfb/BtT55rrKUjotaXjQgcjTPM8cLCKoBKktJCgdQois
	 wLVgRc1cGlL0CXM8Vk7fkA27t3IkNbY2GHVUFKQCjJ7jjnFVf6bj4BOsa+fU7PdNn9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A69606A682
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 22:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A69606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7a7d28898so33181775ad.0
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 14:55:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498546; x=1799103346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cymf14knGa+tA5Je3LLPnhf9C+0BRU+1pnVfPh0/Zbk=;
        b=HEo1nq9PEjBZwYeih+KjZazIzvDUBfUbQ8Pcccqut8HyTJ9XHKbcJIWC3nn6JvHOet
         XbSdVw3wMtN5dHt0Tgs76W/RZvOtLhsD2c+wHR7SJpAGvnQL7FHA2ScGgP/nqMsZVTYO
         5GVfF6ZqzSAifhT3K0y936olmWSmWXTLuI3+zmdsNI5BdPBVAvJB9WwMbD08IKu0jn/y
         j8dpOEt/YKDVjmPiaYV6Vu2vhNNghcDqNQ8jhxpt2PM5WQmohUn8RcDQEdgQ3MkC3n4n
         R1gBaksInfsX1zId5zQnGDxVTkTCTUttodiQPtUS8kadyYk6CZfiXICdULdqx/c1gbED
         O9wg==
X-Forwarded-Encrypted: i=1; AL+hErECgDssO13mgClvrgvXrxc+7uqQrlA6WOo5uRd5GOP9PprsqcR+vHkr5NyMPfKvQs7eqibGJBCPQgkpVX006U6G@vger.kernel.org
X-Gm-Message-State: AB4q+uGxB0Qu8+YBUqFffZFB80uTvY/k1A2j4LnkqLUu1f/k5EWVqRmJ
	Z/V2pW1en5F/Q+wQ6exW8OzbohBUylzxwNnawPVjub5RByKdYD2ZeLux
X-Gm-Gg: AZFdTZcDctceN7nT2IYIAUF/gFz5N3O4wit3seH7JIyak6EKeoqBqaEzUNntq+TKUm9
	Ici8qRBU4zQCJZe/NXPip90RcyQYR3RHgbBGczvBoCBFErBuntMqPXwd9feSLpKSKg5UC8b8i9I
	hsrFxpxpFoRYUwwPXF7faYR24jj/w4hY/2zEzGdGVApkr6BoOTSiI79llSaEXLGkhrTBb0layxY
	AFKtF/z89wVj+KQEXXpYSrgdMsaX7kq9hkFk0hg8+6Kh4TZnSurKOA0poegqf0ntNupOnkufNSi
	uirfDmD1UO2WogOFaDpafvm/BGZOf0elmQSA0SNWA7Jm4fy7S97gYY3rcalB+J58NUMwMw+mdG9
	rgQjnt5exGL1HRIejsDIDNk7qIHns0o+Wv88KNEZLd03PiiLJXYZIrYxv5RyTzGYCrfvt4pmWji
	F+Xv9BBo2UKHtSByZNXM0vZw+AeIVGR2HhrNgIy+jof8Rkz4++yWh2BCb9zC68eJFu7X9MSGpra
	OfJxJt6CRNjZlarMty5X1hVSAUqN/MVWt5P8x43PqcgfXrM4Yzx2QGkgWpwFjN0W0Dv6syaA5s+
	a5er1qf05IdEnQCWu9WGaCNVdtMmBGpdSz9QfNzu9FVvuzTDIYHC6jhvDzwZgM/EZOqj+hbRtlb
	M
X-Received: by 2002:a17:903:228e:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f771d4aa39mr181822715ad.3.1798498545350;
        Mon, 28 Dec 2026 14:55:45 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm178314165ad.53.2026.12.28.14.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:55:45 -0800 (PST)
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
Subject: [PATCH v3 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
Date: Tue, 29 Dec 2026 06:55:07 +0800
Message-Id: <20261228225512.92926-3-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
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
baseline. Detect pause bursts when a single interval loses at least
thresh_ns of steal time with less than thresh_ns of run time, or when
consecutive intervals sustain >75% steal up to thresh_ns, while
rejecting sustained moderate overcommit. Touch local per-CPU watchdog
state (softlockup, workqueue, and NMI touch) and call
rcu_cpu_stall_reset() to satisfy check_cpu_stall()'s pre-call
jiffies_stall cmpxchg contract and cross-caller steal-delta consumption
while avoiding unrelated global clocksource and hung-task resets. On
bare metal or hypervisors without PV_TIME_ST,
static_branch_unlikely(&paravirt_steal_enabled) and pv_time_active
short-circuit with zero hot-path overhead. (Host-stopped pauses such as
QMP stop or SIGSTOP where PV_TIME_ST does not advance require separate
hypervisor pause-time signaling.)

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 arch/arm64/include/asm/kvm_para.h      |  32 +++++
 arch/arm64/include/asm/paravirt.h      |   9 ++
 arch/arm64/include/uapi/asm/Kbuild     |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h |  11 ++
 arch/arm64/kernel/paravirt.c           | 168 +++++++++++++++++++++++--
 5 files changed, 212 insertions(+), 10 deletions(-)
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
index ef77fcab7f61..0548ec961ff9 100644
--- a/arch/arm64/kernel/paravirt.c
+++ b/arch/arm64/kernel/paravirt.c
@@ -10,9 +10,15 @@
 
 #include <linux/arm-smccc.h>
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
@@ -20,6 +26,8 @@
 #include <linux/types.h>
 #include <linux/static_call.h>
 #include <linux/sched/cputime.h>
+#include <linux/workqueue.h>
+#include <kunit/visibility.h>
 
 #include <asm/paravirt.h>
 #include <asm/pvclock-abi.h>
@@ -30,6 +38,11 @@ struct pv_time_stolen_time_region {
 };
 
 static DEFINE_PER_CPU(struct pv_time_stolen_time_region, stolen_time_region);
+static DEFINE_PER_CPU(u64, pv_last_steal_ns);
+static DEFINE_PER_CPU(u64, pv_last_mono_ns);
+static DEFINE_PER_CPU(u64, pv_pause_accum_ns);
+static DEFINE_PER_CPU(bool, pv_steal_inited);
+static bool pv_time_active __ro_after_init;
 
 static bool steal_acc __initdata = true;
 static int __init parse_no_stealacc(char *arg)
@@ -70,14 +83,19 @@ static int stolen_time_cpu_down_prepare(unsigned int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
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
+	local_irq_save(flags);
+	this_cpu_write(pv_pause_accum_ns, 0);
+	this_cpu_write(pv_steal_inited, false);
+	local_irq_restore(flags);
 
 	return 0;
 }
@@ -87,6 +105,7 @@ static int stolen_time_cpu_online(unsigned int cpu)
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
 	struct arm_smccc_res res;
+	unsigned long flags;
 
 	reg = this_cpu_ptr(&stolen_time_region);
 
@@ -99,9 +118,7 @@ static int stolen_time_cpu_online(unsigned int cpu)
 			      sizeof(struct pvclock_vcpu_stolen_time),
 			      MEMREMAP_WB);
 
-	rcu_assign_pointer(reg->kaddr, kaddr);
-
-	if (!reg->kaddr) {
+	if (!kaddr) {
 		pr_warn("Failed to map stolen time data structure\n");
 		return -ENOMEM;
 	}
@@ -109,9 +126,24 @@ static int stolen_time_cpu_online(unsigned int cpu)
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
+	local_irq_save(flags);
+	this_cpu_write(pv_last_steal_ns,
+		       le64_to_cpu(READ_ONCE(kaddr->stolen_time)));
+	this_cpu_write(pv_last_mono_ns, ktime_get_mono_fast_ns());
+	this_cpu_write(pv_pause_accum_ns, 0);
+	this_cpu_write(pv_steal_inited, true);
+	rcu_assign_pointer(reg->kaddr, kaddr);
+	local_irq_restore(flags);
+
 	return 0;
 }
 
@@ -155,6 +187,7 @@ int __init pv_time_init(void)
 	if (ret)
 		return ret;
 
+	pv_time_active = true;
 	static_call_update(pv_steal_clock, para_steal_clock);
 
 	static_branch_inc(&paravirt_steal_enabled);
@@ -165,3 +198,122 @@ int __init pv_time_init(void)
 
 	return 0;
 }
+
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
+	/*
+	 * Detect a host pause burst either when a single interval loses at
+	 * least thresh_ns of steal time while getting less than thresh_ns of
+	 * actual run time (catches e.g. 1s run + 4s freeze), or when consecutive
+	 * intervals sustain >75% steal and accumulate to thresh_ns (decayed by
+	 * dt_run). Sustained moderate host overcommit (~50%) fails both checks
+	 * and cannot mask genuine stalls.
+	 */
+	if (dt_steal >= thresh_ns && dt_run < thresh_ns) {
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
+	u64 now_steal, now_mono, thresh_ns;
+	unsigned int thresh_sec = 10;
+	unsigned long flags;
+	bool paused;
+	int cpu;
+
+	if (!static_branch_unlikely(&paravirt_steal_enabled) || !pv_time_active)
+		return false;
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
+
+	local_irq_save(flags);
+	if (!rcu_access_pointer(this_cpu_ptr(&stolen_time_region)->kaddr)) {
+		local_irq_restore(flags);
+		return false;
+	}
+	cpu = smp_processor_id();
+	now_mono = ktime_get_mono_fast_ns();
+	now_steal = paravirt_steal_clock(cpu);
+	paused = arm64_pv_steal_check_pause(now_steal, now_mono,
+					    this_cpu_ptr(&pv_last_steal_ns),
+					    this_cpu_ptr(&pv_last_mono_ns),
+					    this_cpu_ptr(&pv_pause_accum_ns),
+					    this_cpu_ptr(&pv_steal_inited),
+					    thresh_ns);
+	/*
+	 * PV_TIME_ST tracks per-vCPU run_delay rather than a VM-wide stop,
+	 * so omit global clocksource and hung-task resets. However, we must
+	 * call rcu_cpu_stall_reset() alongside local per-CPU watchdog touches:
+	 * check_cpu_stall() parks rcu_state.jiffies_stall at jiffies +
+	 * ULONG_MAX / 2 before calling us and returns early on true, relying
+	 * on rcu_cpu_stall_reset() so rcu_gp_fqs() re-arms jiffies_stall
+	 * after 3 FQS loops (and protecting check_cpu_stall() when
+	 * watchdog_timer_fn() consumes the steal delta earlier in the tick).
+	 */
+	if (paused) {
+		touch_softlockup_watchdog_sync();
+		wq_watchdog_touch(cpu);
+		touch_nmi_watchdog();
+		rcu_cpu_stall_reset();
+	}
+	local_irq_restore(flags);
+
+	return paused;
+}
+EXPORT_SYMBOL_GPL(kvm_check_and_clear_guest_paused);
-- 
2.32.0

