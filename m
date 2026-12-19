Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698198;
	b=gT58ObwWjsDYDp5o7az/DrFYemHEuvupPJYlE7JnPAgJNiN6+7b1msA0eQAWCIHWXjsz
	 1EnHRC8yKzi6LxhUjZWdFiFw4Xj62ep3Sc2YvnOUmBnXTd3eO927qOOSgvxu+6fI7swaX
	 dyQ4isXdixHiEdQ3ruG8j+UQp8LT6TcfgdMNdTlmt1ET80wxE9OkyYAg7bOnczGRBgyk6
	 QbNadsWhTB60J/vMFQiaKKNoU1u94KXkZgqC7W22hgEPoOaPrlAHQPoH1gZgJDBau6N0o
	 eYEqPay8VVcW8PWlDVOtXnqlvuKXnB3umvF5C6yzASPX6Mn0rDxvgnnvDUNfYBC/90A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698198;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RTKUUvZqfCdwjOnxHk4P+Es03g//jQeDYPlh6Qbk/mU=;
	b=QRKXq6hEtP2dYDolFIHTkwZyRnKn/tJuY0nbpiKrrTBcqKZzCL3LlA+n9O9WDvFYijbh
	 gXBfvl1EnNoGUtgNsxU/zXMKCmJUAum/GH4fHEH3VuIPj0LUybvK5NudxVj89C31sOilR
	 s4Wm9I/k+YVFLQNRECH7a8NBfwWor1nEaD4E+vHOgWRLZ0u+zNb9j6v2xeHRWUvrv+gBq
	 MtKQAyh8Z3eSmVbanaBxh3kEXuppm9tiiYq6Azz+5fMUROCiBQ1z1Amu6rKX5DLX6YR4y
	 Y5WayOlUiOD4QKYEECOS5Oskra59LWIh2WABA5BiqoKqHfqEQnac3u0DQBw4B5BkdxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IYCCbFRJ;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9215606A32F
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 16:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9215606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IYCCbFRJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797698193; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RTKUUvZqfCdwjOnxHk4P+Es03g//jQeDYPlh6Qbk/mU=;
	b=IYCCbFRJwvpsuGrGBVLoP6FpL7VDlewbl9xbmFA56JcsW90jiZTeA6zwLpRWE9AgpzjPjH/fT4FoVo5/6XbgVaHm17fRoWBDPvte8ru43GMrP4LYur8m2fnLn5rLgO/+8gqcuNKuSc9rclIVrKhj9ULJzIDVwi0ePjcxEdmuYJ8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R271e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHh9fcZ_1797698177;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHh9fcZ_1797698177 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 00:36:33 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: bwicaksono@nvidia.com,
	ilkka@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] perf/arm_cspmu: nvidia: Preserve inherited BDF filters
Date: Sun, 20 Dec 2026 00:36:15 +0800
Message-ID: <20261219163615.1462693-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

Cache the effective filter in event->hw.config1 when the regular
set_ev_filter path first programs the counter. Zero means that no value has
been programmed; every resolved filter is nonzero, including the default
root-port mask. Keep validation read-only and preserve the cache across
stop/reset, restart and leader detachment. Make the set_ev_filter callbacks
mutable to store the scalar; no dynamic state allocation is needed.

This intentionally fixes the filter at the first actual hardware
programming, not at successful group commit. If a later sibling fails,
rollback releases the counter but does not undo the cached scalar. A
survivor that was never programmed remains uncached and resolves to the
default after leader detachment. Cycle events and filter2 are unchanged.

Qoder, an AI coding assistant, helped analyze the perf group lifetime,
develop the state model and prepare this candidate.

Validation: W=1 object, complete ARM64 Image and standard modules builds
passed. The deterministic state model passed 27/27 cases, and an isolated
QEMU KUnit/mock-MMIO module executing the production driver functions
passed 10/10 cases. The KUnit fixture does not execute perf-core group
scheduling. Actual perf-core group rollback and target hardware validation
were not run. The chosen first-programming semantics have not yet received
maintainer consensus.

Link: https://lore.kernel.org/all/20261216101117.3227408-1-jiangtianfeng@linux.alibaba.com/
Fixes: bf585ba14726 ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/perf/arm_cspmu/ampere_cspmu.c |  2 +-
 drivers/perf/arm_cspmu/arm_cspmu.c    |  4 ++--
 drivers/perf/arm_cspmu/arm_cspmu.h    |  2 +-
 drivers/perf/arm_cspmu/nvidia_cspmu.c | 21 +++++++++++++++++++--
 4 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/perf/arm_cspmu/ampere_cspmu.c b/drivers/perf/arm_cspmu/ampere_cspmu.c
