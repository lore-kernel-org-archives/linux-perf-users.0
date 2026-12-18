Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574085;
	b=CAQg55g3t+HFms5C9HsRLB3lVyCGwnKaJ7KpzEdCQFhV8T5K/zRY8EHgiC+HZ7NnjPav
	 wEHMwWpCkuCgYG9f+HTON1REd2PMvxg0/UTDEILMWwfxJBcRYOzbGfK4UTSfPxrDH6hv8
	 GShHNm1aValQT9uGmcjvV0iq+shsaeSWLXkjjP91qGA4t+wAR5FAw4k1jDwYYBQ0OW9a/
	 +6W5FGQIQqvMxyQ36QS0oksVwaV7xwbT+MoJA8uY8R67BdarPRVTu7wtSumOJ9AZdebIZ
	 QnyDhlz0kX5uibEVscjbacTjwnAggaOXdoZ5MVfSv0KlIeL3zUbq2+lTlbu4by6n7Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574085;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/pB0jRmSzVLZufdy/lmmcqOmx9xWg18oi//b6U6SIAA=;
	b=0Lb9JYXymbKUjhkoKwfLdn24YPTKnA5OW8ykgLcFMpb2Km/WYmEAGwe+mu8ipSn0Q9tA
	 eqoPbiK/gfz286MEYoeDoSfiPCs3iCIyd/RNiPsp5vbsWCRiPgoY/a+c8wS4Gm5HTk6bt
	 qmqdPWb89ARnyQeeOIeqW6IAPsqXxlP0+5rq19Mpf25h0u5YjHjh9p+2maDp+UsazzCGH
	 FdxdWBxh28ic5T/Q2kB16Wvnn8DFdpdbPYzMFhgK+0KRm45b4JMlCTswbBnc882vaKzru
	 JNp0TaStEmv3e4WcFFxCGQ1b6hAp4f/M38PWiM36/SS3ZVjUk1FNXe6j8EuLSwVHl9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CGxCxJCw;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D466A606A32F;
	Fri, 18 Dec 2026 06:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D466A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CGxCxJCw
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797574081; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/pB0jRmSzVLZufdy/lmmcqOmx9xWg18oi//b6U6SIAA=;
	b=CGxCxJCwvUjzz3uW+TS/c5dWESPWzwbczuU3SPT2LZMp/IEGUMDhZhV2ZjOzllLVCO61MZ1FQaJnQNCwK7nqWthfA0dffXgBvpBXMu6Z5bN3u/CnrJWJpTNNPMiUcK8DjEtg0Zvu/dRXrbbz2XVMFIv5s2NaVvmCMKMNhsqjQP8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHdYC0z_1797574077;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHdYC0z_1797574077 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 14:08:00 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] perf: nvidia: Reject invalid CMEM event config bits
Date: Fri, 18 Dec 2026 14:07:55 +0800
Message-ID: <20261218060755.418936-1-jiangtianfeng@linux.alibaba.com>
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

The CMEM event helper masks config to its low two bits before checking
the event type. event_init consequently accepts arbitrary upper config
bits and silently aliases them to a valid event; for example, 0x6 is
accepted as event 0x2.

Validate the raw config against CMEM_LAT_NUM_EVENTS before using the
masked value. This rejects both reserved low-bit values and every upper
bit, matching the sole config:0-1 event format exposed by the driver.

Qoder, an AI coding assistant, helped develop this candidate and draft
the description. Build and source-model checks are not runtime or
hardware validation.

Fixes: 429b7638b2df ("perf: add NVIDIA Tegra410 CPU Memory Latency PMU")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
v2: Add the missing Signed-off-by; no code changes.
v1: https://lore.kernel.org/all/20261218054254.386426-1-jiangtianfeng@linux.alibaba.com/

 drivers/perf/nvidia_t410_cmem_latency_pmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/perf/nvidia_t410_cmem_latency_pmu.c b/drivers/perf/nvidia_t410_cmem_latency_pmu.c
index f1eff644b0ba..4dee69e2ae92 100644
--- a/drivers/perf/nvidia_t410_cmem_latency_pmu.c
+++ b/drivers/perf/nvidia_t410_cmem_latency_pmu.c
@@ -153,7 +153,7 @@ static int cmem_lat_pmu_event_init(struct perf_event *event)
 	u32 event_type = get_event_type(event);
 
 	if (event->attr.type != event->pmu->type ||
-	    event_type >= CMEM_LAT_NUM_EVENTS)
+	    event->attr.config >= CMEM_LAT_NUM_EVENTS)
 		return -ENOENT;
 
 	/*

base-commit: d0d767939b4e8d581e6f4947b8b223282b99b8b1
-- 
2.47.3

