Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648384;
	b=rgVaj01OdXNMVInuKx9Q/8d8eLN1gR2k/e1WRwk086mWjTg+9nM+pyUrPHBft6/25eSE
	 76Pbwgabb1ITr3OhT2HqjFzVoeYL+eUlRRcwXC5SC7NPvnMo3NVUq9gykRf07pDqSV+45
	 rb3sIFEAfM4iC6xwQvXD48G4X+5gcJGONe298BNdoKmZ9g591ipHzQYpad5ReDeRx6EZP
	 CTeDYYfzaCVqHD12o9ZYsEl2tbSvkiMXUG4t8CdfTGOMI3wOW6BktBzrEJis3UtEzvFi+
	 KbFLn4i8fOzKEmQa1EpcaitSEUOQRTskE3R+YW76wVu57KKG0rBzVYLmi4pPHnREy9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648384;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7DEpVSjj1z+le2PL6nY2d4/kp632IY/RHP4VilPNL+Q=;
	b=oMxiMaL8jAEePcvKac6wCanb9FDoFrLg582sN7Whj8x/k4a+vi2HZ9UJbhxAKKf+WB0N
	 abyUsCyd+82i7wwguR2+rsTcXB+ThemzatL0omKZpRbhKe6u40Ojl71fVwsIbC4fKYpph
	 8fwcdWEMjQ3GANGf97Ib1c6AQK9C5kOgh477Ht8VHVEU19HG11O7vxii6TeZkUA2IvPa4
	 ydpBaiCXWDKe1pqWgK3x2cRZx1vnfiAaXv9xhJ1l3g3A9X2Cr4ziYgo/AvLl9YwkWJkZ1
	 6zuh1OTZMTmAhc4yNkgDl9jGrUZGNYcJ4JZrAh8sR+IbDDLSAwlx8aaX17BRNq8qREA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cAYLGl29;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F2B606A69F;
	Wed, 30 Dec 2026 16:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F2B606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cAYLGl29
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648384; x=1830184384;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7DEpVSjj1z+le2PL6nY2d4/kp632IY/RHP4VilPNL+Q=;
  b=cAYLGl29HG9JxJLeZFhW8Av5gGSDCLQkkQTZmMvgO4K83lWaA5kK3OOi
   FKxN39cUpLfhGlJQfvxlP/rPxGbkJssfRovMyoJ6bqfTcXe7H4wpwgPHC
   lqmu4G2/kcJhQYxjExQ3pZAuZ7f0sFRS3ffIW4DvN80R8Pp+gqduhSKB4
   CXRH+e3JO9k59+3hj4T0SEAJHeJW4pfIIm670QxygnrszhPL5126/t2wz
   iBlMRcAJQg1P7EvCYRbQfu7S462RBZx96W8+fDVWGSpjNy8UqFEFp4Lqy
   UqsmcFrYkL/3O/TNqjw+6cfogVl2MhixxvxSsbrqJbfg2gbMMBuWxmNPi
   A==;
X-CSE-ConnectionGUID: NzvHi77uTNyBMKllkfv4uw==
X-CSE-MsgGUID: 5p+L3HThSbiDY3o8otzHiA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492671"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492671"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:04 -0800
X-CSE-ConnectionGUID: BH8PWnK7R3ae5IdvKikPxg==
X-CSE-MsgGUID: 351RHWB6QXeNoNZ3A4ktkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690411"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:03 -0800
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
Subject: [PATCH v2 07/23] perf/x86/intel/uncore: Consolidate ICX CHA ops onto SNR CHA ops
Date: Wed, 30 Dec 2026 09:20:01 -0700
Message-ID: <20261230162017.511945-8-zide.chen@intel.com>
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

ICX implemented a dedicated icx_cha_hw_config() and
icx_uncore_chabox_ops solely to index icx_cha_msr_offsets[]. However,
uncore_msr_box_ctl() already handles both scalar msr_offset (SNR) and
array msr_offsets (ICX), and ICX uses the exact same +5 offset from
BOX_CTL to FILTER0 as SNR.

Derive FILTER0 dynamically from uncore_msr_box_ctl(box) in
snr_cha_hw_config(), consolidate ICX onto snr_uncore_chabox_ops, and
drop the redundant icx_cha_hw_config(), icx_uncore_chabox_ops, and
ICX_C34_MSR_PMON_BOX_FILTER0 definition.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 33 ++++------------------------
 1 file changed, 4 insertions(+), 29 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index f6c2f87a8177..d83f9f0e22e8 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -425,7 +425,6 @@
 #define ICX_C34_MSR_PMON_CTR0			0xb68
 #define ICX_C34_MSR_PMON_CTL0			0xb61
 #define ICX_C34_MSR_PMON_BOX_CTL		0xb60
-#define ICX_C34_MSR_PMON_BOX_FILTER0		0xb65
 
 /* ICX IIO */
 #define ICX_IIO_MSR_PMON_CTL0			0xa58
@@ -4529,8 +4528,9 @@ static int snr_cha_hw_config(struct intel_uncore_box *box, struct perf_event *ev
 	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
 
 	if (event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN) {
-		reg1->reg = SNR_C0_MSR_PMON_BOX_FILTER0 +
-			    box->pmu->type->msr_offset * box->pmu->pmu_idx;
+		/* FILTER0 is at the same offset from BOX_CTL on SNR and ICX. */
+		reg1->reg = uncore_msr_box_ctl(box) +
+			    (SNR_C0_MSR_PMON_BOX_FILTER0 - SNR_CHA_MSR_PMON_BOX_CTL);
 		reg1->config = event->attr.config1 & SKX_CHA_MSR_PMON_BOX_FILTER_TID;
 		reg1->idx = 0;
 	}
@@ -5139,31 +5139,6 @@ static u64 icx_cha_msr_offsets[] = {
 	0x1c,  0x2a,  0x38,  0x46,
 };
 
-static int icx_cha_hw_config(struct intel_uncore_box *box, struct perf_event *event)
-{
-	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
-	bool tie_en = !!(event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN);
-
-	if (tie_en) {
-		reg1->reg = ICX_C34_MSR_PMON_BOX_FILTER0 +
-			    icx_cha_msr_offsets[box->pmu->pmu_idx];
-		reg1->config = event->attr.config1 & SKX_CHA_MSR_PMON_BOX_FILTER_TID;
-		reg1->idx = 0;
-	}
-
-	return 0;
-}
-
-static struct intel_uncore_ops icx_uncore_chabox_ops = {
-	.init_box		= ivbep_uncore_msr_init_box,
-	.disable_box		= snbep_uncore_msr_disable_box,
-	.enable_box		= snbep_uncore_msr_enable_box,
-	.disable_event		= snbep_uncore_msr_disable_event,
-	.enable_event		= snr_cha_enable_event,
-	.read_counter		= uncore_msr_read_counter,
-	.hw_config		= icx_cha_hw_config,
-};
-
 static struct intel_uncore_type icx_uncore_chabox = {
 	.name			= "cha",
 	.num_counters		= 4,
@@ -5175,7 +5150,7 @@ static struct intel_uncore_type icx_uncore_chabox = {
 	.event_mask		= HSWEP_S_MSR_PMON_RAW_EVENT_MASK,
 	.event_mask_ext		= SNR_CHA_RAW_EVENT_MASK_EXT,
 	.constraints		= skx_uncore_chabox_constraints,
-	.ops			= &icx_uncore_chabox_ops,
+	.ops			= &snr_uncore_chabox_ops,
 	.format_group		= &snr_uncore_chabox_format_group,
 };
 
-- 
2.56.1

