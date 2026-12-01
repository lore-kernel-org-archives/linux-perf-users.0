Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086012;
	b=BoJ3bPhnqvWh5AJgtff8oUBH58Vx/9fkoQWYP+m5RxjfI2iGRwVhBnMFDPElR6yA3I7S
	 fTpHkdUy6HitwxFgBYwjWo/vHhp9X+RMuK7Y/02k8a/CB6L/PmR7VhBNXZ/+rysnZcVfX
	 sInA2tYApFnn0V5T/X0MxWcYiFzGOMEC5cU8SMBGvbURAKSV1i0Z82qlf36ZrvPDHw+Dp
	 B2n+kWYTFlmfJSmkUWStGh//X1W/KMQE/ius1VDpcInk2Nplj11mxbKnxkCtwc7V4s9vP
	 R0gbL67eG6r07saiqBMm7hoJNhJMA0a2nlC3bznXkXi73RKuYUDJJkFx9AJBOsgudUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086012;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kkbreAad5XhVvTFuxV1Mfu16thde0nJmV0j+dZ73I7c=;
	b=hH68ol0CFAhod17aGmWZJ91V7LuTGDKrFc8/rxwz14rLSEBVxMBzt13Qx7u0vegecb93
	 LekAIVfElAbSFJM4Pr+2FVNHAgHc7/3dDLWDCsQnsPk21uZCuhWjiI/VjMNRva15r6wyE
	 m9465ZUiQsKx+wlyEt+x2grTQEqL13CRXiStIrIvij7Y6UFp4sYh9ASyK0FsBBASsPmTh
	 FWR0d/GBmswPdFDyaxWWd3a0DCQGwv/rasMXIEozyOLNGraaDMjvgXid2KaN+HcHFrfeZ
	 dqKED7qy3uok+5v61RMaTUudfzMYx8sC0Q1Da7zZBBvc8rSDIHASGEM7RUJw7wEJDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mX4jF38T;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F03606A320;
	Tue,  1 Dec 2026 00:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F03606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mX4jF38T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796086012; x=1827622012;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=kkbreAad5XhVvTFuxV1Mfu16thde0nJmV0j+dZ73I7c=;
  b=mX4jF38ThCjw8OVBlLuaBk3G7VrV2lwpmyBSbZtz0PA8AjVjjO6YlJ3j
   CBp8+Lc/GATlCbUkM3Lt6DEUteDhLqIL91Hfs9TIg8i05PphwC44/sKEM
   lA0uCv+i5fQWb9y5LQihrEfHIPTX3qcP2sCrYWmzXokIw5pgPWIdMPb8a
   C9CL9DaumjegMkRruvjo8cVhmK9WZzK7HAmCptHE9iIA/bQeurSCs8aK9
   flSowUfod/v3fBKDXrOpQ6hOe9OxqHlQiY8TRQcnbNEdir2CZCyj7F6+N
   uuQOWxTbrshBRi8C5iX+d4jkVSefUvEK0TfTekWlfHgV8ANVtwL64zZHq
   A==;
X-CSE-ConnectionGUID: Achw52UuT3iWouC6XQPLFQ==
X-CSE-MsgGUID: SO6vL6F/T5KlMxgTNKvfRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4846092"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4846092"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:46:52 -0800
X-CSE-ConnectionGUID: tTieeZtnQUKOkmGTP79yiQ==
X-CSE-MsgGUID: EX7iTYM3S0+my54P8LkbYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13678893"
Received: from spr.sh.intel.com ([10.112.229.196])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 16:46:45 -0800
From: Dapeng Mi <dapeng1.mi@linux.intel.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Andi Kleen <ak@linux.intel.com>,
	Eranian Stephane <eranian@google.com>
Cc: linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Dapeng Mi <dapeng1.mi@intel.com>,
	Zide Chen <zide.chen@intel.com>,
	Falcon Thomas <thomas.falcon@intel.com>,
	Xudong Hao <xudong.hao@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [Patch v2 15/16] perf/x86/intel: Reject ACR/arch-PEBS events with sample_period > 2^32
Date: Tue,  1 Dec 2026 08:37:07 +0800
Message-Id: <20261201003708.1806748-16-dapeng1.mi@linux.intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201003708.1806748-1-dapeng1.mi@linux.intel.com>
References: <20261201003708.1806748-1-dapeng1.mi@linux.intel.com>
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

