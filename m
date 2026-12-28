Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457185;
	b=0CmOTnZvfudrEF7iklxujEobwlSFaDzQtXZcCNiQcURin/XVIkNg8dbGaxa8RcjG9dz5
	 mJCW/nVDnac8TlbLGHWy0AHGd4PK7ZhAVfUo5ZWuprKGlloucotBu/l5mAqTH9CewlAMX
	 N2TNJBELYcxDhhNHmgsL40yxKq+t+9MvjB0JaTBLl+MR73l394eLV1kx+H6AIx+cN5NhH
	 ntIlo6480IBR//3NIcZ/WVE2sexQy4qfvABPZhx/Te3f238VDzluTEcEryM/okR20xrHR
	 w+q8+0VV8Nu5+21fbbw+kot4GS/cpfGvGAo96CZFK5Gq9/Dp6WAwmDgfJNpAyaItGKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457185;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZamRFQn+TH4bOS0cGZ9qzxrw45VNMI67p3QVFyS0ARs=;
	b=XGpdA8yU8+mmPjxGg6cZ+ExLjTr2qb3fDwbeb/CegN51eF0043dHyDq3EuZmC0e8aI9J
	 XOntfYGsihmb4zofrGQsBTjvugZP/u8Lb0Hd5JVBWSBm6SAexjBILcTOxuV8vIc+U1vcq
	 pho7R0nB78TzoHqiRrJn5ot4+b/MNgrB7uuIL5zjJJyxPNENvacrqMMJAgHzeKsX5Bww4
	 af0WyVS67wqP/hhMNTT1qHLEMDTzqpZ9Jj+EVAJlxFEdYjr1bGO7znSIhMNn9LMch9CHS
	 RW1yCOqyPnwzjYf7rRDoBJ4qf9Vg5W0gV0LiKyNExumqlDj0OsJivWiPzbUWyJAk8qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE70B606A69B
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 11:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE70B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b271e573adso2277003b3a.2
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 03:26:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457184; x=1799061984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZamRFQn+TH4bOS0cGZ9qzxrw45VNMI67p3QVFyS0ARs=;
        b=Ck0WcCljSpriaYvWFHIKaF34jy7UvIE7S4xNmSNt33/GbEwCaqe/AjV+qd0uggbUgp
         SKuMEHSZGprXz074biOHHCcWYtkqB7XwGg+BYRLFj54Htusg5M3+SZqwq/Mr7FKnJzdF
         d5pBEgDpVoEOVc4K9oj2gr2Fxzui0h5cMa3OQi5qY2T1jQG04AeIuhjiQEJ1hmDBCNZd
         iHOY1v4XEy4mizY/+iK4EspS12GY7xlnvhNItFDSaFODklowuAd+1NG1U6SyvcRqPWaf
         LfEvlNtPFiBQsquzAVgmSeDBc8y9JCZralhLG425b2RbbgXg8jeFbRihsELByLIdAT+S
         X8+A==
X-Forwarded-Encrypted: i=1; AL+hErEQJeFoZPF7YqFSubStOnvTKkxugGHYZ5SB0MV+DoicbT4dxhu5ujlQ6hKdyUl15uzaI7wzlOFKEmahG788BRqy@vger.kernel.org
X-Gm-Message-State: AB4q+uFIEw+j+KMKKO92Yidg6LeP7vobGpFBqGQXANebimtzWiv9/MDy
	miwF4iJOYyYZX3gwfIDtpJohO8QpHyqjD7qcjQqQMDHCwaz9EZRvR89y
X-Gm-Gg: AZFdTZd8lcy4nEHlM/XnsVFitxWb9blnB/zDBYtC1MztXSh1KwSwL9gHnMCn7efQU12
	qdhv9qz4GCvYT4dvXm2BaB5iA4bfImqsmO6MxIUcyDpctreCdgDtm/68QPU+Cxu7kihPgx5xeI/
	dm0KpnZA4cKa3IgZGGqmn0O/fE+aMRJ8Ht2xGp2IEa39dIrJH6yC2JHj36nY9mXfom3V9L1nBwD
	FH/lLQ6+sdcN+IJIRnpK33IKzDFWTzSmEcw8lDtqSnAAJBnTr9QtzON8gFsvBYtb49FX5Xn/LCz
	LG5io4lSiOQjl69+jjAh5uOHI1rifHQ7Jol11gQwsnx3HeejhW8+1gQaOJ7jh1z4H5/BWwx3pGE
	Zerb69e9LJynBcw7zYm2AE+G1xQWK3yEDLK77Zf+zNzGm0lxo8c99B4BCX+AGfK7vvcsn3h0fo0
	TU4/DyzV6o1ScOSMlJ5RM1DMbkY/hjtB9J25xL3gXDCc88k67WPh390BCT4g3C6PF1sK9l+12Vs
	+ryjH7ouFx9HaAp+HrqX7zmJycQbA7LXGcAqc6jTplBJ93OnkisvoaJfUpyRSZuuDdk08pq4PQr
	obfykQS3cevnwrk3rqUCmG6aZohFlU5yh2MRxMDQ7ZgyCw2iBEz9rz6Nfo/DpBF1sdWfSK+zB3S
	3
