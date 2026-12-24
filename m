Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097700;
	b=Jr/J21BthOboTR3SMyTM3ti4+3DpVfCgndCUzXyL88Jk9iKYnkXH5Clh8nXKh5MBnyIk
	 uinoad+UA4xDTrG7T+CaPVzgCbMgNSkmJsTcWEGzdOiYM7d5gyEZcApaTYKLBDKOJObZj
	 nhg7PkzUyfIjBimP9ZeRlPK+H2EolGKDLAoewRWLVEcT/U7CHHKa0u9sLraEaqVSX8X3a
	 x4JwRxECc7FSrQHw7vPMh8zRbcCSOFKu829LyOXpNDEWlArG8KXry7zrDcO+NzUS+9dzk
	 iM2oCINJY7LZSPRd8fOaFM/eAfMBvPLggSKyIkiScTPnEAI3THvSOX4Ciu17Jf7Z2YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097700;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qYQR8lzQ/JmyBPp1REFaCmzpF51x3vYwomTncupPu+g=;
	b=yac0myrB1MmlBX8yyZCrKkyvgdKUUeoVudu3MtROBvSq42QvEMUqFzN+uqqI9DIu8jlR
	 D612Eqoc17S3AVuPPhVi8SQhrmDU4Ye1lrn2YzosdJaodSFtL6odWITSA+3njIgWKilcr
	 OpMBtaiuJa8865WSPCVCZiOHg4NKs6PmUcXpGFpHj+nSe78r7HIFXLUq5zbM24Vjc1RqO
	 DDZIpVhyjFvKqvTK/Qs5EUOjXH6nTur8+zCOW2aPmb8iCBOo5NPmIk3wUFeSr+sinqv7m
	 1v2/+yBEVysT6inhB7wfVS7cjfHEmAmRTRYaqaQ2PFbSN0c3Yyst1eHFNBandGR47tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="moq42mY/";
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E54606A31A;
	Thu, 24 Dec 2026 07:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=moq42mY/
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798097689; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=qYQR8lzQ/JmyBPp1REFaCmzpF51x3vYwomTncupPu+g=;
	b=moq42mY/0ZrnbvXy5cxfxmPc9E4xa3nrWaulJ7jCv8VNd08Q0bXYwKE2mShUhKvBgtg3zqjVIlrJlYsJgnJXEnr8F4nmF8BAmVhZ/zpdflPov5hQlPVCfnvsu8eHUaHLNjQzoWAkmm3i5KNUcL4vnFvnjqVBKlKGZNJIJObvcvM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R491e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XIPoVrD_1798097677;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIPoVrD_1798097677 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 15:34:49 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v3] perf/arm_cspmu: nvidia: Reserve TGT address filters at add
Date: Thu, 24 Dec 2026 15:34:37 +0800
Message-ID: <20261224073437.2881390-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218060817.419180-1-jiangtianfeng@linux.alibaba.com>
References: <20261218060817.419180-1-jiangtianfeng@linux.alibaba.com>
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

TGT address-filter slots are allocated by set_ev_filter(), which runs in
arm_cspmu_start(). The callback is void, so allocation failure only clears
PMEVFILT2R and returns; arm_cspmu_start() then enables the counter without
the requested address filter.

The existing validation does not preserve an address-filter reservation
across stop/start. Stopping an event releases its slot, allowing another
event to consume it before a later restart. Since set_ev_filter() cannot
return an error, that restart can enable the counter without the requested
address filter.

Add optional reserve/release filter callbacks to the arm_cspmu add/del
path without changing the existing filter callback signatures. Reserve a
TGT slot in the add path, where an error can still be returned, and keep it
until del. Store the slot in event->pmu_private so every start programs
the counter to use that reservation. Stop/start no longer change slot
refcounts, while del releases exactly the slot owned by the event. Other
backends leave the new callbacks NULL and retain their existing behavior.

