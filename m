Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866846;
	b=oAhuHzBZqtIFKVy4A8PIgRcI44f9aE4goBGad9AKbCgqa6Q2frRXVngS0lSiKqFUGIvB
	 QIRbf9552z/Y/CxK83+1UTomTYKibvKKUpzj85rHU6bZ7HNULsTBc7hojORs/Ie1RAABw
	 ld1qb6KCBz2U0UU4etIP2XRgMECWvNPvZEnylTtEvETUG7FieI8jC9OytwIMAR6cpXi5s
	 VEuSe10bp3he5thYDqFLE5NNVYAw+OjNane9BkHkJ6KJlVB8rZfYi8gZmgw1mepoY563e
	 HVKeDG2HdE9dtsBt5Hae8MiWlMk8nkElB9TOY2IPBzvdrR3Oescdqnd8P6EYXb7A4Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866846;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FMhxCxnuk5C2/HHjnsb/9Objj+Eap2T1u93PXiqq+dk=;
	b=vqnGVYPznW0a2exeg1INkZZqKfkTe+VQa8KTi2gM10VFLJE0ouW2kXAj6wkHiC8rIEy8
	 lwlO36LkrJ1BGTnpt25PxrYOyktAVCP197sDEiEGyZBeLs8fhsOCEtNtgDdsI+PJpPmbG
	 pC0nHyKzqBy9iGKvlYyZoKR/6HsOmPZlqp9Dba2EG9YmVrX3pqJLqMjRkZc6wuLL60HoH
	 1DRWdR7pf4J6mDzTc/GG2XiS6H4c1EYOIR5evbPCnrFmPwEJeMcll57Z27sjmt0b6MwdN
	 rXAkA1TtUPcCiMvohtuKn27KcrUAk/VH0xNKgJwkKAT32DvKi+jj7Ig21GcyKckac+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=m3jvb1E1;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D1F606A31A;
	Mon, 21 Dec 2026 15:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=m3jvb1E1
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797866841; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=FMhxCxnuk5C2/HHjnsb/9Objj+Eap2T1u93PXiqq+dk=;
	b=m3jvb1E1eKpsBsBuaGKBLxqqbTYHsZ9ntzt+hixlr3o5hl0pwapH2I98icmRS1OKhxNs2yvWt4XMKyezBptsXQwQH17HPlYcPUbdJ8+gFN6OZR19udY78kM6c8jWacDKyEq2JV80npVir+mRkkWxYa0UpMzusy6R4gPoekbfn6w=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R431e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XHwA62I_1797866834;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHwA62I_1797866834 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 23:27:21 +0800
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
Subject: [PATCH v5] perf/arm_cspmu: nvidia: Preserve inherited BDF filters
Date: Mon, 21 Dec 2026 23:27:12 +0800
Message-ID: <20261221152712.3515081-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220132224.3766560-1-jiangtianfeng@linux.alibaba.com>
References: <20261220132224.3766560-1-jiangtianfeng@linux.alibaba.com>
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

Resolve and cache the effective filter in event->hw.config1 during event
initialization. Zero means uninitialized; every resolved filter is nonzero,
including the default root-port mask. Before installing a grouped event,
refresh only the new event under its current group leader's ctx mutex and
then run group validation. This closes the lock window where the original
leader can be closed after event initialization, leaving a stale inherited
filter. Singleton events keep their initial cache, and existing siblings
are not modified.

Only skip filter resolution and validation for a cycle event when the
allocator can assign it to a dedicated cycle counter. This requires both
PMCFGR_CC and the implementation's cycle callback. Reject the default cycle
sentinel when no dedicated cycle counter is supported, since it cannot be
programmed as a regular event. Other regular events follow the same filter
caching and validation rules.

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

Make struct pmu::validate_group return an errno and document that it is
called only for new non-software events with a group leader during
perf_event_open(), with the leader's ctx mutex held and the new event's
ctx/pmu_ctx still NULL. Remove the duplicate early group validation and
rate-limit user-reachable BDF and counter-reservation errors.

Fixing non-cycle filters during initialization preserves their values
across stop/reset, restart, leader detachment and partial group scheduling
rollback, including survivors that have not yet been programmed. Cycle
events with a dedicated counter and filter2 are unchanged.

Qoder, an AI coding assistant, helped analyze the review feedback and perf
group lifetime, develop the reproducers, implement the refresh callback and
prepare this candidate.

Validation: W=1 object, complete ARM64 Image and standard modules builds
passed. Two consecutive real perf-core mock-PMU runs accepted legal
direct-leader and leader-close groups, retained inherited BDF in non-cycle
survivors, and accepted the previously rejected interleaved cycle-leader
close with no synchronization timeouts. Both CC=0 default cycle encodings
were rejected with EOPNOTSUPP; a normal rd_bytes event used regular counter
0 with its cached BDF. An EXT64 configuration with a NULL cycle callback
also started successfully without errors. KCSAN and target hardware
validation were not run. The event-initialization semantics have not yet
received maintainer consensus.

