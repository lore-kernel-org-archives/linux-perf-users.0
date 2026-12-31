Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710372;
	b=2OTkupJmASgx1mRtad4AetbMb7Sie3abiJjq1XUKr9uP9ProZMGEZUdWzf0OOMQCM0m0
	 dxYMxywuXtgiePYhoLm1LKf/mlQrw0IdDbC2QTLm5r/fNySOx/BD5bW9hqY0K5Jy7KHuj
	 rB4KRaOpIZF7IDFCsmapcZON2S5r6nnUnmrv1387L/FRxZ9NdlBZi//RMQpPX4Wsi2wiU
	 O78jvDU11HeqtdRQojIGouwH83759ga7v6zyprcdlO2ZtR9mavuMnPWjVtuzW+/F4O1tW
	 QzXwJpya2VBomV0wjN71UcyzprBc79jH6v8ZpiYgtb/JneYwp7QEITBGUhuFmU/WdKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jlTMCzl5PhnHbtpYYoz+ZfVcX38wBIv3EHHF1V6P6TM=;
	b=S4ZfHY9KJK5dG124mV0eZ3K5SeOiE35+WdKUfxhvyqegyO0wjo0u9/kGIO8UI9YT+U4b
	 W4vfTlJUr8e7xR67E0fWCCqKb0aIAkNCQo8nO7eL/2VjBLnzrf7u38mYhKr20GT9/+aBU
	 hAQUbH1UlUuqQnG8ssow95a2G9YtbQ8Vdc6lyG62pHztLu1OuEkN6pCbKel3AwWQVwqM8
	 GK1fWQlF3OlGD9jBUfytXYm6rvT1eLyA42BRr0YMYvlhe0SQRBrhYD0ehoaeFFb9rdQQP
	 UT6ptRo2lzw8htN0zfX3gdcmEEO+qLBw+pn8mEDFgEYKSvngjxGURkvvyJGIOFB8s4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YaCOR5Dw;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F79B606A683
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 09:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F79B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YaCOR5Dw
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so14856068eec.0
        for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 01:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710371; x=1799315171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jlTMCzl5PhnHbtpYYoz+ZfVcX38wBIv3EHHF1V6P6TM=;
        b=YaCOR5Dw2NWSGFcx4EN3iUTqMd+vhsI+PF2WsAvsmmkx2Nx0QVa77nPRX3ptbifNKs
         shAKtQHIT2k9sPBSyd51VjLCuOxFxtFZjTptu/VgLkxOCCwdUnSDLroxI+eJb7jFjhbb
         h/zB4GBoIKUijOGZyd8dvfDOBfb7DCLCB44p6ipmNfT0zC0NCuUlQ6KJJwOPoz4hwvYh
         SWDOIyoBtyMVia/jtKBzmpwAthkEGYK2DQkm/PK5VRFWuX9siH7GuOcKZukO89XBVYwF
         I2o6i8nPdFYtfXlScBwriRY6cmCd00zWFZZbAE5tPh0wia1nZ+4POCKVlWkT/W4BrdCT
         +RtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710371; x=1799315171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jlTMCzl5PhnHbtpYYoz+ZfVcX38wBIv3EHHF1V6P6TM=;
        b=gtpPVbbbNO6u4d3D8Ug8NC+vfttRj2WKxYNfxxJq5lcFEyTQ/9RUwoIg+Tx2Zqf+gv
         MIapviJp0GIHZ/IDUKNtqeZMMFu5GQ84SK1Os6qzzTwhVfa/o9wyczuWeQ3YOntHhyyO
         DyNbWU6SxIB7ut0UUiy6sa0hWywn8l0SfmvN3ZZD3HRMQK3EQKy/aUoI2Rzj70o+7zCT
         BvlW4Fn1fIfDiEZL0dOLhmxsKi5GQBeaOYKy0bUI1k7y7lc0CzS0mzMSoL+d1qrt+88q
         EZlJeUmlAUjoXg+bE15wcBXYWQJG0mw48nq5/HSN1LN/XXsx7oghp2/Z5hKzkGg93aDA
         13XA==
X-Forwarded-Encrypted: i=1; AL+hErHFM7EJ8vgiEUUvToX1yBScyKPN0VYmVHJH2rKWGiUH6UEsCKoPegR3wfrEQ4ulpYJmKwZL558HcbbgvfrN6LMB@vger.kernel.org
X-Gm-Message-State: AB4q+uFnDMdxCqEC6Otlc9veLM5GWWcbpWO7PABLmofBQJvA9GILo+gm
	I1M27SJYwm77CLElw18Z/QJX/e+cx3x3kAGFyQ1uWZg7KBzlkGsBkCS5qSU5q2Q4oQQ=