arm_cspmu_start() calls set_ev_filter() only for regular counters and
dispatches dedicated cycle-counter events to set_cc_filter(). Gate the
reserve/release callbacks on the same regular-counter condition in core
(idx != cspmu->cycle_counter_logical_idx) so filter reservation matches
counter dispatch and backends do not need to duplicate cycle checks.
Without a dedicated cycle counter, cycle-type events use regular counters
and therefore reserve address slots like other regular events.

Qoder, an AI coding assistant, helped analyze the failure sequence, develop
the fix and source-derived state model, and draft this description.

Fixes: 3dd73022306b ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE-TGT PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---

v3: Gate reserve_ev_filter()/release_ev_filter() in arm_cspmu_add()/del() on
    idx != cspmu->cycle_counter_logical_idx per Sashiko review, and drop the
    duplicated cycle check and forward declaration from TGT reserve.
    Link: https://lore.kernel.org/linux-perf-users/sashiko-outbox-276819@kernel.org/
v2: Add the missing Signed-off-by; no code changes.
v1: https://lore.kernel.org/all/20261218054329.386807-1-jiangtianfeng@linux.alibaba.com/

Validation (ARM64): W=1 arm_cspmu.o and nvidia_cspmu.o, full Image/modules
and W=1 M=drivers/perf/arm_cspmu modules pass. Direct production-function
KUnit in QEMU passes 6/6; the identical test on v2 fails only core
dedicated-cycle reserve/release gating (5/6 pass). Real hardware NOT_RUN.


 drivers/perf/arm_cspmu/arm_cspmu.c    | 15 ++++-
 drivers/perf/arm_cspmu/arm_cspmu.h    |  5 ++
 drivers/perf/arm_cspmu/nvidia_cspmu.c | 88 +++++++++++++--------------
 3 files changed, 63 insertions(+), 45 deletions(-)

diff --git a/drivers/perf/arm_cspmu/arm_cspmu.c b/drivers/perf/arm_cspmu/arm_cspmu.c
index d326f7f91912..b75524920b37 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.c
+++ b/drivers/perf/arm_cspmu/arm_cspmu.c
@@ -938,7 +938,7 @@ static int arm_cspmu_add(struct perf_event *event, int flags)
 	struct arm_cspmu *cspmu = to_arm_cspmu(event->pmu);
 	struct arm_cspmu_hw_events *hw_events = &cspmu->hw_events;
 	struct hw_perf_event *hwc = &event->hw;
-	int idx;
+	int idx, ret;
 
 	if (WARN_ON_ONCE(!cpumask_test_cpu(smp_processor_id(),
 					   &cspmu->associated_cpus)))
@@ -948,6 +948,15 @@ static int arm_cspmu_add(struct perf_event *event, int flags)
 	if (idx < 0)
 		return idx;
 
+	if (cspmu->impl.ops.reserve_ev_filter &&
+	    idx != cspmu->cycle_counter_logical_idx) {
+		ret = cspmu->impl.ops.reserve_ev_filter(cspmu, event);
+		if (ret) {
+			clear_bit(idx, hw_events->used_ctrs);
+			return ret;
+		}
+	}
+
 	hw_events->events[idx] = event;
 	hwc->idx = to_phys_idx(cspmu, idx);
 	hwc->extra_reg.idx = idx;
@@ -971,6 +980,10 @@ static void arm_cspmu_del(struct perf_event *event, int flags)
 
 	arm_cspmu_stop(event, PERF_EF_UPDATE);
 
