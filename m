Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572589;
	b=WW9u5IoHekbc/p8IE3pN5PMIbWl8mQb6NQ2HIfT+empBhiMW0BC9tsO1ZzcxMmad+pPY
	 qAJYudInT19O1Julo45rI6XddXjxZcc8cSVPaImmjvQptLijW3zjdPrRqTsIL3RSJPZY5
	 CBcMc+2ibRtZj29r5UyXuGvB6y+EqgCn1tYEVyv10PeinDqKhjBmlmCSyctwTf74zeUd6
	 hMTdxmzok2NEJlZ1DHXlJ2zEPqGOwPBNiYYpxunwxNCXjtxUoIMCauToMeL43ATgjxrxK
	 Z9T1rC1YNWoXh897ZfGicLeZldgt150kSKYaJHfX/7Th+0JpZQlSqxdMtigoIO0WgGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572589;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4vykRPR3LlveS0MO6ba/YNNvkm2J2b8YTsqFjPezVfs=;
	b=MN5WjstJ8ZEkaF1EY5+NKDJUTY07b9bemVPeHKI7jlRC2tXTNS9GpIYvtj7f5292+ydx
	 TVwg5NrnyBdMKcwj4OJ0UNTWs+eFhYbAWwxOpFJL3vjz8DKyKb5okiSfR5NmsUrzD6c9p
	 Dl+05BAMmEGLM2TZjE6IWEFFTrh1ve+xojhXsYNgedJmoFSyDhh/qXZtEdiFbRZeC4Nmq
	 u1BxNQOgEUqBTFCYLKV3gq5G4JIIQ87RCHu7zGrNUkkmuPwzJovQpV9hqXuUTci1Autux
	 w/cJ3IsXujOwqbwJEKWmBd3CqSJ4NnomvhFyrCDVFgMoRVBrmoOB2jAbwJ/w1XHzt3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vd+DzzlN;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F667606A31D;
	Fri, 18 Dec 2026 05:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F667606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vd+DzzlN
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797572585; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=4vykRPR3LlveS0MO6ba/YNNvkm2J2b8YTsqFjPezVfs=;
	b=vd+DzzlN7xsQzNnaydTSRScKlm+f8j2Y6tdL4ivzGoLRAkvnwV1uKLE7VM5SOknjxNcsrX8WwdjUV6sw4FkDaXynXAnLj/JXD1G789OvzN8OmUrC4L0OMFkm7uc7aMYpH+YgautiCMX/R4ImsZOomdzZsnu+9MAVV+BkXqO6O20=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHdZC5k_1797572576;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHdZC5k_1797572576 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 13:43:05 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf: nvidia: Reject invalid CMEM event config bits
Date: Fri, 18 Dec 2026 13:42:54 +0800
Message-ID: <20261218054254.386426-1-jiangtianfeng@linux.alibaba.com>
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
---
base-commit: d0d767939b4e8d581e6f4947b8b223282b99b8b1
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
