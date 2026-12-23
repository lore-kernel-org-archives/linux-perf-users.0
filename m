Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033946;
	b=YrveieOo/JIv1/T2JFqGfiHw8uftH1pJ033AmfYOnuL6AnNKSJivp7NTbDAUpynQGoRj
	 HNCQzFoHFLn2gNoor5fZ+3m91eHwxZn+1yYkGkFFx1oXXHMvU6xnSoSAyr/qfmTtFAtkm
	 Vr3Vjkx6IUBLx/pyUlfZt/vZ7NJg5V0O04oKUtaSbeR1tHj1IN4uCPlFm7V2G7sCdU5rr
	 Ca7QIQ1bxP5lMshRDGKehrUKDtUiKwQ5Ai3ChjtHKSH61FL/bIn2QjaTxTqYzRu5nCz5+
	 eMj2WqNMjl0dN1Cj4T5JRhmwceTP83tFiAuUQjIYlryI62icEN9IIZY2y1o4yvllypQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033946;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=osv3XhvdfXdERR0RmeG+y5ih3ORaNuAT8YyuH5P8s0Y=;
	b=hKxfeEnpVA7QmR9JFSEThPZSX5x8y7himfvcmHU1rl6CzjVbo3JVsevTbdXvS6GI1gdc
	 KupQW4g2qBm76bCpbpi9K1fblZ9pfPEIr5C+WOmhuP3tSkgYIvl4+sCt7sKWORMhP1tv3
	 6kyFw5qPYM48Bnwi5rVuPpmvm3rxxZrVikjTgt19YVKto0QLxoTxOtdacBV+MA54ff58l
	 3PNz/Pl5cQQN1EF7MpRoMbUD8FKuzA8O2o2BDA0Z5WYvltUe3tUAwOWAK0zWbZaqVTUcG
	 LjN/f++GGIB2uaGubDeaAD29i/7nHLW5nCplCjxcmK2aj2E0AlHIq+p8nYNNcAyGVuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="J+pEN/+W";
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449D6606A31A
	for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 13:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 449D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=J+pEN/+W
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798033936; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=osv3XhvdfXdERR0RmeG+y5ih3ORaNuAT8YyuH5P8s0Y=;
	b=J+pEN/+WmHVIiWeHzPnSW2k+2DIbpwXcen4JjctWmBX1Sj+/wIXogyAoGtQrmXTR5f1GZn2pmm2EMbueEggC+MXIoaziAOm3pzUfQI93gxdrBtIAVj38jbVan4ETQ7ILMKwXTczN6R9F3huhr0dP0p8J4VzOb9hbHTHz97RBvgs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XIHOZFi_1798033924;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIHOZFi_1798033924 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 21:52:16 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2] perf: nvidia: Fix sparse and unavailable C2C GPU filters
Date: Wed, 23 Dec 2026 21:52:04 +0800
Message-ID: <20261223135204.3238104-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223115752.2334645-1-jiangtianfeng@linux.alibaba.com>
References: <20261223115752.2334645-1-jiangtianfeng@linux.alibaba.com>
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

The C2C driver stores GPU instance masks in peer_insts[] by physical GPU
index, matching the documented gpu_mask ABI. However, filter_default and
the read-side iteration use nr_peer as both a count and an index bound.

If GPU0 is absent and GPU1 is enabled, peer_insts[1] is populated while
nr_peer is 1. The default mask and iteration are therefore limited to
peer 0, so default and explicit GPU1 reads return zero even though the
hardware counters are enabled.

The same fallback also applies whenever an explicit mask has no enabled
intersection. A request for an absent GPU can consequently select the
default peers and report their counts instead of returning no count.

Keep peer_insts indexed by physical GPU slot. Build filter_default from
the enabled slots and iterate the full peer bitmap. Keep nr_peer as the
actual peer count for sysfs reporting.

Use the low 32 bits of config1 when deciding whether to apply the
default. Apply filter_default only when those bits are zero or the PMU is
not connected to GPUs, preserving the existing CPU and CXLMEM behavior.
For GPU PMUs, a nonzero low 32-bit request with no enabled intersection
now selects no peers and returns zero. Bits 32-63 of config1 remain
ignored, and partially valid requests continue to select their enabled
subset.