+	if (cspmu->impl.ops.release_ev_filter &&
+	    idx != cspmu->cycle_counter_logical_idx)
+		cspmu->impl.ops.release_ev_filter(cspmu, event);
+
 	hw_events->events[idx] = NULL;
 
 	clear_bit(idx, hw_events->used_ctrs);
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.h b/drivers/perf/arm_cspmu/arm_cspmu.h
index 86b62c236a4b..70831ccbffac 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.h
+++ b/drivers/perf/arm_cspmu/arm_cspmu.h
@@ -186,6 +186,11 @@ struct arm_cspmu_impl_ops {
 	bool (*is_cycle_counter_event)(const struct perf_event *event);
 	/* Decode event type/id from configs */
 	u64 (*event_type)(const struct perf_event *event);
+	/* Reserve/release filter resources for regular counters at add/del */
+	int (*reserve_ev_filter)(struct arm_cspmu *cspmu,
+				 struct perf_event *event);
+	void (*release_ev_filter)(struct arm_cspmu *cspmu,
+				  struct perf_event *event);
 	/* Set/reset event filters */
 	void (*set_cc_filter)(struct arm_cspmu *cspmu,
 			      const struct perf_event *event);
diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index 1e9e52cbec09..7c423f87f2b1 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -589,9 +589,8 @@ static struct pcie_tgt_data *pcie_tgt_get_data(struct arm_cspmu *cspmu)
 	return ctx->data;
 }
 
