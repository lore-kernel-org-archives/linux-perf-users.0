Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498575;
	b=VvZbnBe1BvqkbV7fFisdsM8mqexA4UTJcHuOnoK1nFwh1SpZBJGll817/myUkqCAZPxa
	 69KSWFeLmi+Mipg8jB0iUPNOwlMg3HDnuhgeRQr4zClGdk4kVFMM0SNcC++W/MUWs5MyE
	 Vdk5yNSdcPM5ASdFL9BrNeQJfM4nKfcqkI+e1TUYLF8szVA4tdcn+9QmUEyJMR3ixzbsX
	 VPmf6UMTRHysfgPqkFGDecZ4XyYyf4D2lC2FLqQshCfAf+V3gihTRGPIquWiOUzFN4+l0
	 GcFF2+cxizveJPdT6xsnOZUGvgFpu8WHTr6i/4Sb/bLay5VpAP5F1fyJgpXeKc2cXcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498575;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yEt/wE0NEddI6b1s+VnPxHvLIzTDraTDHPgJ3Lw2RQg=;
	b=HJxKdnMuSIjZIT+umZ70JPN2Qt4gvrsYn9X/FTiHP59md1l+uhnyHkFleaD0eZQTQm02
	 jWu/9B+a1P6zVSncAOLlXFIKYOCs1qPBkDqV8UwLBEzTLmXGTsr3f+zHDis74XAtLezqB
	 n3ejRec9C58j8M+s3kEnTZtUJ5hwR7WB1eT2GN/0GN5PHKZ8zf7sCPSeG6/snYnN6fQxm
	 IZxSagIbCJv0Ag+NGVpn8SQZ+drAj3MWouB7no+aehcc885iY4TBUaDIm/QiPUEArQhH9
	 6nfbH6TAOprzr6mznoLQqBo/gVvxs7Rr+LWasWOqCs0JgB4Jgy0lyi2W8up77xWc9TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8D7606A682
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 22:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B8D7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f77259413aso29591125ad.0
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 14:56:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498574; x=1799103374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yEt/wE0NEddI6b1s+VnPxHvLIzTDraTDHPgJ3Lw2RQg=;
        b=dR45qfGAKVtKrNZwOgtKP3K4+wjtK1orfiYyFCt89/NMC3B4YWgbMPUURwX2xuHppG
         by0uRTZpZDLo+C9NQfty6uZ6XtWCLV1XJlFZrCLBHEeArjG87I+6VKsCqhY5bB0M+JSY
         rPmIEfrML4oUO8SkyE7N6Dadq4mzrpi3TJDj5hb+dpit9vmqwT6oqoQiOD4dWU+5sRiV
         YR0Rf9nCSFJBe3o5An6MJBV07YzNxj4x82RhK9WSX37wdm1Bjz6TZO3QqKI2/4wEE/Im
         KwAnOMkY8/brXRj/alSc5xZbJ8nOg2pI8WQFMkaBjctFR4Eno7qpGm36whgLM2cibq9Q
         S1Vg==
X-Forwarded-Encrypted: i=1; AL+hErFh97/U/T6FI0Nf4e1AWyZ5915vpZ/pGU0AeqfG1a0rJbbXQWEOz0k2fTlZL03bpwaARuAKRKYMJX01aVb4j2RE@vger.kernel.org
X-Gm-Message-State: AB4q+uFuIs0fa/kpS7Spq97KXm6WXbw0udk7bTVQJ5OwWBlwpb/OXso+
	5vKKy6HZnEInQYr6/mRD5QzTwOgCZEKNJIHKaRs12/YfMJzkD63qiYcP
