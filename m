Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104229;
	b=H71fKGGT1IdqhL9sjqD3lt3S/sVk2X30BFX9wAXYdGWRDEhB7/1kZQnJ9Y4nkGcEmIBO
	 535LgDJQiWiv4hrsQ9KJtkmUebNont7acEtqRfTZHPSEvCui2LJG8sbiig0OgFc2Tq3zF
	 MONSLyUQyhx+s1SxYuU/nyQ7tU/eMXCqdqx6F0C9UGzhghUH5oSN6ZIyI/LGHMhIeRLEQ
	 mz0iMYS/rYX/Jh4c0pFDaqIHDI/Ocen7JaOTWUk6UOfC11WLzmhoBrG0DD6JKZ4wE8qmP
	 pZJSFjbK6rAzRW96p/RYcJk9pTtvgbl2AN8H+u3pLKPp38KClZGaDkSaU0WIQS256+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c4E0oJKIom7NTYOnUTmIY3rMYIHMlKdmQMhlYBY0d4k=;
	b=joQWLY7tUiknSkf7yXDP4FM6HEpXkeutmJHCD4eXHuaWiJ9fdks7cm7naSvyrgpcmbmC
	 tdMpwbTMP+dLMbynXWnc8tvOHfX8lpHKluYG/PODidXmBDMhJo/pfIIBxajFTs0/SxKbB
	 uZuxl0qKDDABjkmXfw5BXbcI6lB41yyQbkWg3qrATWvMXLSlkmdA4seVPvXdamkT84TG0
	 nYhmJg3+XELzaJOJjgbgTjgk+SnOE4lsOcStnm32tykpMHAawOBclgrqp+4kFP9366VUx
	 OiNlE/H6Tms5DuxHxoZlyc1pGTdTH+Cjp+xteQTic8wjlUjr0pJXB2uS+hBwy4RKcLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fqbsz99o;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75B3606A334
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 09:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75B3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fqbsz99o
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2376596b3a.0
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 01:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104228; x=1798709028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4E0oJKIom7NTYOnUTmIY3rMYIHMlKdmQMhlYBY0d4k=;
        b=Fqbsz99o9SqsdJpeZTmEJ8jW+SQs9qwFx87SG5btwasupetwrsgx1JjsVNJE/87t+/
         XQXk1qXj1lDKQJw4rDzC5X4DHav0aztn8EzQvOQbLEmYHebEPzNiBsy1sL9R0zM/XTrV
         NFxGpYMADEMcAARVi65nzb8Qej1yIb0QgrZieaCV04Q1NYdjxBrtehaK6LyCEjEadPwU
         Uk27wY7i1gT20T5cTWfCtO8XrNl/C/V9f8lZPTlqngBxXEUS74fZc7UsGGzYFSHk0/Y7
         OTxxayitAd9n6XSRHbtSU2UQ35khpaHAgbGXQ4GvMEjUZUSkuIApywYK0wKu57yTwwqc
         MIAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104228; x=1798709028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c4E0oJKIom7NTYOnUTmIY3rMYIHMlKdmQMhlYBY0d4k=;
        b=Yve3708/0suprGiDCTx8Pb3Fk9pL1DZz589Tfdq/0yiNRoc03hM9IA8IQxR3jgoJ7s
         xz3rTIigyevePg3SNqZ/Sd+AeJbu5x+GiR78GGwuAaIEH7eFffEMNXTtJce7Sr8a+Mtx
         jgrIfy7g1Vw4AHMPHsuc9B9+YjtEmgn4sYZvbcNdM5Egb0q5Cx5WkXNRLwzePqJbH/A/
         pj7LsfCIe0aYUVBb1IOR+SuGVLgpgGiiwp1cOMtYoirJ6W2mDUJICWGIf8kPYdzuncI3
         78OxZ5KPO0Ilf/VWaQOulx11rsI5aekW5xMpinaDR7smMxhxreDMofUqgGpPG6wGBH2Q
         DPzw==
X-Forwarded-Encrypted: i=1; AL+hErHkGCykLKnSZBiifGmOYWfr0nSDFGVG59/ikC+YJugUqCGwnvoy+sHo/JISMzHq48Yr+86MwtN50b1pYX1b+tPr@vger.kernel.org
X-Gm-Message-State: AB4q+uHKxPYFgP6PLCn8ABndFPXGsGjuFLJpb5aRDsBo7TRr+OFVJnAe
	xDCePid5/3sWxMsyculFL8+n6DbL0KMFqTmG8Mn+MPn7kohPdNw50OaR
