Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437472;
	b=hCHQMKJjjYXU70Oqtyjy4uVQwnh+46LAFzDaZ+yYH0S/h4j1bqd8fkb8rvrmxJfvgymX
	 mk1AjHvSfcGloAjmVWKhWhYimo0IPsLbBJ49F4GiDh1y89JFgv+jgxqDDrZNIqERWjq+g
	 T9eg1nvkg3qeE0AzNKkZXnNe2qP0pacgoYCGSGW3ptuY/KIR2cmhiBt4U1yUfAu8GT7qr
	 6qE9zmiZ9PpXBN2X7UoOqiQSYRxgnWsCJn8QB4f+14c7pSgIop4CyjypRkPUtvKC+LzPa
	 FFvSML0LBaggdnbY9qPJR+JsKPrBaLelh3YtSfFwxU5bdmS+BW2X9IEtyd3P0Nbmceg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437472;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fKO4t+54p/JAe0+kdDvd+IS9lsOXPcg/ppe4UtcIGGY=;
	b=iT986qRvmzimsr65CAn1Cj/AxYUwmRfP50eywaErTR6gBctG56OPDdX1X0e/aSy9b8ms
	 LpiVLIBNs9k+M2RLQ/1kYCkGrxkPSi9WUonz6ebV284byHp7dDeVpE3P3b8JnIuzi6LJI
	 AQ7A1IyDVFMcV61RgTGSn3IyasSI+3L4ITx6lL6AKggtPrVdWTB+y6gs1wb07KSTSkvec
	 BCVIXbN20bgugHxp0C0lH/iuJ2shakVmcIFEPpifriWT3Hr5DMNyy5uAyDRQDwGBAiPFm
	 /xftDV1a2YOz3t6dxwi/UyCi5g5kPQcz/yiRWgwJjS6tZPkr87Xj4uxTCYYt1p050Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA300606A683
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 05:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA300606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso685739b3a.1
        for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 21:57:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437471; x=1799042271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fKO4t+54p/JAe0+kdDvd+IS9lsOXPcg/ppe4UtcIGGY=;
        b=q6SS46oVddIcu3q2By3hpP59XM1HlL4FJUqKSfgtiUqX/ssNlOhxBiUDsWFSkcA8p2
         BtFY8Ll0dHCzyCO/owbyw36pfUI4mT2pSrycKNuyBVHamvHzZLjJtSE8gyr8EApSu+Fq
         22OSCAhiBlxSTKRd5UAogleOExJnLzh+gHJN/wQZgXDTw4uVcura0LTHY43qf0FAe3jO
         97m9dwOQpp2vcmQ4CAnlwDnngHX0h2QIWnJgpx2T5ujeAbuLYuuD5g3eH0OVqDoZ+imy
         ceYI1+Q11y+N7xx/3Dl9Fr/Rt476DiYw7iGR239nQ/3kenyi4gZt2QYoC/ZUSIEFpJjS
         TO+Q==
X-Forwarded-Encrypted: i=1; AL+hErGp+Uxq24TE0NV3arMEzJtdDH1S1BV9YgZh5VpFKIKX8UWKPMiVNzscxKppz2QLIm2y0BegXUpkZv9QGEFRHaCM@vger.kernel.org
X-Gm-Message-State: AB4q+uFb4ogOE6GeZGW5DivEFKGkBoZClBFX2P5zVehsFW87t18+l7HR
	kOad47jW3zV6X2bUaePP7KQb7OXsJ6AEInX7xMhJD59EOfqlkdLxLaBD