X-Received: by 2002:a17:90b:3144:b0:3bb:7591:4a9a with SMTP id 98e67ed59e1d1-3bbbb7bf3a4mr15320869a91.33.1798457183980;
        Mon, 28 Dec 2026 03:26:23 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:26:23 -0800 (PST)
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
Subject: [PATCH v2 5/7] perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
Date: Mon, 28 Dec 2026 19:23:07 +0800
Message-Id: <20261228112309.71726-6-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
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
kernel-parameters.txt. When enabled and arm_pmu_irq_is_nmi() is true
on PMUs with general-purpose counters available, non-watchdog
CPU_CYCLES events (distinguished via !is_default_overflow_handler()
while permitting both PERF_TYPE_HARDWARE and PERF_TYPE_RAW watchdog
events) decline PMCCNTR_EL0 in armv8pmu_can_use_pmccntr() and fall back
to general-purpose programmable counters (while rejecting 64-bit
direct user-access cycle events on pre-ARMv8.5 PMUs lacking
FEAT_PMUv3p5 long event counters rather than misplacing them onto a
single 32-bit PMEVCNTR<n>_EL0 counter), keeping PMCCNTR_EL0 available
for the kernel hardlockup watchdog.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         | 11 ++++
 drivers/perf/arm_pmuv3.c                      | 53 +++++++++++++++++--
 include/linux/perf/arm_pmuv3.h                |  5 ++
 3 files changed, 64 insertions(+), 5 deletions(-)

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
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 6dff978deca3..92b42d4368d1 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -18,6 +18,8 @@
 #include <linux/acpi.h>
 #include <linux/bitfield.h>
 #include <linux/clocksource.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
 #include <linux/of.h>
 #include <linux/perf/arm_pmu.h>
 #include <linux/perf/arm_pmuv3.h>
@@ -31,6 +33,12 @@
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
@@ -983,6 +991,36 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc,
 	return -EAGAIN;
 }
 
+VISIBLE_IF_KUNIT bool
+armv8pmu_is_watchdog_cycle_event(struct perf_event *event)
+{
+	if ((event->attach_state & PERF_ATTACH_TASK) || !event->attr.pinned ||
+	    !event->overflow_handler || is_default_overflow_handler(event))
+		return false;
+
+	if (event->attr.type == PERF_TYPE_HARDWARE &&
+	    event->attr.config == PERF_COUNT_HW_CPU_CYCLES)
+		return true;
+
+	if (event->attr.type == PERF_TYPE_RAW &&
+	    event->attr.config == ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);
+
+static bool armv8pmu_cycle_reserved_for_watchdog(struct arm_pmu *armpmu,
+						 struct perf_event *event)
+{
+	return IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) &&
+	       reserve_cycle_for_watchdog &&
+	       arm_pmu_irq_is_nmi() &&
+	       (find_first_bit(armpmu->cntr_mask, ARMV8_PMU_CYCLE_IDX) <
+		ARMV8_PMU_CYCLE_IDX) &&
+	       !armv8pmu_is_watchdog_cycle_event(event);
+}
+
 static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 				     struct perf_event *event)
 {
@@ -993,6 +1031,9 @@ static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 	if (evtype != ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
 		return false;
 
+	if (armv8pmu_cycle_reserved_for_watchdog(cpu_pmu, event))
+		return false;
+
 	/*
 	 * A CPU_CYCLES event with threshold counting cannot use PMCCNTR_EL0
 	 * since it lacks threshold support.
@@ -1024,12 +1065,13 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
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
@@ -1250,7 +1292,8 @@ static int __armv8_pmuv3_map_event(struct perf_event *event,
 			return -EINVAL;
 		if (armv8pmu_event_is_64bit(event) &&
 		    (hw_event_id != ARMV8_PMUV3_PERFCTR_CPU_CYCLES ||
-		     armpmu->avoid_pmccntr) &&
+		     armpmu->avoid_pmccntr ||
+		     armv8pmu_cycle_reserved_for_watchdog(armpmu, event)) &&
 		    !armv8pmu_has_long_event(armpmu))
 			return -EOPNOTSUPP;
 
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
-- 
2.32.0

