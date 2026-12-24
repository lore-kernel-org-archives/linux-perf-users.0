Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097727;
	b=acmFIJIVsPTZxj5psoYBEk/tqPX6YYZgrLpiKE7yCpcY5XuDfYoAghHnR5V2t+p4tyhH
	 wsVMT7JC09UF0TdWK3ugfxHUlsMNm/6xh0rb4HLIVu5Lz5nnsT3TEDHTH/1N4+VlDRjv6
	 v0GQwZolfKasdB+kZMtwZmj8fmfxZ9GXRYsf4/IeL0/9bleiMl/J+I6+53gHeJ2dRyIVo
	 4Y3qiCoS1B5HUZAAN5NfiiLZ4Jq57n39y9nZomcZuELU1IrQwgcKd2otVlGG/oGBe+mKl
	 04+BVFlla3jUIjUx3drdVFXQqySu/8rKLstC9XdH6eXlyCrn6WqF3D7QFWuoXAn92KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097727;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WIaNnya/qTUru8LsOagCbfJEkxRa6Js3giNhG/xdo7k=;
	b=D6vv1ElOQbSIYdVsJium6RdkcTL4t/iI3NjQF1G8/Oj34zKmZsOvTiIH9eCpzqQqyc/j
	 QMQ8UHqeVXvdMcdfn2N9dG2TDQrU0zCgdPuOaodsq1UPHzBNo1Js6nebGE3fQbZjsEBFE
	 U2cnLQPeqGMYKpL+IsPXRmiNWStamWJBk4oFwxJ0bpMOAWC/LBGziHJuIVl4X76SUZ0uE
	 3RzTT11EO0osBWxeTTW1/L+g7/13l39fOQVYypyHJEgPMVH34aBeeoKKgsn2ZrWUlLes7
	 Z3/de2VAtum3CNxwLjuheSm8yEbFgIpl/eEDvRqHg8evUdqld/a1LPh3fGN0XME+nPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vc7XZ8L0;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DC3606A31A;
	Thu, 24 Dec 2026 07:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76DC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vc7XZ8L0
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798097723; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WIaNnya/qTUru8LsOagCbfJEkxRa6Js3giNhG/xdo7k=;
	b=vc7XZ8L0Q4+W135v9DRfFuLNUNDb/HVcNBTy3wmLyUIf6RYLJkz9MiOVP1BgNhSqNGe2k4vQfVxvuAqTggs4P862BeQr6b8ZpS1Z9fH25+xg9zKi8bMpDH3fjuvkyBunOf5Vjb0+NHPO/9VFgcupUr12tLkK/+oZ7qeigTvr0RQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R951e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XIPoW8d_1798097723;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIPoW8d_1798097723 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 15:35:23 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Saurav Sachidanand <sauravsc@amazon.com>,
	aghayev@amazon.com,
	juew@amazon.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2 1/2] perf: nvidia_t410_cmem_latency: fix cpuhp state leak on init failure
Date: Thu, 24 Dec 2026 15:35:05 +0800
Message-ID: <20261224073506.2881836-2-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224073506.2881836-1-jiangtianfeng@linux.alibaba.com>
References: <ah2gKxlr8mBSSg9f@willie-the-truck>
 <20261224073506.2881836-1-jiangtianfeng@linux.alibaba.com>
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

From: Saurav Sachidanand <sauravsc@amazon.com>

If platform_driver_register() fails, the cpuhp multi-state registered
by cpuhp_setup_state_multi() is never cleaned up. Add
cpuhp_remove_multi_state() on the error path, mirroring the cleanup
in cmem_lat_pmu_exit().

Fixes: 429b7638b2df ("perf: add NVIDIA Tegra410 CPU Memory Latency PMU")
Reviewed-by: Besar Wicaksono <bwicaksono@nvidia.com>
Link: https://lore.kernel.org/all/20260514010629.76558-1-sauravsc@amazon.com/
Signed-off-by: Saurav Sachidanand <sauravsc@amazon.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/perf/nvidia_t410_cmem_latency_pmu.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/nvidia_t410_cmem_latency_pmu.c b/drivers/perf/nvidia_t410_cmem_latency_pmu.c
index f1eff644b0ba..71b2f04b57f1 100644
--- a/drivers/perf/nvidia_t410_cmem_latency_pmu.c
+++ b/drivers/perf/nvidia_t410_cmem_latency_pmu.c
@@ -719,7 +719,11 @@ static int __init cmem_lat_pmu_init(void)
 
 	cmem_lat_pmu_cpuhp_state = ret;
 
-	return platform_driver_register(&cmem_lat_pmu_driver);
+	ret = platform_driver_register(&cmem_lat_pmu_driver);
+	if (ret)
+		cpuhp_remove_multi_state(cmem_lat_pmu_cpuhp_state);
+
+	return ret;
 }
 
 static void __exit cmem_lat_pmu_exit(void)
-- 
2.47.3

