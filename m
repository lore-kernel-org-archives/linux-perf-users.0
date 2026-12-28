Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437482;
	b=StdHsNOS4FAX6uBQ27LGtPOZ5T2ImrAocFD/6QPewV+TPhcDCZfE0UA9+FH3L89cQix8
	 xSg9sjJeb01dF+0Ueg0RzH3ZoUOza+nuihJM0i8Nv6aP9OtNfMaVDHeiRrqndJFP2nIg4
	 1DVbSn5mMQpbflKnsnr2PVydkODpTiXOO6fPmF+lEe8bsABBxpAMFFLysuoHrQITbyEDX
	 ndB+C9jZrQS0Js6cm4RvkSenCEjs8y61kGihqjfDyK/BlYsBs3uKuwE6YYQulDxGjNwsy
	 QPC8O3CjkCyjDqRyrvsuQ8JjAcYaLvxq6hA/Tkeepf1KX+802V41MZEjd8CVLCcVVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437482;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rEeQe7QlPR4Syh8x8ZtsM+t78xBMmiH7Y3zXDHLsRe0=;
	b=0tMQdzcwz4Z8z1APeXDppJJGnMtqoBTJg9J0BN9TTF/xpn1IB1QQsJCyz2SdUJ4pguhV
	 We9Fk0ss48AgTaZMSImzAO6CrJtPd9pzHGsijvvZ7NXQ7mcPDu9K/EWCVO+JWYVnL3apJ
	 Q/7BxcAI3VWqcwfpRMqP+vO48WN52yjXG1l4Z8H3Fz/Qirsj8lfWwt6Y7mxvJAvDtKJ+k
	 4MXQPjlC0ur+S6cc/q82Cla9DBA2K7YNheFC0MISFOmbZFlyXjpd/NSSScKHb4Jwib/cA
	 c96R62d20M61/u1ESwwkZO6TFjmAiPHVu1R0bfyohiS5cKDmnSdiT87oB2gc8x7fVKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C5A606A684
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 05:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C5A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so1927007a91.0
        for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 21:58:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437481; x=1799042281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEeQe7QlPR4Syh8x8ZtsM+t78xBMmiH7Y3zXDHLsRe0=;
        b=ItOPSsB7eJ6RA/q2ZhP/RVhSx4GbNtUc9CCuysxPaUZ9rJmHB+QO2F1xiiZzgYq5YS
         HFfhbcX97LqvbyUqdXWqOFNcd919ged1iiC2j63jr8tRE1lz3toBK7gAalI4tQr6oRQj
         lrspULH/J/Y4LXAM4iun0/cnr7AK3+4hp/G+lXOWrQUDeJ/arrse3cGxNenK9e2b4Bb7
         z/m6Ew7yn9JZ1PVg7w/eabwXPPtKMchKAsPbWJCdedD1CXOTVA22YzS3xPZyezkYRVLP
         2NNIFOvN/VRC+OnQbBzZHzayXYk5Xc+DlmdOEsb99AXuO3TREno8hJgAXSbwao3xR5aT
         6gdw==
X-Forwarded-Encrypted: i=1; AL+hErFgGMVQanPjxyMpUDfWusI9QuoYcv9dbLc1D6+i7LEJMFJuKbXqnxALTbllr7n5IPpsIDlWd/iDwiHEtqyboH9V@vger.kernel.org
X-Gm-Message-State: AB4q+uH4QdGbFdNEnqnaGIL7xHsD+iveck6NXC7C2hg1FyiVHvEKgvDE
	B1mdjmeHY7cqzfQukQSwpNFTzh+rJiEXmc/kSc2VmEB7BOiuzdwHSrA+
