Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740970;
	b=LHaRHaauNxJun/ER/zPFGciN52lrt84VjdBSvR33G+HMAC49r3UER5mKt5Gr5Ug9acGV
	 GacS3YobjQJPsU4HapYJNabYnZXWt4YbpYFVuhDWMWuX+8Ysa1l+Jn1OqtKoyMTApfsox
	 2AEFLsccRqJsTiGv69gslvnD9kFDDnbm1jAuOrp63A/OO0acp13EFd9zyBXQqVF3NvAo7
	 2KjOuTD7uROy8BuhanA5p8r+2mneXHmgcWf+DTD9ZMASDpTR0xKXN30knEjDebAf7P68R
	 zTKLecCe1eQgzTY3DICP9Uwlk2VceJoiGZ78fjdkVNX/39dAdjrkcv/faaFFHL7YNjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740970;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=104zZjKOxAPR5XI8PcUBkmFcX63TuB7yYA/X2aOHCjw=;
	b=bSEU/kvEOxwF8p2BbGX/giD0fSJzIkNZ5m2LFd442D5ppIThusG3lKG5Y7C8XB1QMJRS
	 HnwX/JUooHrTybWwEt8YvgeSur4uMyLodlBNfY/CBRXvpbVZSHMmsd3KK2rXdhYWRXvNM
	 SeG5W7dJqZeKpZwD+BSKrC7reLtoUWza6D+47waB+tbBEjDRUAE0eBFf/K2ngVW8iLWX1
	 2n1/0loONSZMPASCZOJ7jKBwYltFbxPNkTacEnd7Cu1MK+upy5qqUumKD+bn37vVE25NH
	 kyXyIwcwXkZK0wNyZYt3C68KwqpWFQ7rysf+UoqgL40q1RhO+9MHHwh2MY4dAwdKbJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=a5g0r445;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2698F606A31A
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 04:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2698F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=a5g0r445
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797740966; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=104zZjKOxAPR5XI8PcUBkmFcX63TuB7yYA/X2aOHCjw=;
	b=a5g0r4459jcXvJ7Y1WJQIJoL4xnaOYuUYX9FU8xdlfyfgKZQmIopJu8BcnZyqGk2czsJSgfOWfrzLEuwR4eDWlHqyp8lamrUwMzQDAD9DrxzUeUT0hu6QvcZP/qTLpKX1RSmaDpILq1s3phNDQfDZzj0Fa+fpaonG2sO9QEppFE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R271e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHi7QFe_1797740957;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHi7QFe_1797740957 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 12:29:25 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: bwicaksono@nvidia.com,
	ilkka@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v3] perf/arm_cspmu: nvidia: Preserve inherited BDF filters
Date: Sun, 20 Dec 2026 12:29:15 +0800
Message-ID: <20261220042915.1408220-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220020603.2992731-1-jiangtianfeng@linux.alibaba.com>
References: <20261220020603.2992731-1-jiangtianfeng@linux.alibaba.com>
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

For software-led groups, compare the BDF filters of all same-PMU siblings
while the leader's context mutex is held. Otherwise conflicting siblings
could be accepted at perf_event_open() and fail only when scheduled.
Revalidate hardware groups during installation under that same mutex so
concurrent opens cannot both pass before either sibling is attached. Pure
software events do not add hardware resource constraints and skip this
additional validation.

Check every occupied logical counter when validating global filters rather
than only the first counter below the cycle index. Ampere validation
likewise uses the caller's assignment context and checks all counters. TGT
skips only its fake resource lookup; real add still validates live filter
slots.

Fixing every non-cycle event's filter during initialization preserves the
same value across stop/reset, restart, leader detachment and partial group
scheduling rollback, including survivors that have not yet been programmed.
Cycle events and filter2 are unchanged.

Qoder, an AI coding assistant, helped analyze the perf group lifetime,
develop the reproducers and state model, and prepare this candidate.

Validation: W=1 object, complete ARM64 Image and standard modules builds
passed. A real perf-core mock-PMU reproducer showed the previous NULL
dereference and software-led conflicting opens. The fixed kernel rejected
the conflict during event initialization, preserved a legal software-led
group and completed 100000 concurrent open/close iterations without error.
A synchronized dual-opener test rejected the conflicting install, while a
software sibling in a hardware group remained valid. Direct
production-function KUnit passed 17/17 cases and the deterministic state
model passed 34/34 cases. KCSAN and target hardware validation were
not run. The chosen event-initialization semantics have not yet received
maintainer consensus.

