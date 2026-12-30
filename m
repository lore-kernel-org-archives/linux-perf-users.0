Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648391;
	b=H5XRDAnm9iB/q1ii7s43EFvnKH0a+GL35NF7A8fKJIsBIiEr4FlAI49ZdzJfGmwWVags
	 xfcuAuf1fodKapv04mHklJIbYdtU0zGjIFGyl/JsCnU3nOc6HjhB/QJ1ZPP+XzYwi/1xG
	 zBYOHV1sk6lSPRalKMoJeEOWILxW5Ip2PLfXxZJnOiTuk5Bap9Jgzpo7EiH6hZ95pa7+4
	 esytX0b75fve1m1DRMNGEWnD2cKnEUEckjxQU4RoQMvdOjZrHmEmoSZS/MUcmV9jITNFj
	 SfAegrgu6dhv8waoyirurZx37ebB/89SzbMNxpN83nZMFNnDpRM8Rb727eSjiGOERAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648391;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E84WfDlLW719HIbL9eTwe4LURBenYnCRx8J5LSKxk7c=;
	b=m5nYnMYdgb3KSMVSAggxGqpN9/yKMI2Bq06I3RtkpezK55uNvslXLPN/Mm3afNJCMmMZ
	 RKZzbLW6LvLdP//onbr94whFJA/PDKY+juNDf5cwfBGsyds/56f5NyMx/pCkdQ+M7wg6X
	 BbUwh8Dd0Lje4tFhNqZdjxHn/xbPRIkLsyTk2Pu9FTRPZJhXjj4G946M7O18rldHkk/iM
	 sSqOX0zhTwBA8Qwha9EVy49JQPYtGyigbqtH4qO/jBbOgb/lj0QOk05+OG4MYyi+Fih8t
	 vvvduLUTewTN6UyO9HyH0yTVOhHQ8qHPnRaMWW/WpvxDvmGUNh+EhKyY7rtSwcSnWrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="DM/X3Wek";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5830860A6F63;
	Wed, 30 Dec 2026 16:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5830860A6F63
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DM/X3Wek
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648392; x=1830184392;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=E84WfDlLW719HIbL9eTwe4LURBenYnCRx8J5LSKxk7c=;
  b=DM/X3Wek6aYEdd+Nx5m+B0/fgVDeby+SS3IQNOU1IrjagPUqPUp+fYyH
   Il9IOMTX+qcyi+48Rga0wloHXI7sGP3mnedGlPmjKIuvWfnMghx5FKjbq
   opQn3HEv52QFINv/VVMbJt6XcAZ+tO0wtlx+1fj4LVfJbfWqyFZfDG5tN
   hM9eGIlMH83h32D3s9s+gBxCCct0Xb7/IU9OA0+7QeVe8eYpT7vIGk7B5
   xUlCiUZNt9wnNQnaqzUek8qHyw4QDnNuufm3BVZcnwzFiyY0kczYa1g+m
   HVxMN2xI7aDXcVnzI+uN0aSsYVNH7o5LwisjOWZu9VBhFd3zg0tYS+vcS
   A==;
X-CSE-ConnectionGUID: JVofpnGQSsqXf8fiQSMkrw==
X-CSE-MsgGUID: i4mz5hNFQfG7qyGXJ+i4zw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492709"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492709"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:09 -0800
X-CSE-ConnectionGUID: cPtoN0GtQ5CeqQTUuASb5A==
X-CSE-MsgGUID: q7rPmZC+S+G7M/euv/HbKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690464"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:08 -0800
From: Zide Chen <zide.chen@intel.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Andi Kleen <ak@linux.intel.com>,
	Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Zide Chen <zide.chen@intel.com>
Subject: [PATCH v2 23/23] perf/x86/intel/uncore: Add cNCU fixed clock PMU for Lunar Lake
Date: Wed, 30 Dec 2026 09:20:17 -0700
Message-ID: <20261230162017.511945-24-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230162017.511945-1-zide.chen@intel.com>
References: <20261230162017.511945-1-zide.chen@intel.com>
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

Lunar Lake lists no PMU that owns the cNCU box_ctl MSR. The cNCU fixed
clock is therefore not available to users, and lnl_uncore_msr_ops has to
write the uncore global enable bit from CBOX box 0 instead.

Add the missing cNCU fixed clock PMU to lnl_msr_uncores[] to match
Meteor Lake, Arrow Lake, and Panther Lake.

With the cNCU PMU listed, its mtl_uncore_msr_init_box() sets the
global enable bit. Drop the now redundant lnl_uncore_msr_ops and its
init callback.

The following commands now work on Lunar Lake:

  perf stat -e uncore_cncu/event=0xff/
  perf stat -e uncore_cncu/clockticks/

Fixes: 9bd7dfe3a526 ("perf/x86/intel/uncore: Add Lunar Lake support")
Suggested-by: Ian Rogers <irogers@google.com>
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Rephrase changelog to state the problem first before the solution.
  (sashiko)
- Clarify that both lnl_uncore_msr_ops and its init callback are
  dropped. (sashiko)
---
 arch/x86/events/intel/uncore_snb.c | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
index 4a2595f760df..e394be8b1d65 100644
--- a/arch/x86/events/intel/uncore_snb.c
+++ b/arch/x86/events/intel/uncore_snb.c
@@ -777,32 +777,15 @@ void mtl_uncore_cpu_init(void)
 }
 
 static struct intel_uncore_type *lnl_msr_uncores[] = {
+	&mtl_uncore_cncu,
 	&mtl_uncore_cbox,
 	&mtl_uncore_arb,
 	NULL
 };
 
-#define LNL_UNC_MSR_GLOBAL_CTL			0x240e
-
-static int lnl_uncore_msr_init_box(struct intel_uncore_box *box)
-{
-	if (box->pmu->pmu_idx == 0)
-		wrmsrq(LNL_UNC_MSR_GLOBAL_CTL, SNB_UNC_GLOBAL_CTL_EN);
-
-	return 0;
-}
-
-static struct intel_uncore_ops lnl_uncore_msr_ops = {
-	.init_box	= lnl_uncore_msr_init_box,
-	.disable_event	= snb_uncore_msr_disable_event,
-	.enable_event	= snb_uncore_msr_enable_event,
-	.read_counter	= uncore_msr_read_counter,
-};
-
 void lnl_uncore_cpu_init(void)
 {
 	mtl_uncore_cbox.num_boxes = 4;
-	mtl_uncore_cbox.ops = &lnl_uncore_msr_ops;
 	uncore_msr_uncores = lnl_msr_uncores;
 }
 
-- 
2.56.1