Link: https://lore.kernel.org/linux-perf-users/20261220132224.3766560-1-jiangtianfeng@linux.alibaba.com/
Fixes: bf585ba14726 ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
v5:
- Rebase onto current mainline.
- Refresh inherited filters under the final leader's context mutex.
- Reject unsupported default cycle encodings and guard NULL cycle callbacks.
- Expand perf-core coverage for software-led groups, concurrent opens and
  rate limiting.

 drivers/perf/arm_cspmu/ampere_cspmu.c |  15 ++--
 drivers/perf/arm_cspmu/arm_cspmu.c    |  36 +++++---
 drivers/perf/arm_cspmu/arm_cspmu.h    |  15 ++++
 drivers/perf/arm_cspmu/nvidia_cspmu.c | 121 +++++++++++++++++++++-----
 include/linux/perf_event.h            |   8 ++
 kernel/events/core.c                  |   6 ++
 6 files changed, 160 insertions(+), 41 deletions(-)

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
index d0b29213f451..5a4da689455c 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.c
+++ b/drivers/perf/arm_cspmu/arm_cspmu.c
@@ -111,12 +111,6 @@ static u64 read_reg64_hilohi(const void __iomem *addr, u32 max_poll_count)
 	return val;
 }
 
-/* Check if cycle counter is supported. */
-static inline bool supports_cycle_counter(const struct arm_cspmu *cspmu)
-{
-	return (cspmu->pmcfgr & PMCFGR_CC);
-}
-
 /* Get counter size, which is (PMCFGR_SIZE + 1). */
 static inline u32 counter_size(const struct arm_cspmu *cspmu)
 {
@@ -636,12 +630,14 @@ static int arm_cspmu_get_event_idx(struct arm_cspmu_hw_events *hw_events,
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
@@ -664,26 +660,33 @@ static bool arm_cspmu_validate_event(struct pmu *pmu,
  * Make sure the group of events can be scheduled at once
  * on the PMU.
  */
-static bool arm_cspmu_validate_group(struct perf_event *event)
+static int arm_cspmu_validate_group(struct perf_event *event)
 {
 	struct perf_event *sibling, *leader = event->group_leader;
+	struct arm_cspmu *cspmu = to_arm_cspmu(event->pmu);
 	struct arm_cspmu_hw_events fake_hw_events;
 
 	if (event->group_leader == event)
-		return true;
+		return 0;
+
+	if (cspmu->impl.ops.refresh_event)
+		cspmu->impl.ops.refresh_event(event);
 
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
@@ -727,8 +730,12 @@ static int arm_cspmu_event_init(struct perf_event *event)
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
@@ -1294,6 +1301,7 @@ static int arm_cspmu_register_pmu(struct arm_cspmu *cspmu)
 		.pmu_enable	= arm_cspmu_enable,
 		.pmu_disable	= arm_cspmu_disable,
 		.event_init	= arm_cspmu_event_init,
+		.validate_group	= arm_cspmu_validate_group,
 		.add		= arm_cspmu_add,
 		.del		= arm_cspmu_del,
 		.start		= arm_cspmu_start,
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.h b/drivers/perf/arm_cspmu/arm_cspmu.h
index 93d5b062de8b..fe31b85c4fdf 100644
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
@@ -192,8 +195,14 @@ struct arm_cspmu_impl_ops {
 			      const struct perf_event *event);
 	void (*reset_ev_filter)(struct arm_cspmu *cspmu,
 				const struct perf_event *event);
+	/* Implementation specific event initialization */
+	int (*event_init)(struct perf_event *event);
+	/* Refresh event state under the group leader's ctx mutex */
+	void (*refresh_event)(struct perf_event *event);
+
 	/* Implementation specific event validation */
 	int (*validate_event)(struct arm_cspmu *cspmu,
+			      struct arm_cspmu_hw_events *hw_events,
 			      struct perf_event *event);
 	/* Hide/show unsupported events */
 	umode_t (*event_attr_is_visible)(struct kobject *kobj,
@@ -247,6 +256,12 @@ struct arm_cspmu {
 	struct arm_cspmu_impl impl;
 };
 
+/* Check if cycle counter is supported. */
+static inline bool supports_cycle_counter(const struct arm_cspmu *cspmu)
+{
+	return (cspmu->pmcfgr & PMCFGR_CC);
+}
+
 /* Default function to show event attribute in sysfs. */
 ssize_t arm_cspmu_sysfs_event_show(struct device *dev,
 				   struct device_attribute *attr,
diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index af256f662731..e6c1a19fae2b 100644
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
@@ -457,7 +462,55 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
 	return ctx->filter_default_val;
 }
 
+static_assert(NV_PCIE_V2_FILTER_DEFAULT != 0);
+
+static void pcie_v2_pmu_refresh_event(struct perf_event *event)
+{
+	struct arm_cspmu *cspmu = to_arm_cspmu(event->pmu);
+
+	if (supports_cycle_counter(cspmu) &&
+	    cspmu->impl.ops.is_cycle_counter_event &&
+	    cspmu->impl.ops.is_cycle_counter_event(event))
+		return;
+
+	WRITE_ONCE(event->hw.config1, 0);
+	WRITE_ONCE(event->hw.config1, pcie_v2_pmu_event_filter(event));
+}
+
+static int pcie_v2_pmu_event_init(struct perf_event *event)
+{
+	struct arm_cspmu *cspmu = to_arm_cspmu(event->pmu);
+
+	if (!supports_cycle_counter(cspmu) &&
+	    event->attr.config == ARM_CSPMU_EVT_CYCLES_DEFAULT)
+		return -EOPNOTSUPP;
+
+	pcie_v2_pmu_refresh_event(event);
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
@@ -469,13 +522,21 @@ static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
 	u32 new_filter, new_rp, new_bdf, new_lead_filter, new_lead_bdf;
 	struct perf_event *new_leader;
 
-	if (cspmu->impl.ops.is_cycle_counter_event(new_ev))
+	if (supports_cycle_counter(cspmu) &&
+	    cspmu->impl.ops.is_cycle_counter_event &&
+	    cspmu->impl.ops.is_cycle_counter_event(new_ev))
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
@@ -483,29 +544,40 @@ static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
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
@@ -640,12 +712,13 @@ static u64 pcie_tgt_pmu_dst_addr_mask(const struct perf_event *event)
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
@@ -714,8 +787,8 @@ static void pcie_tgt_pmu_set_ev_filter(struct arm_cspmu *cspmu,
 		idx = pcie_tgt_find_addr_idx(cspmu, base, mask, false);
 
 		if (idx < 0) {
-			dev_err(cspmu->dev,
-				"Unable to find a slot for address filtering\n");
+			dev_err_ratelimited(cspmu->dev,
+					    "Unable to find a slot for address filtering\n");
 			writel(0, cspmu->base0 + filter2_offset);
 			return;
 		}
@@ -754,8 +827,8 @@ static void pcie_tgt_pmu_reset_ev_filter(struct arm_cspmu *cspmu,
 	idx = pcie_tgt_find_addr_idx(cspmu, base, mask, true);
 
 	if (idx < 0) {
-		dev_err(cspmu->dev,
-			"Unable to find the address filter slot to reset\n");
+		dev_err_ratelimited(cspmu->dev,
+				    "Unable to find the address filter slot to reset\n");
 		return;
 	}
 
@@ -911,6 +984,8 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 		.get_filter2 = nv_cspmu_event_filter2,
 	  },
 	  .ops = {
+		.event_init = pcie_v2_pmu_event_init,
+		.refresh_event = pcie_v2_pmu_refresh_event,
 		.validate_event = pcie_v2_pmu_validate_event,
 		.reset_ev_filter = nv_cspmu_reset_ev_filter,
 	  }
@@ -1028,6 +1103,8 @@ static int nv_cspmu_init_ops(struct arm_cspmu *cspmu)
 	cspmu->impl.ctx = ctx;
 
 	/* NVIDIA specific callbacks. */
+	SET_OP(event_init, impl_ops, match, NULL);
+	SET_OP(refresh_event, impl_ops, match, NULL);
 	SET_OP(validate_event, impl_ops, match, NULL);
 	SET_OP(event_type, impl_ops, match, NULL);
 	SET_OP(is_cycle_counter_event, impl_ops, match, NULL);
diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index aa8ce4f29bc8..551eaf3fe78f 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -384,6 +384,14 @@ struct pmu {
 	 */
 	int (*event_init)		(struct perf_event *event);
 
+	/*
+	 * Optional validation of a new non-software event with a group leader,
+	 * called only from perf_event_open(). The leader's ctx::mutex is held;
+	 * event->ctx and event->pmu_ctx are still NULL. Return 0 or a negative
+	 * errno; the core handles event teardown on failure.
+	 */
+	int (*validate_group)(struct perf_event *event);
+
 	/*
 	 * Notification that the event was mapped or unmapped.  Called
 	 * in the context of the mapping task.
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 466f76ba50a3..5fae6361ec92 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -14396,6 +14396,12 @@ SYSCALL_DEFINE5(perf_event_open,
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

