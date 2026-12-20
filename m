Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772966;
	b=gsahNTs2LBH753Uec+Hps83tvqDuFSmYjb7494Z+aO5nFhs0cNjcyP9DNO29uoRe7Suw
	 aI331NakGQBzva62ZSTFjtYBo5kaqAbxEBJAY5n7GkiDRqGoWpjEc1Q2/8LI0OOJAjnWE
	 EQDI3pq/viuqkNkyTXzxj1zUW5t1OrypB4eD2l0KBUERyLd+xhivsi2JLKqLLy/oftupJ
	 qdQ5fI3vKeoaMNo4EZjlh4V2wyaA22/5jl0eIB/pyqV9nGe9SBUtA7qbQHooPd2iGNccz
	 5jCRu1JQCCoqmU7ziNyYd0H2qjYAul2jLP0aStYNkgzc0Nj01Ho4ToJ/i0UfSZvPRug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772966;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h9QTjmyph/aBEthijsuM7FCh4Q4aLpQLsp+L6HQNFPs=;
	b=1wX8Q5ONKrJ25tRi1LUiAshlJhhmWlTBCq/pEhelCqAFIDgA+bZmJ3f2hbq1LNCKMjrj
	 U6p62LnhaoGrSBeLbVDDNRegdf2LVNKsKi1iLT5e+a88M7ZhHQh2HJKILsWpvO3pGH3s1
	 idAx00mXehzdsnnKKh1oQDjytBRc6QZz4W1CHx7YM3VgyqKRwC4kbU/jC87lUOc0MEln0
	 +p/QB6MN3V63Auo2WjXcXuJnzTF7DES3seyR6rwMG+PRoaIPIA84Ytf37AqSLpF3l2Vy0
	 7+GhvWJSvQcDv53wB5OisEyH6Hr2tQRuvQiq4kqnavtv09ih0gleCEaZmbdt2dXjSSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qaNXfc3t;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A859C606A33F;
	Sun, 20 Dec 2026 13:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A859C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qaNXfc3t
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797772954; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=h9QTjmyph/aBEthijsuM7FCh4Q4aLpQLsp+L6HQNFPs=;
	b=qaNXfc3t6TqeD4ebBrr4klbQvYCNFZvpsgvduPNgXF0E2xL+F4h9QovPYFmiZxrrFltA2SdaDvKHtN223kMQtcvgkn03MqQMjZsUtjACAuWWav3hk90HO7V27H2VMYiLzHeMKzdqw0VrJrZJP+sjfAmVfl2SwxYXKAlMj70klSk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XHiotTE_1797772946;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHiotTE_1797772946 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 21:22:34 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org
Cc: bwicaksono@nvidia.com,
	ilkka@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v4] perf/arm_cspmu: nvidia: Preserve inherited BDF filters
Date: Sun, 20 Dec 2026 21:22:24 +0800
Message-ID: <20261220132224.3766560-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220042915.1408220-1-jiangtianfeng@linux.alibaba.com>
References: <20261220042915.1408220-1-jiangtianfeng@linux.alibaba.com>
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

Pass the caller's hw_events to implementation validation. Group creation
uses a fake assignment context whose events pointer is NULL, so vendor
validation never reads live assignments in that context. The real add path
continues to use the live context under its existing lock. This avoids NULL
dereferences and use-after-free when events are added, removed and released
concurrently.

For software-led groups, compare BDF filters against the first validated
same-PMU event recorded in a fake-only anchor. This rejects conflicts while
the leader's context mutex is held without repeatedly walking the sibling
list. Revalidate hardware groups during installation under that same mutex
so concurrent opens cannot both pass before either sibling is attached.
Pure software events skip the additional hardware validation.

During live validation, find the first occupied non-cycle event across the
full logical counter width and compare against it once. All active events
must share the same global filter, so checking every occupied counter is
unnecessary. Ampere validation likewise uses the caller's assignment
context. TGT skips only its fake resource lookup; real add still validates
live filter slots.

Make struct pmu::validate_group return an errno and retain the installation
check, while removing the duplicate early group validation. Rate-limit
user-reachable BDF and counter-reservation errors so invalid
perf_event_open calls cannot flood the kernel log.

Fixing every non-cycle event's filter during initialization preserves the
same value across stop/reset, restart, leader detachment and partial group
scheduling rollback, including survivors that have not yet been programmed.
Cycle events and filter2 are unchanged.

Qoder, an AI coding assistant, helped analyze the perf group lifetime,
develop the reproducers and state model, and prepare this candidate.