index 23abeccc3150..de2cb0c01d4a 100644
--- a/drivers/perf/arm_cspmu/ampere_cspmu.c
+++ b/drivers/perf/arm_cspmu/ampere_cspmu.c
@@ -142,7 +142,7 @@ static void ampere_cspmu_set_cc_filter(struct arm_cspmu *cspmu,
 }
 
 static void ampere_cspmu_set_ev_filter(struct arm_cspmu *cspmu,
-				       const struct perf_event *event)
+				       struct perf_event *event)
 {
 	u32 threshold, rank, bank;
 
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.c b/drivers/perf/arm_cspmu/arm_cspmu.c
index d0b29213f451..15eee5c50cf0 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.c
+++ b/drivers/perf/arm_cspmu/arm_cspmu.c
@@ -66,7 +66,7 @@ static unsigned long arm_cspmu_cpuhp_state;
 static DEFINE_MUTEX(arm_cspmu_lock);
 
 static void arm_cspmu_set_ev_filter(struct arm_cspmu *cspmu,
-				    const struct perf_event *event);
+				    struct perf_event *event);
 static void arm_cspmu_set_cc_filter(struct arm_cspmu *cspmu,
 				    const struct perf_event *event);
 
@@ -855,7 +855,7 @@ static inline void arm_cspmu_set_event(struct arm_cspmu *cspmu,
 }
 
 static void arm_cspmu_set_ev_filter(struct arm_cspmu *cspmu,
-				    const struct perf_event *event)
+				    struct perf_event *event)
 {
 	u64 filter = arm_cspmu_filter(event);
 	u64 filter2 = arm_cspmu_filter2(event);
diff --git a/drivers/perf/arm_cspmu/arm_cspmu.h b/drivers/perf/arm_cspmu/arm_cspmu.h
index 93d5b062de8b..3d6993ab0c5d 100644
--- a/drivers/perf/arm_cspmu/arm_cspmu.h
+++ b/drivers/perf/arm_cspmu/arm_cspmu.h
@@ -189,7 +189,7 @@ struct arm_cspmu_impl_ops {
 	void (*set_cc_filter)(struct arm_cspmu *cspmu,
 			      const struct perf_event *event);
 	void (*set_ev_filter)(struct arm_cspmu *cspmu,
-			      const struct perf_event *event);
+			      struct perf_event *event);
 	void (*reset_ev_filter)(struct arm_cspmu *cspmu,
 				const struct perf_event *event);
 	/* Implementation specific event validation */
diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index af256f662731..a17c62d21766 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -358,7 +358,7 @@ static u32 nv_cspmu_event_filter2(const struct perf_event *event)
 }
 
 static void nv_cspmu_set_ev_filter(struct arm_cspmu *cspmu,
-				   const struct perf_event *event)
+				   struct perf_event *event)
 {
 	u32 filter, offset;
 	const struct nv_cspmu_ctx *ctx =
@@ -439,6 +439,11 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
 	const struct nv_cspmu_ctx *ctx =
 		to_nv_cspmu_ctx(to_arm_cspmu(event->pmu));
 
+	/* A resolved filter is always nonzero; zero means not programmed yet. */
+	filter = READ_ONCE(event->hw.config1);
+	if (filter)
+		return filter;
+
 	filter = event->attr.config1 & ctx->filter_mask;
 	if (filter != 0)
 		return filter;
@@ -457,6 +462,17 @@ static u32 pcie_v2_pmu_event_filter(const struct perf_event *event)
 	return ctx->filter_default_val;
 }
 
+static_assert(NV_PCIE_V2_FILTER_DEFAULT != 0);
+
+static void pcie_v2_pmu_set_ev_filter(struct arm_cspmu *cspmu,
+				      struct perf_event *event)
+{
+	if (!READ_ONCE(event->hw.config1))
+		WRITE_ONCE(event->hw.config1, pcie_v2_pmu_event_filter(event));
+
+	nv_cspmu_set_ev_filter(cspmu, event);
+}
+
 static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
 				   struct perf_event *new_ev)
 {
@@ -697,7 +713,7 @@ static void pcie_tgt_pmu_config_addr_filter(struct arm_cspmu *cspmu,
 }
 
 static void pcie_tgt_pmu_set_ev_filter(struct arm_cspmu *cspmu,
-				const struct perf_event *event)
+				struct perf_event *event)
 {
 	bool addr_filter_en;
 	int idx;
@@ -912,6 +928,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	  },
 	  .ops = {
 		.validate_event = pcie_v2_pmu_validate_event,
+		.set_ev_filter = pcie_v2_pmu_set_ev_filter,
 		.reset_ev_filter = nv_cspmu_reset_ev_filter,
 	  }
 	},

base-commit: 01501348095533e86c662735e2b45e32950f77a6
-- 
2.47.3