X-Gm-Gg: AZFdTZdHGKLnTSJMxqjEC1koXLcgfBUwbQc7k0DZ6O9TIgZ32Tst20M7TdxMEjm8r7J
	3LeYvfUTi/PnjKwT4eJCyI9T6YH2cB4kvk71baOgHxNCK520+0Moqj0MqXLm64qwXz/yZEa9xJT
	DPvnClNGQpN3esyzsgz2v6oYoBbTUlx9XP1d9/mxuXgFMv2Ad0ZElHLUXlE1nq75RZxanQwtxfU
	9f5P0iYeWZoEoT/KCpD0DbT888DD9afLYgzUji4EqGgGq7PZHSlxTlW1D6tNBkNBIkR0btUhp1X
	uyGvbNWgwI3HanPPC34XGDTPKMb0i7TAofdVWT6vg6dSW4ZhbcVb+Bc20sjo2t52nLmdjuo9CwF
	NFAfJOnOOoPS7+b3UbMUk9oqIeye2IF50yuiu8OGYGGPLUE3LZpQQ6R2I+zARd4BWzAunT1WK8v
	gakrirVdfA/P61/M/D5fJQ+fq8C+vUdDau7itynTzoCja3wvICzq93/+f7xEOJ2kHyjEEnbYneW
	iLuvXILWFSTB40GNoPvZxU6KGiqiTWek6dtFueNBXoGx83RzI+tNaKTFA+ngtz274sl+kVBz4v9
	wxhV4q02tOjCXBSMGj9jXXz9ze3tKN8qMULpIFXs725t39xl9rBk+2cqDdGmNbymYJI7v0zW+/Z
	x
X-Received: by 2002:a17:902:da8b:b0:2f7:6f9b:7526 with SMTP id d9443c01a7336-2f77236ec85mr166415755ad.36.1798498573464;
        Mon, 28 Dec 2026 14:56:13 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm178314165ad.53.2026.12.28.14.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:56:13 -0800 (PST)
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
Subject: [PATCH v3 5/7] perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
Date: Tue, 29 Dec 2026 06:55:10 +0800
Message-Id: <20261228225512.92926-6-xiehongyu1@kylinos.cn>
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

On arm64 platforms using CONFIG_HARDLOCKUP_DETECTOR_PERF with NMI-capable
PMU interrupts, pinned userspace or profiling CPU_CYCLES events can
occupy PMCCNTR_EL0 and exhaust hardware counters, causing hardlockup
watchdog scheduling or hotplug re-enablement to fail with -EAGAIN and
move into PERF_EVENT_STATE_ERROR.

Add a read-only (0444) module parameter reserve_cycle_for_watchdog
(enabled by default when CONFIG_HARDLOCKUP_DETECTOR_PERF=y) in
arm_pmuv3 and document arm_pmuv3.reserve_cycle_for_watchdog= in
kernel-parameters.txt. Record per-PMU NMI delivery capability in
armpmu->irq_is_nmi across supported CPUs upon PMU registration and ACPI
CPU association. When reservation is enabled on an NMI-capable PMU with
sufficient general-purpose counters (requiring at least 2 GP counters
when redirecting 64-bit cycle events to a chained even/odd counter pair
on pre-FEAT_PMUv3p5 PMUs) and the perf hardlockup watchdog uses
CPU_CYCLES (hardlockup_detector_perf_uses_cycles()), non-watchdog
CPU_CYCLES events (identified via
hardlockup_detector_perf_is_watchdog_event()) decline PMCCNTR_EL0 in
armv8pmu_can_use_pmccntr() and fall back to general-purpose
programmable counters (while rejecting 64-bit direct user-access cycle
events on pre-ARMv8.5 PMUs lacking FEAT_PMUv3p5 long event counters),
keeping PMCCNTR_EL0 available for the kernel hardlockup watchdog.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         | 11 +++
 drivers/perf/arm_pmu.c                        | 39 +++++++++--
 drivers/perf/arm_pmu_acpi.c                   |  1 +
 drivers/perf/arm_pmuv3.c                      | 69 +++++++++++++++++--
 include/linux/nmi.h                           | 19 +++++
 include/linux/perf/arm_pmu.h                  |  2 +
 include/linux/perf/arm_pmuv3.h                |  5 ++
 kernel/watchdog_perf.c                        | 62 +++++++++++++++++
 8 files changed, 196 insertions(+), 12 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a6869aca7697..73a2abd2fc04 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -595,6 +595,17 @@ Kernel parameters
 	arm64.nowfxt    [ARM64] Unconditionally disable Wait For Event with
 			Timeout and Wait For Interrupt with Timeout support
 