X-Gm-Gg: AZFdTZf2bVoxTfPxh5bvrScJV2E+zD/EyFloNDeLAZ78HyQGRrhJzLxUjnp3b0yQmUH
	EAhWvw5E1zWBVMFFXMDKdRLAKTCANSVDhH2ABzkYUtwzCVc0oj+GCjEH1BHjdftcp7a6wHc8Wx2
	gn1XVJDygJCnNSFb6OMU2iFtdowedN4m+YD33xk/hLrk6J6w5PkOQ9fb5bOOizd08Ifb0AitiP9
	VIvwjuE1HCWZuWefhp2yO16sWKspOEQeIxH9xzfj3b15gyC1WrP87V0BbuqfOYQo9nXxxnUXZbl
	4mXmDOD140Ac05IyIj/h9uGPMw/B6i2nhnCh4fEyx3o8EftIpS6mMil5y387rxrYSoZuq+dnLdM
	aZ1e5DZ64QgIsOlGHfeI1gEMBhKdyHNCxjS3Kr6tazXB5eLgCw929z156g2Go1h399zZDd+INqj
	+cbdybuJFWs2axUfnYrPEGEBpg2/CCPDEhcCI5EDv9BSCYrETMTshFQ1eP0LmSE9s/44eWV4CzL
	e1kAuqV9alO6ON6qcfa9yZg9Gq2eblzBE9iycJqjW+1YBCv67gP4MjQCI/Q4tRz7LSIVslpFcPp
	R1QlCHuls3hKO+7rJobMq8WoQoJllGbP/2+rn6ctmMvsrMz/pHFx2OY=
X-Received: by 2002:a05:6a00:28c5:b0:8e1:4e60:edb3 with SMTP id d2e1a72fcca58-8f274e238b8mr6608066b3a.47.1798104228130;
        Thu, 24 Dec 2026 01:23:48 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm12701815b3a.7.2026.12.24.01.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:23:47 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v3 1/1] arm64: errata: Add Cortex-A720AE 4679312 workaround
Date: Thu, 24 Dec 2026 17:23:40 +0800
Message-Id: <7c37993a4a46c087c86c2c041f8c078d1d6e583d.1798094271.git.leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1798094270.git.leeonion.muyu@gmail.com>
References: <20261223021822.934843-1-leeonion.muyu@gmail.com> <cover.1798094270.git.leeonion.muyu@gmail.com>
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

On A720AE r0p0/r0p1, PMSEVFR_EL1[15:13] and
PMSNEVFR_EL1[15:13] are writable although they should be RAZ/WI.
Setting the PMSEVFR_EL1 bits can discard SPE records when event
filtering is enabled. The SPE PMU probe also advertises these bits as
supported after writing all ones to PMSEVFR_EL1.

Add a weak-local CPU capability for A720AE r0p0-r0p1 so that a late
affected CPU is accepted when earlier CPUs are unaffected. Exclude
these bits from the probe write and the PMU capability mask.

The SPE driver shares its probed RES0 mask across all supported CPUs.
Fold the reserved bits into the mask from each affected CPU's startup
callback before enabling its SPE IRQ, covering a PMU initially probed
on an unaffected CPU. Use atomic updates and consistent snapshots for
readers as the mask may change after registration.

Mask the probed RES0 bits from final filter writes so events created
before a late mask update cannot program these bits on either register.
Include the current CPU's reserved bits in this final check because
perf comes online before the dynamic SPE hotplug callback. The original
values remain subject to existing event filter validation, which
rejects them with -EOPNOTSUPP.

If masking leaves the event or inverted event filter empty, clear its
PMSFCR_EL1 enable to avoid the architecture-defined CONSTRAINED
UNPREDICTABLE behavior. Skip the local capability check when the shared
mask already contains the reserved bits; otherwise retain the check for
the window before the dynamic SPE hotplug callback.

Tested with the v1 backport on Cortex-A720AE r0p1 with Linux 6.18.34+:
  - bits [15:13] are cleared in the advertised event_filter caps;
  - perf rejects all six positive and inverted filters using any
    reserved bit with -EOPNOTSUPP;
  - perf record succeeds without a filter and with event_filter=0x2.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 Documentation/arch/arm64/silicon-errata.rst |  2 +
 arch/arm64/Kconfig                          | 16 +++++++
 arch/arm64/kernel/cpu_errata.c              |  9 ++++
 arch/arm64/tools/cpucaps                    |  1 +
 drivers/perf/arm_spe_pmu.c                  | 46 +++++++++++++++++----
 5 files changed, 66 insertions(+), 8 deletions(-)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index bffaa46c664b..073f60774b1a 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -181,6 +181,8 @@ stable kernels.
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-A720     | #4689339        | ARM64_ERRATUM_3821522       |
 +----------------+-----------------+-----------------+-----------------------------+