Validation: W=1 object, complete ARM64 Image and standard modules builds
passed. A real perf-core mock-PMU reproducer rejected conflicting installs,
preserved legal software-led groups and completed 100000 concurrent
open/close iterations without error. Direct production-function KUnit
passed 17/17 cases and the deterministic state model passed 34/34 cases.
A 2000-open invalid-input test produced only 10 target log messages,
confirming rate limiting. KCSAN and target hardware validation were not
run. The chosen event-initialization semantics have not yet received
maintainer consensus.

Link: https://lore.kernel.org/linux-perf-users/20261220042915.1408220-1-jiangtianfeng@linux.alibaba.com/
Fixes: bf585ba14726 ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE PMU")
---
Changes since v3:
- Rate-limit user-reachable BDF and counter-reservation errors.
- Replace nested software-led sibling walks with a fake-only anchor event.
- Stop live validation after the first non-cycle event across the full
  logical counter width, preserving coverage of high counter indices.
- Return an errno from validate_group and remove early duplicate validation
  while retaining the installation-time concurrency check.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/perf/arm_cspmu/ampere_cspmu.c | 15 ++--
 drivers/perf/arm_cspmu/arm_cspmu.c    | 26 ++++---
 drivers/perf/arm_cspmu/arm_cspmu.h    |  7 ++
 drivers/perf/arm_cspmu/nvidia_cspmu.c | 99 +++++++++++++++++++++------
 include/linux/perf_event.h            |  3 +
 kernel/events/core.c                  |  6 ++
 6 files changed, 122 insertions(+), 34 deletions(-)

