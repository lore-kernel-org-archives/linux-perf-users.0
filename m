Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648385;
	b=rOFh/Os0dTbqr4k7G+Dapy7OUCILjYUtNS4If121qsDezjqmLHgiXgTTtJdshdJmNvyn
	 TBsq+lQOiWhYfQhrH410KbDqdrrufBsmlXIAGn7Memnu+jsboWoo1mPXQIInMM/Wb3Cmc
	 G/0YF0q6kaUPoTeAp+wR5AGSQK/VZnnzbmys11HulQdnm/NBhANY8ee8h51CaICEax58V
	 RKq6K0N0XyccyJd2isbAdmpcXN6WOPbba3ElAh41P9PmjRx1S8L+CFnp22R3um64VtgO1
	 5W4lBSz2tyUcfHPU4D6HOCgFGMjlGLNougeMHU8sSMSNszmWb/TMsShr0ipJ/LFmpbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648385;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N1sYRaEpc2H3VgolLogDEP5hfmdjiZamrd4fegk6k3w=;
	b=o3moxPxlqyjMVx7dRusTQdC8HMDvk63RnEnIfO6VSslQOhVhDs0UnxqxS4xrdSCyxGGd
	 WKEJ+pzp83iu3Ky9YhZDOdkfX//cjsCXfLY2Bsr7UBNL4pljxxMDvO+lg/O8yPogXYQGb
	 RYKNXtnScjHQWoLD7CrzlqW8gO9YRlnrfLLF2bxcIxvevi8+isOYQPG9/DbR6p8YGIA4Z
	 2kctbvXniRT5oSGbBGXnWF8Pr7rTiPlJr0VNPwDRV23z29L3p9QR4oPPGmeR3oOtj2LiZ
	 v/myf0JR8oSEs78a+nlcr21qvUIp++uI2tCcRDtnJgqgZVJAktulI+oLyIJAKdHy7tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="f/RBAPzM";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08DD606A6B5;
	Wed, 30 Dec 2026 16:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08DD606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f/RBAPzM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648385; x=1830184385;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=N1sYRaEpc2H3VgolLogDEP5hfmdjiZamrd4fegk6k3w=;
  b=f/RBAPzMj3wz/v543wxBfEdz4WJqLYzSR6UuqbO45Bu68qmM4wP81yal
   KkBcgHh8RysVPnd5spTfdubKDVtSnxktXerlj9rfvk2VUCFncAZ09nZvz
   g+zi8dQml/ltWtAPrleuPTdN9C0O9Z9zUQZtsiv9MaXyyRWp8xnqgmvW4
   28W/oo+IvAwhcWneBC4IqwN/g9iCrbUPdv1fSC03A8U6Gha+wPbOa5Yn0
   gG3bEUE4BJmTelQgEHjlBiVSlwvh4U9s78dev1Mx7qzOlkb6mH7/pJEsa
   DtVqasFFVB/t8THcXlTI7GFXFBCUoX/owmWqkeGsttBetwL289YQECnxz
   w==;
X-CSE-ConnectionGUID: UlFCGlXGSYud+E0LyxC9Jw==
X-CSE-MsgGUID: +0inIYxhRpiUWnKa9fMw0g==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492669"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492669"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:03 -0800
X-CSE-ConnectionGUID: pf9Y7s8KTYmMhkNd2IyIiA==
X-CSE-MsgGUID: dYRs2INxTO6mPd3kI8LBZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690407"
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
Subject: [PATCH v2 06/23] perf/x86/intel/uncore: Program SNR CHA FILTER0 only on tid_en
Date: Wed, 30 Dec 2026 09:20:00 -0700
Message-ID: <20261230162017.511945-7-zide.chen@intel.com>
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

In snr_cha_hw_config(), FILTER0 is programmed unconditionally even when
tid_en is 0. As a result, events that do not use thread filtering write
their config1 into FILTER0 on enable, issuing redundant WRMSRs and
clobbering the active TID filter of sibling events on the same box.

Only program FILTER0 when TID filtering is requested.

Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index a21c733133ac..f6c2f87a8177 100644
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

