Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732386;
	b=VMA8BE/BuohF8L5sCHbtj3C7uhUplXF1urJGPn4VQ0eW1m3aWBa0sJVBYYnVrHgYrIgb
	 prNCCgy+SKFWlkcIMmevX+gD0t/tB/trK5sV9mzLf1jq/eI4Vidc7O5AynUP+1Jzy2mFb
	 CTpOe8PwzaYtWOtmj26c3oIgYkTP0wvwt0JtECK/DTMLJqxSKH8qYrW9HKRhXRS+KYAxv
	 Xlm3J1MmVqR5/BUyI/aTpAqO7mK3PpRiyAOUwjBLy3tky80dvIYTlo8blW8NDDCm86plL
	 tweenySG3vSp7AnF7LESBJlJDV9pybzgTmjJshFIRET9oyAetNjtPAXOItchNpdFO6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732386;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dWbr9iyRHf9GDtrzBYD8TjgyAVuQ2VdBi5RBw6vYtKw=;
	b=ogpQRCNyECAfEV0lbRGlEU8HqytE5UQTtY/1JmaKTMOaEUdyHibajMzcL4wzIYelZr3P
	 u4qys6tQBXGfICfqtpYyzXQ0F3Ne6hM05hBfyJFybzV8Z5L2RyK7+YN9O7EY44Q2VXI3p
	 JDryP6sv8RDkcCYiVcQePn15dpjlM73Akna580Fd9zWvkw8ZTBvK0qDrASMn+7zOgk9dv
	 gzJnksTu5NUTbD4Z/nTffnlHdSbbzStCXGtW6VsYkVRm6qo9L4r1BiNzSdnabUAj01SHU
	 V5Kd4DKTSRL9LbLU4A+EQdYumV0SDlNJ6XO2Ow413iDpc1eMYMDlggSClXw2mZK1KZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UIiPp54O;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E52B606A32F
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 02:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E52B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UIiPp54O
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797732377; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=dWbr9iyRHf9GDtrzBYD8TjgyAVuQ2VdBi5RBw6vYtKw=;
	b=UIiPp54O71rPoM9wbW7py/aVRXsWtc7jx/R8TRoELhn4KWCvRFMQLwn7t5jl97vF12gnS4P/7xNVTToKoCXq1nBkEEhTCANpBcFtd3uf0mW67M3+eM3nrcaqgoawv1zVs3yP5TBdVIaxplfDXi9tnzPKBbmSfNPjsJRzokc9XlI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHht0X1_1797732366;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHht0X1_1797732366 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 10:06:16 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: bwicaksono@nvidia.com,
	ilkka@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2] perf/arm_cspmu: nvidia: Preserve inherited BDF filters
Date: Sun, 20 Dec 2026 10:06:03 +0800
Message-ID: <20261220020603.2992731-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219163615.1462693-1-jiangtianfeng@linux.alibaba.com>
References: <20261219163615.1462693-1-jiangtianfeng@linux.alibaba.com>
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

pcie_v2_pmu_event_filter() resolves an empty sibling filter through its
group leader. When the leader is closed, perf promotes surviving siblings
to singleton events. A later reschedule can therefore fall back to the
default root-port filter, although the sibling was previously programmed
with the inherited BDF.

Resolve and cache the effective filter in event->hw.config1 when event
initialization succeeds, after group validation and before hardware
assignment. Zero means uninitialized; every resolved filter is nonzero,
including the default root-port mask. Keep validation and filter callbacks
read-only, with no dynamic state allocation.

Only inherit through a leader on the same PMU. For a software leader, use
the event's own filter without reading the leader's hw state. When checking
resident events, read each event's initialized filter rather than its group
leader, since that leader may be a software event.

Fixing every non-cycle event's filter during initialization preserves the
same value across stop/reset, restart, leader detachment and partial group
scheduling rollback, including survivors that have not yet been programmed.
Cycle events and filter2 are unchanged.

Qoder, an AI coding assistant, helped analyze the perf group lifetime,
develop the state model and prepare this candidate.

Validation: W=1 object, complete ARM64 Image and standard modules builds
passed. The deterministic state model passed 32/32 cases, and an isolated
QEMU KUnit/mock-MMIO module executing the production driver functions
passed 14/14 cases. The KUnit fixture does not execute perf-core group
scheduling. Actual perf-core group rollback, KCSAN and target hardware
validation were not run. The chosen event-initialization semantics have
not yet received maintainer consensus.

Link: https://lore.kernel.org/all/20261216101117.3227408-1-jiangtianfeng@linux.alibaba.com/
Fixes: bf585ba14726 ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Changes since v1:
- Resolve and cache every non-cycle event's effective filter at event_init
  rather than at first hardware programming, avoiding survivor and rollback
  divergence.
- Handle software and foreign-PMU leaders without reading their hw state,
  and read resident events' own cached filters during validation.
- Keep the existing filter callback signatures unchanged.

 drivers/perf/arm_cspmu/arm_cspmu.c    |  7 +++++
 drivers/perf/arm_cspmu/arm_cspmu.h    |  3 +++
 drivers/perf/arm_cspmu/nvidia_cspmu.c | 39 ++++++++++++++++++++++-----
 3 files changed, 42 insertions(+), 7 deletions(-)