+| ARM            | Cortex-A720AE   | #4679312        | ARM64_ERRATUM_4679312       |
++----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-A720AE   | #4689340        | ARM64_ERRATUM_3821522       |
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-A725     | #3456106        | ARM64_ERRATUM_3194386       |
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..8b131d02dee1 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -1248,6 +1248,22 @@ config ARM64_ERRATUM_4193714
 
 	  If unsure, say Y.
 
+config ARM64_ERRATUM_4679312
+	bool "Cortex-A720AE: 4679312: Reserved SPE event filter bits are writable"
+	depends on ARM_SPE_PMU
+	default y
+	help
+	  This option adds the workaround for ARM Cortex-A720AE erratum 4679312.
+
+	  On affected Cortex-A720AE r0p0 and r0p1 cores, PMSEVFR_EL1 and
+	  PMSNEVFR_EL1 bits 15:13 are writable instead of RAZ/WI. Setting
+	  PMSEVFR_EL1 bits 15:13 may incorrectly discard SPE records.
+
+	  Work around this problem by treating these bits as reserved and
+	  clearing them before writing either event filter register.
+
+	  If unsure, say Y.
+
 config ARM64_ERRATUM_4118414
 	bool "Various: Completion of affected memory accesses might not be guaranteed by completion of a TLBI"
 	default y
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d7cbec..9a57b0d1219b 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -1071,6 +1071,15 @@ const struct arm64_cpu_capabilities arm64_errata[] = {
 		MIDR_FIXED(MIDR_CPU_VAR_REV(1, 2), BIT(0)),
 	},
 #endif
+#ifdef CONFIG_ARM64_ERRATUM_4679312
+	{
+		.desc = "ARM erratum 4679312",
+		.capability = ARM64_WORKAROUND_4679312,
+		.type = ARM64_CPUCAP_WEAK_LOCAL_CPU_FEATURE,
+		/* Cortex-A720AE r0p0 - r0p1 */
+		CAP_MIDR_RANGE(MIDR_CORTEX_A720AE, 0, 0, 0, 1),
+	},
+#endif
 #ifdef CONFIG_ARM64_WORKAROUND_SPECULATIVE_UNPRIV_LOAD
 	{
 		.desc = "ARM errata 2966298, 3117295",
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee33fd09..2933457d270a 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -110,6 +110,7 @@ WORKAROUND_2645198
 WORKAROUND_2658417
 WORKAROUND_4193714
 WORKAROUND_4311569
+WORKAROUND_4679312
 WORKAROUND_AMPERE_AC03_CPU_38
 WORKAROUND_AMPERE_AC04_CPU_23
 WORKAROUND_TRBE_OVERWRITE_FILL_MODE
diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 707778c67dab..f698f6c20875 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -91,6 +91,8 @@ struct arm_spe_pmu {
 #define SPE_PMU_FEAT_DEV_PROBED			(1UL << 63)
 	u64					features;
 
+#define SPE_PMU_PMSEVFR_RESERVED		GENMASK(15, 13)
+
 	u64					pmsevfr_res0;
 	u16					max_record_sz;
 	u16					align;
@@ -140,7 +142,7 @@ static u64 arm_spe_pmu_cap_get(struct arm_spe_pmu *spe_pmu, int cap)
 	case SPE_PMU_CAP_MIN_IVAL:
 		return spe_pmu->min_period;
 	case SPE_PMU_CAP_EVENT_FILTER:
-		return ~spe_pmu->pmsevfr_res0;
+		return ~READ_ONCE(spe_pmu->pmsevfr_res0);
 	default:
 		WARN(1, "unknown cap %d\n", cap);
 	}
@@ -815,10 +817,11 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
 	    !cpumask_test_cpu(event->cpu, &spe_pmu->supported_cpus))
 		return -ENOENT;
 
-	if (arm_spe_event_to_pmsevfr(event) & spe_pmu->pmsevfr_res0)
+	reg = READ_ONCE(spe_pmu->pmsevfr_res0);
+	if (arm_spe_event_to_pmsevfr(event) & reg)
 		return -EOPNOTSUPP;
 