X-Gm-Gg: AZFdTZcODhxZ2hSuYmDf9l9jGlqcT4SgmuYCr93d1+8xa0RjDkg3N2crii/PJ8Qs8Fs
	PgOaliu5rMAKsRHZ6yXl1jcFjFuMr3cRv7R11yPfiT6YsGPbFNkkmwsK3ALOBtk/fASoSEAEc4L
	iMmdN0moIXhiIyF9aDM9dRObR+modec5lpwpbSiv+DBq6FsWsFPmlR7mYkYklMkjRyP9qp6yTka
	lm+2WXelh3KFPi3K9SRVBphlGv5T6ZWr1mxfaVhgbjd3a6GNRj7POT9HYJIG68UWTEvmMQHgCxi
	MEiD4uB9mnZH+sQHB4s+wl531pbugwv/WSt+K5sAtWkGx88v3UAFee3JmKln59SO/tL0Zeey/eD
	4dL2qQk8qz+grdjLkKWY2goGokjfxMsfzF909XsAX5k75sjlvGLk/ksHqP+XPsuF9h+0YCCtmRq
	gJNPLwiubWnH+Gdqtwgi0Jdl0yTX55wIfBR+3QPlltBiFSv85bVlyRfu0drGw4PhGzUo6EQ8H+C
	HQnOsdXqMryotkZ/6r41UhkO6m4oULu0H2IdKienvkqqZc0MizpXIRjv/r9ReqPuWY5FZbBnCpc
	KriqTgrKvOajoRf6tDI4PR0+7EukufTHeHLCZD64/TxP1N70l0Aiz1dZubVmWtGKsUSP7mgTMb/
	wf2ai4vIBKI4RDK1f6vP9Ww==
X-Received: by 2002:a17:90b:17c9:b0:3bb:a7c0:662 with SMTP id 98e67ed59e1d1-3bbbb7d387fmr14179088a91.38.1798437480522;
        Sun, 27 Dec 2026 21:58:00 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:58:00 -0800 (PST)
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
Subject: [PATCH 7/7] lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup fault-injection tests
Date: Mon, 28 Dec 2026 13:56:46 +0800
Message-Id: <20261228055646.13626-8-xiehongyu1@kylinos.cn>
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

Add per-patch KUnit unit/white-box tests, primitive microbenchmark
instrumentation, and deterministic LKDTM fault-injection triggers for
all arm64 hardlockup blind-spot mitigations:

- kernel/watchdog_kunit.c (CONFIG_WATCHDOG_KUNIT_TEST): 12 KUnit unit
  and white-box tests covering Patch 1 (touch budget), Patch 2 (arm64
  PV_TIME_ST threshold & pause detection), Patch 3 (WDOG_STOP_ON_PANIC
  policy & atomic panic stop handler), Patch 4 (cpuhp stall state &
  step name resolution), Patch 5 (arm_pmuv3 watchdog cycle counter
  filter), and Patch 6 (illegal-WFI classifier & nohz_full per-CPU
  heartbeat APIs), plus debugfs watchdog_bench microbenchmark readout.
- drivers/misc/lkdtm/bugs.c: add HARDLOCKUP_TOUCH, HARDLOCKUP_DAIF,
  HARDLOCKUP_WFI, HARDLOCKUP_ALLCPU, CPUHP_AP_STALL, and NOHZ_HB_STALL
  crash types.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 drivers/misc/lkdtm/bugs.c | 103 ++++++++
 kernel/Makefile           |   1 +
 kernel/watchdog_kunit.c   | 485 ++++++++++++++++++++++++++++++++++++++
 lib/Kconfig.debug         |  14 ++
 4 files changed, 603 insertions(+)
 create mode 100644 kernel/watchdog_kunit.c

diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 7c799fef89a8..985423d63102 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -7,9 +7,12 @@
  */
 #include "lkdtm.h"
 #include <linux/cpu.h>
+#include <linux/cpuhotplug.h>
+#include <linux/delay.h>
 #include <linux/efi.h>
 #include <linux/list.h>
 #include <linux/hrtimer.h>
+#include <linux/nmi.h>
 #include <linux/sched.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/task_stack.h>
@@ -338,6 +341,100 @@ static void lkdtm_HARDLOCKUP(void)
 		cpu_relax();
 }
 
