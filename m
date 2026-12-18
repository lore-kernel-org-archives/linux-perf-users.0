Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563445;
	b=cpyngk4gG/RU65uT03/KlhNeEkG7bf0Y1S0csXwWSqxlUKK8t+wRkf0y/rwPJwdk1cyK
	 wqBHnV43fHZukbEQiUxdiIzlDpR98Y+JrapD8vns1j/td9tS6+F1J+jmabyfVV9gfKfep
	 z2WZnaJVWyG1Ym9GiQAjCk1lGF7p4ich7ugbY4pk/wl3877DHVF081DuVUtcD3+WrdWs4
	 HQojKGE8oyJ7nnLEmIwULKgQdmz2sJkPzRSd3DR1abVvTDGsa1H11gTt/b9HdvdI3D9lP
	 6RuuMw5je0aLGrn3sfiOpaE7n61RiELu24uh2UkiZ1MIO4hSVTlQXHc/M/KCbZeeMQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563445;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J1TBkwUK2QOO9f4hcQalQ96cyw67a3SaUCP5u5DfAlc=;
	b=Pip1kuIiyz++sjCH4apHXHx+QpvP8E8tEdjtY5GZ8Glm1ly8dYFoXW0QnIMGGxiPFDhJ
	 SwqQOXHtTZcjWPF3wCSmyK6Pwfft0ftZfC6FFjZpOhPazTqAMHpp6Ystd/QsZrKG8VuoF
	 5NuxCfxOOmNQPG9zFb7pSubln6VRnTmft5JHqM2IZ17Bx4cELR1FRvbHhQe/lw4wd/u5n
	 gqiTtTiqxM8I6lfCS+u5bGQ+HiGK+4/hNTkgjw+7IhwLdU3nXseg6wecQLVcqWUz5W6pU
	 EQIXoUHNoFUzW/b+52KuzNmCsl9qSSg0wr+ehHo8i7frMaGq5z/rOxgpwqeMQuj248w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c6FFl6AN;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2633D60A2603;
	Fri, 18 Dec 2026 03:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2633D60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c6FFl6AN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563445; x=1829099445;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=J1TBkwUK2QOO9f4hcQalQ96cyw67a3SaUCP5u5DfAlc=;
  b=c6FFl6ANCqrLmXihPTrUoB2bT6br3dvIYO4whYZlMDsamuXowaws4q1W
   h0esk1JFlyVJDhXUYSBMujuFWxnh9uCGgmp37Ue9ZJd8EyDb6z5uypEeg
   ukmLon4ZIs6bSYp0CDJdO96YHZTDuawLRUnMHC+FcgZsf12yTMao8NUQ/
   QhX1mrmzckTEBFl+g3HNe2SVUnMjsvfIAsdtyFDuy31l8qQq2Ocj1Su6M
   CaW5gcZLv18DpZQUV13s20ctHdhp2GFZfNvfMAAbuDhm4naHVIQmuUIXp
   N1WELS7p3n0rIOjKZDw+6GrKJzmn1asnyG+Yf2V6V+qD24uguypHXfcZu
   A==;
X-CSE-ConnectionGUID: VjDktMTfQ7S3tjml5/UGSg==
X-CSE-MsgGUID: vIVq7PnNRDucRV5shxWdWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845483"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845483"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:36 -0800
X-CSE-ConnectionGUID: zAEJ67hZQc2mmy1WJjTDTg==
X-CSE-MsgGUID: PuWN9Fg1QZ6a2b/KabWgXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627792"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:35 -0800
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
Subject: [PATCH 11/23] perf/x86/intel/uncore: Fix DMR freerunning box bounds check
Date: Thu, 17 Dec 2026 19:58:27 -0700
Message-ID: <20261218025839.6536-12-zide.chen@intel.com>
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

DMR IIO free-running num_boxes is determined dynamically from the
discovery table, while dmr_iio_freerunning_box_offsets[] has a fixed
size of four entries. If the discovery table reports a larger box count,
indexing the array would exceed its bounds.

As a safeguard, cap the discovered num_boxes at the array size in
dmr_uncore_mmio_init(), and check pmu_idx directly against
ARRAY_SIZE(dmr_iio_freerunning_box_offsets) in
dmr_uncore_freerunning_init_box().

Fixes: d8987048f665 ("perf/x86/intel/uncore: Support IIO free-running counters on DMR")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index ab25db52b09e..06e329891d31 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -6828,7 +6828,7 @@ static int dmr_uncore_freerunning_init_box(struct intel_uncore_box *box)
 	struct intel_uncore_type *type = box->pmu->type;
 	u64 mmio_base;
 
-	if (box->pmu->pmu_idx >= type->num_boxes)
+	if (box->pmu->pmu_idx >= ARRAY_SIZE(dmr_iio_freerunning_box_offsets))
 		return -ENODEV;
 
 	mmio_base = DMR_IMH1_HIOP_MMIO_BASE;
@@ -6946,6 +6946,8 @@ void dmr_uncore_mmio_init(void)
 	uncore_types_set_ctl_offs8(uncore_mmio_uncores);
 
 	dmr_uncore_iio_free_running.num_boxes =
-		uncore_type_max_boxes(uncore_mmio_uncores, UNCORE_DMR_ITC);
+		min_t(unsigned int,
+		      uncore_type_max_boxes(uncore_mmio_uncores, UNCORE_DMR_ITC),
+		      ARRAY_SIZE(dmr_iio_freerunning_box_offsets));
 }
 /* end of DMR uncore support */
-- 
2.56.1

