Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498586;
	b=tWpxUXYhOVFDn8og4d6yJIl4O1/E9WS6yYG12MwTKePgVND5hHI5YkMnO4OnDlWP1FDh
	 UrM6MKJTvqShlo20trG+muDFRQHtt4Wq5rN6GHBmwJih4mn1kcKF5aMzV0GtCETtnmO1W
	 /85+GJtTPBmIRwqqA/mbkxgAR28mw8fQ92fOW4WlxnhUX3j3TpXktMHhVbI2+TfhXR+Rf
	 7GwNQbN9N98ewvDruBwlN8PVSKAwD2EBKRFiFp7bDmp5XXvpkuOBhDOWKTIwKooQ8+3T7
	 gJWO6P9X4SGMQugCCIjB6LdHDnruM2XY3VXAf6qfyk6E3S17Wk6XH+ID5u67OFUopag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498586;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RkZWZh42FXHwfz3o4/jVmWGUi2bOKI8h4Kl7q1+sUOg=;
	b=G9FEsWKgKxX0mU3+QZyiIoAsRKbVcpb3XlW4xo3mcajTOWCU/vt/8TnrfFgaALSN0TQn
	 iOS1cgYiOLqR6ZFRiDjscC5qBtBQDd+wQb5PqiLmemxAWsGPB4AEeTiyIOGPDGCU1k4jv
	 cK2ZqaE4Pi7Vta1S8JnfB6MvVyhNTovHTxjp331bzFqLSyP/z/5nVk/j56+fJD+xtpKhr
	 E5u4uxJtvQVzhFLfT8OZeUpuk5ePO1AZj2t/DNZyorb0NaXj3kBjEKYCDsMrzm4lz26NM
	 5l0QLXe2pptKlho8n1TzzlnL61Un3hCzzKVEVk4+7WFezaNUb2/Yh7lPziYkrisrQxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5792606A683
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 22:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5792606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so28988565ad.1
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 14:56:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498585; x=1799103385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RkZWZh42FXHwfz3o4/jVmWGUi2bOKI8h4Kl7q1+sUOg=;
        b=vOAEbH04N7fzekR+X1sdOS0gvKws0YIfVYwLESEecRSPyBHkei0wLvH+NHyIdBvZGL
         vAGQguHygjG9wlafvp2PUv7cfrbJvP8enCCxUFTFPOWbB9CTm4thCGCK9U8E01g32hE2
         9ihV0M2Po1VUXCtF3v0Zi3c9o7KB39pXY4Yh3jk9E4iZ162o7ijv3/ZtoR6yhOqdfyWc
         BLLv1HisbRBvBMBNGW1z7EUXyqhJjNRM5mdZwHZnzxRiIiKI5yTLt0Ary/Syc4pQKBk7
         d3kRIOjqeGrK8yryIL14zGM82A27I6H412CxKTHtYmMymtPBZxY5EblRVaZIe6Qeg5oc
         JmYQ==
X-Forwarded-Encrypted: i=1; AL+hErEmx73nlgQ4EJ3LrOltF1WCXY4/2v+T0QUnfmeGGNJqiYnloZRzGgQFqGM76tRba0IpfV6VWrme3vb+ux5agm+0@vger.kernel.org
X-Gm-Message-State: AB4q+uFNLZmSh2lTaTkp3GTpul6xvkbYp2urLwVJjbZa2dL3DGkTm0gk
	7R4q+NaPVxymHLA7VEmD0X324dVE2oxg52/mmnNIzKHgQXtreg7oszkQ