+	arm_pmuv3.reserve_cycle_for_watchdog=
+			[ARM64,PERF]
+			Format: <bool>
+			Reserve the dedicated 64-bit cycle counter
+			(PMCCNTR_EL0) for the kernel perf hardlockup
+			watchdog when CONFIG_HARDLOCKUP_DETECTOR_PERF is
+			enabled so non-watchdog CPU_CYCLES events allocate
+			general-purpose programmable counters instead
+			(default: Y if CONFIG_HARDLOCKUP_DETECTOR_PERF=y,
+			otherwise N).
+
 	ataflop=	[HW,M68k]
 
 	atkbd.extra=	[HW] Enable extra LEDs and keys on IBM RapidAccess,
diff --git a/drivers/perf/arm_pmu.c b/drivers/perf/arm_pmu.c
index 115069565389..d392461fa07f 100644
--- a/drivers/perf/arm_pmu.c
+++ b/drivers/perf/arm_pmu.c
@@ -614,6 +614,35 @@ armpmu_find_irq_ops(const struct cpumask *affinity, int irq)
 	return ops;
 }
 
+static int armpmu_get_cpu_irq(struct arm_pmu *pmu, int cpu)
+{
+	struct pmu_hw_events __percpu *hw_events = pmu->hw_events;
+
+	return per_cpu(hw_events->irq, cpu);
+}
+
+void armpmu_update_irq_nmi(struct arm_pmu *pmu)
+{
+	bool has_irq = false, all_nmi = true;
+	int cpu;
+
+	for_each_cpu(cpu, &pmu->supported_cpus) {
+		const struct pmu_irq_ops *ops;
+
+		if (!armpmu_get_cpu_irq(pmu, cpu)) {
+			all_nmi = false;
+			break;
+		}
+		has_irq = true;
+		ops = per_cpu(cpu_irq_ops, cpu);
+		if (ops != &pmunmi_ops && ops != &percpu_pmunmi_ops) {
+			all_nmi = false;
+			break;
+		}
+	}
+	WRITE_ONCE(pmu->irq_is_nmi, has_irq && all_nmi);
+}
+
 void armpmu_free_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu)
 {
 	if (per_cpu(cpu_irq, cpu) == 0)
@@ -625,6 +654,8 @@ void armpmu_free_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu)
 
 	per_cpu(cpu_irq, cpu) = 0;
 	per_cpu(cpu_irq_ops, cpu) = NULL;
+	if (*per_cpu_ptr(armpmu, cpu))
+		armpmu_update_irq_nmi(*per_cpu_ptr(armpmu, cpu));
 }
 
 int armpmu_request_irq(struct arm_pmu * __percpu *pcpu_armpmu, int irq, int cpu)
@@ -697,12 +728,6 @@ int armpmu_request_irq(struct arm_pmu * __percpu *pcpu_armpmu, int irq, int cpu)
 	return err;
 }
 
-static int armpmu_get_cpu_irq(struct arm_pmu *pmu, int cpu)
-{
-	struct pmu_hw_events __percpu *hw_events = pmu->hw_events;
-	return per_cpu(hw_events->irq, cpu);
-}
-
 bool arm_pmu_irq_is_nmi(void)
 {
 	return has_nmi;
@@ -942,6 +967,8 @@ int armpmu_register(struct arm_pmu *pmu)
 	if (!pmu->set_event_filter)
 		pmu->pmu.capabilities |= PERF_PMU_CAP_NO_EXCLUDE;
 
+	armpmu_update_irq_nmi(pmu);
+
 	ret = perf_pmu_register(&pmu->pmu, pmu->name, -1);
 	if (ret)
 		goto out_destroy;
diff --git a/drivers/perf/arm_pmu_acpi.c b/drivers/perf/arm_pmu_acpi.c
index ca6bf8f86cfe..2746f8289a76 100644
--- a/drivers/perf/arm_pmu_acpi.c
+++ b/drivers/perf/arm_pmu_acpi.c
@@ -305,6 +305,7 @@ static void arm_pmu_acpi_associate_pmu_cpu(struct arm_pmu *pmu,
 	}
 
 	cpumask_set_cpu(cpu, &pmu->supported_cpus);
+	armpmu_update_irq_nmi(pmu);
 }
 
 /*
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 6dff978deca3..e5aaaf6d7ec7 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -18,19 +18,27 @@
 #include <linux/acpi.h>
 #include <linux/bitfield.h>
 #include <linux/clocksource.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
+#include <linux/nmi.h>
 #include <linux/of.h>
 #include <linux/perf/arm_pmu.h>
 #include <linux/perf/arm_pmuv3.h>
 #include <linux/platform_device.h>
 #include <linux/sched_clock.h>
 #include <linux/smp.h>
-#include <linux/nmi.h>
 
 #include "arm_brbe.h"
 
 /* ARMv8 Cortex-A53 specific event types. */
 #define ARMV8_A53_PERFCTR_PREF_LINEFILL				0xC2
 
