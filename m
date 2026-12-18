Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563444;
	b=uiRHAZ3BJipwfySaIqkOFIJNqomq54lMR4P2zwSazGT1+HwTVmxCvZRY/qPewz0Zjg50
	 NH8AwKgoXXmT4T6InTdN1KBytnyZOANHPgDnWDBkZ34xfOLuyWYR2d7cNYGQFLP9wTsuO
	 MDfCnJV2PhiN8EgcrSQOnND/ZTEtIxTLMA8+WadzB8cSTof8NAh9dt/bX4vdpCuorgR+V
	 DFMy/+I+JvbDEUXDjHJJZTIKIF+HRcI2H/X+Ka8+LSSgRBUicMPaf+YGvU295C7xH195J
	 olwKRtVkRlxOA2h07gEK4YGjUfa0uLXhkFqEoJ5q8+/4q4PsVFRWxHQGoaUA1Om67EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563444;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oY1LyfNd9Lrq62bI5hNTX+266qXG6PiROR7R29DAk4c=;
	b=sZrmKwMbm/Eijy2McqcQQuPY0MpNfDuaX0oYwNoz6S7UY0i40mgr82BEEeJd3PMwXQnI
	 ssbh4WUAIipX6F1u7z3pNF5JcTuWaYctd3GupYZJiHMzO02PXNyAkMJTVDxqEEA9c4Aag
	 dtnCSByYxQ/ZH/WYE9aW9XWVkE8Plr4trovhZbapBXgXqRvoo3F5U30nPBaH21tIGu0Bk
	 jYW8860gNa9FVAxYaCEiSYJGLxfzkvSd3Lk408mBWYBGa4psVm4WFnbQtfB/ZBNzpryqw
	 AjetbtyaZhuuCiA4XmnEJVv4mGq1cFJ5aIHG6uO0qcSeUfRl+qPrcBV6kRAcZr7FbYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="L3XRpqJ/";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED23F606A68C;
	Fri, 18 Dec 2026 03:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED23F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L3XRpqJ/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563444; x=1829099444;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=oY1LyfNd9Lrq62bI5hNTX+266qXG6PiROR7R29DAk4c=;
  b=L3XRpqJ/Q4uHc2sWCCtR+0hIAfr57ajdgHYhyR7xuI/VuMztbfhFkIhP
   9yVU2hQSlc+9OFWwGhzWBZqw1yxKJHmI7ARAUqNa2B+WBMdW8VbEEO/iV
   EctJVNdazosfEAII+d9K6IDsf/Sdhnuqod1of9cRcu1zOTDwBgp6FjUKp
   2UFDONCyoI7Eg13K3p6zkB7TEfgeu2vVMBs2LPPAoEOyXGi/ilawobuHU
   LDjyiZMqrNFl2U42E6qdZ41i8YpZvPAyGMTGwQRrjsIbHB11/76ORROAf
   vZubVFXxkjTXWuYeIBeREwBEIFaL8ruTQccPE+R7bQIBl3z8QQYqGn2QU
   A==;
X-CSE-ConnectionGUID: GqxiPu7cTMWgtHkREr3Gzw==
X-CSE-MsgGUID: DGQ2GbNxSGW5dCAPspIK9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845446"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845446"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:34 -0800
X-CSE-ConnectionGUID: OWV4L2BnSXGoYZXti8X1nA==
X-CSE-MsgGUID: 9wXOrzW3TzKaivO6Tn3ixg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627766"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:33 -0800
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
Subject: [PATCH 04/23] perf/x86/intel/uncore: Fix SKX CHA TID filter domain index
Date: Thu, 17 Dec 2026 19:58:20 -0700
Message-ID: <20261218025839.6536-5-zide.chen@intel.com>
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

In skx_cha_hw_config(), the TID filter domain index was set to
SKX_CHA_MSR_PMON_BOX_FILTER_TID (0x1ff). However, the constraint
allocator __snbep_cbox_get_constraint() treats reg1->idx as a bitmask
of logical filter domains (bit 0 for TID, bit 1 for LINK, bit 2 for
STATE, etc.).

Setting 0x1ff claims ownership of all filter domains, preventing
concurrent events on the same CHA box from using other filters and
forcing unnecessary event multiplexing. For example:

  $ perf stat -a \
    -e uncore_cha_0/event=0x35,umask=0x31,tid_en=1,filter_tid=0/ \
    -e uncore_cha_0/event=0x34,umask=0x31,filter_state=1/ \
    -- sleep 1

Without this fix, the two events time-multiplex (~50% time each)
instead of counting concurrently at 100% time.

Set bit 0 (idx = 0x1) for the TID filter domain so that a TID filter
event on SKX claims only the TID filter domain instead of all of them.

Fixes: e324234e0aa8 ("perf/x86/intel/uncore: Fix filter_tid mask for CHA events on Skylake Server")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index cd2676bb76ed..626cc4ed063d 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -3573,9 +3573,13 @@ static int skx_cha_hw_config(struct intel_uncore_box *box, struct perf_event *ev
 	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
 	struct extra_reg *er;
 	int idx = 0;
-	/* Any of the CHA events may be filtered by Thread/Core-ID.*/
+
+	/*
+	 * Any of the CHA events may be filtered by Thread/Core-ID,
+	 * which corresponds to filter domain bit 0.
+	 */
 	if (event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN)
-		idx = SKX_CHA_MSR_PMON_BOX_FILTER_TID;
+		idx = BIT(0);
 
 	for (er = skx_uncore_cha_extra_regs; er->msr; er++) {
 		if (er->event != (event->hw.config & er->config_mask))
-- 
2.56.1