X-Gm-Gg: AZFdTZfTPoY1WUqAQgSGaWcy02AmihIK2GDbn1mWGkIxi2w1EhIz9/IeuthereD7fQ2
	qy94tkJtXK7n4pnHkyY5wyclGP4Qt3bTLwQXWD5w/c/5RQSTKo+aPUP34lqAQoGQc6G0B6fO6SG
	HArCnsxYi7SlwIrjdTuLac9TZGuHk0XV/bwqzwj33DNp+Qzv+rCUZ+ZEFyEeBk9vZIPVBgi/y4/
	wTcJEkb3se2CvU7BjHu/3ung2tfEDT0WmYfnctoSeTVxo2yb+okbn9qV5hQaAd5JRexBnxa4pK7
	iCtfYxQAfX+exhsoXZZd9CcwxK/QbuRF2C0S2ElW65qIwQBjVbMO3KR5IQeYAMUpbB/rtMmptvF
	6zzEM9kbMq5h4vr5QdyqOBJqfP4pnteGdXCpV0TCmPUIJNCfXFhscOVD547Vb641C0GRZ4Fygok
	FFdHlnce3vGZhZRFqLGrOvdaIB2X9lJPTxEOL0DU3sCfO2JwKsV/gjJ5hTBsDfudkdkYl1tFWyI
	wtO5EFl/5ginIlACu/1y7xe5A5amg7iv8JaQRtlY5M+WA+eG8m0EFNfm1AlOk48WK06Rxzc5oO3
	gKmRZHoTW6mrrDp2brB78M22aK5/MCnM3zHf1QRT649Izivo5vsE0KbAxjyDlStUh5NCPSCKLNg
	RrVJv5N2Uk/naeWO4fmJmbw==
X-Received: by 2002:a17:903:b84:b0:2f5:540f:cc0d with SMTP id d9443c01a7336-2f772280513mr122762545ad.36.1798498584637;
        Mon, 28 Dec 2026 14:56:24 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm178314165ad.53.2026.12.28.14.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:56:24 -0800 (PST)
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
Subject: [PATCH v3 6/7] watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor
Date: Tue, 29 Dec 2026 06:55:11 +0800
Message-Id: <20261228225512.92926-7-xiehongyu1@kylinos.cn>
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

Extend hardlockup diagnostics to address two blind spots:

1. Remote idle/tick context: when a buddy CPU detects a remote
   hardlockup, log the target CPU's read-only idle_cpu() and
   tick_nohz_tick_stopped_cpu() state to distinguish legitimate deep
   cpuidle from an active kernel thread wedged in an IRQ-disabled
   state.
2. Isolated nohz_full cores: provide cacheline-aligned per-CPU lockless
   heartbeat APIs (watchdog_nohz_heartbeat_register, unregister, kick)
   and /proc/sys/kernel/watchdog_nohz_thresh (default 0, disabled) so
   housekeeping CPUs can externally monitor isolated polling loops with
   zero atomic RMW or tick/NMI jitter, polling only a hotplug-gated
   registered cpumask from an on-demand 1 Hz pinned timer and per-CPU
   work item placed on a non-monitored housekeeping CPU.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 Documentation/admin-guide/sysctl/kernel.rst |  16 +
 include/linux/nmi.h                         |  29 ++
 kernel/watchdog.c                           | 430 +++++++++++++++++++-
 3 files changed, 474 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 50b3ca72c473..0adc8570e889 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1758,3 +1758,19 @@ The counter resets automatically whenever hrtimer interrupts advance.
 Valid values are 0 through 100 (default: 0). The default value 0
 preserves legacy unlimited exemptions; KGDB debugger sessions are
 exempted automatically.
+
+
+watchdog_nohz_thresh
+====================
+
+Timeout in seconds for external zero-jitter heartbeat monitoring of
+isolated (``nohz_full``) CPUs running kernel-space polling threads or
+drivers (as well as LKDTM fault-injection tests) registered via
+``watchdog_nohz_heartbeat_register()``. A pinned housekeeping timer and
+per-CPU workqueue item poll registered per-CPU cacheline-aligned counters
+at 1 Hz independently
+of ``watchdog_thresh`` without injecting timer ticks or NMI interrupts
+onto the isolated CPU until a stall is detected, at which point a
+cross-CPU backtrace is triggered.
+
+Valid values are 0 through 600 (default: 0, disabled).
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index 27c40e7f8bff..2c340e87e77d 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -105,6 +105,35 @@ bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
 #endif
 #endif
 