Link: https://lore.kernel.org/linux-perf-users/20261220020603.2992731-1-jiangtianfeng@linux.alibaba.com/
Fixes: bf585ba14726 ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Changes since v2:
- Use the caller's assignment context so fake event initialization never
  reads live event assignments, closing NULL/UAF and resource races.
- Check software-led siblings and revalidate hardware groups during install,
  closing sequential and concurrent open gaps while allowing software siblings.
- Scan all logical counters and skip only the fake TGT resource lookup.

 drivers/perf/arm_cspmu/ampere_cspmu.c | 22 ++++---
 drivers/perf/arm_cspmu/arm_cspmu.c    | 10 +++-
 drivers/perf/arm_cspmu/arm_cspmu.h    |  4 ++
 drivers/perf/arm_cspmu/nvidia_cspmu.c | 82 +++++++++++++++++++++++----
 include/linux/perf_event.h            |  3 +
 kernel/events/core.c                  |  4 ++
 6 files changed, 105 insertions(+), 20 deletions(-)

diff --git a/drivers/perf/arm_cspmu/ampere_cspmu.c b/drivers/perf/arm_cspmu/ampere_cspmu.c
index 23abeccc3150..455950f5e00d 100644
--- a/drivers/perf/arm_cspmu/ampere_cspmu.c
+++ b/drivers/perf/arm_cspmu/ampere_cspmu.c
@@ -167,6 +167,7 @@ static int ampere_cspmu_validate_configs(struct perf_event *event,
 }
 
 static int ampere_cspmu_validate_event(struct arm_cspmu *cspmu,
+				       struct arm_cspmu_hw_events *hw_events,
 				       struct perf_event *new)
 {
 	struct perf_event *curr, *leader = new->group_leader;
@@ -177,17 +178,22 @@ static int ampere_cspmu_validate_event(struct arm_cspmu *cspmu,
 	if (ret)
 		return ret;
 
-	/* We compare the global filter settings to the existing events */
-	idx = find_first_bit(cspmu->hw_events.used_ctrs,
-			     cspmu->cycle_counter_logical_idx);
-
-	/* This is the first event, thus any configuration is fine */
-	if (idx == cspmu->cycle_counter_logical_idx)
+	/* Only the locked add path has live event assignments. */
+	if (!hw_events->events)
 		return 0;
 
-	curr = cspmu->hw_events.events[idx];
+	/* We compare the global filter settings to the existing events */
+	for_each_set_bit(idx, hw_events->used_ctrs, cspmu->num_logical_ctrs) {
+		if (idx == cspmu->cycle_counter_logical_idx)
+			continue;
 
-	return ampere_cspmu_validate_configs(curr, new);
+		curr = hw_events->events[idx];
+		ret = ampere_cspmu_validate_configs(curr, new);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
 }
 
 static char *ampere_cspmu_format_name(const struct arm_cspmu *cspmu,
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.c b/drivers/perf/arm_cspmu/arm_cspmu.c
index d0b29213f451..aa1778e9cb1a 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.c
+++ b/drivers/perf/arm_cspmu/arm_cspmu.c
@@ -636,7 +636,7 @@ static int arm_cspmu_get_event_idx(struct arm_cspmu_hw_events *hw_events,
 		return -EAGAIN;
 
 	if (cspmu->impl.ops.validate_event) {
-		ret = cspmu->impl.ops.validate_event(cspmu, event);
+		ret = cspmu->impl.ops.validate_event(cspmu, hw_events, event);
 		if (ret)
 			return ret;
 	}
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
@@ -1294,6 +1301,7 @@ static int arm_cspmu_register_pmu(struct arm_cspmu *cspmu)
 		.pmu_enable	= arm_cspmu_enable,
 		.pmu_disable	= arm_cspmu_disable,
 		.event_init	= arm_cspmu_event_init,
+		.validate_group	= arm_cspmu_validate_group,
 		.add		= arm_cspmu_add,
 		.del		= arm_cspmu_del,
 		.start		= arm_cspmu_start,
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.h b/drivers/perf/arm_cspmu/arm_cspmu.h
index 93d5b062de8b..4ec3e27ba8e8 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.h
+++ b/drivers/perf/arm_cspmu/arm_cspmu.h
@@ -192,8 +192,12 @@ struct arm_cspmu_impl_ops {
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
index af256f662731..0d949184818a 100644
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
@@ -457,7 +462,43 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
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
+static int pcie_v2_pmu_validate_sw_group(struct arm_cspmu *cspmu,
+					 struct perf_event *event,
+					 u32 new_bdf)
+{
+	struct perf_event *sibling;
+
+	/* Group initialization holds the software leader's ctx->mutex. */
+	for_each_sibling_event(sibling, event->group_leader) {
+		u32 filter;
+
+		if (sibling->pmu != event->pmu ||
+		    cspmu->impl.ops.is_cycle_counter_event(sibling))
+			continue;
+
+		filter = pcie_v2_pmu_event_filter(sibling);
+		if (new_bdf != pcie_v2_pmu_bdf_val_en(filter)) {
+			dev_err(cspmu->dev, "only one BDF value is supported\n");
+			return -EINVAL;
+		}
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
@@ -473,9 +514,15 @@ static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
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
@@ -494,17 +541,27 @@ static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
 		return -EINVAL;
 	}
 
+	if (!hw_events->events) {
+		if (is_software_event(new_leader))
+			return pcie_v2_pmu_validate_sw_group(cspmu, new_ev,
+							     new_bdf);
+		return 0;
+	}
+
 	/* Compare BDF filter on existing events. */
-	idx = find_first_bit(cspmu->hw_events.used_ctrs,
-			     cspmu->cycle_counter_logical_idx);
+	for_each_set_bit(idx, hw_events->used_ctrs, cspmu->num_logical_ctrs) {
+		struct perf_event *existing_event;
+		u32 existing_filter, existing_bdf;
 
-	if (idx != cspmu->cycle_counter_logical_idx) {
-		struct perf_event *leader = cspmu->hw_events.events[idx]->group_leader;
+		if (idx == cspmu->cycle_counter_logical_idx)
+			continue;
 
-		const u32 lead_filter = pcie_v2_pmu_event_filter(leader);
-		const u32 lead_bdf = pcie_v2_pmu_bdf_val_en(lead_filter);
+		existing_event = hw_events->events[idx];
+		/* The existing event's group leader may be a software event. */
+		existing_filter = pcie_v2_pmu_event_filter(existing_event);
+		existing_bdf = pcie_v2_pmu_bdf_val_en(existing_filter);
 
-		if (new_lead_bdf != lead_bdf) {
+		if (new_lead_bdf != existing_bdf) {
 			dev_err(cspmu->dev, "only one BDF value is supported\n");
 			return -EINVAL;
 		}
@@ -640,12 +697,13 @@ static u64 pcie_tgt_pmu_dst_addr_mask(const struct perf_event *event)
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
@@ -911,6 +969,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 		.get_filter2 = nv_cspmu_event_filter2,
 	  },
 	  .ops = {
+		.event_init = pcie_v2_pmu_event_init,
 		.validate_event = pcie_v2_pmu_validate_event,
 		.reset_ev_filter = nv_cspmu_reset_ev_filter,
 	  }
@@ -1028,6 +1087,7 @@ static int nv_cspmu_init_ops(struct arm_cspmu *cspmu)
 	cspmu->impl.ctx = ctx;
 
 	/* NVIDIA specific callbacks. */
+	SET_OP(event_init, impl_ops, match, NULL);
 	SET_OP(validate_event, impl_ops, match, NULL);
 	SET_OP(event_type, impl_ops, match, NULL);
 	SET_OP(is_cycle_counter_event, impl_ops, match, NULL);
diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index aa8ce4f29bc8..577c141efe40 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -384,6 +384,9 @@ struct pmu {
 	 */
 	int (*event_init)		(struct perf_event *event);
 
+	/* Optional additional group validation under ctx::mutex at install time. */
+	bool (*validate_group)(struct perf_event *event);
+
 	/*
 	 * Notification that the event was mapped or unmapped.  Called
 	 * in the context of the mapping task.
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..b59fffbe9176 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -14388,6 +14388,10 @@ SYSCALL_DEFINE5(perf_event_open,
 			    group_leader->pmu_ctx->pmu != pmu)
 				goto err_locked;
 		}
+
+		if (!is_software_event(event) && pmu->validate_group &&
+		    !pmu->validate_group(event))
+			goto err_locked;
 	}
 
 	/*
-- 
2.47.3

