Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563447;
	b=elYX7khmNCRuKxhmA1dhYQJHJ1ZFlGSlt198mUFNf0Zx5xLUngkHwzRsbG6mk7chqmvu
	 DBXzM7XfWPUgYsqHciyW4Ks2ImcII2rnc1Gxtowp+I5EC9biTVrV6bEe8wQ89yPYHeuRQ
	 4I3PKoUuyvMfRooGzcMi2+qgUAXdhWr6xTpjHbihaqq/WJ0UEHQTKSlMrJCJjz6Fie8yr
	 gi53cpOM0JihC/tirNen5vZHkC5SzAahTBmuW2BaF9Gnz/MpgNbnSjN5F5P+k4UezF7wx
	 jgyydcN5AB+LnO1pUOwsoZM0T+S51o5vd8rf7SIuR5YJinugmRfKgYFstxMEL02Y4vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563447;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a0cfqCrukYfQCPQC110W2JHoHEAJGrbpdNAt3PWLaww=;
	b=1QFuYvYJbSd3HX6fGW6zk12ZyQY/FVLRC1A5y1lRsQNYoWscSSv1ZZMkaveW4Jd43Nst
	 BXAxAtO2OPibBudJJJb2py4NDq9rypM6oQu6G8d5Y58vQFXoqrJudPHjxyPp+YcgTvVet
	 Q8Y6gjPghbNrBuWzpCA0Ln4iTSyAGlSdQ1h5lQUQFaLxYgbhGlDN8QQ8jVw1WiVoeA6FZ
	 3vufVgX3RXz0IyGWlZw7RAUAITIKtp3c9PEvStmTuw0Q4VnKyqzLSW6W1L8MrYXLrixst
	 zB1uvHRBXLGXbN62jK8khrWETM4a9gwsRTt6ABMVaKcChW8FVrNCtLxkKo6HrmOUwmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="gEf/wSKJ";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF6360A3811;
	Fri, 18 Dec 2026 03:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF6360A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gEf/wSKJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563447; x=1829099447;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=a0cfqCrukYfQCPQC110W2JHoHEAJGrbpdNAt3PWLaww=;
  b=gEf/wSKJaKyYwyjcCVhFhPzwgHVGagN8fId5XCYsJ3UHfi8H+cfR1enn
   b+nFJoF9lYENsP7HsyOtYJHEWyq4cG2OOEa0IPvWyRSoohBDW1LjuyPFo
   WEGDHQwnWVS20JhwMfy9hitUH4rjRfddo9FZly3j/jMyV56ZbYQMDsKJ8
   11FjbSm7GIu6yjA3Auuz79oFVTI9s3T9XRxacOF7MUu6zFvVNo+6E3oki
   I8OOrfQFwFxI4N+3iHPDFBvP0t6x5eh9UQ1ONXOc6RPHfCRT31AHTRa9L
   qQK+b9TBN6dlBBkoQxI9lf8orHAFpaJTlg9f2JRhnxrWxNWNJeS0Cmy0x
   g==;
X-CSE-ConnectionGUID: BpUnktIKQb20ugrHRfGhcg==
X-CSE-MsgGUID: kOWJEqvfTgy40b3jHIz/VQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845513"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845513"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:38 -0800
X-CSE-ConnectionGUID: RiBlGqtqTXqetyTs+9N1nQ==
X-CSE-MsgGUID: OyHTWY6pQ5uGJqKboJmqJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627817"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:37 -0800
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
Subject: [PATCH 17/23] perf/x86/intel/uncore: Hide unpopulated IIO topology attributes
Date: Thu, 17 Dec 2026 19:58:33 -0700
Message-ID: <20261218025839.6536-18-zide.chen@intel.com>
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

In pmu_iio_mapping_visible(), if an IIO stack or die is unpopulated,
pmu_topology() should return NULL. However:

1. The visibility check evaluates to attr->mode when pmut is NULL,
   exposing die* files for unpopulated stacks with bogus 0000:00 PCI
   mappings.

2. Zero-initialized topology entries leave pmu_idx == 0, falsely
   matching uncore_iio_0 on skipped offline dies and exposing die*
   files reporting 0000:00.

Initialize pmu_idx to -1 in pmu_alloc_topology() so unpopulated entries
return NULL from pmu_topology(), and hide the attribute when pmut is
NULL or points to an invalid bus.

Fixes: 4d13be8ab5d4 ("perf/x86/intel/uncore: Generalize IIO topology support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 2096c30ede23..bd63d4071c84 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -3691,7 +3691,10 @@ pmu_iio_mapping_visible(struct kobject *kobj, struct attribute *attr,
 	struct intel_uncore_pmu *pmu = dev_to_uncore_pmu(kobj_to_dev(kobj));
 	struct intel_uncore_topology *pmut = pmu_topology(pmu, die);
 
-	return (pmut && !pmut->iio->pci_bus_no && pmu->pmu_idx != zero_bus_pmu) ? 0 : attr->mode;
+	if (!pmut || (!pmut->iio->pci_bus_no && pmu->pmu_idx != zero_bus_pmu))
+		return 0;
+
+	return attr->mode;
 }
 
 static umode_t
@@ -3754,6 +3757,7 @@ static int pmu_alloc_topology(struct intel_uncore_type *type, int topology_type)
 		if (!topology[die])
 			goto clear;
 		for (idx = 0; idx < type->num_boxes; idx++) {
+			topology[die][idx].pmu_idx = -1;
 			topology[die][idx].untyped = kcalloc(type->num_boxes,
 							     topology_size[topology_type],
 							     GFP_KERNEL);
-- 
2.56.1

