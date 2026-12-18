Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563443;
	b=PQrvgRo0inbE2/Y0Uh7auR4xRGk4iVoZWdUvBuxkMJGlKhwwPEErOQn1C0Tn9IFvbVS9
	 Al1r5i/a1RNbWW6uA0d7TnLax/YpMPjk+tc3fqiROw7TugieUcQF4UiSXUL5gtgTIrPW4
	 PCTFYe9LSbPSUVBdLPeKY3oOgcq8fNBKAFcdnHcK+x+S6L0UlB7E6HyosKGi6Luk83nQe
	 Ko4MjcpSLO/TLaccIu5oGM+wU5GzyjQr8QSt5hPV4hHZ1lr73kvSpylh0yW/EiuTBrSEY
	 2P9LH5+ewYgJZme7b2pXQ6E5VIrrUOyK86mlMDHU1shfY8OL9IRNPZ0kRG+LxBnUoug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563443;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RoAvdpSPrAGMoqzfb1QFyqmfwvjuoJ4lzjv1J5OrGDU=;
	b=T8C6dkCd2VQwAkAL5HfF/jxJ8iumvJLc+gTMHhlGBFOcNKEODZh9IZQSXm8Q4Ly0NVtY
	 4439FfFT2RgxWepR3q7AegupzcpN1uEO/pXUT/inIoz4gXdqzKBOcOMbWQrzysqFRCQyv
	 9rpzBpoECrPyzrV627FlwphLk/zTxxh1ZIGBTckV6dQGSteGp0IUUn+tJpcAy2m5L5i4d
	 IG3/okaM2DC35Y0oUWiI5MedH+XMm3+XOa6tEO/pr5FMsLOR0UB/CezrlBLrdyE8KhEjF
	 6NnDnAhBOiz4iZl2P80XQ7s+L1s53zl8YLjC5p5g3h7Pm10Guu2cOR0JRKe6RkOdUhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PlMESKrF;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A74606A33A;
	Fri, 18 Dec 2026 03:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A74606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PlMESKrF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563444; x=1829099444;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RoAvdpSPrAGMoqzfb1QFyqmfwvjuoJ4lzjv1J5OrGDU=;
  b=PlMESKrFHr3lntBlPur1tWMurhf3/XC3sfVdqmuI1sUUejMnanzKRWWa
   CUb9NHZeHfhVP+IwgjpPlB4QdfOZKFZ1wNOavJaNoTh+BqLyUA/cy3TU4
   ZLKSVOyDOsOWxwRTUDbfOD5EOjNvgDsPEIn6sRvU8WNUVxm9llSO73bjR
   DuxH1MMOin8FXaPt6ZcoYOsXRyZDbbzXjEN5T86KoVIKoEA9v8qevccLk
   JpPMMx/2I4IRgH2T7H0vHJL9Ewr63NSvV4N3myxJ/ytqneSkKc82ofmFd
   4lx55ShIJzD0EpecjqqEN0tYownYceUJLjWCm7FKwgiWEGaCzceyn6cOB
   w==;
X-CSE-ConnectionGUID: 5IN4dI3ERhG/0YBb8lVDqQ==
X-CSE-MsgGUID: zcZt1mtdRveHAD2YjAmu+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845436"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845436"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:33 -0800
X-CSE-ConnectionGUID: Hg7yUG3TQ4Wp+ErHdDjoJg==
X-CSE-MsgGUID: oyZWPiY4QRmTWw3/u1MYMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627759"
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
Subject: [PATCH 02/23] perf/x86/intel/uncore: Fix SKX PCU threshold format and event mask
Date: Thu, 17 Dec 2026 19:58:18 -0700
Message-ID: <20261218025839.6536-3-zide.chen@intel.com>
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

skx_uncore_pcu mistakenly used thresh8 (config:24-31) instead of thresh6
(config:24-29), overlapping occ_invert (bit 30) and occ_edge_det (bit 31).
In addition, its event_mask was set to SNBEP_PCU_MSR_PMON_RAW_EVENT_MASK,
which silently dropped umask bits 8-13 and threshold bit 29.

Because snr_uncore_pcu shares skx_uncore_pcu_format_group (and ICX
directly reuses skx_uncore_pcu), Snow Ridge and Ice Lake server are
similarly affected by the invalid threshold format.

Use the correct 6-bit threshold format and the full raw event mask.

Fixes: bab4e569e80c ("perf/x86/intel/uncore: Fix Skylake server PCU PMU event format")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index f9d7a579373b..4d6f92a196ad 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4069,7 +4069,7 @@ static struct attribute *skx_uncore_pcu_formats_attr[] = {
 	&format_attr_umask.attr,
 	&format_attr_edge.attr,
 	&format_attr_inv.attr,
-	&format_attr_thresh8.attr,
+	&format_attr_thresh6.attr,
 	&format_attr_occ_invert.attr,
 	&format_attr_occ_edge_det.attr,
 	&format_attr_filter_band0.attr,
@@ -4098,7 +4098,7 @@ static struct intel_uncore_type skx_uncore_pcu = {
 	.perf_ctr_bits		= 48,
 	.perf_ctr		= HSWEP_PCU_MSR_PMON_CTR0,
 	.event_ctl		= HSWEP_PCU_MSR_PMON_CTL0,
-	.event_mask		= SNBEP_PCU_MSR_PMON_RAW_EVENT_MASK,
+	.event_mask		= SNBEP_PMON_RAW_EVENT_MASK,
 	.box_ctl		= HSWEP_PCU_MSR_PMON_BOX_CTL,
 	.num_shared_regs	= 1,
 	.ops			= &skx_uncore_pcu_ops,
-- 
2.56.1

