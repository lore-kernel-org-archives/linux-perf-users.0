Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932008;
	b=LJ/wP7DyhKUMfG7sl9jBEFC0SvFaqAtvKbgdFg0pSwz80VncH/MqpKL27LH2fVHkNcbx
	 PJWP3a1BVDS8BuUF6mbJi0LQPTRsKSEPS4Hwor6wQIG6XX7Eus7bI77ihEpoiSisLifce
	 vpx95naIYlgwmIi2v0vgunH8r8zbuaEdJykgnT0yJNRckJTZvKaP2fPkXepaDOmhLkNKa
	 LE3Tb9X+OHe+aA5jpjlMNSqJHtpZXtnlNYSSJpU1qVTVgSm4gpFw2sH/ATWe6eWSZQjpi
	 wlcjvoFLLbdnJzlrUQK1YngZXareU2I8w6wWugsoKB0V3I5MN6TAcK7hiHvfpm++GZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932008;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=OYOLYYnzlcgea4K1jsCuKKfe+XZvm2WOEEIWeiDJTfs=;
	b=wvLQPxMtdKVWbyd8GR8EhpSI49382GgLa0wyVW6N0WIQN/Q61nIVZp1Ykgo0V8bezdGh
	 Ya2aoCioLKgNkSAoLnnE01DdyAgRjx7pBlao3hrMvkCubXUIwO1V8ZYKV64XSkkouozlq
	 H7I/gzVp/CCo6hTH++VsKx9H8TXQS5Psjq0D75mnlZMt8g7oF3fRJzL4xUQkHpdQVAMxl
	 eSGwmTP9djc4NInaaA9KzlDi+rD7DJI1xcSrntiMeTFQS1ZRI6QbtwkJ6mlSyJXhWCSiU
	 RZyL91ETJlb1jBsTis/jB81F/7pwuCQRk16hhUiO0aMyjrRHAGYSjXUyTKiqL4sDCxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cySCqlXd;
	arc=none smtp.remote-ip=91.218.175.85
Received: from mta0.migadu.com (out-85.mta0.migadu.com [91.218.175.85])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A83606A683
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 09:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A83606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cySCqlXd
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JaBZg0V3q6+LdPQyHsbcfQgVn5PJVW81FLuJuj7Bwao=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797932006; v=1; x=1798536806;
 b=cySCqlXddFdF0mMdhzDbVvmp1mFLlBdiBB/8pxv6+mRa9yTxHEN+Vdl1HRSMyqsKP+WBn5mR
 vP11sZXHIspakLMAP6k1W0NOZbJas3QXO4NyDC4ZFTl5GRgiP+wOFj60Mjv99vGImhV/UobBiu9
 eISvHyE/fVgmJXmNaXvepI2s=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 32ab027e1604a5cd;
	Tue, 22 Dec 2026 09:33:25 +0000
X-Mizu-Trace-ID: 32ab027e1604a5cd
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Tue, 22 Dec 2026 01:33:03 -0800
Subject: [PATCH 7/7] drivers/perf: riscv: Unify counter mask lookup and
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
Message-Id: <20261222-riscv-pmu-cdeleg-fixes-v1-7-180055bed085@meta.com>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0

With counter delegation get_deleg_fixed_hw_idx() reads counterid_mask
from config2 even for standard events while get_deleg_next_hpm_hw_idx()
reads the vendor table. In addition to that, the vendor table maps cycles/
instructions exclusively to CY/IR if config2=0, resulting in schedule
failure.

Simplify the counter lookup functionality by unifying both programmable
and fixed counter selection mechanism. This resolves all the issues
in one path while removing the duplicate lookup and branching.

Fixes: 2dbd6b3bded2 ("RISC-V: perf: Use config2/vendor table for event to counter mapping")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 136 +++++++++++++------------------------------
 1 file changed, 39 insertions(+), 97 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index ef07538381693..102064800a0f6 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1676,89 +1676,26 @@ static int rvpmu_deleg_find_ctrs(void)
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
+	u32 mask = 0;
 
-	/* Select only available hpmcounters */
-	hw_ctr_mask = cmask[0] & (~0x7) & ~(cpuc->used_hw_ctrs[0]);
-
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
@@ -1792,37 +1729,42 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 	struct cpu_hw_events *cpuc = this_cpu_ptr(rvpmu->hw_events);
 	u64 priv_filter = get_deleg_priv_filter_bits(event);
 	u32 avail = cmask[0] & ~cpuc->used_hw_ctrs[0];
+	u32 ctr_mask = get_deleg_counterid_mask(event);
 	int idx = -1;
 
-	if (!is_sampling_event(event)) {
-		/*
-		 * In legacy mode, user space may read CY, TM and IR only
-		 * (scounteren is 0x7), so counting cycles and instructions
-		 * must use the fixed counters for rdpmc to work.
-		 */
-		if ((event->hw.flags & PERF_EVENT_FLAG_LEGACY) &&
-		    event->attr.type == PERF_TYPE_HARDWARE) {
-			if (event->attr.config == PERF_COUNT_HW_CPU_CYCLES)
-				idx = 0; /* CY counter */
-			else if (event->attr.config == PERF_COUNT_HW_INSTRUCTIONS)
-				idx = 2; /* IR counter */
-			if (idx >= 0) {
-				if (!(avail & BIT(idx)))
-					return -ENOENT;
-				goto found;
-			}
-		}
-
-		if (!priv_filter || riscv_isa_extension_available(NULL, SMCNTRPMF)) {
-			idx = get_deleg_fixed_hw_idx(cpuc, event);
-			if (idx == 0 || idx == 2)
-				goto found;
+	/*
+	 * In legacy mode, user space may read CY, TM and IR only
+	 * (scounteren is 0x7), so counting cycles and instructions
+	 * must use the fixed counters for rdpmc to work.
+	 */
+	if (!is_sampling_event(event) &&
+	    (event->hw.flags & PERF_EVENT_FLAG_LEGACY) &&
+	    event->attr.type == PERF_TYPE_HARDWARE) {
+		if (event->attr.config == PERF_COUNT_HW_CPU_CYCLES)
+			idx = 0; /* CY counter */
+		else if (event->attr.config == PERF_COUNT_HW_INSTRUCTIONS)
+			idx = 2; /* IR counter */
+		if (idx >= 0) {
+			if (!(avail & BIT(idx)))
+				return -ENOENT;
+			goto found;
 		}
 	}
 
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