-/* Find an active matching filter or a free slot for allocation. */
-static int pcie_tgt_find_addr_idx(struct arm_cspmu *cspmu, u64 base, u64 mask,
-	bool is_reset)
+/* Find an allocated matching filter or a free slot for allocation. */
+static int pcie_tgt_find_addr_idx(struct arm_cspmu *cspmu, u64 base, u64 mask)
 {
 	int i;
 	struct pcie_tgt_data *data = pcie_tgt_get_data(cspmu);
@@ -603,9 +602,6 @@ static int pcie_tgt_find_addr_idx(struct arm_cspmu *cspmu, u64 base, u64 mask,
 			return i;
 	}
 
-	if (is_reset)
-		return -ENODEV;
-
 	for (i = 0; i < NV_PCIE_TGT_ADDR_COUNT; i++) {
 		if (data->addr_filter[i].refcount == 0)
 			return i;
@@ -660,7 +656,7 @@ static int pcie_tgt_pmu_validate_event(struct arm_cspmu *cspmu,
 	/* Make sure there is a slot available for the address filter. */
 	base = pcie_tgt_pmu_dst_addr_base(new_ev);
 	mask = pcie_tgt_pmu_dst_addr_mask(new_ev);
-	idx = pcie_tgt_find_addr_idx(cspmu, base, mask, false);
+	idx = pcie_tgt_find_addr_idx(cspmu, base, mask);
 	if (idx < 0)
 		return -EINVAL;
 
@@ -705,34 +701,47 @@ static void pcie_tgt_pmu_config_addr_filter(struct arm_cspmu *cspmu,
 	}
 }
 
+static int pcie_tgt_pmu_reserve_ev_filter(struct arm_cspmu *cspmu,
+					  struct perf_event *event)
+{
+	struct pcie_tgt_data *data;
+	u64 base, mask;
+	int idx;
+
+	if (!pcie_tgt_pmu_addr_en(event))
+		return 0;
+
+	base = pcie_tgt_pmu_dst_addr_base(event);
+	mask = pcie_tgt_pmu_dst_addr_mask(event);
+	idx = pcie_tgt_find_addr_idx(cspmu, base, mask);
+	if (idx < 0)
+		return -EBUSY;
+
+	/* Keep the slot across stop/start until the event is deleted. */
+	pcie_tgt_pmu_config_addr_filter(cspmu, true, base, mask, idx);
+	data = pcie_tgt_get_data(cspmu);
+	event->pmu_private = &data->addr_filter[idx];
+
+	return 0;
+}
+
 static void pcie_tgt_pmu_set_ev_filter(struct arm_cspmu *cspmu,
 				const struct perf_event *event)
 {
+	struct pcie_tgt_addr_filter *filter;
 	bool addr_filter_en;
 	int idx;
 	u32 filter2_val, filter2_offset, port_filter;
-	u64 base, mask;
 
 	filter2_val = 0;
 	filter2_offset = PMEVFILT2R + (4 * event->hw.idx);
 
 	addr_filter_en = pcie_tgt_pmu_addr_en(event);
 	if (addr_filter_en) {
-		base = pcie_tgt_pmu_dst_addr_base(event);
-		mask = pcie_tgt_pmu_dst_addr_mask(event);
-		idx = pcie_tgt_find_addr_idx(cspmu, base, mask, false);
-
-		if (idx < 0) {
-			dev_err(cspmu->dev,
-				"Unable to find a slot for address filtering\n");
-			writel(0, cspmu->base0 + filter2_offset);
-			return;
-		}
+		filter = event->pmu_private;
+		idx = filter - pcie_tgt_get_data(cspmu)->addr_filter;
 
-		/* Configure address range filter registers.*/
-		pcie_tgt_pmu_config_addr_filter(cspmu, true, base, mask, idx);
-
-		/* Config the counter to use the selected address filter slot. */
+		/* Config the counter to use the reserved address filter slot. */
 		filter2_val |= FIELD_PREP(NV_PCIE_TGT_FILTER2_ADDR, 1U << idx);
 	}
 
@@ -747,32 +756,20 @@ static void pcie_tgt_pmu_set_ev_filter(struct arm_cspmu *cspmu,
 	writel(filter2_val, cspmu->base0 + filter2_offset);
 }
 
-static void pcie_tgt_pmu_reset_ev_filter(struct arm_cspmu *cspmu,
-				     const struct perf_event *event)
+static void pcie_tgt_pmu_release_ev_filter(struct arm_cspmu *cspmu,
+					   struct perf_event *event)
 {
-	bool addr_filter_en;
-	u64 base, mask;
+	struct pcie_tgt_addr_filter *filter = event->pmu_private;
 	int idx;
 
-	/* Cycle events never allocate an address-filter slot. */
-	if (event->hw.extra_reg.idx == cspmu->cycle_counter_logical_idx)
+	if (!filter)
 		return;
 
-	addr_filter_en = pcie_tgt_pmu_addr_en(event);
-	if (!addr_filter_en)
-		return;
-
-	base = pcie_tgt_pmu_dst_addr_base(event);
-	mask = pcie_tgt_pmu_dst_addr_mask(event);
-	idx = pcie_tgt_find_addr_idx(cspmu, base, mask, true);
-
-	if (idx < 0) {
-		dev_err(cspmu->dev,
-			"Unable to find the address filter slot to reset\n");
-		return;
-	}
-
-	pcie_tgt_pmu_config_addr_filter(cspmu, false, base, mask, idx);
+	idx = filter - pcie_tgt_get_data(cspmu)->addr_filter;
+	pcie_tgt_pmu_config_addr_filter(cspmu, false,
+					pcie_tgt_pmu_dst_addr_base(event),
+					pcie_tgt_pmu_dst_addr_mask(event), idx);
+	event->pmu_private = NULL;
 }
 
 static u64 pcie_tgt_pmu_event_type(const struct perf_event *event)
@@ -946,8 +943,9 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 		.is_cycle_counter_event = pcie_tgt_pmu_is_cycle_counter_event,
 		.event_type = pcie_tgt_pmu_event_type,
 		.validate_event = pcie_tgt_pmu_validate_event,
+		.reserve_ev_filter = pcie_tgt_pmu_reserve_ev_filter,
+		.release_ev_filter = pcie_tgt_pmu_release_ev_filter,
 		.set_ev_filter = pcie_tgt_pmu_set_ev_filter,
-		.reset_ev_filter = pcie_tgt_pmu_reset_ev_filter,
 	  }
 	},
 	{
@@ -1042,6 +1040,8 @@ static int nv_cspmu_init_ops(struct arm_cspmu *cspmu)
 
 	/* NVIDIA specific callbacks. */
 	SET_OP(validate_event, impl_ops, match, NULL);
+	SET_OP(reserve_ev_filter, impl_ops, match, NULL);
+	SET_OP(release_ev_filter, impl_ops, match, NULL);
 	SET_OP(event_type, impl_ops, match, NULL);
 	SET_OP(is_cycle_counter_event, impl_ops, match, NULL);
 	SET_OP(set_cc_filter, impl_ops, match, nv_cspmu_set_cc_filter);
-- 
2.47.3

