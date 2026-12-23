Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027093;
	b=nGSuoZnroTW4lc5IJXEL+n7wy6T9VvsQ3/2DRqaCEq5G8iLSflIVn9add30WGA3kBQ+l
	 ZdnVI+ggQ61DST96+NEjOrStlfaojcCLqTk9O8uLW7zf38uh08pWOsDBf6NqHyD+bq1mj
	 0vEzk7TGzw1I8uK31yvb4H8xc9ZaZALa/NtX+3VjPot2GF6JNd2PQjy+NaM0xNIeeI3bU
	 +BiDej7bDyoD0T+w1FQMGlPCK9s7pIqA3YHnpYEQl7qQk0a4VdhhPBpAYxwRrgIFG7Sc7
	 ozXM2ea30V9Wfo5IdE6JJo+n8mvuE5a7XHXyNohXc7ytkAAVwbynmDI8ocN0PgQcv+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027093;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5mXTT4+NupgJHO3N+OlyWMxkh/1cV0EXX/nsm0ufsTY=;
	b=equTRdcdeYTBHLF3t6Pi0tXKMzeidodZlsHBnrSqSLsln7S15rF4Mrm0DLuWIsseT9PR
	 L7SIZU7LzIr0sdAXKb7cwW4ccaiD8ahAABPwz3TtrRtquJN0+BGO7RTl4oGYb2UBVQJx3
	 te8lDwE+5af+N3sd2MT3/oIgkFywT0zfxxn3wwH5tFK2D41Raywn9SL0gtBOiTOBSeHdH
	 hIOTKp3jSiafod3j/Wi5rzUro/L6h+4AOZN6fxVOgh/q61B3Fyi4ikt5VLQZG9qpoSY+S
	 FzvD8KSFEPTmcJLz4WWmH58RVjX2FOKZ1P3xzohQI1RBTARYLkoDdxkYFRO1nNJpJvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=b0qRcWR+;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64516606A68E
	for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 11:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64516606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=b0qRcWR+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798027089; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=5mXTT4+NupgJHO3N+OlyWMxkh/1cV0EXX/nsm0ufsTY=;
	b=b0qRcWR+sSZiUONakjARrdlgyAowKJgPcoGRskL+18M3H6vUUr/uVlftDDDn5CgQFo/yHK2B6Xps9o9eM6INE3rXGF4VyXuFFtA/yVLac/1/LZnbbE9/Qvoz7np7mZZW7UF7wAXU9x9Sn4/g0tgob/+56neUSQrhfx40OC134Og=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XIGSLbA_1798027072;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIGSLbA_1798027072 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 19:58:08 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] perf: nvidia: Preserve C2C GPU peer indices
Date: Wed, 23 Dec 2026 19:57:52 +0800
Message-ID: <20261223115752.2334645-1-jiangtianfeng@linux.alibaba.com>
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

The C2C driver stores GPU instance masks in peer_insts[] by physical GPU
index, matching the documented gpu_mask ABI. However, filter_default and
the read-side iteration use nr_peer as both a count and an index bound.

If GPU0 is absent and GPU1 is enabled, peer_insts[1] is populated while
nr_peer is 1. The default mask and iteration are therefore limited to
peer 0, so default and explicit GPU1 reads return zero even though the
hardware counters are enabled.

Keep peer_insts indexed by physical GPU slot. Build filter_default from
the enabled slots and iterate the full peer bitmap. Keep nr_peer as the
actual peer count for sysfs reporting. CPU and NVDLINK retain their
existing bit-0 defaults.

Direct production-function KUnit tests with mocked properties and MMIO
show the four GPU1-only cases failing before this change (5/9 tests
passing) and all nine cases passing after it. The controls cover
GPU0-only, GPU0+GPU1, no-GPU rejection, CPU and NVDLINK. ARM64 W=1 object,
Image and module builds pass.

Qoder, an AI coding assistant, helped analyze the index mismatch, develop
the fix and production-function KUnit tests, and draft this description.

Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/perf/nvidia_t410_c2c_pmu.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/nvidia_t410_c2c_pmu.c b/drivers/perf/nvidia_t410_c2c_pmu.c
index 8130dac67154..79f4b190136a 100644
--- a/drivers/perf/nvidia_t410_c2c_pmu.c
+++ b/drivers/perf/nvidia_t410_c2c_pmu.c
@@ -342,12 +342,12 @@ static u64 nv_c2c_pmu_read_counter(struct perf_event *event)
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
@@ -831,6 +831,7 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *c2c_pmu)
 		bitmap_from_arr32(c2c_pmu->peer_insts[0], &cpu_en, data->nr_inst);
 
 		c2c_pmu->nr_peer = 1;
+		c2c_pmu->filter_default = BIT(0);
 		c2c_pmu->attr_groups = nv_c2c_pmu_cpu_attr_groups;
 	} else {
 		u32 i;
@@ -850,6 +851,7 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *c2c_pmu)
 						data->nr_inst);
 
 				c2c_pmu->nr_peer++;
+				c2c_pmu->filter_default |= BIT(i);
 			}
 		}
 
@@ -862,8 +864,6 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *c2c_pmu)
 		c2c_pmu->attr_groups = nv_c2c_pmu_gpu_attr_groups;
 	}
 
-	c2c_pmu->filter_default = (1 << c2c_pmu->nr_peer) - 1;
-
 	return 0;
 }
 
-- 
2.47.3