X-Gm-Gg: AZFdTZfr/KFitCM3m5m2be72Xk/9sChH6Tb3JWDU3Vqb/ajA4HVmhaof8qpg91jfHk7
	Otl2TwjRWhp6hC1gdCgiU8Pv+vE4yC7r/a88zqDEUUCFjWPoPSLbr794927e6+YKKNG4Rkm1HV2
	OLVePo9RK7v9U3wer96+dfPQyBsQI3/TVx9Q9Hpfg2W5PxRinWzv5DPS09djqC7ztPVa+HytYGX
	FY/gt/M2XdXZYUVQFwl10Tmol3gHx5KQyN3Dn75V/iGhuKcUYlHjoJ8vZWybpBEJVQPu5AgQVhT
	CjTUBlr9zOqCArKqDtp0Ig4u98aLYIMbHYAjqbNxQjTwMC1/lY7zwZAg99mKRDb4qmzpmASQWxp
	pNkRbpYhNKhOTfuvn+ZqKS7bN3+SsGOxHeUoscWlVu9y26l24t0CZ0jlklD+yBmsW0el61NXARH
	C0ICoCZUeqSLXzCMlSPpwV4Z42qypCo/YU7d/5EI5KDRsnpB0SdyQkzVgh3B1X2gK9fwkJVQq1k
	KUSSFHNbg281hiyyLtt81Rpl5myqOILpgkg1mr426KMeiWR2Sb2yT8ZU+nx4es6leCf/GpNwI8Y
	BEbFVTcyX/CJPC59B+LttjV3yw7B2FbO4rY/H8+zM6tNq9xE/Y0VdDCu9gdt5MTOWpFMqRYThWb
	Bz4J3fARO9JAKJ9AeyQUzoTAtz7wr
X-Received: by 2002:a05:7300:2148:b0:38d:1c2:d945 with SMTP id 5a478bee46e88-38d01c2dae6mr41508800eec.17.1798710370346;
        Thu, 31 Dec 2026 01:46:10 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.46.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:09 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/7] drivers/perf: riscv: Resume counters on an empty overflow interrupt
Date: Thu, 31 Dec 2026 17:45:40 +0800
Message-ID: <20261231094534.8784-14-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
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

An event can overflow while interrupts are disabled and be scheduled
out before the IRQ arrives. Resetting its counter can clear the
overflow bit while the interrupt remains pending.

The handler pauses the remaining counters before reading the
overflow status. Returning IRQ_NONE on an empty mask leaves those
counters frozen even though perf still considers them running.

Publish the mask collected by the current STOP requests, including
zero. Resume active counters from their current values before
returning IRQ_NONE.

KVM stops the counters before copying the snapshot to guest memory.
If the copy fails, an empty mask can hide a real overflow. Resuming
a counter that just wrapped can delay the next sample by nearly a
full wrap.

On SBI_ERR_FAILURE, read the affected counters with rvpmu_ctr_read()
while their perf state still indicates they were running. This reads
the CSRs directly. Check each sampling period and reload sampling
counters individually so the restart can proceed even if the snapshot
page remains inaccessible.

Fixes: 4905ec2fb7e6 ("RISC-V: Add sscofpmf extension support")
Fixes: a8625217a054 ("drivers/perf: riscv: Implement SBI PMU snapshot function")
Link: https://lore.kernel.org/r/sashiko-outbox-292529@kernel.org/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 40 +++++++++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index d572f81a4e..18127dbc1f 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1296,7 +1296,7 @@ static u64 rvpmu_get_running_ctr_mask(struct cpu_hw_events *cpu_hw_evt)
 	return ctr_mask;
 }
 
