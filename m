Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574097;
	b=0gKnKUg8hFGO6ry3G0BBFjD4R6bjjFgfzGLWYI4m+usSdQUG+UpROm487IcA7iYGlbPl
	 fBbUXlvoJkW7MFM5jU8a8inmQP2jbDw0n9FEDNS/XWPn9wks1AQMFAk3rXM3a1NmGJeuH
	 foFNyy4OpCAPH4evvdJ6PCZ3+PhxoRes6Sijnb4w+zRIR/umJAE+UKvipIm49HLfueGfd
	 78SG/v2X5uqnikwFk0A7HzgYJdfy0uQeZG9j52d/0pV0Nx8B3b1yT9aHMKCHKIgeTU2bD
	 F0PVtw3E2ou+O5B5CqypcaASkK+RJOC8DamJseANa+UDUE+WqU9JP+2/V6dDA04TeYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574097;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lm6LcPcuCdeT0yBxZXMOGBxRLLLRHp4yzo+RuaA8MpQ=;
	b=SSDwTn0TLxe8UNTUUIZ9k6dsTWK8SHcWBEToIYN/FVxLHpFDY53awfKJdFaV9mvSC1q9
	 74sjmyRldgSMUunzUd589+qvGFTvVB5HIsfo67x1AVBoOF9Ky9IMn/l1YNwvU4GloXSa2
	 cZJB7xz4iTHecYMMBhdYBsoLyfa4vUF7mGj9OaIdmvaw70f7WL0vQi+BPQ+uGKB2HWw6s
	 o9I5dtdN9AB1VY56BWPebv+2R1bnXXKG5yi9h3T+vQmQ300qB+NwNE2eneWn876gL4djM
	 mklkv0n774Zg2Vx495329P58VgLOP8Au+hMwxPg+5j+wdnx8ETztmhnpSb0hcTc2Gqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=mHPxMX70;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CAA606A32C;
	Fri, 18 Dec 2026 06:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38CAA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=mHPxMX70
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797574093; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=lm6LcPcuCdeT0yBxZXMOGBxRLLLRHp4yzo+RuaA8MpQ=;
	b=mHPxMX70dRS+aNbRBBj7/z2BWU959YskBHqkJycMlpCy/OyeDz0r+BSRh5St2QTVQUhpSeT6gR7SJVALZjKtxzlSTQ7BpXz5qd2kXctpmoKE5sZbArimf3hDpAW4sK4Q2WIaUj0/4gU7c3OfkpL2V4HSyXA4geepnzjDiw/y9IU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R821e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHddo91_1797574089;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHddo91_1797574089 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 14:08:13 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] perf/arm_cspmu: nvidia: Use UCF cycle filter defaults
Date: Fri, 18 Dec 2026 14:08:07 +0800
Message-ID: <20261218060807.419054-1-jiangtianfeng@linux.alibaba.com>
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

Programmable UCF counters use ucf_pmu_event_filter(), which independently
selects all sources when no source is selected and all destinations when no
destination is selected. Cycle events instead use the generic filter
helper, leaving the unspecified class at zero for source-only or
destination-only filters.

Register a UCF-specific set_cc_filter callback that reuses
ucf_pmu_event_filter(), so cycle and programmable events apply the same
independent defaults. Other PMU implementations and the shared callback ABI
are unchanged.

Qoder, an AI coding assistant, helped analyze the filter mismatch, develop
the fix and source-derived checks, and draft this description. The model
and build checks are not runtime or hardware validation.

Fixes: f5caf26fd6c7 ("perf/arm_cspmu: nvidia: Add Tegra410 UCF PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
v2: Add the missing Signed-off-by; no code changes.
v1: https://lore.kernel.org/linux-arm-kernel/20261218054312.386643-1-jiangtianfeng@linux.alibaba.com/

 drivers/perf/arm_cspmu/nvidia_cspmu.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index af256f662731..d5883b0837cd 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -420,6 +420,14 @@ static u32 ucf_pmu_event_filter(const struct perf_event *event)
 	return ret;
 }
 
+static void ucf_pmu_set_cc_filter(struct arm_cspmu *cspmu,
+				  const struct perf_event *event)
+{
+	u32 filter = ucf_pmu_event_filter(event);
+
+	writel(filter, cspmu->base0 + PMCCFILTR);
+}
+
 static u32 pcie_v2_pmu_bdf_val_en(u32 filter)
 {
 	const u32 bdf_en = FIELD_GET(NV_PCIE_V2_FILTER_BDF_EN, filter);
@@ -894,6 +902,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 		.filter2_default_val = 0x0,
 		.get_filter = ucf_pmu_event_filter,
 	  },
+	  .ops = { .set_cc_filter = ucf_pmu_set_cc_filter },
 	},
 	{
 	  .prodid = 0x10301000,

base-commit: d0d767939b4e8d581e6f4947b8b223282b99b8b1
-- 
2.47.3

