Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490088;
	b=PinAo37qdYZyhdCHJFOJP5I5B/jazo7kOA4gyMQh1i+5w5MefPNUvw5RrCPk66aRJctw
	 DbXd6+wjTa6FKOtZfljZjMSkXfli/rTru4WIvhMTzWmcb5AWMn9OVSa9FGSpBT6WjF+rN
	 +YEsFrv2hgXDauaQ1qZq8utyggWhjCQ25cNjOVt7vOjwCXGMRYMLEkEunqWVJMY0tajc+
	 9b+DlrFxaWdZyctDoAP11Q2aQdZ/N3hoZ/cI8+7UM4kXyeOkr3XEmlC0cGNbUgT/g68ZD
	 39O5WJGyt4431O3BLSs9lq/JjXAP7GLKoVF/3hQyv7v8YrquevF155lNaVS+TP9FxUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490088;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=7/wV8Vbs/Nk2y20b/tDaUtm69voLZRcXHksOZz/7O4Q=;
	b=jJSdS2pRjmXEb0JUDaDE/iBuuUnpswTP6bxdXHwePk5s6dMcLtl9b3RAdjK79lw18j5H
	 Qg1EhVjcYEW72699ou10FYo13kDe8h9aeUFXNCd2rkl6kgX8B2KXmooMyJ/W0qtbFXA64
	 UfLU+38mMqumAiae16Szx5qmsWgn/8aNfkYfnteyW2/FFlw/GGzmCKU83yvQI2KUvly+i
	 OMgF3+Ygq1i5m5yq0GA7eob0c3qN9GxAhOEHPunPSgj1chYUPyB5DjzW5qPYNBnl8FLII
	 fc9UwOM4UBgEVB7UiV23xlraUFw5UvbKXrhjUo0uy2e570HHvOs5h+NQ734r4CCub+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pOqH571B;
	arc=none smtp.remote-ip=95.215.58.150
Received: from out-150.mta1.migadu.com (out-150.mta1.migadu.com [95.215.58.150])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E8D606A686
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 20:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E8D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pOqH571B
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BQHgyBlr1CA9/OR/P/9XkGD1bXuQCNd1mvVbhG0sgpY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490085; v=1; x=1799094885;
 b=pOqH571BCPFQW8U+G24jcu4l528pbrBpkgHWKyCBCNQyVNv9M0J/vRZk/QTXaRICbEVKVySY
 /6tbaFpcNakMvqMGlLRxOtLPAbd19mJB3cWymdZJTatSfF/e6VyCBXP1F9AP0C1fboN5fUW+NuW
 vqtmzHgghtgXGaIMxAKsnuJQ=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 66e54d8c2d17081e;
	Mon, 28 Dec 2026 20:34:45 +0000
X-Mizu-Trace-ID: 66e54d8c2d17081e
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:23 -0800
Subject: [PATCH v2 8/8] drivers/perf: riscv: Unify counter mask lookup and
 fixed-counter selection
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-8-b89216655b07@meta.com>
References: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
In-Reply-To: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0

With counter delegation, get_deleg_fixed_hw_idx() reads counterid_mask
from config2 even for standard events while get_deleg_next_hpm_hw_idx()
reads the vendor table. Standard events pass config2=0, so when a vendor
table maps cycles or instructions exclusively to CY or IR, scheduling
fails with -ENOENT. get_deleg_fixed_hw_idx() also places multi-bit fixed
masks (0x3, 0x5, 0x6, 0x7) onto CY or IR. Its config1 guest branch
ignores the vendor table, and user space can set that flag.

Simplify counter lookup by unifying both programmable and fixed counter
selection in one path, using the vendor table for standard events and
config2 for raw events and selecting CY or IR only when the mask names
that counter alone.

Fixes: 2dbd6b3bded2 ("RISC-V: perf: Use config2/vendor table for event to counter mapping")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 104 ++++++++++---------------------------------
 1 file changed, 23 insertions(+), 81 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index d68835a47fb65..2f36ecea3aa10 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1655,89 +1655,26 @@ static int rvpmu_deleg_find_ctrs(void)
 	return num_hw_ctr;
 }
 
