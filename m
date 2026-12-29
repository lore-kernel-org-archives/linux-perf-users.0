Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526190;
	b=0Uc3iYLPawuS1r/X3nUASpKB4whrtMF2cUWyu5EPGBj4JTbUgy/PClUF5ufrS6DBCZlv
	 YJA0iTK5I2sj+d+n5q/KUDnYtX48cLoF0x+jDAjqMgZ0R+Ao51WxNhDavprxzZJ2cvAu8
	 okZLtrMsrwYZzWMAaPyrD/+KliKtqgJqX/j0LC1IylqNsUqNI/g0R4AJtX23Mla24aAtu
	 ZgKZKwWTb6VCzdJRoTIBV8rbY/j5tUp4FxsMUgzYe3V4MYq+6sBSAM2X4G7dxx3iPF5CJ
	 nI5XV+2YHdWr1/HXfDgpHl7Jy+6k74m408ZwhRm0YNXbJmimoZzVutwdMbqU/ptIJYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526190;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rpPbx9fWxdPYAjRbNetbEm+cKS072nAoh/aDSpDVIJ0=;
	b=5Yb5SBVn6pZtkZgK2DOinAhFVIKQvNYHQwSBDpQKWSjk/CkR62K0f3NYHZ6gflUs4m8P
	 GoJUuXUASLqLGboPGNCHXAeY2jmgO18M2lF2ENXX/sMOtodI346tmnsqXjd3Ga4ii0zCP
	 TGyV48OC9Iu4zn2+kD9QpqQcH1s/p66+GTNGvMZ1lJKyYzL5CPRi/O0mRrM8E5Ye9A8X4
	 FywMSW1OwFIWmzJB/Mrtt/krvyc7tYYCoOzYXcqzttlgHG0i6a2+H8bz5GJsED/9qK/M2
	 Q5vR5k2ZwkzMaGo70PO+9ATxJ8tluKIQtpWu6VU7V/p/rd85agfX6/69+Pg/d1a5yoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8290D606A684
	for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 06:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8290D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f717c964faso47813585ad.2
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 22:36:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526189; x=1799130989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rpPbx9fWxdPYAjRbNetbEm+cKS072nAoh/aDSpDVIJ0=;
        b=rxB4xJwd+fdkt7vQfilt0s55BkVSKjsqYO83YGsEjHvi5eNSNDwYWeZeccpYbHl2jf
         K8cWPJ8snYX4xeVpqDwfZiQZR/nUgaLi+RTFHWDdFzKB3XCpjnO6hbKJAPUY8uQpf+Ed
         BBXPKJb8jElGViz3t9RsFRSv6zsY1d6knReCdGmrYya7/Uyc+LLizSdQaVvdwlnIujiN
         Y18xhfRyHuv5nf8KKZtR3ksMvfXzCbMkqRutBdsy67+SLIcuVJWj95Up2AI9efaff8GB
         BnyQnbMd/lfB0Gl9yn9QY0T2sd8NG6PedtMTwrbnERFKJSMWRmiAHf+ciMavup41POnL
         7D1g==
X-Forwarded-Encrypted: i=1; AL+hErHvyMAeGrugGgVpSVWOYGhEakCjruDlF30D3wmcAlYO5aGcbXy6TOJ8/ffckL04BDnFqraBE8JMQ+HAapoKTKcX@vger.kernel.org
X-Gm-Message-State: AB4q+uHM9F4rFCxQFR1JrytV4KKt+Dau7nl1bxp/eDrhtUfpnXdxsUR3
	R6C6XvxehiaKaP4+Os4cbfLi/l1/pfljfUMD5xYr821cdMhTgarEzdzR