+static bool reserve_cycle_for_watchdog =
+	IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF);
+module_param(reserve_cycle_for_watchdog, bool, 0444);
+MODULE_PARM_DESC(reserve_cycle_for_watchdog,
+		 "Reserve PMCCNTR_EL0 for kernel hardlockup watchdog cycle event");
+
 /* ARMv8 Cavium ThunderX specific event types. */
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_MISS_ST			0xE9
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_PREF_ACCESS		0xEA
@@ -983,16 +991,62 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc,
 	return -EAGAIN;
 }
 
+VISIBLE_IF_KUNIT bool
+armv8pmu_is_watchdog_cycle_event(struct perf_event *event)
+{
+	if (hardlockup_detector_perf_is_watchdog_event(event))
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);
+
+static bool armv8pmu_cycle_reserved_for_watchdog(struct arm_pmu *armpmu,
+						 struct perf_event *event,
+						 int cpu)
+{
+	unsigned int min_gp;
+
+	if (!IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) ||
+	    !reserve_cycle_for_watchdog || !READ_ONCE(armpmu->irq_is_nmi))
+		return false;
+
+	if (armv8pmu_is_watchdog_cycle_event(event))
+		return false;
+
+	if (!hardlockup_detector_perf_uses_cycles(cpu, &armpmu->supported_cpus,
+						  ARMV8_PMU_EVTYPE_EVENT,
+						  ARMV8_PMUV3_PERFCTR_CPU_CYCLES))
+		return false;
+
+	/*
+	 * Pre-FEAT_PMUv3p5 64-bit cycle events require an even/odd chainable
+	 * pair of general-purpose counters; only reserve PMCCNTR_EL0 if the
+	 * PMU has enough GP counters to host the redirected event.
+	 */
+	min_gp = (!armv8pmu_has_long_event(armpmu) &&
+		  armv8pmu_event_is_64bit(event)) ? 2 : 1;
+
+	return bitmap_weight(armpmu->cntr_mask, ARMV8_PMU_CYCLE_IDX) >= min_gp;
+}
+
 static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 				     struct perf_event *event)
 {
 	struct arm_pmu *cpu_pmu = to_arm_pmu(event->pmu);
 	struct hw_perf_event *hwc = &event->hw;
 	unsigned long evtype = hwc->config_base & ARMV8_PMU_EVTYPE_EVENT;
+	int cpu = event->cpu;
 
 	if (evtype != ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
 		return false;
 
+	if (cpu < 0 && cpuc == raw_cpu_ptr(cpu_pmu->hw_events))
+		cpu = raw_smp_processor_id();
+
+	if (armv8pmu_cycle_reserved_for_watchdog(cpu_pmu, event, cpu))
+		return false;
+
 	/*
 	 * A CPU_CYCLES event with threshold counting cannot use PMCCNTR_EL0
 	 * since it lacks threshold support.
@@ -1024,12 +1078,13 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 	if (armv8pmu_can_use_pmccntr(cpuc, event)) {
 		if (!test_and_set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
 			return ARMV8_PMU_CYCLE_IDX;
-		else if (armv8pmu_event_is_64bit(event) &&
-			   armv8pmu_event_want_user_access(event) &&
-			   !armv8pmu_has_long_event(cpu_pmu))
-				return -EAGAIN;
 	}
 
+	if (armv8pmu_event_is_64bit(event) &&
+	    armv8pmu_event_want_user_access(event) &&
+	    !armv8pmu_has_long_event(cpu_pmu))
+		return -EAGAIN;
+
 	/*
 	 * Always prefer to place a instruction counter into the instruction counter,
 	 * but don't expose the instruction counter to userspace access as userspace
@@ -1250,7 +1305,9 @@ static int __armv8_pmuv3_map_event(struct perf_event *event,
 			return -EINVAL;
 		if (armv8pmu_event_is_64bit(event) &&
 		    (hw_event_id != ARMV8_PMUV3_PERFCTR_CPU_CYCLES ||
-		     armpmu->avoid_pmccntr) &&
+		     armpmu->avoid_pmccntr ||
+		     armv8pmu_cycle_reserved_for_watchdog(armpmu, event,
+							  event->cpu)) &&
 		    !armv8pmu_has_long_event(armpmu))
 			return -EOPNOTSUPP;
 
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index 805449f1fa79..27c40e7f8bff 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -106,15 +106,34 @@ bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
 #endif
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
+struct cpumask;
+struct perf_event;
 extern void hardlockup_detector_perf_stop(void);
 extern void hardlockup_detector_perf_restart(void);
 extern void hardlockup_config_perf_event(const char *str);
 extern void hardlockup_detector_perf_adjust_period(u64 period);
+bool hardlockup_detector_perf_is_watchdog_event(const struct perf_event *event);
+bool hardlockup_detector_perf_uses_cycles(int cpu,
+					  const struct cpumask *pmu_cpus,
+					  u64 raw_mask, u64 raw_cycles);
 #else
+struct cpumask;
+struct perf_event;
 static inline void hardlockup_detector_perf_stop(void) { }
 static inline void hardlockup_detector_perf_restart(void) { }
 static inline void hardlockup_config_perf_event(const char *str) { }
 static inline void hardlockup_detector_perf_adjust_period(u64 period) { }
+static inline bool hardlockup_detector_perf_is_watchdog_event(const struct perf_event *event)
+{
+	return false;
+}
+
+static inline bool
+hardlockup_detector_perf_uses_cycles(int cpu, const struct cpumask *pmu_cpus,
+				     u64 raw_mask, u64 raw_cycles)
+{
+	return false;
+}
 #endif
 
 void watchdog_hardlockup_stop(void);
diff --git a/include/linux/perf/arm_pmu.h b/include/linux/perf/arm_pmu.h
index 02d2c7f45b52..d27cf3d01c74 100644
--- a/include/linux/perf/arm_pmu.h
+++ b/include/linux/perf/arm_pmu.h
@@ -110,6 +110,7 @@ struct arm_pmu {
 	int		(*map_pmuv3_event)(unsigned int eventsel);
 	DECLARE_BITMAP(cntr_mask, ARMPMU_MAX_HWEVENTS);
 	bool		secure_access; /* 32-bit ARM only */
+	bool		irq_is_nmi;
 	struct platform_device	*plat_device;
 	struct pmu_hw_events	__percpu *hw_events;
 	struct hlist_node	node;
@@ -191,6 +192,7 @@ void armpmu_free(struct arm_pmu *pmu);
 int armpmu_register(struct arm_pmu *pmu);
 int armpmu_request_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu);
 void armpmu_free_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu);