diff --git a/drivers/perf/arm_cspmu/arm_cspmu.c b/drivers/perf/arm_cspmu/arm_cspmu.c
index d0b29213f451..9c071a42b82c 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.c
+++ b/drivers/perf/arm_cspmu/arm_cspmu.c
@@ -730,6 +730,13 @@ static int arm_cspmu_event_init(struct perf_event *event)
 	if (!arm_cspmu_validate_group(event))
 		return -EINVAL;
 
+	if (cspmu->impl.ops.event_init) {
+		int ret = cspmu->impl.ops.event_init(event);
+
+		if (ret)
+			return ret;
+	}
+
 	/*
 	 * The logical counter id is tracked with hw_perf_event.extra_reg.idx.
 	 * The physical counter id is tracked with hw_perf_event.idx.
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.h b/drivers/perf/arm_cspmu/arm_cspmu.h
index 93d5b062de8b..dc2558d115e8 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.h
+++ b/drivers/perf/arm_cspmu/arm_cspmu.h
@@ -192,6 +192,9 @@ struct arm_cspmu_impl_ops {
 			      const struct perf_event *event);
 	void (*reset_ev_filter)(struct arm_cspmu *cspmu,
 				const struct perf_event *event);
+	/* Implementation specific event initialization */
+	int (*event_init)(struct perf_event *event);
+
 	/* Implementation specific event validation */
 	int (*validate_event)(struct arm_cspmu *cspmu,
 			      struct perf_event *event);
diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index af256f662731..f9e316ba096e 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -439,6 +439,11 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
 	const struct nv_cspmu_ctx *ctx =
 		to_nv_cspmu_ctx(to_arm_cspmu(event->pmu));
 
+	/* A resolved filter is always nonzero; zero means not initialized yet. */
+	filter = READ_ONCE(event->hw.config1);
+	if (filter)
+		return filter;
+
 	filter = event->attr.config1 & ctx->filter_mask;
 	if (filter != 0)
 		return filter;
@@ -446,7 +451,7 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
 	leader = event->group_leader;
 
 	/* Use leader's filter value if its BDF filtering is enabled. */
-	if (event != leader) {
+	if (event != leader && leader->pmu == event->pmu) {
 		lead_filter = pcie_v2_pmu_event_filter(leader);
 		lead_bdf = pcie_v2_pmu_bdf_val_en(lead_filter);
 		if (lead_bdf != 0)
@@ -457,6 +462,17 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
 	return ctx->filter_default_val;
 }
 
+static_assert(NV_PCIE_V2_FILTER_DEFAULT != 0);
+
+static int pcie_v2_pmu_event_init(struct perf_event *event)
+{
+	if (event->attr.config == ARM_CSPMU_EVT_CYCLES_DEFAULT)
+		return 0;
+
+	WRITE_ONCE(event->hw.config1, pcie_v2_pmu_event_filter(event));
+	return 0;
+}
+
 static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
 				   struct perf_event *new_ev)
 {
@@ -473,9 +489,15 @@ static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
 		return 0;
 
 	new_leader = new_ev->group_leader;
-
 	new_filter = pcie_v2_pmu_event_filter(new_ev);
-	new_lead_filter = pcie_v2_pmu_event_filter(new_leader);
+	if (new_leader->pmu == new_ev->pmu) {
+		new_lead_filter = pcie_v2_pmu_event_filter(new_leader);
+	} else if (is_software_event(new_leader)) {
+		/* Software leaders carry no PCIe filter; use the event's own value. */
+		new_lead_filter = new_filter;
+	} else {
+		return -EINVAL;
+	}
 
 	new_bdf = pcie_v2_pmu_bdf_val_en(new_filter);
 	new_lead_bdf = pcie_v2_pmu_bdf_val_en(new_lead_filter);
@@ -499,12 +521,13 @@ static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
 			     cspmu->cycle_counter_logical_idx);
 
 	if (idx != cspmu->cycle_counter_logical_idx) {
-		struct perf_event *leader = cspmu->hw_events.events[idx]->group_leader;
+		struct perf_event *existing_event = cspmu->hw_events.events[idx];
 
-		const u32 lead_filter = pcie_v2_pmu_event_filter(leader);
-		const u32 lead_bdf = pcie_v2_pmu_bdf_val_en(lead_filter);
+		/* The existing event's group leader may be a software event. */
+		const u32 existing_filter = pcie_v2_pmu_event_filter(existing_event);
+		const u32 existing_bdf = pcie_v2_pmu_bdf_val_en(existing_filter);
 
-		if (new_lead_bdf != lead_bdf) {
+		if (new_lead_bdf != existing_bdf) {
 			dev_err(cspmu->dev, "only one BDF value is supported\n");
 			return -EINVAL;
 		}
@@ -911,6 +934,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 		.get_filter2 = nv_cspmu_event_filter2,
 	  },
 	  .ops = {
+		.event_init = pcie_v2_pmu_event_init,
 		.validate_event = pcie_v2_pmu_validate_event,
 		.reset_ev_filter = nv_cspmu_reset_ev_filter,
 	  }
@@ -1028,6 +1052,7 @@ static int nv_cspmu_init_ops(struct arm_cspmu *cspmu)
 	cspmu->impl.ctx = ctx;
 
 	/* NVIDIA specific callbacks. */
+	SET_OP(event_init, impl_ops, match, NULL);
 	SET_OP(validate_event, impl_ops, match, NULL);
 	SET_OP(event_type, impl_ops, match, NULL);
 	SET_OP(is_cycle_counter_event, impl_ops, match, NULL);
-- 
2.47.3