-	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsevfr_res0)
+	if (arm_spe_event_to_pmsnevfr(event) & reg)
 		return -EOPNOTSUPP;
 
 	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
@@ -879,7 +882,7 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
 
 static void arm_spe_pmu_start(struct perf_event *event, int flags)
 {
-	u64 reg;
+	u64 reg, pmsevfr, pmsevfr_res0;
 	struct arm_spe_pmu *spe_pmu = to_spe_pmu(event->pmu);
 	struct hw_perf_event *hwc = &event->hw;
 	struct perf_output_handle *handle = this_cpu_ptr(spe_pmu->handle);
@@ -893,13 +896,27 @@ static void arm_spe_pmu_start(struct perf_event *event, int flags)
 	perf_event_itrace_started(event);
 
 	reg = arm_spe_event_to_pmsfcr(event);
-	write_sysreg_s(reg, SYS_PMSFCR_EL1);
 
-	reg = arm_spe_event_to_pmsevfr(event);
-	write_sysreg_s(reg, SYS_PMSEVFR_EL1);
+	/* Perf comes online before the dynamic SPE hotplug callback. */
+	pmsevfr_res0 = READ_ONCE(spe_pmu->pmsevfr_res0);
+	if (IS_ENABLED(CONFIG_ARM64_ERRATUM_4679312) &&
+	    (pmsevfr_res0 & SPE_PMU_PMSEVFR_RESERVED) !=
+	    SPE_PMU_PMSEVFR_RESERVED &&
+	    this_cpu_has_cap(ARM64_WORKAROUND_4679312))
+		pmsevfr_res0 |= SPE_PMU_PMSEVFR_RESERVED;
+	pmsevfr = arm_spe_event_to_pmsevfr(event) & ~pmsevfr_res0;
+
+	/* Empty filter registers require their enables to be clear. */
+	if (!pmsevfr)
+		reg &= ~PMSFCR_EL1_FE;
+	if (!(arm_spe_event_to_pmsnevfr(event) & ~pmsevfr_res0))
+		reg &= ~PMSFCR_EL1_FnE;
+	write_sysreg_s(reg, SYS_PMSFCR_EL1);
+	write_sysreg_s(pmsevfr, SYS_PMSEVFR_EL1);
 
 	if (spe_pmu->features & SPE_PMU_FEAT_INV_FILT_EVT) {
 		reg = arm_spe_event_to_pmsnevfr(event);
+		reg &= ~pmsevfr_res0;
 		write_sysreg_s(reg, SYS_PMSNEVFR_EL1);
 	}
 
@@ -1108,6 +1125,7 @@ static void __arm_spe_pmu_dev_probe(void *info)
 {
 	int fld;
 	u64 reg;
+	u64 pmsevfr_res0 = 0;
 	struct arm_spe_pmu *spe_pmu = info;
 	struct device *dev = &spe_pmu->pdev->dev;
 
@@ -1225,7 +1243,10 @@ static void __arm_spe_pmu_dev_probe(void *info)
 	}
 
 	/* Write all 1s and then read back. Unsupported filter bits are RAZ/WI. */
-	write_sysreg_s(U64_MAX, SYS_PMSEVFR_EL1);
+	if (IS_ENABLED(CONFIG_ARM64_ERRATUM_4679312) &&
+	    this_cpu_has_cap(ARM64_WORKAROUND_4679312))
+		pmsevfr_res0 = SPE_PMU_PMSEVFR_RESERVED;
+	write_sysreg_s(U64_MAX & ~pmsevfr_res0, SYS_PMSEVFR_EL1);
 	spe_pmu->pmsevfr_res0 = ~read_sysreg_s(SYS_PMSEVFR_EL1);
 
 	dev_info(dev,
@@ -1277,6 +1298,15 @@ static int arm_spe_pmu_cpu_startup(unsigned int cpu, struct hlist_node *node)
 	if (!cpumask_test_cpu(cpu, &spe_pmu->supported_cpus))
 		return 0;
 
+	if (IS_ENABLED(CONFIG_ARM64_ERRATUM_4679312)) {
+		preempt_disable();
+		if (this_cpu_has_cap(ARM64_WORKAROUND_4679312))
+			set_mask_bits(&spe_pmu->pmsevfr_res0,
+				      SPE_PMU_PMSEVFR_RESERVED,
+				      SPE_PMU_PMSEVFR_RESERVED);
+		preempt_enable();
+	}
+
 	__arm_spe_pmu_setup_one(spe_pmu);
 	return 0;
 }
-- 
2.34.1