Direct production-function KUnit covers GPU0-only, GPU1-only, both GPUs,
default and valid masks, absent and reserved bits, high 32 bits, partial
masks, CPU and NVDLINK controls, with 19/19 tests passing. Real
perf_event_open leader/sibling tests using a registered mock PMU show
the index-only change returning {0x1234, 0x1234, 0x1234} for a default
leader, an absent-GPU0 sibling and a valid-GPU1 sibling, while the fixed
code returns {0x1234, 0, 0x1234}. A group with an absent-GPU0 leader
and a valid sibling returns {0, 0x1234}. All events are released,
used_ctrs is empty and no MMIO faults are observed.

Qoder, an AI coding assistant, helped analyze the issues and ABI
alternatives, develop the fix and direct and perf-core tests, and draft
this description.

Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---

v1 -> v2:
- Preserve physical GPU peer indices and return zero for unavailable GPU filters.
- Preserve high-bit, partial-mask, CPU and NVDLINK behavior.
- Add direct KUnit and real perf_event_open group validation.
 drivers/perf/nvidia_t410_c2c_pmu.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/perf/nvidia_t410_c2c_pmu.c b/drivers/perf/nvidia_t410_c2c_pmu.c
index 8130dac67154..5174b98156a2 100644
--- a/drivers/perf/nvidia_t410_c2c_pmu.c
+++ b/drivers/perf/nvidia_t410_c2c_pmu.c
@@ -169,11 +169,13 @@ static inline u32 get_event_type(struct perf_event *event)
 
 static inline u32 get_filter_mask(struct perf_event *event)
 {
-	u32 filter;
+	u32 filter, request;
 	struct nv_c2c_pmu *c2c_pmu = to_c2c_pmu(event->pmu);
 
-	filter = ((u32)event->attr.config1) & c2c_pmu->filter_default;
-	if (filter == 0)
+	request = (u32)event->attr.config1;
+	filter = request & c2c_pmu->filter_default;
+	if (filter == 0 &&
+	    (request == 0 || c2c_pmu->peer_type != C2C_PEER_TYPE_GPU))
 		filter = c2c_pmu->filter_default;
 
 	return filter;
@@ -342,12 +344,12 @@ static u64 nv_c2c_pmu_read_counter(struct perf_event *event)
 	u64 val = 0;
 
 	filter_mask = get_filter_mask(event);
-	bitmap_from_arr32(filter_bitmap, &filter_mask, c2c_pmu->nr_peer);
+	bitmap_from_arr32(filter_bitmap, &filter_mask, C2C_NR_PEER_MAX);
 
 	ctr_id = event->hw.config;
 	ctr_offset = nv_c2c_ctr_offset[ctr_id];
 
-	for_each_set_bit(filter_idx, filter_bitmap, c2c_pmu->nr_peer) {
+	for_each_set_bit(filter_idx, filter_bitmap, C2C_NR_PEER_MAX) {
 		inst_mask = c2c_pmu->peer_insts[filter_idx];
 		for_each_set_bit(inst_idx, inst_mask, c2c_pmu->data->nr_inst) {
 			nv_c2c_pmu_check_status(c2c_pmu, inst_idx);
@@ -831,6 +833,7 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *c2c_pmu)
 		bitmap_from_arr32(c2c_pmu->peer_insts[0], &cpu_en, data->nr_inst);
 
 		c2c_pmu->nr_peer = 1;
+		c2c_pmu->filter_default = BIT(0);
 		c2c_pmu->attr_groups = nv_c2c_pmu_cpu_attr_groups;
 	} else {
 		u32 i;
@@ -850,6 +853,7 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *c2c_pmu)
 						data->nr_inst);
 
 				c2c_pmu->nr_peer++;
+				c2c_pmu->filter_default |= BIT(i);
 			}
 		}
 
@@ -862,8 +866,6 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *c2c_pmu)
 		c2c_pmu->attr_groups = nv_c2c_pmu_gpu_attr_groups;
 	}
 
-	c2c_pmu->filter_default = (1 << c2c_pmu->nr_peer) - 1;
-
 	return 0;
 }
 
-- 
2.47.3