X-Gm-Gg: AZFdTZf5gipqFuyabmizy9EyOOswIAF/As7R6YKv7VJfW7oI/nxwr5PaehhI1LqCWs0
	OtqOGDh/YwTiMSIyfkAfV8o3DU+8q/GbXh2AToIpSPWSWHtmpAGO/ipuC+vKtzRO76cI6pxZLLB
	LrK1c3TyCxVBnkW/YieUAKY7BKf9xSQtVsA7kkfZN+pV9WZr+tnmGSD65d/nolvMrxaifejCgHe
	ch0m9cEHV4sjFNtIfN0w8ujxMPXC+InDNtu0y7+npBznlhH5w4+MLtaK7VRVvORf66ySwoXrYTa
	cjPYDvDLR1YquxQhtD3/gyyZUsZMvj/twE6+LAtMF3U1g172JTsQDOaEt7zgRWM5GlZ25+OQLSd
	KTEyV8/bhnqk4Od8mdzezWN71cPPFMzLLcnqhOyqcysC3/xSE3OPw1OKj9G1brxwv7J56lhC43p
	ORkmtFBkAASMtk/5R3AjxcXVFLwcSc8SHXTTusODWBVz3MGqOVetY2I9kW532Le6JpHTcKGAFQQ
	XZ6TYpKA7nfdqvvxBFtPgIzcMbNOVJOMz19mTY6BInQd6c06MIANCRq3dLuP1Uqm5/3svEzupbK
	HxTgTou9rY6KNEjUJHTeojyXIqNQqtEG1RP6FeOmK3cnm3TbUj0AyopX77ASjyE+HnH3cSlQ3Qv
	gRlIk7uJHpajPRsoW8aYP1Q==
X-Received: by 2002:a17:902:fc8e:b0:2f0:6cc3:74ec with SMTP id d9443c01a7336-2f7722f82eamr191529245ad.12.1798526188381;
        Mon, 28 Dec 2026 22:36:28 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm22178098b3a.21.2026.12.28.22.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:36:28 -0800 (PST)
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
Subject: [PATCH v4 1/7] watchdog: add touch budget limit to detect touch_nmi_watchdog() livelocks
Date: Tue, 29 Dec 2026 14:36:01 +0800
Message-Id: <20261229063607.31193-2-xiehongyu1@kylinos.cn>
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

Currently, if kernel code loops with interrupts disabled while
repeatedly calling touch_nmi_watchdog(), watchdog_hardlockup_check()
unconditionally resets hrtimer_interrupts_saved and returns without
ever reporting a hardlockup. This creates a livelock blind spot where
the detector appears active yet remains blind to stuck slow-path loops.

Introduce a per-CPU consecutive touch exemption counter
(watchdog_hardlockup_touch_consec) bounded by a new sysctl
/proc/sys/kernel/watchdog_touch_budget and boot parameter
watchdog_touch_budget= (range 0..100, default: 0 to preserve legacy
unlimited touch_nmi_watchdog() semantics opt-in). When set to a non-zero
value, exemptions are scaled by watchdog_hardlockup_miss_thresh so the
budget measures full watchdog_thresh intervals consistently across both
buddy and perf detectors, and active KGDB debugger sessions remain
automatically exempted. The counter resets whenever real
hrtimer_interrupts progress is observed. Once consecutive exemptions
without hrtimer progress exceed the budget, log exhaustion and let
standard hardlockup detection and stack dumping proceed at its normal
cadence. In buddy mode, serialize per-CPU touch/miss state updates and
gate buddy checking around CPU hotplug teardown to prevent races with
hrtimer_cancel().

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   9 +
 Documentation/admin-guide/sysctl/kernel.rst   |  17 ++
 include/linux/nmi.h                           |   4 +
 kernel/watchdog.c                             | 263 ++++++++++++++++--
 4 files changed, 270 insertions(+), 23 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 674db46c694d..a8a29f046812 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8615,6 +8615,15 @@ Kernel parameters
 			disables both lockup detectors. Default is 10
 			seconds.
 
+	watchdog_touch_budget=
+			[KNL]
+			Format: <uint>
+			Maximum number of consecutive watchdog_thresh intervals
+			exempted by touch_nmi_watchdog() without any hrtimer
+			interrupt progress (0..100, default 0). Setting 0
+			preserves legacy unlimited exemptions; applies when
+			CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER is enabled.
+
 	workqueue.unbound_cpus=
 			[KNL,SMP] Specify to constrain one or some CPUs
 			to use in unbound workqueues.
diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 608055d7ccc4..50b3ca72c473 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1741,3 +1741,20 @@ is 10 seconds.
 
 The softlockup threshold is (``2 * watchdog_thresh``). Setting this
 tunable to zero will disable lockup detection altogether.
+
+
+watchdog_touch_budget
+=====================
+
+Maximum number of consecutive ``watchdog_thresh`` intervals that
+``touch_nmi_watchdog()`` may suppress without observing any hrtimer
+interrupt progress on the target CPU (available when
+``CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER`` is enabled). Setting a
+non-zero budget prevents buggy IRQ-disabled loops that repeatedly call
+``touch_nmi_watchdog()`` from blinding the hardlockup detector
+indefinitely.
+
+The counter resets automatically whenever hrtimer interrupts advance.
+Valid values are 0 through 100 (default: 0). The default value 0
+preserves legacy unlimited exemptions; KGDB debugger sessions are
+exempted automatically.
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index af69712df5f4..805449f1fa79 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -99,6 +99,10 @@ static inline void arch_touch_nmi_watchdog(void) { }
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 void watchdog_hardlockup_touch_cpu(unsigned int cpu);
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs);
+#if IS_ENABLED(CONFIG_KUNIT)
+bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
+				 unsigned int budget, bool in_debugger);
+#endif
 #endif
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index b75564260562..8c668024235b 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -17,7 +17,9 @@
 #include <linux/irq.h>
 #include <linux/irqdesc.h>
 #include <linux/kernel_stat.h>
+#include <linux/kgdb.h>
 #include <linux/kvm_para.h>
+#include <kunit/visibility.h>
 #include <linux/math64.h>
 #include <linux/mm.h>
 #include <linux/module.h>
@@ -142,13 +144,66 @@ __setup("nmi_watchdog=", hardlockup_panic_setup);
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 
+/*
+ * Maximum number of consecutive hardlockup watchdog_thresh intervals exempted
+ * by touch_nmi_watchdog() without any intervening hrtimer progress.
+ * Default 0 preserves legacy unlimited touch exemptions (opt-in).
+ */
+static unsigned int __read_mostly sysctl_watchdog_touch_budget;
+
+static int __init watchdog_touch_budget_setup(char *str)
+{
+	unsigned int val;
+
+	if (!kstrtouint(str, 0, &val) && val <= 100)
+		sysctl_watchdog_touch_budget = val;
+	return 1;
+}
+__setup("watchdog_touch_budget=", watchdog_touch_budget_setup);
+
+static inline bool watchdog_kgdb_active(void)
+{
+#ifdef CONFIG_KGDB
+	return atomic_read(&kgdb_active) != -1;
+#else
+	return false;
+#endif
+}
+
 static DEFINE_PER_CPU(atomic_t, hrtimer_interrupts);
 static DEFINE_PER_CPU(int, hrtimer_interrupts_saved);
 static DEFINE_PER_CPU(int, hrtimer_interrupts_missed);
 static DEFINE_PER_CPU(bool, watchdog_hardlockup_warned);
 static DEFINE_PER_CPU(bool, watchdog_hardlockup_touched);
+static DEFINE_PER_CPU(bool, watchdog_hardlockup_buddy_grace);
+static DEFINE_PER_CPU(unsigned int, watchdog_hardlockup_touch_consec);
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_BUDDY
+static DEFINE_PER_CPU(raw_spinlock_t, watchdog_hardlockup_check_lock) =
+	__RAW_SPIN_LOCK_UNLOCKED(watchdog_hardlockup_check_lock);
+static DEFINE_PER_CPU(bool, watchdog_buddy_check_enabled);
+#endif
 static unsigned long hard_lockup_nmi_warn;
 
