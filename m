Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236567;
	b=BjHGDZC8pfHa0KzWC01zBQfsYMnK4to22KkNV6p+U6pRQDMnI/SmmT+FCr/ExALXW/M8
	 LFIyuTYBh0vSJTrLt7E1w8vZmGf2JVn0iNiEEemnmj+t2NyorqhW2KCVUe4saL+f0MyeE
	 /2TjemVOjZoeXe4h7MAeCjKNeuDruZkj2wZy1vGJLaadsu9ZX0hpwoMhVO0W2T/JxP34h
	 iVFn8rn9zQ3CHeOxCI2jwC1kCtmGOImbkL+UFMgCO87wJZDQ62BJvAN3VvWwBfqIG6bfZ
	 zISnDgL8Tgv2/maCjOzFQkR03Z47mGh6yiIUY88gr7QJTJZjv7Ok7SehMZM6f1G1cwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236567;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2v7iUwUMCEyH7np4mEsJ13dCiYNbl+G0CEvvEo4kMks=;
	b=0X54M8kAI3SA4kSYMaQewfDO91sYl2GgDHVaJPmF47V6NUsWZ7Q7mrnISsf3JU/eT10Z
	 dOnQDcmICbOPFMCjXQsLMHwMHyTbqEgpFBjkuBcCkTYf9/shvukBeXURTnN+teGvrmYJ/
	 es7jkZ+yq+IE52LyOvapkVeAfw704NVtnQh4zN+9rbvf0077TaLC7p6/oI2D2jZ18W3TW
	 HHOjscvwin7GcT7BrJxLUzWV4KvnLlv6TTuecrJDvVzbihX/Ot0g3Z8q7Fvs6JeBD5qsk
	 Ih73KopE1tjVlXbRQzWUkJ0dCE/HoBaXG1UNVrclq3IOGIvJfv8ojrEDe9mcEHLcqhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=pALVpa38;
	arc=none smtp.remote-ip=115.124.28.75
Received: from out28-75.mail.aliyun.com (out28-75.mail.aliyun.com [115.124.28.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE4060A2602;
	Mon, 14 Dec 2026 08:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE4060A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=pALVpa38
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236556; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=2v7iUwUMCEyH7np4mEsJ13dCiYNbl+G0CEvvEo4kMks=;
	b=pALVpa38ReP+NvjoPKFqyMfrLg49zVdyRRPkN2rD/eH9WmvDAEHs52thFXf7mXM5xk4havP9iD2o+EfkHD7kL7EuBR3n1z6tzrZPENZiZvdjy94KZkUv/LHUy2b2epseeaxb+x9sCXVrO0Ryo4JRhUcprGWbHMGMH7Uq0+MflVc=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07519045|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00504521-0.00274925-0.992206;FP=3961619261158027153|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kNLqfxZ_1797236555;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNLqfxZ_1797236555 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:36 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Leo Yan <leo.yan@arm.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] perf: arm-ccn: validate the comparison mask index of a watchpoint
Date: Mon, 14 Dec 2026 16:22:35 +0800
Message-ID: <20261214082235.52808-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101653.1859825-1-zhugl3@xiaopeng.com>
References: <20261211101653.1859825-1-zhugl3@xiaopeng.com>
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

From: Liu Chao <liuc63@xiaopeng.com>

A watchpoint event carries the index of the comparison mask that the DT
should apply in bits 30 to 33 of attr.config:

    u64 mask_l = ccn->dt.cmp_mask[CCN_CONFIG_MASK(event->attr.config)].l;
    u64 mask_h = ccn->dt.cmp_mask[CCN_CONFIG_MASK(event->attr.config)].h;

cmp_mask[] holds one entry per event counter plus the four predefined
masks, and the field is four bits wide, so a value of 12 or more makes the
watchpoint read the two masks from outside of the array.  The masks are
then programmed into the watchpoint, and their contents are whatever
follows in the allocation.

Check the index when the event is initialized, next to the other
validation of the event configuration.

Fixes: a33b0daab73a ("bus: ARM CCN PMU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/perf/arm-ccn.c | 9 +++++++++
 1 file changed, 9 insertions(+)

Compare the index with ARRAY_SIZE(ccn->dt.cmp_mask) instead of the
number of counters plus masks, and print it as %llu, as suggested by the
reviewer.  Add the Fixes tag.

Compiled in an arm64 allmodconfig build (zero warnings).  Requires ARM CCN hardware; not exercised at runtime.

diff --git a/drivers/perf/arm-ccn.c b/drivers/perf/arm-ccn.c
index 0c69165e0..5e0663b0a 100644
--- a/drivers/perf/arm-ccn.c
+++ b/drivers/perf/arm-ccn.c
@@ -743,6 +743,15 @@ static int arm_ccn_pmu_event_init(struct perf_event *event)
 	type = CCN_CONFIG_TYPE(event->attr.config);
 	event_id = CCN_CONFIG_EVENT(event->attr.config);
 
+	/* A watchpoint event names one of the comparison masks of the DT */
+	if (event_id == CCN_EVENT_WATCHPOINT &&
+	    CCN_CONFIG_MASK(event->attr.config) >=
+	    ARRAY_SIZE(ccn->dt.cmp_mask)) {
+		dev_dbg(ccn->dev, "Invalid cmp mask index %llu\n",
+			CCN_CONFIG_MASK(event->attr.config));
+		return -EINVAL;
+	}
+
 	/* Validate node/xp vs topology */
 	switch (type) {
 	case CCN_TYPE_MN:
-- 
2.43.0