+void armpmu_update_irq_nmi(struct arm_pmu *pmu);
 
 #define ARMV8_PMU_PDEV_NAME "armv8-pmu"
 
diff --git a/include/linux/perf/arm_pmuv3.h b/include/linux/perf/arm_pmuv3.h
index d698efba28a2..500d256474cd 100644
--- a/include/linux/perf/arm_pmuv3.h
+++ b/include/linux/perf/arm_pmuv3.h
@@ -315,4 +315,9 @@
 
 #include <asm/arm_pmuv3.h>
 
+#if IS_ENABLED(CONFIG_KUNIT)
+struct perf_event;
+bool armv8pmu_is_watchdog_cycle_event(struct perf_event *event);
+#endif
+
 #endif
diff --git a/kernel/watchdog_perf.c b/kernel/watchdog_perf.c
index a4f677c16b20..443127850fec 100644
--- a/kernel/watchdog_perf.c
+++ b/kernel/watchdog_perf.c
@@ -12,6 +12,7 @@
 
 #define pr_fmt(fmt) "NMI watchdog: " fmt
 
+#include <linux/cpumask.h>
 #include <linux/panic.h>
 #include <linux/nmi.h>
 #include <linux/atomic.h>
@@ -118,6 +119,65 @@ static void watchdog_overflow_callback(struct perf_event *event,
 	watchdog_hardlockup_check(smp_processor_id(), regs);
 }
 