X-Gm-Gg: AZFdTZdClNz8C6PSyOoz9QYuUAwg9g6hsnzd2yaJtXAzDUxC4NIlIFRNY1PzdON3n+D
	qq0MtiIQ/ChKjlm0wUtGJQHqVYWvsGLf3rhFtSqA0zVqJHsQkxlC3cnPdF82kHMNykw96R2O/Bf
	kWEBFn9PFOC3RZC5cq9D3z5xl2LboVeJaJ2GYpzJ3cfmKB68wY+2R10nn8lFrBsilX8y+w5UMPw
	AnRgROEV3yNG6pIp9h4keFMmZ6n4d26FHxBOJfCslST/6j5NzVXAWrjIna9+Kg+x9EuaKYPVGIY
	8iN9fdlRWqtJWI/yIQVe8Rmzl1Mkzigu/JYnL65/IaYkzfJYvIFVcKNIYIIXNStFVcIbLzOU5Qa
	2pWM5zLNdlzMeKVPPcCPZeGBPATBL5mUpHtxjYXnJ78DCIT2iaqNBoecm1v3jiV0ot4c/g9Ze2U
	eWTugluIrN/GPURkd/fO5rvfk3v8Ih0sTaU2x95U+4O6bBSx5TNGRfhuG/w824Yws/hPJrxRhzC
	uJ+7rRsYuemSVG65ATZM3KkqCr9rRuQHvkCoL5vzTVi/a4+TZ/SS7zgmh1Tgs2ECZURrM6FDlLo
	vRpqqFV6vITF4aMX5bzTQ43q7/2T4WOnxBmZT0ooysVb8TNardwpuZjm/XZbV6cCQgxGRd6X1cC
	4v5NtfmQE1W5citudhaaLpQ==
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr16205510a91.60.1798437470523;
        Sun, 27 Dec 2026 21:57:50 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.57.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:50 -0800 (PST)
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
Subject: [PATCH 6/7] watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor
Date: Mon, 28 Dec 2026 13:56:45 +0800
Message-Id: <20261228055646.13626-7-xiehongyu1@kylinos.cn>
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

Extend hardlockup diagnostics to address two arm64 blind spots:

1. Pseudo-cpuidle / illegal WFI lockups (Scenario S0): when a buddy CPU
   detects a remote hardlockup, log the target CPU's read-only
   idle_cpu() and tick_nohz_tick_stopped_cpu() state to distinguish
   legitimate deep cpuidle from an active kernel thread wedged in an
   IRQ-disabled WFI.
2. Isolated nohz_full cores (Scenario S4): provide cacheline-aligned
   per-CPU lockless heartbeat APIs (watchdog_nohz_heartbeat_register,
   unregister, kick) and /proc/sys/kernel/watchdog_nohz_thresh (default
   0, disabled) so housekeeping CPUs can externally monitor isolated
   polling loops with zero tick/NMI jitter and trigger a cross-CPU
   backtrace only when heartbeats stall past the threshold.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 Documentation/admin-guide/sysctl/kernel.rst |  13 ++
 include/linux/nmi.h                         |  14 ++
 kernel/watchdog.c                           | 209 +++++++++++++++++++-
 3 files changed, 235 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index dfa9b06c03de..1ffb793676d4 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1756,3 +1756,16 @@ The counter resets automatically whenever hrtimer interrupts advance.
 Valid values are 0 through 100 (default: 3). Setting this tunable to 0
 restores legacy unlimited exemptions. KGDB debugger sessions are
 exempted automatically.
+
+
+watchdog_nohz_thresh
+====================
+
+Timeout in seconds for external zero-jitter heartbeat monitoring of
+isolated (``nohz_full``) CPUs registered via
+``watchdog_nohz_heartbeat_register()``. Housekeeping CPUs periodically
+check registered per-CPU cacheline-aligned counters without injecting
+timer ticks or NMI interrupts onto the isolated CPU until a stall is
+detected, at which point a cross-CPU backtrace is triggered.
+
+Valid values are 0 through 600 (default: 0, disabled).
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index 805449f1fa79..b2c48ed3e82b 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -99,10 +99,24 @@ static inline void arch_touch_nmi_watchdog(void) { }
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 void watchdog_hardlockup_touch_cpu(unsigned int cpu);
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs);
+void watchdog_nohz_heartbeat_register(unsigned int cpu);
+void watchdog_nohz_heartbeat_unregister(unsigned int cpu);
+void watchdog_nohz_heartbeat_kick(void);
 #if IS_ENABLED(CONFIG_KUNIT)
 bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
 				 unsigned int budget, bool in_debugger);
+bool watchdog_is_illegal_wfi_suspect(int idle, bool tick_stopped);
+bool watchdog_nohz_hb_check_one(u64 cur_beats, u64 *saved_beats,
+				unsigned long *last_jiffies, bool *warned,
+				unsigned long now_jiffies,
+				unsigned long thresh_jiffies);
+bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu);
+u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu);
 #endif
+#else
+static inline void watchdog_nohz_heartbeat_register(unsigned int cpu) { }
+static inline void watchdog_nohz_heartbeat_unregister(unsigned int cpu) { }
+static inline void watchdog_nohz_heartbeat_kick(void) { }
 #endif
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index e665d567f775..23c6ac4544b3 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -24,6 +24,7 @@
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/nmi.h>
+#include <linux/spinlock.h>
 #include <linux/stop_machine.h>
 #include <linux/sysctl.h>
 #include <linux/tick.h>