+static void lkdtm_HARDLOCKUP_TOUCH(void)
+{
+	local_irq_disable();
+	for (;;) {
+		touch_nmi_watchdog();
+		mdelay(100);
+	}
+}
+
+static void lkdtm_HARDLOCKUP_DAIF(void)
+{
+#ifdef CONFIG_ARM64
+	asm volatile("msr daifset, #2" ::: "memory");
+#else
+	local_irq_disable();
+#endif
+	for (;;)
+		cpu_relax();
+}
+
+static void lkdtm_HARDLOCKUP_WFI(void)
+{
+	local_irq_disable();
+	for (;;) {
+#ifdef CONFIG_ARM64
+		asm volatile("wfi" ::: "memory");
+#else
+		cpu_relax();
+#endif
+	}
+}
+
+static void lkdtm_allcpu_lockup_fn(void *unused)
+{
+	local_irq_disable();
+	for (;;)
+		cpu_relax();
+}
+
+static void lkdtm_HARDLOCKUP_ALLCPU(void)
+{
+	on_each_cpu(lkdtm_allcpu_lockup_fn, NULL, 0);
+}
+
+static int lkdtm_cpuhp_stall_cb(unsigned int cpu)
+{
+	unsigned long flags;
+
+	if (cpu == 0)
+		return 0;
+
+	local_irq_save(flags);
+	pr_info("lkdtm: CPU%u stalling inside cpuhp AP callback for 7s\n", cpu);
+	mdelay(7000);
+	local_irq_restore(flags);
+	return 0;
+}
+
+static void lkdtm_CPUHP_AP_STALL(void)
+{
+	int state;
+
+	state = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
+				  "lkdtm/cpuhp_ap_stall:online",
+				  lkdtm_cpuhp_stall_cb, NULL);
+	if (state < 0) {
+		pr_err("lkdtm: failed to register cpuhp stall state (%d)\n",
+		       state);
+		return;
+	}
+	cpuhp_remove_state_nocalls(state);
+}
+
+static void lkdtm_NOHZ_HB_STALL(void)
+{
+	unsigned int cpu = get_cpu();
+	int i;
+
+	pr_info("lkdtm: registering nohz_full heartbeat on CPU%u\n", cpu);
+	watchdog_nohz_heartbeat_register(cpu);
+	for (i = 0; i < 20; i++) {
+		watchdog_nohz_heartbeat_kick();
+		mdelay(50);
+	}
+	pr_info("lkdtm: stopping nohz_full heartbeat kicks on CPU%u for 4500ms\n",
+		cpu);
+	mdelay(4500);
+	watchdog_nohz_heartbeat_kick();
+	watchdog_nohz_heartbeat_unregister(cpu);
+	pr_info("lkdtm: unregistered nohz_full heartbeat on CPU%u cleanly\n",
+		cpu);
+	put_cpu();
+}
+
 static void __lkdtm_SMP_CALL_LOCKUP(void *unused)
 {
 	for (;;)
@@ -894,6 +991,12 @@ static struct crashtype crashtypes[] = {
 	CRASHTYPE(UNALIGNED_LOAD_STORE_WRITE),
 	CRASHTYPE(SOFTLOCKUP),
 	CRASHTYPE(HARDLOCKUP),
+	CRASHTYPE(HARDLOCKUP_TOUCH),
+	CRASHTYPE(HARDLOCKUP_DAIF),
+	CRASHTYPE(HARDLOCKUP_WFI),
+	CRASHTYPE(HARDLOCKUP_ALLCPU),
+	CRASHTYPE(CPUHP_AP_STALL),
+	CRASHTYPE(NOHZ_HB_STALL),
 	CRASHTYPE(SMP_CALL_LOCKUP),
 	CRASHTYPE(SPINLOCKUP),
 	CRASHTYPE(HUNG_TASK),
diff --git a/kernel/Makefile b/kernel/Makefile
index 68dd69072462..d74e368ac93e 100644
--- a/kernel/Makefile
+++ b/kernel/Makefile
@@ -143,6 +143,7 @@ obj-$(CONFIG_RESOURCE_KUNIT_TEST) += resource_kunit.o
 obj-$(CONFIG_CRED_KUNIT_TEST) += cred_kunit.o
 obj-$(CONFIG_SYSCTL_KUNIT_TEST) += sysctl-test.o
 obj-$(CONFIG_USER_NS_MAP_KUNIT_TEST) += tests/user_ns_map_kunit.o
+obj-$(CONFIG_WATCHDOG_KUNIT_TEST) += watchdog_kunit.o
 
 CFLAGS_kstack_erase.o += $(DISABLE_KSTACK_ERASE)
 CFLAGS_kstack_erase.o += $(call cc-option,-mgeneral-regs-only)
diff --git a/kernel/watchdog_kunit.c b/kernel/watchdog_kunit.c
new file mode 100644
index 000000000000..b6419a59259e
--- /dev/null
+++ b/kernel/watchdog_kunit.c
@@ -0,0 +1,485 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Per-patch KUnit unit & white-box tests and debugfs primitive microbenchmarks
+ * for arm64 hardlockup detection and debuggability extensions (Patches 1..6).
+ */
+
+#include <kunit/test.h>
+#include <kunit/visibility.h>
+#include <linux/cpuhotplug.h>
+#include <linux/cpumask.h>
+#include <linux/debugfs.h>
+#include <linux/errno.h>
+#include <linux/init.h>
+#include <linux/jiffies.h>
+#include <linux/ktime.h>
+#include <linux/kvm_para.h>
+#include <linux/module.h>
+#include <linux/nmi.h>
+#include <linux/perf_event.h>
+#include <linux/seq_file.h>
+#include <linux/types.h>
+#include <linux/watchdog.h>
+#ifdef CONFIG_ARM64
+#include <asm/paravirt.h>
+#endif
+#if IS_ENABLED(CONFIG_ARM_PMUV3)
+#include <linux/perf/arm_pmuv3.h>
+#endif
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
+
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+/* Patch 1 (S8): Normal hrtimer progress resets consecutive touch counter */
+static void p1_touch_budget_normal_advance_test(struct kunit *test)
+{
+	unsigned int consec = 2;
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(true, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 0U);
+}
+
+/* Patch 1 (S8): Consecutive touches without hrtimer progress exhaust budget */
+static void p1_touch_budget_exhaustion_test(struct kunit *test)
+{
+	unsigned int consec = 0;
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 1U);
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 2U);
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 3U);
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_touch_budget_allow(false, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 4U);
+}
+
+/* Patch 1 (S8): Budget == 0 preserves legacy unlimited touch exemptions */
+static void p1_touch_budget_zero_unlimited_test(struct kunit *test)
+{
+	unsigned int consec = 0;
+	int i;
+
+	for (i = 0; i < 10; i++)
+		KUNIT_EXPECT_TRUE(test,
+				  watchdog_touch_budget_allow(false, &consec,
+							      0, false));
+	KUNIT_EXPECT_EQ(test, consec, 0U);
+}
+
+/* Patch 1 (S8): Active KGDB debugger session stays exempt past budget */
+static void p1_touch_budget_debugger_exempt_test(struct kunit *test)
+{
+	unsigned int consec = 5;
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 2, true));
+	KUNIT_EXPECT_EQ(test, consec, 5U);
+}
+#endif /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
+
+#if defined(CONFIG_ARM64) && defined(CONFIG_PARAVIRT_TIME_ACCOUNTING)
+/* Patch 2 (S2): Steal-time pause threshold (2/5 * watchdog_thresh) & 1s floor */
+static void p2_arm64_pv_steal_thresh_calc_test(struct kunit *test)
+{
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(0), NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(1), NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(2), NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(10),
+			4ULL * NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(20),
+			8ULL * NSEC_PER_SEC);
+}
+
+/* Patch 2 (S2): Split-burst steal accumulation, trickle decay & rollback */
+static void p2_arm64_pv_steal_pause_detection_test(struct kunit *test)
+{
+	u64 last_steal = 0, last_mono = 0, accum = 0;
+	bool inited = false;
+	u64 thresh = 4ULL * NSEC_PER_SEC;
+	int i;
+
+	/* First sample initializes baseline without false positive */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(20ULL * NSEC_PER_SEC,
+						      100ULL * NSEC_PER_SEC,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+	KUNIT_EXPECT_TRUE(test, inited);
+	KUNIT_EXPECT_EQ(test, last_steal, 20ULL * NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Steady 5% trickle steal (0.2s per 4s tick) decays to 0.2s forever */
+	for (i = 1; i <= 30; i++) {
+		u64 s = (20ULL * NSEC_PER_SEC) + (u64)i * 200000000ULL;
+		u64 m = (100ULL * NSEC_PER_SEC) + (u64)i * 4ULL * NSEC_PER_SEC;
+
+		KUNIT_EXPECT_FALSE(test,
+				   arm64_pv_steal_check_pause(s, m, &last_steal,
+							      &last_mono,
+							      &accum, &inited,
+							      thresh));
+	}
+	KUNIT_EXPECT_EQ(test, accum, 200000000ULL);
+
+	/* Split host pause across two callers (2.2s + 2.2s >= 4.0s) triggers */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(last_steal + 2200000000ULL,
+						      last_mono + 2210000000ULL,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+	KUNIT_EXPECT_TRUE(test,
+			  arm64_pv_steal_check_pause(last_steal + 2200000000ULL,
+						     last_mono + 2210000000ULL,
+						     &last_steal, &last_mono,
+						     &accum, &inited, thresh));
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Back-to-back caller in same tick observes zero remaining delta */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(last_steal, last_mono + 1000ULL,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+
+	/* Live-migration steal counter rollback resets baseline cleanly */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(1ULL * NSEC_PER_SEC,
+						      last_mono + NSEC_PER_SEC,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+	KUNIT_EXPECT_EQ(test, last_steal, 1ULL * NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+}
+#endif
+
+#if IS_REACHABLE(CONFIG_WATCHDOG_CORE)
+struct mock_wdt_ctx {
+	int stop_calls;
+	int ret_code;
+};
+
+static int mock_wdt_start(struct watchdog_device *wdd)
+{
+	return 0;
+}
+
+static int mock_wdt_stop(struct watchdog_device *wdd)
+{
+	struct mock_wdt_ctx *ctx = watchdog_get_drvdata(wdd);
+
+	ctx->stop_calls++;
+	return ctx->ret_code;
+}
+
+static const struct watchdog_ops mock_wdt_ops = {
+	.owner = THIS_MODULE,
+	.start = mock_wdt_start,
+	.stop = mock_wdt_stop,
+};
+
+/* Patch 3 (S7): WDOG_STOP_ON_PANIC bit & module-parameter override policy */
+static void p3_watchdog_stop_on_panic_policy_test(struct kunit *test)
+{
+	struct watchdog_device wdd = { };
+
+	KUNIT_EXPECT_FALSE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+	watchdog_stop_on_panic(&wdd);
+	KUNIT_EXPECT_TRUE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* -1 preserves driver opt-in */
+	watchdog_apply_stop_on_panic_policy(&wdd, -1);
+	KUNIT_EXPECT_TRUE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* 0 forces policy off */
+	watchdog_apply_stop_on_panic_policy(&wdd, 0);
+	KUNIT_EXPECT_FALSE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* 1 forces policy on */
+	watchdog_apply_stop_on_panic_policy(&wdd, 1);
+	KUNIT_EXPECT_TRUE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+}
+
+/* Patch 3 (S7): Atomic panic stop handler clears WDOG_HW_RUNNING on success */
+static void p3_watchdog_panic_handler_mock_test(struct kunit *test)
+{
+	struct mock_wdt_ctx ctx = { .stop_calls = 0, .ret_code = 0 };
+	struct watchdog_device wdd = { .ops = &mock_wdt_ops };
+
+	watchdog_set_drvdata(&wdd, &ctx);
+
+	/* Inactive hardware watchdog is not stopped */
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 0);
+
+	/* Running hardware watchdog is stopped and WDOG_HW_RUNNING cleared */
+	set_bit(WDOG_HW_RUNNING, &wdd.status);
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 1);
+	KUNIT_EXPECT_FALSE(test, watchdog_hw_running(&wdd));
+
+	/* Failed stop preserves WDOG_HW_RUNNING bit */
+	ctx.ret_code = -EIO;
+	set_bit(WDOG_HW_RUNNING, &wdd.status);
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), -EIO);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 2);
+	KUNIT_EXPECT_TRUE(test, watchdog_hw_running(&wdd));
+}
+#endif /* CONFIG_WATCHDOG_CORE */
+
+#ifdef CONFIG_SMP
+/* Patch 4 (S6): CPU hotplug AP stall state selector & step name lookup */
+static void p4_cpuhp_ap_stall_state_and_name_test(struct kunit *test)
+{
+	const char *name;
+
+	/* Active callback overrides post-decremented teardown st->state */
+	KUNIT_EXPECT_EQ(test,
+			cpuhp_ap_stall_state(false, CPUHP_AP_ONLINE_DYN,
+					     CPUHP_INVALID,
+					     CPUHP_AP_ONLINE_DYN - 1),
+			CPUHP_AP_ONLINE_DYN);
+
+	/* Idle multi-step fallback when no callback is currently active */
+	KUNIT_EXPECT_EQ(test,
+			cpuhp_ap_stall_state(false, CPUHP_INVALID,
+					     CPUHP_AP_ONLINE_DYN,
+					     CPUHP_TEARDOWN_CPU),
+			CPUHP_TEARDOWN_CPU);
+
+	/* Single-callback mode fallback when no callback is currently active */
+	KUNIT_EXPECT_EQ(test,
+			cpuhp_ap_stall_state(true, CPUHP_INVALID,
+					     CPUHP_AP_ONLINE_DYN,
+					     CPUHP_TEARDOWN_CPU),
+			CPUHP_AP_ONLINE_DYN);
+
+	name = cpuhp_ap_stall_step_name(CPUHP_TEARDOWN_CPU);
+	KUNIT_ASSERT_NOT_NULL(test, name);
+	KUNIT_EXPECT_NE(test, strcmp(name, "unnamed"), 0);
+
+	/* Out-of-bounds state safely falls back to "unnamed" */
+	KUNIT_EXPECT_STREQ(test,
+			   cpuhp_ap_stall_step_name((enum cpuhp_state)9999),
+			   "unnamed");
+}
+#endif /* CONFIG_SMP */
+
+#if IS_ENABLED(CONFIG_ARM_PMUV3)
+static void dummy_wdog_overflow(struct perf_event *event,
+				struct perf_sample_data *data,
+				struct pt_regs *regs)
+{
+}
+
+/* Patch 5 (S5): arm_pmuv3 watchdog cycle counter reservation predicate */
+static void p5_arm_pmuv3_watchdog_event_filter_test(struct kunit *test)
+{
+	struct perf_event *ev;
+
+	ev = kunit_kzalloc(test, sizeof(*ev), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ev);
+
+	/* Exact kernel hardlockup watchdog CPU_CYCLES signature -> true */
+	ev->attach_state = 0;
+	ev->attr.pinned = 1;
+	ev->overflow_handler = dummy_wdog_overflow;
+	ev->attr.type = PERF_TYPE_HARDWARE;
+	ev->attr.config = PERF_COUNT_HW_CPU_CYCLES;
+	KUNIT_EXPECT_TRUE(test, armv8pmu_is_watchdog_cycle_event(ev));
+
+	/* Task-attached userspace pinned cycle event -> false */
+	ev->attach_state = PERF_ATTACH_TASK;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+	ev->attach_state = 0;
+
+	/* Unpinned kernel cycle event -> false */
+	ev->attr.pinned = 0;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+	ev->attr.pinned = 1;
+
+	/* Counting-only kernel event without overflow handler -> false */
+	ev->overflow_handler = NULL;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+	ev->overflow_handler = dummy_wdog_overflow;
+
+	/* Non-cycle hardware event (e.g. instructions) -> false */
+	ev->attr.config = PERF_COUNT_HW_INSTRUCTIONS;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+}
+#endif /* CONFIG_ARM_PMUV3 */
+
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+/* Patch 6 (S0): 2x2 truth table for active/possible-illegal-WFI classification */
+static void p6_s0_illegal_wfi_classify_test(struct kunit *test)
+{
+	KUNIT_EXPECT_TRUE(test, watchdog_is_illegal_wfi_suspect(0, false));
+	KUNIT_EXPECT_FALSE(test, watchdog_is_illegal_wfi_suspect(1, false));
+	KUNIT_EXPECT_FALSE(test, watchdog_is_illegal_wfi_suspect(1, true));
+	KUNIT_EXPECT_FALSE(test, watchdog_is_illegal_wfi_suspect(0, true));
+}
+
+/* Patch 6 (S4): nohz_full heartbeat FSM & live per-CPU register/kick/unregister */
+static void p6_s4_nohz_heartbeat_stall_and_api_test(struct kunit *test)
+{
+	u64 saved = 10;
+	unsigned long last_j = 1000;
+	unsigned long thresh = 5 * HZ;
+	bool warned = false;
+	unsigned int cpu;
+	u64 b0, b1;
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						      &warned, 1000 + 2 * HZ,
+						      thresh));
+	KUNIT_EXPECT_EQ(test, saved, 11ULL);
+	KUNIT_EXPECT_EQ(test, last_j, 1000UL + 2 * HZ);
+	KUNIT_EXPECT_FALSE(test, warned);
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						      &warned, 1000 + 6 * HZ,
+						      thresh));
+	KUNIT_EXPECT_FALSE(test, warned);
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						     &warned, 1000 + 7 * HZ,
+						     thresh));
+	KUNIT_EXPECT_TRUE(test, warned);
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						      &warned, 1000 + 8 * HZ,
+						      thresh));
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(12, &saved, &last_j,
+						      &warned, 1000 + 9 * HZ,
+						      thresh));
+	KUNIT_EXPECT_FALSE(test, warned);
+
+	/* Live per-CPU API & out-of-range CPU safety check */
+	watchdog_nohz_heartbeat_register(nr_cpu_ids + 4);
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_heartbeat_is_registered(nr_cpu_ids));
+
+	cpu = get_cpu();
+	b0 = watchdog_nohz_heartbeat_read_beats(cpu);
+	watchdog_nohz_heartbeat_register(cpu);
+	KUNIT_EXPECT_TRUE(test, watchdog_nohz_heartbeat_is_registered(cpu));
+	watchdog_nohz_heartbeat_kick();
+	b1 = watchdog_nohz_heartbeat_read_beats(cpu);
+	KUNIT_EXPECT_EQ(test, b1, b0 + 1);
+	watchdog_nohz_heartbeat_unregister(cpu);
+	KUNIT_EXPECT_FALSE(test, watchdog_nohz_heartbeat_is_registered(cpu));
+	put_cpu();
+}
+#endif /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
+
+static struct kunit_case watchdog_kunit_cases[] = {
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+	KUNIT_CASE(p1_touch_budget_normal_advance_test),
+	KUNIT_CASE(p1_touch_budget_exhaustion_test),
+	KUNIT_CASE(p1_touch_budget_zero_unlimited_test),
+	KUNIT_CASE(p1_touch_budget_debugger_exempt_test),
+#endif
+#if defined(CONFIG_ARM64) && defined(CONFIG_PARAVIRT_TIME_ACCOUNTING)
+	KUNIT_CASE(p2_arm64_pv_steal_thresh_calc_test),
+	KUNIT_CASE(p2_arm64_pv_steal_pause_detection_test),
+#endif
+#if IS_REACHABLE(CONFIG_WATCHDOG_CORE)
+	KUNIT_CASE(p3_watchdog_stop_on_panic_policy_test),
+	KUNIT_CASE(p3_watchdog_panic_handler_mock_test),
+#endif
+#ifdef CONFIG_SMP
+	KUNIT_CASE(p4_cpuhp_ap_stall_state_and_name_test),
+#endif
+#if IS_ENABLED(CONFIG_ARM_PMUV3)
+	KUNIT_CASE(p5_arm_pmuv3_watchdog_event_filter_test),
+#endif
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+	KUNIT_CASE(p6_s0_illegal_wfi_classify_test),
+	KUNIT_CASE(p6_s4_nohz_heartbeat_stall_and_api_test),
+#endif
+	{}
+};
+
+static struct kunit_suite watchdog_kunit_suite = {
+	.name = "watchdog-hardlockup-debug",
+	.test_cases = watchdog_kunit_cases,
+};
+
+kunit_test_suite(watchdog_kunit_suite);
+
+#if defined(CONFIG_DEBUG_FS) && defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
+static int watchdog_bench_show(struct seq_file *m, void *v)
+{
+	const int iters = 200000;
+	unsigned int consec = 0;
+	u64 saved = 0, t0, dt;
+	unsigned long last_j = jiffies;
+	bool warned = false, acc = false;
+	int i;
+
+	t0 = ktime_get_ns();
+	for (i = 0; i < iters; i++)
+		acc ^= watchdog_touch_budget_allow((i & 1) != 0, &consec,
+						   3, false);
+	dt = ktime_get_ns() - t0;
+	seq_printf(m, "KBENCH touch_budget_allow_ns_x100=%llu iters=%d acc=%d\n",
+		   div_u64(dt * 100ULL, iters), iters, (int)acc);
+
+#ifdef CONFIG_ARM64
+	t0 = ktime_get_ns();
+	for (i = 0; i < iters; i++)
+		acc ^= kvm_check_and_clear_guest_paused();
+	dt = ktime_get_ns() - t0;
+	seq_printf(m, "KBENCH kvm_guest_paused_ns_x100=%llu iters=%d acc=%d\n",
+		   div_u64(dt * 100ULL, iters), iters, (int)acc);
+#endif
+
+	t0 = ktime_get_ns();
+	for (i = 0; i < iters; i++)
+		watchdog_nohz_heartbeat_kick();
+	dt = ktime_get_ns() - t0;
+	seq_printf(m, "KBENCH nohz_hb_kick_ns_x100=%llu iters=%d\n",
+		   div_u64(dt * 100ULL, iters), iters);
+
+	t0 = ktime_get_ns();
+	for (i = 0; i < iters; i++)
+		acc ^= watchdog_nohz_hb_check_one((u64)i, &saved, &last_j,
+						  &warned, last_j + 1, 5 * HZ);
+	dt = ktime_get_ns() - t0;
+	seq_printf(m, "KBENCH nohz_hb_check_one_ns_x100=%llu iters=%d acc=%d\n",
+		   div_u64(dt * 100ULL, iters), iters, (int)acc);
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(watchdog_bench);
+
+static struct dentry *watchdog_bench_dentry;
+
+static int __init watchdog_bench_debugfs_init(void)
+{
+	watchdog_bench_dentry = debugfs_create_file("watchdog_bench", 0444,
+						    NULL, NULL,
+						    &watchdog_bench_fops);
+	return 0;
+}
+late_initcall(watchdog_bench_debugfs_init);
+
+static void __exit watchdog_bench_debugfs_exit(void)
+{
+	debugfs_remove(watchdog_bench_dentry);
+}
+module_exit(watchdog_bench_debugfs_exit);
+#endif /* CONFIG_DEBUG_FS && CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
+
+MODULE_DESCRIPTION("KUnit tests for hardlockup debuggability extensions");
+MODULE_LICENSE("GPL");
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index ad803ac4bd3a..72bad89bef40 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2860,6 +2860,20 @@ config SYSCTL_KUNIT_TEST
 
 	  If unsure, say N.
 
+config WATCHDOG_KUNIT_TEST
+	tristate "KUnit test for hardlockup watchdog debuggability extensions" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	depends on WATCHDOG_CORE || !WATCHDOG_CORE
+	default KUNIT_ALL_TESTS
+	help
+	  This builds the per-patch KUnit unit and white-box test suite
+	  covering hardlockup touch budget limits (S8), arm64 PV_TIME_ST
+	  guest pause detection (S2), WDOG_STOP_ON_PANIC (S7), cpuhp AP
+	  stall diagnostics (S6), arm_pmuv3 cycle counter reservation (S5),
+	  and cross-CPU illegal-WFI / nohz_full heartbeat monitoring (S0/S4).
+
+	  If unsure, say N.
+
 config ERRSEQ_KUNIT_TEST
 	tristate "KUnit test for errseq" if !KUNIT_ALL_TESTS
 	depends on KUNIT
-- 
2.32.0