Currently, the *_CFG_C MSR only features a 32-bit reload value field. If
the sample period of an ACR or auto-reload arch-PEBS event exceeds 2^32,
the intended 48-bit reload value (-hwc->sample_period) is truncated to
32 bits when programmed into *_CFG_C[31:0].

Upon counter overflow, the hardware unconditionally 1-extends these 32
bits to 48 bits. Because the upper 16 bits of a 48-bit two's complement
value for periods > 2^32 are not all 1s (for example, for a period of
2^32 + 1, -P is 0xfffe_ffff_ffff), the hardware's 1-extension corrupts
the reload value, causing the counter to reload with a bogus value
(such as -1).

Fix this by rejecting ACR and auto-reload arch-PEBS events with a sample
period > 2^32 in intel_pmu_hw_config(). Additionally, enforce a similar
period check in intel_pmu_check_period() to prevent invalid configurations.

Opportunistically enforce ACR event sample period validation: an ACR event
with 'config2' set must have a non-zero sample period.

Fixes: ec980e4facef ("perf/x86/intel: Support auto counter reload")
Fixes: 52448a0a7390 ("perf/x86/intel: Setup PEBS data configuration and enable legacy groups")
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/core.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 9906eaaef49c..519ef122c1a3 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -4995,6 +4995,9 @@ static inline int intel_set_branch_counter_constr(struct perf_event *event,
 	return 0;
 }
 
+/* The *_CFG_C reload field supports sample periods up to 2^32. */
+#define MAX_CFG_C_RELOAD_PERIOD	BIT_ULL(32)
+
 static int intel_pmu_hw_config(struct perf_event *event)
 {
 	int ret = x86_pmu_hw_config(event);
@@ -5036,6 +5039,10 @@ static int intel_pmu_hw_config(struct perf_event *event)
 						pebs_cap.pdists : pebs_cap.counters;
 			if (cntr_mask != pebs_mask)
 				event->hw.dyn_constraint &= pebs_mask;
+
+			if ((event->hw.flags & PERF_X86_EVENT_AUTO_RELOAD) &&
+			    event->attr.sample_period > MAX_CFG_C_RELOAD_PERIOD)
+				return -EINVAL;
 		}
 	}
 
@@ -5139,6 +5146,7 @@ static int intel_pmu_hw_config(struct perf_event *event)
 		bool has_sw_event = false;
 		int num = 0, idx = 0;
 		u64 cause_mask = 0;
+		u64 max_period;
 
 		/* Not support perf metrics */
 		if (is_metric_event(event))
@@ -5152,8 +5160,14 @@ static int intel_pmu_hw_config(struct perf_event *event)
 		if (event->attr.config2 && event->attr.precise_ip > 2)
 			return -EINVAL;
 
-		/* The reload value cannot exceeds the max period */
-		if (event->attr.sample_period > x86_pmu.max_period)
+		/*
+		 * An ACR event must be a sampling event, and its sample period
+		 * must fit in the *_CFG_C reload field.
+		 */
+		max_period = min(x86_pmu.max_period, MAX_CFG_C_RELOAD_PERIOD);
+		if (event->attr.config2 &&
+		    (!event->attr.sample_period ||
+		     event->attr.sample_period > max_period))
 			return -EINVAL;
 		/*
 		 * The counter-constraints of each event cannot be finalized
@@ -6727,7 +6741,18 @@ static void intel_pmu_sched_task(struct perf_event_pmu_context *pmu_ctx,
 
 static int intel_pmu_check_period(struct perf_event *event, u64 value)
 {
-	return intel_pmu_has_bts_period(event, value) ? -EINVAL : 0;
+	if (intel_pmu_has_bts_period(event, value))
+		return -EINVAL;
+
+	if ((event->hw.flags & PERF_X86_EVENT_AUTO_RELOAD) &&
+	    x86_pmu.arch_pebs && value > MAX_CFG_C_RELOAD_PERIOD)
+		return -EINVAL;
+
+	if (is_acr_event_group(event) && event->attr.config2 &&
+	    value > MAX_CFG_C_RELOAD_PERIOD)
+		return -EINVAL;
+
+	return 0;
 }
 
 static void intel_aux_output_init(void)
-- 
2.34.1