diff --git a/drivers/perf/arm_cspmu/ampere_cspmu.c b/drivers/perf/arm_cspmu/ampere_cspmu.c
index 23abeccc3150..df06e39e4494 100644
--- a/drivers/perf/arm_cspmu/ampere_cspmu.c
+++ b/drivers/perf/arm_cspmu/ampere_cspmu.c
@@ -167,6 +167,7 @@ static int ampere_cspmu_validate_configs(struct perf_event *event,
 }
 
 static int ampere_cspmu_validate_event(struct arm_cspmu *cspmu,
+				       struct arm_cspmu_hw_events *hw_events,
 				       struct perf_event *new)
 {
 	struct perf_event *curr, *leader = new->group_leader;
@@ -177,15 +178,19 @@ static int ampere_cspmu_validate_event(struct arm_cspmu *cspmu,
 	if (ret)
 		return ret;
 
-	/* We compare the global filter settings to the existing events */
-	idx = find_first_bit(cspmu->hw_events.used_ctrs,
-			     cspmu->cycle_counter_logical_idx);
+	/* Only the locked add path has live event assignments. */
+	if (!hw_events->events)
+		return 0;
 
-	/* This is the first event, thus any configuration is fine */
+	/* Compare the global filter settings to the first non-cycle event. */
+	idx = find_first_bit(hw_events->used_ctrs, cspmu->num_logical_ctrs);
 	if (idx == cspmu->cycle_counter_logical_idx)
+		idx = find_next_bit(hw_events->used_ctrs,
+				    cspmu->num_logical_ctrs, idx + 1);
+	if (idx == cspmu->num_logical_ctrs)
 		return 0;
 
-	curr = cspmu->hw_events.events[idx];
+	curr = hw_events->events[idx];
 
 	return ampere_cspmu_validate_configs(curr, new);
 }
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.c b/drivers/perf/arm_cspmu/arm_cspmu.c
index d0b29213f451..578110f52dde 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.c
+++ b/drivers/perf/arm_cspmu/arm_cspmu.c
@@ -636,12 +636,14 @@ static int arm_cspmu_get_event_idx(struct arm_cspmu_hw_events *hw_events,
 		return -EAGAIN;
 
 	if (cspmu->impl.ops.validate_event) {
-		ret = cspmu->impl.ops.validate_event(cspmu, event);
+		ret = cspmu->impl.ops.validate_event(cspmu, hw_events, event);
 		if (ret)
 			return ret;
 	}
 
 	set_bit(idx, hw_events->used_ctrs);
+	if (!hw_events->events && !hw_events->anchor_event)
+		hw_events->anchor_event = event;
 
 	return idx;
 }
@@ -664,26 +666,29 @@ static bool arm_cspmu_validate_event(struct pmu *pmu,
  * Make sure the group of events can be scheduled at once
  * on the PMU.
  */
-static bool arm_cspmu_validate_group(struct perf_event *event)
+static int arm_cspmu_validate_group(struct perf_event *event)
 {
 	struct perf_event *sibling, *leader = event->group_leader;
 	struct arm_cspmu_hw_events fake_hw_events;
 
 	if (event->group_leader == event)
-		return true;
+		return 0;
 
 	memset(&fake_hw_events, 0, sizeof(fake_hw_events));
 
 	if (!arm_cspmu_validate_event(event->pmu, &fake_hw_events, leader))
-		return false;
+		return -EINVAL;
 
 	for_each_sibling_event(sibling, leader) {
 		if (!arm_cspmu_validate_event(event->pmu, &fake_hw_events,
 						  sibling))
-			return false;
+			return -EINVAL;
 	}
 
-	return arm_cspmu_validate_event(event->pmu, &fake_hw_events, event);
+	if (!arm_cspmu_validate_event(event->pmu, &fake_hw_events, event))
+		return -EINVAL;
+
+	return 0;
 }
 
 static int arm_cspmu_event_init(struct perf_event *event)
@@ -727,8 +732,12 @@ static int arm_cspmu_event_init(struct perf_event *event)
 	if (event->cpu >= nr_cpu_ids)
 		return -EINVAL;
 
-	if (!arm_cspmu_validate_group(event))
-		return -EINVAL;
+	if (cspmu->impl.ops.event_init) {
+		int ret = cspmu->impl.ops.event_init(event);
+
+		if (ret)
+			return ret;
+	}
 
 	/*
 	 * The logical counter id is tracked with hw_perf_event.extra_reg.idx.
@@ -1294,6 +1303,7 @@ static int arm_cspmu_register_pmu(struct arm_cspmu *cspmu)
 		.pmu_enable	= arm_cspmu_enable,
 		.pmu_disable	= arm_cspmu_disable,
 		.event_init	= arm_cspmu_event_init,
+		.validate_group	= arm_cspmu_validate_group,
 		.add		= arm_cspmu_add,
 		.del		= arm_cspmu_del,
 		.start		= arm_cspmu_start,
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.h b/drivers/perf/arm_cspmu/arm_cspmu.h
index 93d5b062de8b..e1cad8904e09 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.h
+++ b/drivers/perf/arm_cspmu/arm_cspmu.h
@@ -162,6 +162,9 @@ struct arm_cspmu_hw_events {
 	/* The events that are active on the PMU for a given logical index. */
 	struct perf_event **events;
 
+	/* First validated event in a fake group-validation context. */
+	struct perf_event *anchor_event;
+
 	/*
 	 * Each bit indicates a logical counter is being used (or not) for an
 	 * event. If cycle counter is supported and there is a gap between
@@ -192,8 +195,12 @@ struct arm_cspmu_impl_ops {
 			      const struct perf_event *event);
 	void (*reset_ev_filter)(struct arm_cspmu *cspmu,
 				const struct perf_event *event);
+	/* Implementation specific event initialization */
+	int (*event_init)(struct perf_event *event);
+
 	/* Implementation specific event validation */
 	int (*validate_event)(struct arm_cspmu *cspmu,
+			      struct arm_cspmu_hw_events *hw_events,
 			      struct perf_event *event);
 	/* Hide/show unsupported events */
 	umode_t (*event_attr_is_visible)(struct kobject *kobj,
diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index af256f662731..6bab4c4632b2 100644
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
@@ -457,7 +462,39 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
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
+static int pcie_v2_pmu_validate_anchor(struct arm_cspmu *cspmu,
+				       struct arm_cspmu_hw_events *hw_events,
+				       u32 new_bdf)
+{
+	struct perf_event *anchor = hw_events->anchor_event;
+	u32 filter;
+
+	if (!anchor)
+		return 0;
+
+	filter = pcie_v2_pmu_event_filter(anchor);
+	if (new_bdf != pcie_v2_pmu_bdf_val_en(filter)) {
+		dev_err_ratelimited(cspmu->dev,
+				    "only one BDF value is supported\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
+				   struct arm_cspmu_hw_events *hw_events,
 				   struct perf_event *new_ev)
 {
 	/*
@@ -473,9 +510,15 @@ static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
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
@@ -483,29 +526,40 @@ static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
 	new_rp = FIELD_GET(NV_PCIE_V2_FILTER_PORT, new_filter);
 
 	if (new_rp != 0 && new_bdf != 0) {
-		dev_err(cspmu->dev,
-			"RP and BDF filtering are mutually exclusive\n");
+		dev_err_ratelimited(cspmu->dev,
+				    "RP and BDF filtering are mutually exclusive\n");
 		return -EINVAL;
 	}
 
 	if (new_bdf != new_lead_bdf) {
-		dev_err(cspmu->dev,
-			"sibling and leader BDF value should be equal\n");
+		dev_err_ratelimited(cspmu->dev,
+				    "sibling and leader BDF value should be equal\n");
 		return -EINVAL;
 	}
 
-	/* Compare BDF filter on existing events. */
-	idx = find_first_bit(cspmu->hw_events.used_ctrs,
-			     cspmu->cycle_counter_logical_idx);
+	if (!hw_events->events) {
+		if (is_software_event(new_leader))
+			return pcie_v2_pmu_validate_anchor(cspmu, hw_events,
+							   new_bdf);
+		return 0;
+	}
+
+	/* Compare BDF filter on the first existing non-cycle event. */
+	idx = find_first_bit(hw_events->used_ctrs, cspmu->num_logical_ctrs);
+	if (idx == cspmu->cycle_counter_logical_idx)
+		idx = find_next_bit(hw_events->used_ctrs,
+				    cspmu->num_logical_ctrs, idx + 1);
 
-	if (idx != cspmu->cycle_counter_logical_idx) {
-		struct perf_event *leader = cspmu->hw_events.events[idx]->group_leader;
+	if (idx < cspmu->num_logical_ctrs) {
+		struct perf_event *existing_event = hw_events->events[idx];
 
-		const u32 lead_filter = pcie_v2_pmu_event_filter(leader);
-		const u32 lead_bdf = pcie_v2_pmu_bdf_val_en(lead_filter);
+		/* The existing event's group leader may be a software event. */
+		const u32 existing_filter = pcie_v2_pmu_event_filter(existing_event);
+		const u32 existing_bdf = pcie_v2_pmu_bdf_val_en(existing_filter);
 
-		if (new_lead_bdf != lead_bdf) {
-			dev_err(cspmu->dev, "only one BDF value is supported\n");
+		if (new_lead_bdf != existing_bdf) {
+			dev_err_ratelimited(cspmu->dev,
+					    "only one BDF value is supported\n");
 			return -EINVAL;
 		}
 	}
@@ -640,12 +694,13 @@ static u64 pcie_tgt_pmu_dst_addr_mask(const struct perf_event *event)
 }
 
 static int pcie_tgt_pmu_validate_event(struct arm_cspmu *cspmu,
+				   struct arm_cspmu_hw_events *hw_events,
 				   struct perf_event *new_ev)
 {
 	u64 base, mask;
 	int idx;
 
-	if (!pcie_tgt_pmu_addr_en(new_ev))
+	if (!pcie_tgt_pmu_addr_en(new_ev) || !hw_events->events)
 		return 0;
 
 	/* Make sure there is a slot available for the address filter. */
@@ -714,8 +769,8 @@ static void pcie_tgt_pmu_set_ev_filter(struct arm_cspmu *cspmu,
 		idx = pcie_tgt_find_addr_idx(cspmu, base, mask, false);
 
 		if (idx < 0) {
-			dev_err(cspmu->dev,
-				"Unable to find a slot for address filtering\n");
+			dev_err_ratelimited(cspmu->dev,
+					    "Unable to find a slot for address filtering\n");
 			writel(0, cspmu->base0 + filter2_offset);
 			return;
 		}
@@ -754,8 +809,8 @@ static void pcie_tgt_pmu_reset_ev_filter(struct arm_cspmu *cspmu,
 	idx = pcie_tgt_find_addr_idx(cspmu, base, mask, true);
 
 	if (idx < 0) {
-		dev_err(cspmu->dev,
-			"Unable to find the address filter slot to reset\n");
+		dev_err_ratelimited(cspmu->dev,
+				    "Unable to find the address filter slot to reset\n");
 		return;
 	}
 
@@ -911,6 +966,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 		.get_filter2 = nv_cspmu_event_filter2,
 	  },
 	  .ops = {
+		.event_init = pcie_v2_pmu_event_init,
 		.validate_event = pcie_v2_pmu_validate_event,
 		.reset_ev_filter = nv_cspmu_reset_ev_filter,
 	  }
@@ -1028,6 +1084,7 @@ static int nv_cspmu_init_ops(struct arm_cspmu *cspmu)
 	cspmu->impl.ctx = ctx;
 
 	/* NVIDIA specific callbacks. */
+	SET_OP(event_init, impl_ops, match, NULL);
 	SET_OP(validate_event, impl_ops, match, NULL);
 	SET_OP(event_type, impl_ops, match, NULL);
 	SET_OP(is_cycle_counter_event, impl_ops, match, NULL);
diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index aa8ce4f29bc8..39c43b1ca75c 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -384,6 +384,9 @@ struct pmu {
 	 */
 	int (*event_init)		(struct perf_event *event);
 
+	/* Optional group validation under ctx::mutex at install time. */
+	int (*validate_group)(struct perf_event *event);
+
 	/*
 	 * Notification that the event was mapped or unmapped.  Called
 	 * in the context of the mapping task.
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..41f9570b5df1 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -14388,6 +14388,12 @@ SYSCALL_DEFINE5(perf_event_open,
 			    group_leader->pmu_ctx->pmu != pmu)
 				goto err_locked;
 		}
+
+		if (!is_software_event(event) && pmu->validate_group) {
+			err = pmu->validate_group(event);
+			if (err)
+				goto err_locked;
+		}
 	}
 
 	/*
-- 
2.47.3