-static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
+static inline u64 rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 {
 	struct cpu_hw_events *cpu_hw_evt = this_cpu_ptr(pmu->hw_events);
 	struct riscv_pmu_snapshot_data *sdata = cpu_hw_evt->snapshot_addr;
@@ -1305,6 +1305,7 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 	int i, idx;
 	struct sbiret ret;
 	u64 temp_ctr_overflow_mask = 0;
+	u64 fallback_ctrs = 0;
 
 	if (sbi_pmu_snapshot_available())
 		flag = SBI_PMU_STOP_FLAG_TAKE_SNAPSHOT;
@@ -1326,7 +1327,17 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 				cpu_hw_evt->snapshot_cval_shcopy[i * BITS_PER_LONG + idx] =
 							sdata->ctr_values[idx];
 			/* Save the overflow mask to avoid clobbering */
-			temp_ctr_overflow_mask |= sdata->ctr_overflow_mask << (i * BITS_PER_LONG);
+			temp_ctr_overflow_mask |= (sdata->ctr_overflow_mask & ctr_stop_mask)
+						  << (i * BITS_PER_LONG);
+		} else if (flag && ret.error == SBI_ERR_FAILURE) {
+			/* KVM stops the counters before writing the snapshot. */
+			for_each_set_bit(idx, &ctr_stop_mask, BITS_PER_LONG) {
+				int lidx = i * BITS_PER_LONG + idx;
+
+				cpu_hw_evt->snapshot_cval_shcopy[lidx] =
+					rvpmu_ctr_read(cpu_hw_evt->events[lidx]);
+				fallback_ctrs |= BIT_ULL(lidx);
+			}
 		}
 	}
 
@@ -1334,9 +1345,10 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 	if (sbi_pmu_snapshot_available()) {
 		for_each_set_bit(idx, cpu_hw_evt->used_hw_ctrs, RISCV_MAX_COUNTERS)
 			sdata->ctr_values[idx] = cpu_hw_evt->snapshot_cval_shcopy[idx];
-		if (temp_ctr_overflow_mask)
-			sdata->ctr_overflow_mask = temp_ctr_overflow_mask;
+		sdata->ctr_overflow_mask = temp_ctr_overflow_mask;
 	}
+
+	return fallback_ctrs;
 }
 
 static void rvpmu_deleg_ctr_start_mask(unsigned long mask)
@@ -1448,7 +1460,7 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 }
 
 static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
-				      u64 restarted_ctrs)
+				      u64 restarted_ctrs, bool snapshot_failed)
 {
 	int idx = 0, i;
 	struct perf_event *event;
@@ -1461,8 +1473,9 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
 	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt) & ~restarted_ctrs;
 	ctr_ovf_mask &= ctrs_to_restart;
 
-	/* Delegated counters must not be re-armed from stale snapshot memory */
-	if (sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
+	/* A failed snapshot must not be used to reload counters. */
+	if (ctr_ovf_mask && !snapshot_failed && sbi_pmu_snapshot_available() &&
+	    !riscv_pmu_cdeleg_available())
 		return rvpmu_sbi_start_ovf_ctrs_snapshot(cpu_hw_evt, ctr_ovf_mask, ctrs_to_restart);
 
 	/* Counters that did not overflow can resume without a reload. */
@@ -1510,6 +1523,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	struct riscv_pmu *pmu;
 	struct perf_event *event;
 	u64 overflow;
+	u64 fallback_ctrs = 0;
 	u64 overflowed_ctrs = 0;
 	u64 restarted_ctrs = 0;
 	struct cpu_hw_events *cpu_hw_evt = dev;
@@ -1538,7 +1552,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	if (riscv_pmu_cdeleg_available())
 		rvpmu_deleg_ctr_stop_mask(cpu_hw_evt->used_hw_ctrs[0]);
 	else
-		rvpmu_sbi_stop_hw_ctrs(pmu);
+		fallback_ctrs = rvpmu_sbi_stop_hw_ctrs(pmu);
 
 	/*
 	 * Overflow status register should only be read after counter are stopped.
@@ -1547,7 +1561,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	 * snapshot is also available.
 	 */
 	if (sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
-		overflow = sdata->ctr_overflow_mask;
+		overflow = sdata->ctr_overflow_mask | fallback_ctrs;
 	else
 		ALT_SBI_PMU_OVERFLOW(overflow);
 
@@ -1557,9 +1571,11 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	 */
 	ALT_SBI_PMU_OVF_CLEAR_PENDING(riscv_pmu_irq_mask);
 
-	/* No overflow bit is set */
-	if (!overflow)
+	/* The event that triggered the IRQ may have been scheduled out. */
+	if (!overflow) {
+		rvpmu_start_overflow_mask(pmu, 0, 0, false);
 		return IRQ_NONE;
+	}
 
 	regs = get_irq_regs();
 
@@ -1619,7 +1635,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 			hw_evt->state &= ~(PERF_HES_STOPPED | PERF_HES_ARCH);
 	}
 
-	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs);
+	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs, fallback_ctrs != 0);
 	perf_sample_event_took(sched_clock() - start_clock);
 
 	return IRQ_HANDLED;