@@ -150,6 +151,7 @@ __setup("nmi_watchdog=", hardlockup_panic_setup);
  * Setting to 0 restores legacy unlimited touch exemptions.
  */
 static unsigned int __read_mostly sysctl_watchdog_touch_budget = 3;
+static unsigned int __read_mostly sysctl_watchdog_nohz_thresh;
 
 static int __init watchdog_touch_budget_setup(char *str)
 {
@@ -284,6 +286,13 @@ static bool watchdog_hardlockup_consume_touch(unsigned int cpu)
 	return false;
 }
 
+VISIBLE_IF_KUNIT bool watchdog_is_illegal_wfi_suspect(int idle,
+						      bool tick_stopped)
+{
+	return !idle && !tick_stopped;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_is_illegal_wfi_suspect);
+
 static void watchdog_hardlockup_kick(void)
 {
 	int new_interrupts;
@@ -362,7 +371,19 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	 * get the message about the lockup out.
 	 */
 	this_cpu = smp_processor_id();
-	pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n", this_cpu, cpu);
+	if (cpu != this_cpu) {
+		int idle = idle_cpu(cpu);
+		bool tick_stopped = tick_nohz_tick_stopped_cpu(cpu);
+		bool wfi_suspect = watchdog_is_illegal_wfi_suspect(idle,
+								   tick_stopped);
+
+		pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u (idle_cpu=%d, tick_stopped=%d%s)\n",
+			 this_cpu, cpu, idle, tick_stopped,
+			 wfi_suspect ? ", active/possible-illegal-WFI" : "");
+	} else {
+		pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n",
+			 this_cpu, cpu);
+	}
 	printk_cpu_sync_get_irqsave(flags);
 
 	print_modules();
@@ -391,10 +412,184 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	per_cpu(watchdog_hardlockup_warned, cpu) = true;
 }
 
