Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931984;
	b=buguErXfbO+QmucbCDu4fYABLEMRzrW0ZzE3RWV9DkyMuI2lgtGf93t/1Ahh3y+Vevc+
	 X7bC1QeDWP7bcczjdSNVXHqQ8J3hxi5gamo7R53xRFM19wozqTzEfLCWFrvEwb3VRjH17
	 Iq1398jzjpbkdbCCH46Z1hhLTPegxJRLI6mtqyMFmrZ+knYOJyBs4p65eLCg05+DksZCi
	 2Q7+rQlyOp9HuHxhpdp01zGh1UoJKzKa8nRMz6cA6sxVuZFLPTJuqALF0c5hBDE7b4BWt
	 qGmdpcjOPV5GSKBWYz0l2V/+G7AYxwj2+aRHU0ueScTVIRhjx68df8Ho1iuo6Zdrt2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931984;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=8ARhUN7bKIBBZ01MoCgICOdW5s62hBHFAQM/7ex7Rz4=;
	b=bPHK5lQoNEXG7YEBlZsc+injZT84tUEb6S+eanzMyyHNDQ34iCh0OMul19CNWNXLzvEK
	 o1l11L6ZC5Zkxv7TIKZ3/pLCK5gs/5SPRh/1v9ldCPDag6uT2PgZKUl0m89TNJODxUCh6
	 2XZylwXERlvTTx2skZ2dBzdFvDH/fjLd4A+fMeWZHziVn4uXAFdKaeXJBQso4T8fEnY/3
	 H0YmMzlNwiA93FlinqteXUxqo8aLqtiI8VAZ+be5FUhOWilKlztGh0oJhj7s3B68QyzKX
	 sgiXtklZc2M+QEJBFQ7XpthqiJku+eTgYhmpdgyYJweZVIcotMH0/3BydPYUcYcBbrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JlpYFp8C;
	arc=none smtp.remote-ip=91.218.175.57
Received: from mta0.migadu.com (out-57.mta0.migadu.com [91.218.175.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12829606A336
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 09:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12829606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JlpYFp8C
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=q9J08l78Htu8KGAH8JeMnWp3yb3ozgr94nYQ22eF/WM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797931982; v=1; x=1798536782;
 b=JlpYFp8CfDHLiJcRS1bLYuj9sWSOoizbcbUVfY/59RRd0g8atW/SIk2a234HwylgwSgB8tP9
 ojNw5RPcMWhrgH1FUQtUSEQ6m9Er4HN5JlQyMTgCqFUfZUhl5os9XL6OfnpUXMYICEeLiIpgBYu
 I3XQQQxUJQXaRCxig+YRqLJ8=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 47f895b4f7f4dee8;
	Tue, 22 Dec 2026 09:33:02 +0000
X-Mizu-Trace-ID: 47f895b4f7f4dee8
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Tue, 22 Dec 2026 01:32:57 -0800
Subject: [PATCH 1/7] drivers/perf: riscv: Fix cyclecfg and instretcfg
 writes for counter delegation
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
Message-Id: <20261222-riscv-pmu-cdeleg-fixes-v1-1-180055bed085@meta.com>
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

Smcntrpmf extension defines only the inhibit bits (62:58) for CY and IR.
However, currently write_deleg_hpmevent() writes both event code and OF bit
into those reserved bits which is not compliant with specification.

Write only filter_bits for fixed counters to make it spec compliant.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 39 ++++++++++++++++-----------------------
 1 file changed, 16 insertions(+), 23 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 546f0912412af..a04420677e1f7 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1715,14 +1715,22 @@ static int get_deleg_next_hpm_hw_idx(struct cpu_hw_events *cpuc, struct perf_eve
 
 static void write_deleg_hpmevent(int counter_idx, uint64_t event_value, uint64_t filter_bits)
 {
-	u64 hpmevent_value = 0;
+	bool fixed_ctr = counter_idx <= MAX_FIXED_HW_CTR_ID;
+	u64 hpmevent_value;
 
-	/* OF bit should be enable during the start if sampling is requested */
-	hpmevent_value = (event_value & ~HPMEVENT_MASK) | filter_bits | HPMEVENT_OF;
+	if (fixed_ctr) {
+		if (!riscv_isa_extension_available(NULL, SMCNTRPMF))
+			return;
+		hpmevent_value = filter_bits;
+	} else {
+		/* OF masks LCOFI until a sampling event clears it at start */
+		hpmevent_value = (event_value & ~HPMEVENT_MASK) | filter_bits | HPMEVENT_OF;
+	}
 #if defined(CONFIG_32BIT)
 	csr_indirect_write(CSR_SIREG2, SISELECT_SSCCFG_BASE, counter_idx,
 			   hpmevent_value & 0xFFFFFFFF);
-	if (riscv_isa_extension_available(NULL, SSCOFPMF))
+	/* cyclecfgh/instretcfgh come with Smcntrpmf, hpmeventh with Sscofpmf */
+	if (fixed_ctr || riscv_isa_extension_available(NULL, SSCOFPMF))
 		csr_indirect_write(CSR_SIREG5, SISELECT_SSCCFG_BASE, counter_idx,
 				   hpmevent_value >> BITS_PER_LONG);
 #else
@@ -1730,16 +1738,6 @@ static void write_deleg_hpmevent(int counter_idx, uint64_t event_value, uint64_t
 #endif
 }
 
-/* cyclecfg/instretcfg only exist with Smcntrpmf; writing them otherwise traps */
-static void clear_deleg_hpmevent(int counter_idx)
-{
-	if ((counter_idx == 0 || counter_idx == 2) &&
-	    !riscv_isa_extension_available(NULL, SMCNTRPMF))
-		return;
-
-	write_deleg_hpmevent(counter_idx, 0, 0);
-}
-
 static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 {
 	struct hw_perf_event *hwc = &event->hw;
@@ -1752,15 +1750,13 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 	if (!is_sampling_event(event)) {
 		idx = get_deleg_fixed_hw_idx(cpuc, event);
 		if (idx == 0 || idx == 2) {
-			/* Priv mode filter bits are only available if smcntrpmf is present */
-			if (riscv_isa_extension_available(NULL, SMCNTRPMF))
-				goto found_idx;
 			/*
 			 * Without smcntrpmf, the fixed counters can't honour exclude_*;
 			 * use a programmable counter if any filtering was requested.
 			 */
-			if (!get_deleg_priv_filter_bits(event))
-				goto skip_update;
+			if (riscv_isa_extension_available(NULL, SMCNTRPMF) ||
+			    !get_deleg_priv_filter_bits(event))
+				goto found_idx;
 		}
 	}
 
@@ -1776,9 +1772,6 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 		goto out_err;
 	write_deleg_hpmevent(idx, hwc->config, priv_filter);
 	return idx;
-skip_update:
-	set_bit(idx, cpuc->used_hw_ctrs);
-	return idx;
 out_err:
 	return -ENOENT;
 }
@@ -1813,7 +1806,7 @@ static void rvpmu_ctr_stop(struct perf_event *event, unsigned long flag)
 		if (flag != RISCV_PMU_STOP_FLAG_RESET)
 			rvpmu_deleg_ctr_stop_mask(BIT(hwc->idx));
 		else
-			clear_deleg_hpmevent(hwc->idx);
+			write_deleg_hpmevent(hwc->idx, 0, 0);
 	} else {
 		rvpmu_sbi_ctr_stop(event, flag);
 	}

-- 
2.53.1-Meta

