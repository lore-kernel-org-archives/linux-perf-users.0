Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399273;
	b=H+L5SpMUXM8uBLBVbOUHRI28t1+WjrOWXmfPUV+v1LU9VEUAiallS0GwQb/bx3jc0bmq
	 GnXIKLbWL0u0K1WYbjOtGnsDKbnuPZIRKq5SVDyZ/mMylD45H44zS4mJcoDiXMvnh26Si
	 9g7vjljl2zBmHvluCmIo6oHvW6FoM6hyZgjcu2N7h2cMia6QkCFtaSQRpCmTrq79Ffucz
	 5tcUy9jm72FEQ+zan2cCLOJ3nEVnP9RIO88s4J9Z5DmxvNYrTGH3zVh6vSpYgEvC9UCCF
	 sCx448RKfYb/w7Suqsdh68gTGOqzebfPtwpUQIISnhHtTmeJzLLoaD7dDvZEwy4wlxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399273;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=vwavq7FF6Txki2krlfM4D9PnhpMblD/01UslLtaKscE=;
	b=TPnZEN25EbATdxKLElhN62pU0FxiWZbsV2sD0xS463VQLb99KmD7+q/NfTdf7DeLQvrm
	 aa+VYC9B1nC9Jz4Dn0jpEEAkQR8+hzsGe7NF+P4oWq8DlrYFinJRgtLJ4iN1G0u0RDbLM
	 g0Om55d7G8r+mx3wstGUjJQRsYv9JwUBS27zte6T3CPfoiXIvwnODMtjxYd8p5k7iZ90q
	 8SifKatdcrkqXjXYY1y84D/sK4Ye9zWHx/wfdWnsrJR89OtGErGPTjfCc+H8vgXyU5g3c
	 xcK15E5pHuVbWcMBW5nq0Qpn/+Qp3ujRCzIbRG0pd5zxzpDVUwXpSQbatZn0kSLRnGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QXWQHqKs;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1153D606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 15:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1153D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QXWQHqKs
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4F7CA14BF;
	Fri,  4 Dec 2026 07:47:48 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5579A3F632;
	Fri,  4 Dec 2026 07:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796399271; bh=/O1sE9tRPpJnshIu+MJbYiNyi+nJ3WPvEkWc5jghjcY=;
	h=From:Date:Subject:To:Cc:From;
	b=QXWQHqKsPelg8eRW3++Y1Yml5+BGVXOTqulurigRTT5627fmDS5YGE7h690Y9O6dn
	 gPpJS1NarN2J9IWwpRJGbTfVRVDA+Q4Wn07ItKJQkw7yox4pSP5gPuApPa5Cx1QoY5
	 4UaavnP8CJJNrY0ayONb0aWGSUeoVNDTDVnyLVNE=
From: Leo Yan <leo.yan@arm.com>
Date: Fri, 04 Dec 2026 15:47:41 +0000
Subject: [PATCH] perf/arm-cmn: Terminate the discovered node array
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
Message-Id: <20261204-b4-arm_cmn_fix_node_sentinel-v1-1-021075ebdcd7@arm.com>
X-B4-Tracking: v=1; b=H4sIAJzgEmsC/x3MUQqDMBBF0a3IfDeQxCjYrZQSor7oQB1LIqUQ3
 LvBzwOXWygjMTI9m0IJP868S4V5NDStQRYonqvJatsbq50anQpp89MmPvLfyz7DZ8jBgo9yeuw
 c2jDEqKkuvgk1uvev93leadNN9m4AAAA=
X-Change-ID: 20261204-b4-arm_cmn_fix_node_sentinel-40b54e3a9ff0
To: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796399270; l=1306;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=/O1sE9tRPpJnshIu+MJbYiNyi+nJ3WPvEkWc5jghjcY=;
 b=3VZ5k6IVWsBdRdElhCGPLOvHytJmZFecN8SkQzCkFFy3EJM4R/YfAQQCySWws3st4EZ2oXRTA
 jkcDNoFGKSMCwlMRWzx8I7QC5Aoj2Xy8gxPvYFpMouB56qmKRbCt9s0
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Discovery writes a child's type into the next free entry before deciding
whether to keep it. If the last type written belongs to a skipped child,
the entry retains a nonzero type, so node walks can run past the end of
the array.

Reset the type to CMN_TYPE_INVALID when discarding a child without
supported PMU events. This restores the zero type that terminates the
array.

Fixes: da5f7d2c8019 ("perf/arm-cmn: Streamline node iteration")
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/perf/arm-cmn.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/perf/arm-cmn.c b/drivers/perf/arm-cmn.c
index 68a096c1fe6b0be793fba9a9461905e67d2d7703..5fe31310c5feb0b4b96022e7ec1d478720db792c 100644
--- a/drivers/perf/arm-cmn.c
+++ b/drivers/perf/arm-cmn.c
@@ -2751,6 +2751,8 @@ static int arm_cmn_discover(struct arm_cmn *cmn, unsigned int rgn_offset)
 			case CMN_TYPE_HNS_MPAM_S:
 			case CMN_TYPE_HNS_MPAM_NS:
 			case CMN_TYPE_APB:
+				/* This entry may be the array terminator */
+				dn->type = CMN_TYPE_INVALID;
 				break;
 			/*
 			 * Split "optimised" combination nodes into separate

---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261204-b4-arm_cmn_fix_node_sentinel-40b54e3a9ff0

Best regards,
-- 
Leo Yan <leo.yan@arm.com>