+/*
+ * Split the isolated nohz_full writer counter (beats) from the housekeeping
+ * monitor state (lock, saved_beats, last_advance_jiffies, registered, warned)
+ * onto separate SMP cache lines so 1 Hz housekeeping updates never dirty or
+ * invalidate the isolated CPU's L1D cache line.
+ */
+struct watchdog_nohz_hb_cnt {
+	atomic64_t beats;
+} ____cacheline_aligned_in_smp;
+
+struct watchdog_nohz_hb_mon {
+	raw_spinlock_t lock;
+	u64 saved_beats;
+	unsigned long last_advance_jiffies;
+	bool registered;
+	bool warned;
+} ____cacheline_aligned_in_smp;
+
+static DEFINE_PER_CPU(struct watchdog_nohz_hb_cnt, watchdog_nohz_hb_cnts);
+static DEFINE_PER_CPU(struct watchdog_nohz_hb_mon, watchdog_nohz_hb_mons) = {
+	.lock = __RAW_SPIN_LOCK_UNLOCKED(watchdog_nohz_hb_mons.lock),
+};
+
+static atomic_long_t watchdog_nohz_last_scan =
+	ATOMIC_LONG_INIT(INITIAL_JIFFIES - HZ);
+
+void watchdog_nohz_heartbeat_register(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_cnt *cnt;
+	struct watchdog_nohz_hb_mon *mon;
+	unsigned long flags;
+
+	if (cpu >= nr_cpu_ids)
+		return;
+	cnt = per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+	mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	mon->saved_beats = atomic64_read(&cnt->beats);
+	mon->last_advance_jiffies = jiffies;
+	mon->warned = false;
+	WRITE_ONCE(mon->registered, true);
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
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
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_unregister);
+
+static void watchdog_nohz_heartbeat_rearm_cpu(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_cnt *cnt = per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+	struct watchdog_nohz_hb_mon *mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	if (mon->registered) {
+		mon->saved_beats = atomic64_read(&cnt->beats);
+		mon->last_advance_jiffies = jiffies;
+		mon->warned = false;
+	}
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+}
+
+void watchdog_nohz_heartbeat_kick(void)
+{
+	/*
+	 * Callers are pinned polling loops on an isolated nohz_full CPU;
+	 * use raw_cpu_ptr() like arch_touch_nmi_watchdog() so preemptible
+	 * task-context polling loops do not trip CONFIG_DEBUG_PREEMPT.
+	 */
+	atomic64_inc(raw_cpu_ptr(&watchdog_nohz_hb_cnts.beats));
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_kick);
+
+VISIBLE_IF_KUNIT bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu)
+{
+	if (cpu >= nr_cpu_ids)
+		return false;
+	return READ_ONCE(per_cpu_ptr(&watchdog_nohz_hb_mons, cpu)->registered);
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_is_registered);
+
+VISIBLE_IF_KUNIT u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu)
+{
+	if (cpu >= nr_cpu_ids)
+		return 0;
+	return atomic64_read(&per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu)->beats);
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_read_beats);
+
+VISIBLE_IF_KUNIT bool watchdog_nohz_hb_check_one(u64 cur_beats, u64 *saved_beats,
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
+static void watchdog_nohz_check_stalls(void)
+{
+	unsigned int thresh = READ_ONCE(sysctl_watchdog_nohz_thresh);
+	unsigned long now = jiffies;
+	unsigned long prev;
+	unsigned int cpu;
+
+	if (!thresh)
+		return;
+
+	prev = atomic_long_read(&watchdog_nohz_last_scan);
+	if (time_before(now, prev + HZ))
+		return;
+	if (!atomic_long_try_cmpxchg(&watchdog_nohz_last_scan, &prev, now))
+		return;
+
+	for_each_online_cpu(cpu) {
+		struct watchdog_nohz_hb_cnt *cnt =
+			per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+		struct watchdog_nohz_hb_mon *mon =
+			per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+		unsigned long flags;
+		bool stalled = false;
+		u64 beats = 0;
+
+		if (!READ_ONCE(mon->registered))
+			continue;
+
+		raw_spin_lock_irqsave(&mon->lock, flags);
+		if (mon->registered) {
+			beats = atomic64_read(&cnt->beats);
+			stalled = watchdog_nohz_hb_check_one(beats,
+							     &mon->saved_beats,
+							     &mon->last_advance_jiffies,
+							     &mon->warned, now,
+							     secs_to_jiffies(thresh));
+		}
+		raw_spin_unlock_irqrestore(&mon->lock, flags);
+
+		if (stalled) {
+			pr_emerg("nohz_full CPU%u heartbeat stalled for >=%us (beats=%llu, idle_cpu=%d, tick_stopped=%d)\n",
+				 cpu, thresh, beats, idle_cpu(cpu),
+				 tick_nohz_tick_stopped_cpu(cpu));
+			trigger_single_cpu_backtrace(cpu);
+		}
+	}
+}
+
 #else /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
 static inline void watchdog_hardlockup_kick(void) { }
 static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
+static inline void watchdog_nohz_check_stalls(void) { }
+static inline void watchdog_nohz_heartbeat_rearm_cpu(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
@@ -914,6 +1109,7 @@ static enum hrtimer_restart watchdog_timer_fn(struct hrtimer *hrtimer)
 					1 : sysctl_softlockup_all_cpu_backtrace;
 
 	watchdog_hardlockup_kick();
+	watchdog_nohz_check_stalls();
 
 	/* kick the softlockup detector */
 	if (completion_done(this_cpu_ptr(&softlockup_completion))) {
@@ -1092,6 +1288,7 @@ static void softlockup_start_all(void)
 
 int lockup_detector_online_cpu(unsigned int cpu)
 {
+	watchdog_nohz_heartbeat_rearm_cpu(cpu);
 	if (cpumask_test_cpu(cpu, &watchdog_allowed_mask))
 		watchdog_enable(cpu);
 	return 0;
@@ -1315,6 +1512,7 @@ static int proc_watchdog_cpumask(const struct ctl_table *table, int write,
 static const int sixty = 60;
 #if defined(CONFIG_HARDLOCKUP_DETECTOR) && defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 static const int one_hundred = 100;
+static const int six_hundred = 600;
 #endif
 
 static const struct ctl_table watchdog_sysctls[] = {
@@ -1392,6 +1590,15 @@ static const struct ctl_table watchdog_sysctls[] = {
 		.extra1		= SYSCTL_ZERO,
 		.extra2		= (void *)&one_hundred,
 	},
+	{
+		.procname	= "watchdog_nohz_thresh",
+		.data		= &sysctl_watchdog_nohz_thresh,
+		.maxlen		= sizeof(unsigned int),
+		.mode		= 0644,
+		.proc_handler	= proc_douintvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= (void *)&six_hundred,
+	},
 #endif
 	{
 		.procname	= "hardlockup_panic",
-- 
2.32.0