+#if defined(CONFIG_LOCKUP_DETECTOR)
+void watchdog_nohz_heartbeat_register(unsigned int cpu);
+void watchdog_nohz_heartbeat_unregister(unsigned int cpu);
+void watchdog_nohz_heartbeat_kick(void);
+bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu);
+unsigned int watchdog_nohz_heartbeat_thresh(void);
+#if IS_ENABLED(CONFIG_KUNIT)
+bool watchdog_nohz_hb_check_one(unsigned long cur_beats,
+				unsigned long *saved_beats,
+				unsigned long *last_jiffies, bool *warned,
+				unsigned long now_jiffies,
+				unsigned long thresh_jiffies);
+unsigned long watchdog_nohz_heartbeat_read_beats(unsigned int cpu);
+#endif
+#else
+static inline void watchdog_nohz_heartbeat_register(unsigned int cpu) { }
+static inline void watchdog_nohz_heartbeat_unregister(unsigned int cpu) { }
+static inline void watchdog_nohz_heartbeat_kick(void) { }
+static inline bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu)
+{
+	return false;
+}
+
+static inline unsigned int watchdog_nohz_heartbeat_thresh(void)
+{
+	return 0;
+}
+#endif
+
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
 struct cpumask;
 struct perf_event;
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index f9fb8223b7e4..d763e39c7645 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -24,9 +24,12 @@
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/nmi.h>
+#include <linux/spinlock.h>
 #include <linux/stop_machine.h>
 #include <linux/sysctl.h>
 #include <linux/tick.h>
+#include <linux/timer.h>
+#include <linux/workqueue.h>
 #include <linux/sys_info.h>
 
 #include <linux/sched/clock.h>
@@ -424,7 +427,16 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	if (budget_exhausted)
 		pr_emerg("CPU%u: Watchdog touch budget (%u) exhausted on cpu %u\n",
 			 this_cpu, exhausted_budget, cpu);
-	pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n", this_cpu, cpu);
+	if (cpu != this_cpu) {
+		int idle = idle_cpu(cpu);
+		bool tick_stopped = tick_nohz_tick_stopped_cpu(cpu);
+
+		pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u (idle_cpu=%d, tick_stopped=%d)\n",
+			 this_cpu, cpu, idle, tick_stopped);
+	} else {
+		pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n",
+			 this_cpu, cpu);
+	}
 	printk_cpu_sync_get_irqsave(flags);
 
 	print_modules();