+static inline unsigned long watchdog_hardlockup_check_lock_irqsave(unsigned int cpu)
+{
+	unsigned long flags = 0;
+
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_BUDDY
+	raw_spin_lock_irqsave(per_cpu_ptr(&watchdog_hardlockup_check_lock, cpu),
+			      flags);
+#endif
+	return flags;
+}
+
+static inline void watchdog_hardlockup_check_unlock_irqrestore(unsigned int cpu,
+							       unsigned long flags)
+{
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_BUDDY
+	raw_spin_unlock_irqrestore(per_cpu_ptr(&watchdog_hardlockup_check_lock, cpu),
+				   flags);
+#endif
+}
+
 notrace void arch_touch_nmi_watchdog(void)
 {
 	/*
@@ -164,60 +219,187 @@ EXPORT_SYMBOL(arch_touch_nmi_watchdog);
 
 void watchdog_hardlockup_touch_cpu(unsigned int cpu)
 {
-	per_cpu(watchdog_hardlockup_touched, cpu) = true;
+	unsigned long flags;
+
+	/*
+	 * Internal buddy-ring hotplug handoff grace touch: grant a baseline
+	 * reset on the next buddy check without consuming the target CPU's
+	 * touch_nmi_watchdog() livelock budget.
+	 */
+	flags = watchdog_hardlockup_check_lock_irqsave(cpu);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), true);
+	watchdog_hardlockup_check_unlock_irqrestore(cpu, flags);
 }
 
-static void watchdog_hardlockup_update_reset(unsigned int cpu)
+static void watchdog_hardlockup_reset_touch_state(unsigned int cpu)
 {
-	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	unsigned long flags;
 
-	/*
-	 * NOTE: we don't need any fancy atomic_t or READ_ONCE/WRITE_ONCE
-	 * for hrtimer_interrupts_saved. hrtimer_interrupts_saved is
-	 * written/read by a single CPU.
-	 */
-	per_cpu(hrtimer_interrupts_saved, cpu) = hrint;
-	per_cpu(hrtimer_interrupts_missed, cpu) = 0;
+	flags = watchdog_hardlockup_check_lock_irqsave(cpu);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), false);
+	WRITE_ONCE(per_cpu(hrtimer_interrupts_missed, cpu), 0);
+	watchdog_hardlockup_check_unlock_irqrestore(cpu, flags);
+}
+
+static void watchdog_hardlockup_update_reset_hrint(unsigned int cpu, int hrint)
+{
+	WRITE_ONCE(per_cpu(hrtimer_interrupts_saved, cpu), hrint);
+	WRITE_ONCE(per_cpu(hrtimer_interrupts_missed, cpu), 0);
 }
 
 static bool is_hardlockup(unsigned int cpu)
 {
 	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	int missed;
 
-	if (per_cpu(hrtimer_interrupts_saved, cpu) != hrint) {
-		watchdog_hardlockup_update_reset(cpu);
+	if (READ_ONCE(per_cpu(hrtimer_interrupts_saved, cpu)) != hrint) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
 		return false;
 	}
 
-	per_cpu(hrtimer_interrupts_missed, cpu)++;
-	if (per_cpu(hrtimer_interrupts_missed, cpu) % watchdog_hardlockup_miss_thresh)
+	missed = READ_ONCE(per_cpu(hrtimer_interrupts_missed, cpu)) + 1;
+	WRITE_ONCE(per_cpu(hrtimer_interrupts_missed, cpu), missed);
+	if (missed % watchdog_hardlockup_miss_thresh)
 		return false;
 
 	return true;
 }
 
