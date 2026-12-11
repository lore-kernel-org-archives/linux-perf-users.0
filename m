Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984223;
	b=thdDDNMVHyOcGPW2OZyt1l0U7SjIXq6OOCeMXNy+upN4uw4Xg5KUn49KoTqzsHTXh3al
	 JJSc1dAqNPCfWLcBvqmOQNI8cdVJOszJd6o0gnKEfiR/eK/E9iAisTwbPqQNbMsdPgc+P
	 OPa/z4UthMWOpPND70l0Kb9tcrXjGB0r/Z9dbKWl0T6BhyrN43EgwL6vJ8q4sX9eoMjvZ
	 JEGlrtzHUPws2xo/N3zxOGC4xbg6jQPpbreojX3MijbNFqV4/7DX2NiG3enM33YUFaMBq
	 SumzhsKY8wYQ8r7l6sI/Aj9lYau5TYzXmqGnQYPkTtBNaLGteSPQzsmL8xen/HpU0SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984223;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xA23BZ6qffM89Wen/zF/UZpUiUxaLdfhc7rcadiJ18c=;
	b=QvDV8TO39nPlOFqEUIdBS7nvR+LsD8Ptp0AmGGLb5JWJtR7c2/zza5k+/V59Sk5DaY3O
	 CTUHHQz7iBNeE8HKB0PAb9v/dNknJ9+ims5HR6PhJsgWty5t2kmx+INIEGzO0F2EoTeI/
	 UX05a4EPGyVZPq/G8j7fudkryGUXucMcedq7CaFgVWe6/Lo+DigHP13L2xOHMqky4T5Mh
	 7IdLiKdbm2jU4FhNeH/gyx4KVHS7Kia7ZjKqmr/sR63iUqOm3qCC7W2DCF36ueHMgGWzb
	 U2piGV/6Wn3Vwmm9Ekka4co0+QETkiM+Y8smW0mLZSjZCu9h1tR8XrCIm0EU5twzzfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="Y+2/XRI0";
	arc=none smtp.remote-ip=115.124.28.173
Received: from out28-173.mail.aliyun.com (out28-173.mail.aliyun.com [115.124.28.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DB3606A31D;
	Fri, 11 Dec 2026 10:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Y+2/XRI0
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984214; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xA23BZ6qffM89Wen/zF/UZpUiUxaLdfhc7rcadiJ18c=;
	b=Y+2/XRI0GT8qniL4hTrc49s/3QqFzrL0MXe47oV8cyPMPP4H3MScuVOj7zVYQCUo0KqldaI1sY4zOOGT90yPewPlszu+GZmn3HQjsUyNlc7U1bVZm6fKlWdA5FsAJlxAmRQd3u7Go5sQpxArq8gV3vskRyHHMVIpac8eYePbORU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07761648|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0435016-0.00599439-0.950504;FP=13258174793031184273|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kLgzPDH_1796984213;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLgzPDH_1796984213 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:53 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: guozh23@xiaopeng.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] perf: arm-ccn: validate the comparison mask index of a watchpoint
Date: Fri, 11 Dec 2026 18:16:53 +0800
Message-ID: <20261211101653.1859825-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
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

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/perf/arm-ccn.c | 9 +++++++++
 1 file changed, 9 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires ARM CCN hardware; not exercised at runtime.
diff --git a/drivers/perf/arm-ccn.c b/drivers/perf/arm-ccn.c
index e3411bdf5c7c..5b9fb624a04b 100644
--- a/drivers/perf/arm-ccn.c
+++ b/drivers/perf/arm-ccn.c
@@ -743,6 +743,15 @@ static int arm_ccn_pmu_event_init(struct perf_event *event)
 	type = CCN_CONFIG_TYPE(event->attr.config);
 	event_id = CCN_CONFIG_EVENT(event->attr.config);
 
+	/* A watchpoint event names one of the comparison masks of the DT */
+	if (event_id == CCN_EVENT_WATCHPOINT &&
+	    CCN_CONFIG_MASK(event->attr.config) >=
+	    CCN_NUM_PMU_EVENT_COUNTERS + CCN_NUM_PREDEFINED_MASKS) {
+		dev_dbg(ccn->dev, "Invalid mask index %d!\n",
+			(int)CCN_CONFIG_MASK(event->attr.config));
+		return -EINVAL;
+	}
+
 	/* Validate node/xp vs topology */
 	switch (type) {
 	case CCN_TYPE_MN:
-- 
2.50.1