@@ -460,6 +472,340 @@ static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
+/*
+ * Split the isolated nohz_full writer counter (beats) from the housekeeping
+ * monitor state (lock, saved_beats, last_advance_jiffies, registered, warned)
+ * onto separate SMP cache lines so 1 Hz housekeeping updates never dirty or
+ * invalidate the isolated CPU's L1D cache line. Use unsigned long so lockless
+ * cross-CPU READ_ONCE()/WRITE_ONCE() never tears on 32-bit SMP.
+ */
+struct watchdog_nohz_hb_cnt {
+	unsigned long beats;
+} ____cacheline_aligned_in_smp;
+
+struct watchdog_nohz_hb_mon {
+	raw_spinlock_t lock;
+	unsigned long saved_beats;
+	unsigned long last_advance_jiffies;
+	bool registered;
+	bool warned;
+} ____cacheline_aligned_in_smp;
+
+static unsigned int __read_mostly sysctl_watchdog_nohz_thresh;
+static DEFINE_PER_CPU(struct watchdog_nohz_hb_cnt, watchdog_nohz_hb_cnts);
+static DEFINE_PER_CPU(struct watchdog_nohz_hb_mon, watchdog_nohz_hb_mons) = {
+	.lock = __RAW_SPIN_LOCK_UNLOCKED(watchdog_nohz_hb_mons.lock),
+};
+
+static DEFINE_RAW_SPINLOCK(watchdog_nohz_mask_lock);
+static cpumask_t watchdog_nohz_hb_mask;
+/* Non-reentrant single work-item scratch masks (kept off kworker stack). */
+static cpumask_t watchdog_nohz_scan_mask;
+static cpumask_t watchdog_nohz_stalled_mask;
+
+static int watchdog_nohz_mon_cpu = WORK_CPU_UNBOUND;
+static int watchdog_nohz_mon_timer_cpu = WORK_CPU_UNBOUND;
+static bool watchdog_nohz_mon_armed;
+static void watchdog_nohz_mon_workfn(struct work_struct *work);
+static void watchdog_nohz_mon_timer_fn(struct timer_list *t);
+static DECLARE_WORK(watchdog_nohz_mon_work, watchdog_nohz_mon_workfn);
+static DEFINE_TIMER(watchdog_nohz_mon_timer, watchdog_nohz_mon_timer_fn);
+
+static void watchdog_nohz_mon_timer_fn(struct timer_list *t)
+{
+	unsigned long flags;
+	int cpu;
+
+	raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, flags);
+	if (!READ_ONCE(sysctl_watchdog_nohz_thresh) ||
+	    cpumask_empty(&watchdog_nohz_hb_mask)) {
+		watchdog_nohz_mon_armed = false;
+	} else {
+		cpu = watchdog_nohz_mon_cpu;
+		if (cpu != WORK_CPU_UNBOUND && cpu_online(cpu))
+			queue_work_on(cpu, system_long_wq,
+				      &watchdog_nohz_mon_work);
+		else
+			queue_work(system_long_wq, &watchdog_nohz_mon_work);
+	}
+	raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, flags);
+}
+
+static void watchdog_nohz_queue_mon_work_locked(int exclude_cpu)
+{
+	int hk_cpu = WORK_CPU_UNBOUND;
+	int c;
+
+	lockdep_assert_held(&watchdog_nohz_mask_lock);
+
+	/*
+	 * Pin both the 1 Hz timer and per-CPU system_long_wq work onto an
+	 * online housekeeping CPU outside watchdog_nohz_hb_mask without
+	 * calling smp_processor_id(), avoiding isolated-CPU timer jitter
+	 * and self-starvation if a monitored housekeeping CPU stalls.
+	 */
+	for_each_cpu_and(c, housekeeping_cpumask(HK_TYPE_TIMER),
+			 cpu_online_mask) {
+		if (c != exclude_cpu &&
+		    !cpumask_test_cpu(c, &watchdog_nohz_hb_mask)) {
+			hk_cpu = c;
+			break;
+		}
+	}
+	if (hk_cpu == WORK_CPU_UNBOUND) {
+		for_each_online_cpu(c) {
+			if (c != exclude_cpu &&
+			    !cpumask_test_cpu(c, &watchdog_nohz_hb_mask)) {
+				hk_cpu = c;
+				break;
+			}
+		}
+	}
+
+	watchdog_nohz_mon_cpu = hk_cpu;
+
+	if (watchdog_nohz_mon_armed) {
+		bool timer_cpu_valid =
+			watchdog_nohz_mon_timer_cpu != WORK_CPU_UNBOUND &&
+			watchdog_nohz_mon_timer_cpu != exclude_cpu &&
+			cpu_online(watchdog_nohz_mon_timer_cpu) &&
+			!cpumask_test_cpu(watchdog_nohz_mon_timer_cpu,
+					  &watchdog_nohz_hb_mask);
+
+		if (timer_cpu_valid ||
+		    (hk_cpu == WORK_CPU_UNBOUND &&
+		     watchdog_nohz_mon_timer_cpu == WORK_CPU_UNBOUND))
+			return;
+		if (!timer_delete(&watchdog_nohz_mon_timer))
+			return;
+	} else {
+		watchdog_nohz_mon_timer.expires = jiffies + HZ;
+		watchdog_nohz_mon_armed = true;
+	}
+
+	watchdog_nohz_mon_timer_cpu = hk_cpu;
+	if (hk_cpu != WORK_CPU_UNBOUND)
+		add_timer_on(&watchdog_nohz_mon_timer, hk_cpu);
+	else
+		add_timer_global(&watchdog_nohz_mon_timer);
+}
+
+VISIBLE_IF_KUNIT bool watchdog_nohz_hb_check_one(unsigned long cur_beats,
+						 unsigned long *saved_beats,
+						 unsigned long *last_jiffies,
+						 bool *warned,
+						 unsigned long now_jiffies,
+						 unsigned long thresh_jiffies)
+{
+	if (cur_beats != *saved_beats) {
+		*saved_beats = cur_beats;
+		*last_jiffies = now_jiffies;
+		*warned = false;
+		return false;
+	}
+
+	if (!*warned && time_after_eq(now_jiffies, *last_jiffies + thresh_jiffies)) {
+		*warned = true;
+		return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_hb_check_one);
+
+static void watchdog_nohz_mon_workfn(struct work_struct *work)
+{
+	unsigned long mflags;
+	unsigned int thresh;
+	unsigned int cpu;
+
+	cpus_read_lock();
+	raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+	thresh = READ_ONCE(sysctl_watchdog_nohz_thresh);
+	if (!thresh || cpumask_empty(&watchdog_nohz_hb_mask)) {
+		watchdog_nohz_mon_armed = false;
+		raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, mflags);
+		cpus_read_unlock();
+		return;
+	}
+	cpumask_copy(&watchdog_nohz_scan_mask, &watchdog_nohz_hb_mask);
+	raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, mflags);
+
+	cpumask_clear(&watchdog_nohz_stalled_mask);
+
+	for_each_cpu(cpu, &watchdog_nohz_scan_mask) {
+		struct watchdog_nohz_hb_cnt *cnt =
+			per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+		struct watchdog_nohz_hb_mon *mon =
+			per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+		unsigned long cpu_now = jiffies;
+		unsigned long flags;
+		unsigned long beats = 0;
+		bool stalled = false;
+
+		if (!cpu_online(cpu) || !READ_ONCE(mon->registered))
+			continue;
+
+		raw_spin_lock_irqsave(&mon->lock, flags);
+		if (mon->registered) {
+			beats = READ_ONCE(cnt->beats);
+			stalled = watchdog_nohz_hb_check_one(beats,
+							     &mon->saved_beats,
+							     &mon->last_advance_jiffies,
+							     &mon->warned,
+							     cpu_now,
+							     secs_to_jiffies(thresh));
+		}
+		raw_spin_unlock_irqrestore(&mon->lock, flags);
+
+		if (stalled && READ_ONCE(mon->registered)) {
+			pr_emerg("nohz_full CPU%u heartbeat stalled for >=%us (beats=%lu, idle_cpu=%d, tick_stopped=%d)\n",
+				 cpu, thresh, beats, idle_cpu(cpu),
+				 tick_nohz_tick_stopped_cpu(cpu));
+			cpumask_set_cpu(cpu, &watchdog_nohz_stalled_mask);
+		}
+	}
+
+	if (!cpumask_empty(&watchdog_nohz_stalled_mask))
+		trigger_cpumask_backtrace(&watchdog_nohz_stalled_mask);
+
+	raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+	watchdog_nohz_mon_armed = false;
+	if (READ_ONCE(sysctl_watchdog_nohz_thresh) &&
+	    !cpumask_empty(&watchdog_nohz_hb_mask))
+		watchdog_nohz_queue_mon_work_locked(-1);
+	raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, mflags);
+	cpus_read_unlock();
+}
+
+void watchdog_nohz_heartbeat_register(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_cnt *cnt;
+	struct watchdog_nohz_hb_mon *mon;
+	unsigned long flags;
+	bool online;
+
+	if (cpu >= nr_cpu_ids)
+		return;
+	cnt = per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+	mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+
+	cpus_read_lock();
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	mon->saved_beats = READ_ONCE(cnt->beats);
+	mon->last_advance_jiffies = jiffies;
+	mon->warned = false;
+	WRITE_ONCE(mon->registered, true);
+	raw_spin_lock(&watchdog_nohz_mask_lock);
+	online = cpu_online(cpu);
+	if (online) {
+		cpumask_set_cpu(cpu, &watchdog_nohz_hb_mask);
+		if (READ_ONCE(sysctl_watchdog_nohz_thresh))
+			watchdog_nohz_queue_mon_work_locked(-1);
+	}
+	raw_spin_unlock(&watchdog_nohz_mask_lock);
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+	cpus_read_unlock();
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_register);
+
+void watchdog_nohz_heartbeat_unregister(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_mon *mon;
+	unsigned long flags;
+
+	if (cpu >= nr_cpu_ids)
+		return;
+	mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	WRITE_ONCE(mon->registered, false);
+	mon->warned = false;
+	raw_spin_lock(&watchdog_nohz_mask_lock);
+	cpumask_clear_cpu(cpu, &watchdog_nohz_hb_mask);
+	raw_spin_unlock(&watchdog_nohz_mask_lock);
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+
+	/* Ensure no in-flight monitor work still targets this CPU. */
+	flush_work(&watchdog_nohz_mon_work);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_unregister);
+
+static void watchdog_nohz_heartbeat_rearm_cpu(unsigned int cpu, bool online)
+{
+	struct watchdog_nohz_hb_cnt *cnt = per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+	struct watchdog_nohz_hb_mon *mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	if (mon->registered) {
+		mon->saved_beats = READ_ONCE(cnt->beats);
+		mon->last_advance_jiffies = jiffies;
+		mon->warned = false;
+	}
+	raw_spin_lock(&watchdog_nohz_mask_lock);
+	if (online && mon->registered) {
+		cpumask_set_cpu(cpu, &watchdog_nohz_hb_mask);
+		if (READ_ONCE(sysctl_watchdog_nohz_thresh))
+			watchdog_nohz_queue_mon_work_locked(-1);
+	} else {
+		cpumask_clear_cpu(cpu, &watchdog_nohz_hb_mask);
+		if (!online && READ_ONCE(sysctl_watchdog_nohz_thresh) &&
+		    !cpumask_empty(&watchdog_nohz_hb_mask))
+			watchdog_nohz_queue_mon_work_locked((int)cpu);
+	}
+	raw_spin_unlock(&watchdog_nohz_mask_lock);
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+}
+
+static int watchdog_nohz_hb_online_cpu(unsigned int cpu)
+{
+	watchdog_nohz_heartbeat_rearm_cpu(cpu, true);
+	return 0;
+}
+
+static int watchdog_nohz_hb_offline_cpu(unsigned int cpu)
+{
+	watchdog_nohz_heartbeat_rearm_cpu(cpu, false);
+	return 0;
+}
+
+void watchdog_nohz_heartbeat_kick(void)
+{
+	unsigned long *beats = raw_cpu_ptr(&watchdog_nohz_hb_cnts.beats);
+
+	/*
+	 * Callers are pinned polling loops on an isolated nohz_full CPU;
+	 * use raw_cpu_ptr() + WRITE_ONCE() so single-writer updates incur no
+	 * atomic RMW overhead or CONFIG_DEBUG_PREEMPT warnings.
+	 */
+	WRITE_ONCE(*beats, *beats + 1);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_kick);
+
+bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu)
+{
+	if (cpu >= nr_cpu_ids)
+		return false;
+	return READ_ONCE(per_cpu_ptr(&watchdog_nohz_hb_mons, cpu)->registered);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_is_registered);
+
+unsigned int watchdog_nohz_heartbeat_thresh(void)
+{
+	return READ_ONCE(sysctl_watchdog_nohz_thresh);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_thresh);
+
+#if IS_ENABLED(CONFIG_KUNIT)
+VISIBLE_IF_KUNIT unsigned long watchdog_nohz_heartbeat_read_beats(unsigned int cpu)
+{
+	if (cpu >= nr_cpu_ids)
+		return 0;
+	return READ_ONCE(per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu)->beats);
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_read_beats);
+#endif
+
 /*
  * These functions can be overridden based on the configured hardlockdup detector.
  *
@@ -1375,6 +1721,74 @@ static int proc_watchdog_cpumask(const struct ctl_table *table, int write,
 }
 
 static const int sixty = 60;
+static const int six_hundred = 600;
+
+static int proc_watchdog_nohz_thresh(const struct ctl_table *table, int write,
+				     void *buffer, size_t *lenp, loff_t *ppos)
+{
+	unsigned int val;
+	const struct ctl_table tmp = {
+		.procname	= table->procname,
+		.data		= &val,
+		.maxlen		= sizeof(val),
+		.mode		= table->mode,
+		.extra1		= table->extra1,
+		.extra2		= table->extra2,
+	};
+	unsigned long mflags;
+	unsigned int old_val;
+	int err;
+
+	mutex_lock(&watchdog_mutex);
+	old_val = READ_ONCE(sysctl_watchdog_nohz_thresh);
+	val = old_val;
+	err = proc_douintvec_minmax(&tmp, write, buffer, lenp, ppos);
+	if (!err && write) {
+		if (!val) {
+			raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+			WRITE_ONCE(sysctl_watchdog_nohz_thresh, 0);
+			raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock,
+						   mflags);
+			timer_delete_sync(&watchdog_nohz_mon_timer);
+			cancel_work_sync(&watchdog_nohz_mon_work);
+			raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+			watchdog_nohz_mon_armed = false;
+			watchdog_nohz_mon_timer_cpu = WORK_CPU_UNBOUND;
+			raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock,
+						   mflags);
+		} else if (!old_val || val < old_val) {
+			unsigned int cpu;
+
+			/*
+			 * Rearm online CPUs under cpus_read_lock() before
+			 * publishing a lowered threshold under
+			 * watchdog_nohz_mask_lock so an in-flight scan cannot
+			 * fire spuriously against stale timestamps.
+			 */
+			cpus_read_lock();
+			for_each_online_cpu(cpu)
+				watchdog_nohz_heartbeat_rearm_cpu(cpu, true);
+			raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+			WRITE_ONCE(sysctl_watchdog_nohz_thresh, val);
+			if (!cpumask_empty(&watchdog_nohz_hb_mask))
+				watchdog_nohz_queue_mon_work_locked(-1);
+			raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock,
+						   mflags);
+			cpus_read_unlock();
+		} else {
+			cpus_read_lock();
+			raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+			WRITE_ONCE(sysctl_watchdog_nohz_thresh, val);
+			if (!cpumask_empty(&watchdog_nohz_hb_mask))
+				watchdog_nohz_queue_mon_work_locked(-1);
+			raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock,
+						   mflags);
+			cpus_read_unlock();
+		}
+	}
+	mutex_unlock(&watchdog_mutex);
+	return err;
+}
 
 static const struct ctl_table watchdog_sysctls[] = {
 	{
@@ -1402,6 +1816,15 @@ static const struct ctl_table watchdog_sysctls[] = {
 		.mode		= 0644,
 		.proc_handler	= proc_watchdog_cpumask,
 	},
+	{
+		.procname	= "watchdog_nohz_thresh",
+		.data		= &sysctl_watchdog_nohz_thresh,
+		.maxlen		= sizeof(unsigned int),
+		.mode		= 0644,
+		.proc_handler	= proc_watchdog_nohz_thresh,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= (void *)&six_hundred,
+	},
 #ifdef CONFIG_SOFTLOCKUP_DETECTOR
 	{
 		.procname       = "soft_watchdog",
@@ -1569,6 +1992,11 @@ void __init lockup_detector_init(void)
 	cpumask_copy(&watchdog_cpumask,
 		     housekeeping_cpumask(HK_TYPE_TIMER));
 
+	cpuhp_setup_state_nocalls(CPUHP_AP_ONLINE_DYN,
+				  "watchdog/nohz_hb:online",
+				  watchdog_nohz_hb_online_cpu,
+				  watchdog_nohz_hb_offline_cpu);
+
 	if (!watchdog_hardlockup_probe())
 		watchdog_hardlockup_available = true;
 	else
-- 
2.32.0

