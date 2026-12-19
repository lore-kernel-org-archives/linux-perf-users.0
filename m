Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670017;
	b=tpNtLhvCXn6gLSuFeFheJlUdeuuyjCFISl0E5qy6AQE95dWORYxi2Cbjd0NexziRNI+h
	 5Dg4h4dR6mTTVso3xwjzMYS4yVqV4c1oauYIP40E5mwtCWxLA2ijO+8Lu1W+4MPkds/ob
	 iC9AYWsWaErrRuovQ+4hlfc9giGDn3SNuaXQfh4b+ZYMYGGmtqpDzuD5I1OZiXnTvXlkD
	 05VUQLWLXvFHvjbd9nCzhzA2euvr/zqZID8ZNKgRHH7CSVXvJm1wibeTwENFyV0l5mtAU
	 K2Fwuba/mZ8eHHOogbfmgoyvzygD/swqFGUcTPrjq3RhLE170ArAPuXngL00K3OzpeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670017;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xizQWX/qIacDhXXi/7Atl/ouO+ENi+F2fefdQV72STQ=;
	b=LHfJ44pJG7bpHLRjSGK1wqDHqZHxIWo2+LKHt3Zvsht4ogX9oPTQm5vn7QbrYHUXmNCP
	 ftOBsrrXeY9wwFe0xKNjOI2eRZlxEH655z4aBkspoemg9Mp3zVbUVlZ1gH5n7IF0yTf9x
	 ZH2g7mHqRoEyc2yz+egI7q6138zlFhvLehOEu/RWNqbRul2lRCv7ExUHlEIW1QfgkGn+q
	 9CDCr5vgo311XhTMJryfx8eW5Ka1dQ+ct9AmA8XmBwc4nY/qIlc8305sd5JvK0mufZ7eq
	 T8a3lYJs/sQrR+AqWc9f9k52uQ20RGg0fpZZVmjHFLDUqFvnlps0Zm5CC7mCFrKuaOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=HIY969yy;
	arc=none smtp.remote-ip=115.124.28.221
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com [115.124.28.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83412606A32F;
	Sat, 19 Dec 2026 08:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83412606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=HIY969yy
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797670005; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xizQWX/qIacDhXXi/7Atl/ouO+ENi+F2fefdQV72STQ=;
	b=HIY969yye0c4YFs4sBxfK2IHYXHeZeUN/rjflb3N/H4kMO0IjHO2yUKzaQnAuMXC6kD7ROh7UOXs46+CN+ySQ27+s4TgeXoRRbGDHjFmpYY0hH5tL6sSvKIQm/sJ42jUAwh/8Lu3n8oRKKl57Q4KXmMT89UmLxnmhvIfQZ0u/X4=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07493733|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0121508-0.00298501-0.984864;FP=17733959661942462336|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kRX3Zpw_1797670004;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRX3Zpw_1797670004 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 16:46:45 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Lin Qiaojie <linqj@xiaopeng.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf: arm-cmn: bound the DTM offset of a watchpoint
Date: Sat, 19 Dec 2026 16:46:44 +0800
Message-ID: <20261219084644.1667953-1-liuc63@xiaopeng.com>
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

For a multi-DTM part a watchpoint event selects the DTM of the port it
watches with the wp_dev_sel field:

    if (cmn->multi_dtm)
            hw->dtm_offset = CMN_EVENT_WP_DEV_SEL(event) / 2;

The field is three bits wide, so the result is a value between zero and
three, and the offset is later added to the DTM of the XP:

    dtm = &cmn->dtms[dn->dtm] + hw->dtm_offset;

An XP gets up to three DTMs from arm_cmn_discover(), at offsets zero, one
and two, depending on which of its port pairs are populated.  A device
selector that does not name one of them steps past the DTMs of the XP
into the neighbouring ones, or past the end of cmn->dtms[] for the last
XP of the mesh, whose fields are then used as an address for MMIO
access.

Refuse a device selector that does not name one of the DTMs of the XP.

Fixes: 60d1504070c2 ("perf/arm-cmn: Support new IP features")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/perf/arm-cmn.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm-cmn.c b/drivers/perf/arm-cmn.c
index 5378fba916cf..e9b61ffc3b69 100644
--- a/drivers/perf/arm-cmn.c
+++ b/drivers/perf/arm-cmn.c
@@ -321,6 +321,7 @@ struct arm_cmn_node {
 
 	/* XP properties really, but replicated to children for convenience */
 	u8 dtm;
+	u8 dtm_count;
 	s8 dtc;
 	u8 portid_bits:4;
 	u8 deviceid_bits:4;
@@ -2006,8 +2007,12 @@ static int arm_cmn_event_init(struct perf_event *event)
 		if (eventid != CMN_WP_UP && eventid != CMN_WP_DOWN)
 			return -EINVAL;
 		/* ...but the DTM may depend on which port we're watching */
-		if (cmn->multi_dtm)
+		if (cmn->multi_dtm) {
 			hw->dtm_offset = CMN_EVENT_WP_DEV_SEL(event) / 2;
+			/* An XP carries at most three DTMs */
+			if (hw->dtm_offset > 2)
+				return -EINVAL;
+		}
 		hw->wp_idx = arm_cmn_alloc_wp_idx();
 		if (!hw->wp_idx)
 			return -ENOMEM;
@@ -2035,6 +2040,10 @@ static int arm_cmn_event_init(struct perf_event *event)
 			hw->dn++;
 			continue;
 		}
+		if (CMN_EVENT_TYPE(event) == CMN_TYPE_WP &&
+		    hw->dtm_offset >= dn->dtm_count)
+			return -EINVAL;
+
 		hw->num_dns++;
 		if (dn->dtc < 0)
 			memset(hw->dtc_idx, 0, cmn->num_dtcs);
@@ -2668,6 +2677,8 @@ static int arm_cmn_discover(struct arm_cmn *cmn, unsigned int rgn_offset)
 		if (cmn->multi_dtm && (xp_ports > 0xf))
 			arm_cmn_init_dtm(dtm++, xp, 2);
 
+		xp->dtm_count = dtm - cmn->dtms - xp->dtm;
+
 		cmn->ports_used |= xp_ports;
 
 		reg = readq_relaxed(xp_region + CMN_CHILD_INFO);
-- 
2.50.1