+bool hardlockup_detector_perf_is_watchdog_event(const struct perf_event *event)
+{
+	return event && event->overflow_handler == watchdog_overflow_callback;
+}
+EXPORT_SYMBOL_GPL(hardlockup_detector_perf_is_watchdog_event);
+
+static bool wd_attr_using_fallback __read_mostly;
+
+bool hardlockup_detector_perf_uses_cycles(int cpu,
+					  const struct cpumask *pmu_cpus,
+					  u64 raw_mask, u64 raw_cycles)
+{
+	const struct perf_event_attr *attr = READ_ONCE(wd_attr_using_fallback) ?
+					     &fallback_wd_hw_attr : &wd_hw_attr;
+	bool is_cycles;
+
+	if (attr->type == PERF_TYPE_HARDWARE &&
+	    attr->config == PERF_COUNT_HW_CPU_CYCLES)
+		is_cycles = true;
+	else if (raw_mask && attr->type == PERF_TYPE_RAW &&
+		 (attr->config & raw_mask) == raw_cycles)
+		is_cycles = true;
+	else
+		is_cycles = false;
+
+	if (!is_cycles || cpu >= nr_cpu_ids)
+		return false;
+
+	if (cpu >= 0) {
+		if (READ_ONCE(per_cpu(watchdog_ev, cpu)))
+			return true;
+		return (READ_ONCE(watchdog_enabled) &
+			WATCHDOG_HARDLOCKUP_ENABLED) &&
+		       READ_ONCE(watchdog_thresh) > 0 &&
+		       cpumask_test_cpu(cpu, &watchdog_cpumask);
+	}
+
+	if (pmu_cpus) {
+		unsigned int c;
+
+		for_each_cpu(c, pmu_cpus) {
+			if (READ_ONCE(per_cpu(watchdog_ev, c)))
+				return true;
+		}
+		return (READ_ONCE(watchdog_enabled) &
+			WATCHDOG_HARDLOCKUP_ENABLED) &&
+		       READ_ONCE(watchdog_thresh) > 0 &&
+		       cpumask_intersects(pmu_cpus, &watchdog_cpumask);
+	}
+
+	if (atomic_read(&watchdog_cpus) > 0)
+		return true;
+
+	return (READ_ONCE(watchdog_enabled) & WATCHDOG_HARDLOCKUP_ENABLED) &&
+	       READ_ONCE(watchdog_thresh) > 0 &&
+	       !cpumask_empty(&watchdog_cpumask);
+}
+EXPORT_SYMBOL_GPL(hardlockup_detector_perf_uses_cycles);
+
 static struct perf_event *hardlockup_detector_event_create(unsigned int cpu)
 {
 	struct perf_event_attr *wd_attr;
@@ -134,6 +194,8 @@ static struct perf_event *hardlockup_detector_event_create(unsigned int cpu)
 		wd_attr->sample_period = hw_nmi_get_sample_period(watchdog_thresh);
 		evt = perf_event_create_kernel_counter(wd_attr, cpu, NULL,
 						       watchdog_overflow_callback, NULL);
+		if (!IS_ERR(evt))
+			WRITE_ONCE(wd_attr_using_fallback, true);
 	}
 
 	return evt;
-- 
2.32.0

