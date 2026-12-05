Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441669;
	b=PH7VqyfSx/GdO4o0Ip/i2y0V6fSrJd7Fo+lobYcCstNm50fZs8lr2WE75qoMgvm3ZkUn
	 NQ6jdJiNIVLo84t8rIbgjeyV3d0VTbLkUBMAld4QGJEcGAYqc3J58vZv/k/xI+XxJUOab
	 bQ1rWkYK1t20QodSusUbFkJ3eGXi6yjKjWgwi2zrmEKbzrvgnoP07PT1cw7MJ3bEO6xGI
	 hUCJrYv3/hB/zTA2ylCN5c82RHvG4vIV4unJXfAQQwgZ2C9lAyljN2l6Q6oz4jQYiE/sE
	 OPRX/yBPoIwmjpO86qT9l27CY8/QQLe6tPjHh3/L8JM1UJJPZxCtOYDbmts6A4fsmpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441669;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0k4LWhFoXI7goQ3xpgisf3kwteXWky89Urq+ICnZr10=;
	b=B0NagrN74vipUM+Hlk+ISr7w7c+nFMb1jAX/P+VgEm/EaB8oLv3LKb8OBPNA7nx+c5F8
	 qIGnTCJIkylDCYdYK5hYCzB7SN8wajAITaPzrs6ydb/zaTpMxIeH8otvT+jwQT8mkVlBt
	 yr/hFMDq09w9o4gtFcNTw7J5Pm8lDOO8ecsbXVOpH+Dnsigu6s/m4r1cy9Zia7BzRgX4z
	 WzFGlNRLU4UBUsKJi/vqtTpe82r6arUihPk/lp/uy5B9WuHbaGhPdVcttdRukNMliQV2l
	 dd7T7mlYRzAJXmOY4BH5k/c61EjXSH3gKZa2w4R984NEvwLFeNl4nw02UXE5nuy+O8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k8wfJSHV;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F7C606A32D;
	Sat,  5 Dec 2026 03:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F7C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k8wfJSHV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796441669; x=1827977669;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0k4LWhFoXI7goQ3xpgisf3kwteXWky89Urq+ICnZr10=;
  b=k8wfJSHVuA/GpM5qxRoOm17MDtvUPJKkXoJASqtsEkTP3JXjStY43ECm
   +It0ub18iEtqogiP5K5WGFuRtCj0lQ26CGQ7I8aHlu/FW7fphL/BEJwlY
   vi6Erz2XG8gJhl82EMmRgEbk/qzPYUz+99/phWiZ2bjONNUMDLUrmUHML
   /gVA2r1dwYgRo3Dofp0Jxq3F4pzGWwcdTpwe37S/vCWA9b5avB6idIMG3
   YsaIGiOcTI5FpJsrKc/u/Bb1pssUT9q4ZpOWFWWwbyjp5Vvwk0xL2Zptd
   Cu+DFUVgJ4jj2xitNMWCpHNmjc16mzt2WNE7aD80m7cCe3v+vIVfD8S6K
   w==;
X-CSE-ConnectionGUID: 6bsFrZBUSGCfjKaA/BcFcQ==
X-CSE-MsgGUID: y/E/oUPsTOyoK3DkMUkEuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5439691"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5439691"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:28 -0800
X-CSE-ConnectionGUID: rOi5W0VaSm+UMsgtXQdfEQ==
X-CSE-MsgGUID: hJ1IDplDQUi5pM6baAvhdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14787679"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:27 -0800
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
Subject: [PATCH 01/12] perf/x86/intel/uncore: Fix PCU filter band mask calculation
Date: Fri,  4 Dec 2026 20:22:42 -0700
Message-ID: <20261205032253.258646-2-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205032253.258646-1-zide.chen@intel.com>
References: <20261205032253.258646-1-zide.chen@intel.com>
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

In hswep_pcu_hw_config() and snr_pcu_hw_config(), the filter band mask
is calculated as (0xff << reg1->idx) instead of
(0xff << (reg1->idx * 8)). Consequently, bits 9-15 of filter band 1 are
dropped, and filter bands 2 and 3 are completely cleared to zero.

Fix the shift calculation to (reg1->idx * 8) in both functions, and use
0xffULL to ensure an unsigned 64-bit mask. Also use 0xffULL in
snbep_pcu_hw_config() for consistency and to avoid signed integer
overflow when idx is 3.

Fixes: e735b9db12d7 ("perf/x86/intel/uncore: Add Haswell-EP uncore support")
Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 1b460cf27a10..36f56163e07e 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -1130,7 +1130,7 @@ static int snbep_pcu_hw_config(struct intel_uncore_box *box, struct perf_event *
 	if (ev_sel >= 0xb && ev_sel <= 0xe) {
 		reg1->reg = SNBEP_PCU_MSR_PMON_BOX_FILTER;
 		reg1->idx = ev_sel - 0xb;
-		reg1->config = event->attr.config1 & (0xff << (reg1->idx * 8));
+		reg1->config = event->attr.config1 & (0xffULL << (reg1->idx * 8));
 	}
 	return 0;
 }
@@ -2853,7 +2853,7 @@ static int hswep_pcu_hw_config(struct intel_uncore_box *box, struct perf_event *
 	if (ev_sel >= 0xb && ev_sel <= 0xe) {
 		reg1->reg = HSWEP_PCU_MSR_PMON_BOX_FILTER;
 		reg1->idx = ev_sel - 0xb;
-		reg1->config = event->attr.config1 & (0xff << reg1->idx);
+		reg1->config = event->attr.config1 & (0xffULL << (reg1->idx * 8));
 	}
 	return 0;
 }
@@ -4763,7 +4763,7 @@ static int snr_pcu_hw_config(struct intel_uncore_box *box, struct perf_event *ev
 	if (ev_sel >= 0xb && ev_sel <= 0xe) {
 		reg1->reg = SNR_PCU_MSR_PMON_BOX_FILTER;
 		reg1->idx = ev_sel - 0xb;
-		reg1->config = event->attr.config1 & (0xff << reg1->idx);
+		reg1->config = event->attr.config1 & (0xffULL << (reg1->idx * 8));
 	}
 	return 0;
 }
-- 
2.56.1

