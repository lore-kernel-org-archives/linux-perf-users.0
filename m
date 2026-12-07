Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646722;
	b=drOHWeh3SLEhrjGS7jofdCO2x1Y6zI6+bUGp9QbR1MX6r8stCZobK/BZr7Rd5Fn6EaB3
	 8bNw4d/GJL6lE4CtsJryM5hyTWKYFHlvvziRwwIvLUq1Dvr6j+ORyPGozvEViEw8++KBb
	 LMNFcZ+I1dTIwjnv6UiUiErn6Q4AFKqtJ4mloshOweBF826rmIsdSzsk26CRLZAU7mp0+
	 9MZKwIE4nwTHaXKaLHBv7iR4zFIEvBbp6jJxQM2uLzzwO6gjkTjQ9nRx4NfXINla5k1cg
	 BQrvxfTONZwQUGHiMNBjKYTjUAOhabWAM4zXdZXkxVyYVZ5TV5BJG2saIVO3POcmgpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646722;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=bpYeRE5FglKVEK6afzBv01vNPjGSVf27WewWpN+P3M4=;
	b=pzUyMle6jwmp7PcS5bzqnB6I87pCOPiOkYD9BYfxM52HfuWwmycescK6Gqs/kIPK2y1O
	 1thXtpZqCLfjPgjvZcjVwy+Tz+X9Y8F3qVjfx5ibMq65dWFDjUsv5AGWPKDsq8fiVrQE3
	 vVzE+8wkJzBWwjscFRNZS1lakH0RxvxByVZImS7sr8usDMhoKWKYmFlXzOPqfw1YAhlGa
	 7sN1/KIAoS1AqdvAde1fnK50dTWhcpaUj926N7UjtQF5FGAke1Of//pfrcnQedxbUX7iM
	 v+JWAg7/fW66kPvqoOTqs3FJXOQ/dKhWF+20zRce7/oqOyrdufRm6rGf8Lmt6Z4uBng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VlnZKkMv;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E295B606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 12:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E295B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VlnZKkMv
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6FCC51476;
	Mon,  7 Dec 2026 04:31:58 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 60FB43F7B4;
	Mon,  7 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796646721; bh=JGlWVNhML/eUL6TG5N/ceQ1WPTAE7rJ86QfqouC2Pt8=;
	h=From:Date:Subject:To:Cc:From;
	b=VlnZKkMvJK2LRMyJEMZ3qepRKkSqJB+1S91a2/VblEq0ux2rr9+x/DgmxKWwmmUJZ
	 JBbIiU6A+0xbbYC11Mh8Y3ihyZuxr3K7IVgwCROrINxRNpNxA/KFf/L4e2on/Shtf0
	 yHYG1aNBlz/CRvRmNseFJ2h7oCQwzPBtTcEiQScU=
From: Leo Yan <leo.yan@arm.com>
Date: Mon, 07 Dec 2026 12:31:54 +0000
Subject: [PATCH v2] perf/arm-cmn: Terminate the discovered node array
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-b4-arm_cmn_fix_node_sentinel-v2-1-a0214c47d880@arm.com>
X-B4-Tracking: v=1; b=H4sIADmnFmsC/42NQQrCMBBFr1Jm7UgSU4uuvIeU0CYTO2ASSUpRS
 u9u7Alcvs/j/RUKZaYC12aFTAsXTrGCOjRgpyE+CNlVBiXUWSqhcdQ45GBsiMbz28TkyBSKM0d
 6ohZjq+k0XLwXUBOvTFXa8/e+8sRlTvmzvy3yt/4ZXiRKFEqKrqXRWdfdqnu0KUC/bdsXXtLyi
 8YAAAA=
X-Change-ID: 20261204-b4-arm_cmn_fix_node_sentinel-40b54e3a9ff0
To: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646720; l=1632;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=JGlWVNhML/eUL6TG5N/ceQ1WPTAE7rJ86QfqouC2Pt8=;
 b=RwsCeLtDQbzgJJGKkPulE9Ipxpj7cvJSdDt2MUthnE3KqFEuzJwKG/Ivl+JxvUUTSfAXEM+Wi
 F0pr95cB1ddCYrzOSPiS9GrC46LoUQ5m8H6kxBRQNhR+zVQl/biGnQT
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Discovery writes a child's type into the next free entry before deciding
whether to keep it. If the last type written belongs to a skipped child,
the entry retains a nonzero type, so node walks can run past the end of
the array.

Clear cmn->dns[cmn->num_dns] after the resize attempt so that node walks
encounter a zero type immediately after the last retained node.

DTC0 uses only one of the two entries reserved for it, leaving room
for the sentinel in the original array if devm_krealloc() fails.

Fixes: da5f7d2c8019 ("perf/arm-cmn: Streamline node iteration")
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
Changes in v2:
- Cleared the sentinel element after the realloc (Robin).
- Link to v1: https://lore.kernel.org/r/20261204-b4-arm_cmn_fix_node_sentinel-v1-1-021075ebdcd7@arm.com
---
 drivers/perf/arm-cmn.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/perf/arm-cmn.c b/drivers/perf/arm-cmn.c
index 68a096c1fe6b0be793fba9a9461905e67d2d7703..ca9289364dee42c4c33d1961b5146953fa51063a 100644
--- a/drivers/perf/arm-cmn.c
+++ b/drivers/perf/arm-cmn.c
@@ -2782,6 +2782,9 @@ static int arm_cmn_discover(struct arm_cmn *cmn, unsigned int rgn_offset)
 	if (dn)
 		cmn->dns = dn;
 
+	/* Zero the sentinel to terminate node iteration */
+	memset(&cmn->dns[cmn->num_dns], 0, sizeof(*cmn->dns));
+
 	sz = (void *)dtm - (void *)cmn->dtms;
 	dtm = devm_krealloc(cmn->dev, cmn->dtms, sz, GFP_KERNEL);
 	if (dtm)

---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261204-b4-arm_cmn_fix_node_sentinel-40b54e3a9ff0

Best regards,
-- 
Leo Yan <leo.yan@arm.com>

