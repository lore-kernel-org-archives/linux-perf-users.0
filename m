Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563447;
	b=INTtG03oY2kRKu7d22JfJc36um2+rvFBdPXmys5m6zwgONr7DrarwUg81aJtX2UXNoj2
	 lmMb10PTm0zW45YRR1bUII0v7UAOFXfBR9Vs8ndNbX2TVy1rVk0YerlxmfJjaJJk+lvws
	 UDcx+HCs5OZVjSo4tKh6a1HrILsioVSHvprznghP2Gvpl3e1UFCkEm/w2a1NkVJv2y8K4
	 eXWKn/H9dPovXo+PQkIlbUPF9cnp9hK0qAFsPLbtSKmaxNmHAA82N/fORYVwh9DObDq/m
	 Pk1SGxjtmRyBt1DIYkSQIQuSaCHfjMBl8ejUvpOsUMRr4BTs52DSGuzbFTxotLEaA6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563447;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MkvNh2cr52eY5ZLI8KejDvdlro4haTfk4v2Vwv0H9jQ=;
	b=z27nKi4YY+Xzuvgz5nGhXElNG654znUAlZLnTWpR0SeshEkdKthKhCgY02n1/cRKc/zk
	 xzArS6OzETKYeBHd9gWrIrNxjVsON3RNUkQMxG43zDBkpuEt5OU4PUHcOBOr0xUUMChvX
	 9Qkshg58WCyWFgnrh4lVk9W6db/jKuxzW/w0zqS6ba9mkxjj8vQFeKS+Knv/lyScenPPS
	 3b/2WFFFxgpIlBI+bs25Yg8Uq1r0d724BAiTrVsrfCxKWLK+baw6oRFnSRc3kgYcpxBfx
	 PluadeNhsUMQd/qs7bw9Cvy7+QCQhfyfiEYXktf2dm0vA6iBA7B+ULVbakQOUnKmFrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UWM3vn3R;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A27760A3835;
	Fri, 18 Dec 2026 03:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A27760A3835
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UWM3vn3R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563447; x=1829099447;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MkvNh2cr52eY5ZLI8KejDvdlro4haTfk4v2Vwv0H9jQ=;
  b=UWM3vn3RJkE5lwO3NnTAxuF25KKcLni7E4WcKLbZ6VlAzZkpgvL5J8wW
   11a2PLOmU8r1mCqz5xJZdMWdXOQ/ucSL9v1o/wUa3S+RcBoNTTt1E63Oq
   fCc2sC8yPisPoqkOn6pO+vaOej85fco9Ih8BX9Mx4wmTXOonGfSOnNJXg
   mCqRMeQ3O+FgpMuN3b68Webb+pek9ULH3FNVWwU1Y5Qpe8ve+LQRbTbWs
   YSFyRafKu4YE2IqAlnT7jZ7bArdILY5f4++ZCO5yocqE/S5wBXDqGjRqE
   lzVxQOMrJi8JjhQfRlW+L8E3U2MnHyQRDZBEP14aqL1d0isAcej941wIc
   A==;
X-CSE-ConnectionGUID: JL1dyHkfTsWXItfdsHWGcg==
X-CSE-MsgGUID: x7rrcwg2Tk+zb+9IjN0hlg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845543"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845543"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:41 -0800
X-CSE-ConnectionGUID: OM53Un4DS1u3VDYZ0VlwZg==
X-CSE-MsgGUID: 1004VxxJS9S+Vt6DTpqV2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627839"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:40 -0800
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
Subject: [PATCH 23/23] perf/x86/intel/uncore: Add cNCU fixed clock PMU for Lunar Lake
Date: Thu, 17 Dec 2026 19:58:39 -0700
Message-ID: <20261218025839.6536-24-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218025839.6536-1-zide.chen@intel.com>
References: <20261218025839.6536-1-zide.chen@intel.com>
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

Add the missing cNCU fixed clock PMU to lnl_msr_uncores[] to match
Meteor Lake, Arrow Lake, and Panther Lake.

Currently, lnl_uncore_msr_ops uses CBOX box 0 to write the uncore
global enable bit to the cNCU box_ctl MSR, because LNL lists no PMU
that owns that register.

With the cNCU PMU listed, its mtl_uncore_msr_init_box() sets the
global enable bit, so lnl_uncore_msr_init_box() is no longer needed,
making lnl_uncore_msr_ops redundant. Drop it.

The following commands now work on Lunar Lake:

  perf stat -e uncore_cncu/event=0xff/
  perf stat -e uncore_cncu/clockticks/

Fixes: 9bd7dfe3a526 ("perf/x86/intel/uncore: Add Lunar Lake support")
Suggested-by: Ian Rogers <irogers@google.com>
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snb.c | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
index 822497edb141..3ed42fd203b9 100644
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