-/*
- * The fixed counters count cycles/instret whatever the event code is. Thus, a
- * fixed counter is used only if the counter list in the json (or config2)
- * names nothing but counter 0 or counter 2. Otherwise, a programmable counter
- * is picked if available.
- */
-static int get_deleg_fixed_hw_idx(struct cpu_hw_events *cpuc, struct perf_event *event)
-{
-	bool guest_events = event->attr.config1 & RISCV_PMU_CONFIG1_GUEST_EVENTS;
-	int idx;
-
-	/* event_base is 0 on the delegation path; match via the original perf attrs. */
-	if (guest_events) {
-		if (event->attr.type != PERF_TYPE_HARDWARE)
-			return -EINVAL;
-		if (event->attr.config == PERF_COUNT_HW_CPU_CYCLES)
-			idx = 0; /* CY counter */
-		else if (event->attr.config == PERF_COUNT_HW_INSTRUCTIONS)
-			idx = 2; /* IR counter */
-		else
-			return -EINVAL;
-	} else if (event->attr.config2 & ~GENMASK_ULL(MAX_FIXED_HW_CTR_ID, 0)) {
-		return -EINVAL;
-	} else if (event->attr.config2 & RISCV_PMU_CYCLE_FIXED_CTR_MASK) {
-		idx = 0; /* CY counter */
-	} else if (event->attr.config2 & RISCV_PMU_INSTRUCTION_FIXED_CTR_MASK) {
-		idx = 2; /* IR counter */
-	} else {
-		return -EINVAL;
-	}
-
-	/* Take the fixed counter only if delegated and free, else fall back. */
-	if (!(cmask[0] & BIT(idx)) || test_bit(idx, cpuc->used_hw_ctrs))
-		return -EINVAL;
-
-	return idx;
-}
-
-static int get_deleg_next_hpm_hw_idx(struct cpu_hw_events *cpuc, struct perf_event *event)
+static u32 get_deleg_counterid_mask(struct perf_event *event)
 {
-	u32 hw_ctr_mask = 0, temp_mask = 0;
-	u32 type = event->attr.type;
 	u64 config = event->attr.config;
-	int ret;
-
-	/* Select only available hpmcounters */
-	hw_ctr_mask = cmask[0] & (~0x7) & ~(cpuc->used_hw_ctrs[0]);
+	u32 mask = 0;
 
-	switch (type) {
+	switch (event->attr.type) {
 	case PERF_TYPE_HARDWARE:
-		temp_mask = current_pmu_hw_event_map[config].counterid_mask;
+		mask = current_pmu_hw_event_map[config].counterid_mask;
 		break;
 	case PERF_TYPE_HW_CACHE:
-		ret = cdeleg_pmu_event_find_cache(config, NULL, &temp_mask);
-		if (ret)
-			return ret;
+		/* Validated at event init */
+		cdeleg_pmu_event_find_cache(config, NULL, &mask);
 		break;
 	case PERF_TYPE_RAW:
-		/*
-		 * Mask off the counters that can't monitor this event (specified via json)
-		 * The counter mask for this event is set in config2 via the property
-		 * 'CounterIDMask' in the json file or manual configuration of config2. If the
-		 * config2 is not set, it is assumed all the available hpmcounters can monitor
-		 * this event.
-		 * Note: This assumption may fail for virtualization use case where they hypervisor
-		 * (e.g. KVM) virtualizes the counter. Any event to counter mapping provided by the
-		 * guest is meaningless from a hypervisor perspective. Thus, the hypervisor doesn't
-		 * set config2 when creating kernel counter and relies default host mapping.
-		 */
-		if (event->attr.config2)
-			temp_mask = event->attr.config2;
-		break;
-	default:
+		/* KVM passes 0: guest counter masks mean nothing on the host */
+		mask = event->attr.config2;
 		break;
 	}
 
-	if (temp_mask)
-		hw_ctr_mask &= temp_mask;
-
-	if (!hw_ctr_mask)
-		return -EINVAL;
-
-	return __ffs(hw_ctr_mask);
+	return mask;
 }
 
 static void write_deleg_hpmevent(int counter_idx, uint64_t event_value, uint64_t filter_bits)
@@ -1806,6 +1743,7 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 	struct cpu_hw_events *cpuc = this_cpu_ptr(rvpmu->hw_events);
 	u64 priv_filter = get_deleg_priv_filter_bits(event);
 	u32 avail = cmask[0] & ~cpuc->used_hw_ctrs[0];
+	u32 ctr_mask = get_deleg_counterid_mask(event);
 	int idx;
 
 	if (event->hw.flags & PERF_EVENT_FLAG_LEGACY) {
@@ -1817,16 +1755,20 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 		}
 	}
 
-	if (!is_sampling_event(event) &&
-	    (!priv_filter || riscv_isa_extension_available(NULL, SMCNTRPMF))) {
-		idx = get_deleg_fixed_hw_idx(cpuc, event);
-		if (idx == 0 || idx == 2)
-			goto found;
-	}
-
-	idx = get_deleg_next_hpm_hw_idx(cpuc, event);
-	if (idx <= MAX_FIXED_HW_CTR_ID)
+	/*
+	 * CY and IR ignore the event code, so a counting event uses one
+	 * only when its mask names that counter alone.
+	 */
+	if (is_sampling_event(event) ||
+	    (ctr_mask != RISCV_PMU_CYCLE_FIXED_CTR_MASK &&
+	     ctr_mask != RISCV_PMU_INSTRUCTION_FIXED_CTR_MASK) ||
+	    (priv_filter && !riscv_isa_extension_available(NULL, SMCNTRPMF)))
+		avail &= ~GENMASK(MAX_FIXED_HW_CTR_ID, 0);
+	if (ctr_mask)
+		avail &= ctr_mask;
+	if (!avail)
 		return -ENOENT;
+	idx = __ffs(avail);
 
 found:
 	set_bit(idx, cpuc->used_hw_ctrs);

-- 
2.53.1-Meta

