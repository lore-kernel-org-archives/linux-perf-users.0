Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671146;
	b=0Dh/c9wgwicwHyQ9rVREiBfUwpxzmamiT+wfu/Oi+eZO0v7aEgqWPSVi3DVfz5mSToZa
	 uAicnpBafjxIFAQ7CL8KtEZgMSTNzfYTcbYzkyu9nTXVPnDPOb0pcqLt5pr6vhgxlqWSw
	 6zOoXMV6v1kd/10pn9K6oANbt20uF+XdiA1uoqMGhxQrGK5ls8yxJ1VZzJj+Zhwb7HeWT
	 jI6Ih2uvNhqXcqUcIeULLjP5Y41s8cH+jhwpZg0LgDnvKHgTwjNQNLHgU7R5lbeTrfpLK
	 sHVXPvyQJNveDKagmnC2WXpGWDac8Tw95Up6AkpHcPsfJ8ZPFYCzmTQP3lZuW/zbbiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671146;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=McJCikQIwBFwy9iowjOt1F/vvceKl70w+B7Kde118OM=;
	b=cgzEIoB0m8oifjQGBmbSTMD+rZ5ik7waov6My8DpJZfAUtjn0NfPrD1CDUbowG2EGT+w
	 EOdDAFXi9o0KspctJTqSHU6PRsXRmsydgBTQcJGR1AwW/B1EgDwizkb4FMOQ8DnJWhPMy
	 tJ9RAYlt6EUZY/tnqXtIZc/DQmL4y9n0eS5cOQwL3pFwefazZKCG40+wy1kC0c8HA41dG
	 xeWGFRhOIzyFSNX7HAEHfGBX1FYREltug4XhCMrn+Gdhqu51FuW+Ts/Yf8w27FQrhIe6E
	 Ti8SkwSNQRa70/w+o7vYIC+kUvrQtOhmFai5TO64JOt/pdspc1oqim/8IcUJs/L+o+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=oXtruJA9;
	arc=none smtp.remote-ip=115.124.28.3
Received: from out28-3.mail.aliyun.com (out28-3.mail.aliyun.com [115.124.28.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5001B606A32F;
	Sat, 19 Dec 2026 09:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5001B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=oXtruJA9
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797671136; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=McJCikQIwBFwy9iowjOt1F/vvceKl70w+B7Kde118OM=;
	b=oXtruJA9wjz4iJwu/HT7jaoobM+OBuOIScaQ0aSpwExuBt1z06dqtg7MbHqt1S8cbKea6RoG+FY8WKsbKQuDtPSn58nZ7peGVSCHoW7GKgYu+oXlN+C9NRspKiJvkFQNGtudlP8uF8zPTMkehM4naYaERMbUGjkBJGoMukb0P+E=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07458159|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00972648-0.00179915-0.988474;FP=4357638481270916759|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kRZsSI6_1797671134;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRZsSI6_1797671134 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 17:05:35 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Lin Qiaojie <linqj@xiaopeng.com>,
	Liu Chao <liuc63@xiaopeng.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf: arm-ni: check the node id reported by the hardware
Date: Sat, 19 Dec 2026 17:05:34 +0800
Message-ID: <20261219090534.1866489-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

arm_ni_probe_domain() reads the node id from the node type register of the
domain, and arm_ni_init_cd() uses it as the index of the component into
the array of components:

    node->id = FIELD_GET(NI_NODE_TYPE_NODE_ID, reg);
    ...
    struct arm_ni_cd *cd = ni->cds + node->id;

    cd->id = node->id;
    cd->num_units = node->num_components;

The array is allocated for as many components as the hardware reports
through the child node count registers, which is not the same number as
the highest node id, and nothing keeps the two in step.  A domain that
reports an id above the number of components makes the probe write the
component structure past the end of the allocation, and the error path
then uses the same id again to clear pmu_base.

Refuse an id that does not name a component, and keep the error path from
using it either.

Fixes: 4d5a7680f2b4 ("perf: Add driver for Arm NI-700 interconnect PMU")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/perf/arm-ni.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/perf/arm-ni.c b/drivers/perf/arm-ni.c
index 03a1c6bf9223..3ae2e9ba103f 100644
--- a/drivers/perf/arm-ni.c
+++ b/drivers/perf/arm-ni.c
@@ -524,9 +524,13 @@ static void __iomem *arm_ni_get_pmusel(struct arm_ni *ni, void __iomem *unit_bas
 
 static int arm_ni_init_cd(struct arm_ni *ni, struct arm_ni_node *node, u64 res_start)
 {
-	struct arm_ni_cd *cd = ni->cds + node->id;
+	struct arm_ni_cd *cd;
 	const char *name;
 
+	if (node->id >= ni->num_cds)
+		return -EINVAL;
+
+	cd = ni->cds + node->id;
 	cd->id = node->id;
 	cd->num_units = node->num_components;
 	cd->units = devm_kcalloc(ni->dev, cd->num_units, sizeof(*(cd->units)), GFP_KERNEL);
@@ -746,7 +750,8 @@ static int arm_ni_probe(struct platform_device *pdev)
 				arm_ni_probe_domain(base + reg, &cd);
 				ret = arm_ni_init_cd(ni, &cd, res->start);
 				if (ret) {
-					ni->cds[cd.id].pmu_base = NULL;
+					if (cd.id < ni->num_cds)
+						ni->cds[cd.id].pmu_base = NULL;
 					arm_ni_remove(pdev);
 					return ret;
 				}
-- 
2.50.1