+VISIBLE_IF_KUNIT bool watchdog_touch_budget_allow(bool hrint_advanced,
+						  unsigned int *consec,
+						  unsigned int budget,
+						  bool in_debugger)
+{
+	if (hrint_advanced) {
+		*consec = 0;
+		return true;
+	}
+
+	if (!budget || in_debugger)
+		return true;
+
+	if (*consec < budget) {
+		(*consec)++;
+		return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_touch_budget_allow);
+
+static bool watchdog_hardlockup_consume_touch(unsigned int cpu,
+					      bool *budget_exhausted,
+					      unsigned int *exhausted_budget)
+{
+	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	unsigned int budget = READ_ONCE(sysctl_watchdog_touch_budget);
+	unsigned int limit = budget * watchdog_hardlockup_miss_thresh;
+	unsigned int consec = READ_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu));
+	unsigned int effective_consec = consec;
+	int raw_missed = READ_ONCE(per_cpu(hrtimer_interrupts_missed, cpu));
+	unsigned int missed = raw_missed > 0 ? (unsigned int)raw_missed : 0;
+	bool advanced = (READ_ONCE(per_cpu(hrtimer_interrupts_saved, cpu)) != hrint);
+	bool in_debugger = watchdog_kgdb_active();
+
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+
+	/*
+	 * Charge any elapsed missed checks accumulated prior to this touch
+	 * against a temporary effective counter so intermittent touches in
+	 * buddy mode cannot reset hrtimer_interrupts_missed for free and
+	 * inflate the budget up to miss_thresh times. On rejection,
+	 * hrtimer_interrupts_missed is retained so we do not persist the
+	 * missed-adjusted value back to watchdog_hardlockup_touch_consec,
+	 * preventing double-counting if watchdog_touch_budget is raised at
+	 * runtime.
+	 */
+	if (!advanced && limit && !in_debugger && missed) {
+		if (effective_consec > UINT_MAX - missed)
+			effective_consec = UINT_MAX;
+		else
+			effective_consec += missed;
+	}
+
+	if (watchdog_touch_budget_allow(advanced, &effective_consec, limit,
+					in_debugger)) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu),
+			   effective_consec);
+		if (advanced)
+			WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu),
+				   false);
+		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
+		return true;
+	}
+
+	/*
+	 * Report budget exhaustion only if at least one touch exemption was
+	 * granted prior to rejection, and let is_hardlockup() advance
+	 * hrtimer_interrupts_missed at its normal cadence so buddy mode stays
+	 * monotonic and preserves full watchdog_thresh intervals.
+	 */
+	if (consec > 0) {
+		*budget_exhausted = true;
+		*exhausted_budget = budget;
+	}
+	return false;
+}
+
 static void watchdog_hardlockup_kick(void)
 {
 	int new_interrupts;
 
 	new_interrupts = atomic_inc_return(this_cpu_ptr(&hrtimer_interrupts));
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_BUDDY
+	if (!__this_cpu_read(watchdog_buddy_check_enabled))
+		return;
+#endif
 	watchdog_buddy_check_hardlockup(new_interrupts);
 }
 
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 {
 	int hardlockup_all_cpu_backtrace;
+	bool budget_exhausted = false;
+	unsigned int exhausted_budget = 0;
 	unsigned int this_cpu;
+	unsigned long check_flags;
 	unsigned long flags;
 
-	if (per_cpu(watchdog_hardlockup_touched, cpu)) {
-		watchdog_hardlockup_update_reset(cpu);
-		per_cpu(watchdog_hardlockup_touched, cpu) = false;
+	check_flags = watchdog_hardlockup_check_lock_irqsave(cpu);
+
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu))) {
+		int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+
+		/*
+		 * If hrtimer_interrupts advanced prior to the hotplug handoff,
+		 * reset touch_consec and warned so real progress is not
+		 * swallowed; otherwise preserve them so neighbor hotplug
+		 * cannot grant a livelocked CPU a fresh touch budget.
+		 */
+		if (READ_ONCE(per_cpu(hrtimer_interrupts_saved, cpu)) != hrint) {
+			WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+			WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), false);
+		}
+		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
+		watchdog_hardlockup_check_unlock_irqrestore(cpu, check_flags);
 		return;
 	}
 
