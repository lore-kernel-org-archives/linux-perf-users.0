Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563444;
	b=swwvYiRzx7CuflLh9Lry7ojaR/2HXrZotUuUC3icogeJ5ZZXC9N5yvw0GBypNCGZBv+x
	 Ja3v9aWX6DdsLjOXdpTY9CFyaZdMgrJcq+0m+44QyA34G5/p45AZ2EiybgI0cinPpQJ+6
	 CimpgO2VJWxXledpSxuv1SiMKHQZa2BQGAWQ9cHVh+y2G5h7xFEw0hy83FYzrJwtPdAPm
	 rJpMxaE45g0ET8p0SPpwDz7ShHidzOCwCLsej5gQNbZ2OKrl7zgi7DBPlePRnq1feCI+2
	 uHV8Lv9kUQRIy/wXtk744QLrNMQ8i0Pto8t8mSJMDZbj/boy191Wx27nYXzbJbAXCvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563444;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PEdzVQVBBxr5ZBslLOSVp1cZdKvtjlERuu4ukSVP+C4=;
	b=gn9nlEccFym8PhKK1YYcyjQy4+VJog4GJ+Uw5aa4lLs8+0JX/TSxnMuCZuEugtDDWMNs
	 XQlVQnIPo1e3hrw/qrHQit+7BXMCSqdyoYbq6gDRYJ+YF3OK2RUwrzjPq4w3rprvKs5Cv
	 9aG8KqGLTK5fLlcYXQsIR3MWLFtBK9rg5tUnl+nTyMllUETXCZdykdo+TRVzEKg7PbSiu
	 hElZTxhCcN8z1dQEL7NwiS5gv0fvhF7f5hfzRjOY91pwPSDgYBsf8UJ8ai4CluMWsPe2w
	 Ap9M7gj3KbOl5aMujWsNu0tJCt3O3j9zHnCcGkDzhbpsvI8Bv+8nV4z4RJT1GFqpB3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j7EoaXuh;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16842606A691;
	Fri, 18 Dec 2026 03:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16842606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j7EoaXuh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563444; x=1829099444;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=PEdzVQVBBxr5ZBslLOSVp1cZdKvtjlERuu4ukSVP+C4=;
  b=j7EoaXuhfeJtKQphE6r53txwpFHdUF7uxtSs8aID03H4hoUvnNlJy3ar
   iHdBMh1Yw/i7npqoUaL7/CjcIUAWN3DOAF1NPzOR0jAyMSjNA+q7WAr6t
   +XcRJiTh2GMiTELDB6R70TxBk1oWhMMkacRKKcxpDdPLM+0cIddAnpKzR
   8X5Wfqc2Cb0yUa1Aa5MXggbx94MYkiBv4Eu3avxsO+zO63fa/Wl+NAKOi
   23PX2UQUFtvxGIv4acPzrG7IQ5QQOQ4zjkrhGID5WCjlKCYZ3aUMAT9qU
   vJaK3/mzbJ8y6yeIOWRifPaESxy2BnBCF5cJ+awGG+5QG+emnML2csksL
   g==;
X-CSE-ConnectionGUID: AyDA1WrGSteTvdWff6oTeA==
X-CSE-MsgGUID: LJJzdxErTxC2VH+mTPyHFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845456"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845456"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:35 -0800
X-CSE-ConnectionGUID: rY+QY8WEQiqQi/iCbQkFeA==
X-CSE-MsgGUID: AHHVTguHRq+Vrc9X/w6cnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627773"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:34 -0800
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
Subject: [PATCH 06/23] perf/x86/intel/uncore: Program SNR CHA FILTER0 only on tid_en
Date: Thu, 17 Dec 2026 19:58:22 -0700
Message-ID: <20261218025839.6536-7-zide.chen@intel.com>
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

In snr_cha_hw_config(), FILTER0 is programmed unconditionally even when
tid_en is 0. As a result, events that do not use thread filtering write
their config1 into FILTER0 on enable, issuing redundant WRMSRs and
clobbering the active TID filter of sibling events on the same box.

Only program FILTER0 when TID filtering is requested.

Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 37933f94c278..1dd0707b6de5 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4528,10 +4528,12 @@ static int snr_cha_hw_config(struct intel_uncore_box *box, struct perf_event *ev
 {
 	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
 
-	reg1->reg = SNR_C0_MSR_PMON_BOX_FILTER0 +
-		    box->pmu->type->msr_offset * box->pmu->pmu_idx;
-	reg1->config = event->attr.config1 & SKX_CHA_MSR_PMON_BOX_FILTER_TID;
-	reg1->idx = 0;
+	if (event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN) {
+		reg1->reg = SNR_C0_MSR_PMON_BOX_FILTER0 +
+			    box->pmu->type->msr_offset * box->pmu->pmu_idx;
+		reg1->config = event->attr.config1 & SKX_CHA_MSR_PMON_BOX_FILTER_TID;
+		reg1->idx = 0;
+	}
 
 	return 0;
 }
-- 
2.56.1