-	hardlockup_all_cpu_backtrace = (hardlockup_si_mask & SYS_INFO_ALL_BT) ?
-					1 : sysctl_hardlockup_all_cpu_backtrace;
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_touched, cpu))) {
+		if (watchdog_hardlockup_consume_touch(cpu, &budget_exhausted,
+						      &exhausted_budget)) {
+			watchdog_hardlockup_check_unlock_irqrestore(cpu,
+								    check_flags);
+			return;
+		}
+	}
+
 	/*
 	 * Check for a hardlockup by making sure the CPU's timer
 	 * interrupt is incrementing. The timer interrupt should have
@@ -225,10 +407,16 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	 * then this is a good indication the cpu is stuck
 	 */
 	if (!is_hardlockup(cpu)) {
-		per_cpu(watchdog_hardlockup_warned, cpu) = false;
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), false);
+		watchdog_hardlockup_check_unlock_irqrestore(cpu, check_flags);
 		return;
 	}
 
+	watchdog_hardlockup_check_unlock_irqrestore(cpu, check_flags);
+
+	hardlockup_all_cpu_backtrace = (hardlockup_si_mask & SYS_INFO_ALL_BT) ?
+					1 : sysctl_hardlockup_all_cpu_backtrace;
+
 #ifdef CONFIG_SYSFS
 	++hardlockup_count;
 #endif
@@ -243,7 +431,7 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 		return;
 
 	/* Only print hardlockups once. */
-	if (per_cpu(watchdog_hardlockup_warned, cpu))
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_warned, cpu)))
 		return;
 
 	/*
@@ -267,6 +455,9 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	 * get the message about the lockup out.
 	 */
 	this_cpu = smp_processor_id();
+	if (budget_exhausted)
+		pr_emerg("CPU%u: Watchdog touch budget (%u) exhausted on cpu %u\n",
+			 this_cpu, exhausted_budget, cpu);
 	pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n", this_cpu, cpu);
 	printk_cpu_sync_get_irqsave(flags);
 
@@ -293,12 +484,13 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	if (hardlockup_panic)
 		nmi_panic(regs, "Hard LOCKUP");
 
-	per_cpu(watchdog_hardlockup_warned, cpu) = true;
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), true);
 }
 
 #else /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
 static inline void watchdog_hardlockup_kick(void) { }
+static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
@@ -938,9 +1130,14 @@ static void watchdog_enable(unsigned int cpu)
 
 	/* Initialize timestamp */
 	update_touch_ts();
+	watchdog_hardlockup_reset_touch_state(cpu);
 	/* Enable the hardlockup detector */
-	if (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED)
+	if (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED) {
 		watchdog_hardlockup_enable(cpu);
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_BUDDY
+		__this_cpu_write(watchdog_buddy_check_enabled, true);
+#endif
+	}
 }
 
 static void watchdog_disable(unsigned int cpu)
@@ -954,6 +1151,15 @@ static void watchdog_disable(unsigned int cpu)
 	 * delay between disabling the timer and disabling the hardlockup
 	 * detector causes a false positive.
 	 */
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_BUDDY
+	/*
+	 * Stop checking our buddy before watchdog_hardlockup_disable() sets
+	 * buddy_grace on next_cpu so this CPU's hrtimer cannot consume
+	 * buddy_grace before hrtimer_cancel() completes.
+	 */
+	__this_cpu_write(watchdog_buddy_check_enabled, false);
+	barrier();
+#endif
 	watchdog_hardlockup_disable(cpu);
 	hrtimer_cancel(hrtimer);
 	wait_for_completion(this_cpu_ptr(&softlockup_completion));
@@ -1282,6 +1488,17 @@ static const struct ctl_table watchdog_sysctls[] = {
 #endif /* CONFIG_SMP */
 #endif
 #ifdef CONFIG_HARDLOCKUP_DETECTOR
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+	{
+		.procname	= "watchdog_touch_budget",
+		.data		= &sysctl_watchdog_touch_budget,
+		.maxlen		= sizeof(unsigned int),
+		.mode		= 0644,
+		.proc_handler	= proc_douintvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= SYSCTL_ONE_HUNDRED,
+	},
+#endif
 	{
 		.procname	= "hardlockup_panic",
 		.data		= &hardlockup_panic,
-- 
2.32.0

