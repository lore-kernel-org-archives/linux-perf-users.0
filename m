Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085948;
	b=mgLQCYa4gyY6K+eJxddb9SCN1TSKfaJQy65CBtDYpUKJB0qy9V9tYfh6UdKL7QVjrCwE
	 u1vOMplmIgHC/BFbAi0xGJU3VWYCQ3sdh/t+W4wg5Fesk8owmnpyHY7XnPSlP0QlvInfk
	 XDS+3MdevnS18v39EgwbaL8ToKU0UnG6T6BwRr1Jdupt4TUZnfWAWYhDjRyDvcvGOIjBO
	 ayTQxScxs4F8vEBjJD+jstFLdHwX43/FcwEDeplxFPJXUnVHAG+tqti9s/q2lUB/xxV52
	 O4xBAHxV5LO/oPcz6/nC6HlG8bMx3EI3hIA3pnSwyZ5Up7bLhwCpqkmyuzmt0OOxosw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085948;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jd8UyeL9zquI3KaifNr18/ldVIAam4N+A6IN7Ucj7sc=;
	b=nj7zSmDAAjQ3xSWiIyIABUDt+4Xzz4x3G8l9TNC1kgLOguknfa3HnblBROgV/BOw5Nw1
	 2TBrrJB/nB9QkHfrT67iRqvpzNXcThePUei9x71taSPuHqoaQpEJP7ox+btrNFZHgm+HE
	 dmTDBB7gjRkFblRXl3HM0SStCG7+2MN55lYDALqqXMd7oe/I7QwYMU0YB1myLob7RMCYC
	 2Ugj9Yp1qebVjH7pLB23CRCRXVaF8Quh5MjAVN01+nHeMCNep+QNw/UvUpd2k96a7VfF6
	 dLqlk+/7dAd/BYR3n7Nn+TkvX6MyvXOY/z1B86JzntR4hlmTQkyifsVu6Vd8CjBc9qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZhJRoMdf;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DC5606A31A;
	Tue,  1 Dec 2026 00:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58DC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZhJRoMdf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796085949; x=1827621949;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jd8UyeL9zquI3KaifNr18/ldVIAam4N+A6IN7Ucj7sc=;
  b=ZhJRoMdf+AsJ4eUQWxVKNNMLLvgGrkHziXm2I5kO4gnfDpBMN9UD0876
   y8kGWElE0b7M7cZwTqof6+JArbXbLsPJQg08s3Z2uaItRlxrR5fivFY6y
   ujyyUsm1FKWmM9BaLiZwePlA8suLelqT/JGlGOswG52+xpLrvs5jTEEGB
   9aC0zqALz7O6DYxN60pt4+f0rbb/o0nsmYt45etExfaFs8w3B+C7CHqf/
   IvGg9dGT/5HXPTZ7mU/I+XyR4V2HTuwhSvvAVbKTQkEMJovPlXPFPvqZF
   n9850Bzp1oplpTuG/8/86XZfB0/Dh890TehUFMaoiJ9VrUnof2G7IYZio
   A==;
X-CSE-ConnectionGUID: qttYvO+GSR6VV66mbIBO/w==
X-CSE-MsgGUID: 16bw/iCiQJKU7lbtIeW3HQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4845944"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4845944"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:45:48 -0800
X-CSE-ConnectionGUID: mRMIJ535Ro+7stEq1OnCWg==
X-CSE-MsgGUID: CftZb4IGQ1eB6qhWiJWJHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13678484"
Received: from spr.sh.intel.com ([10.112.229.196])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 16:45:41 -0800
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
Subject: [Patch v2 05/16] perf/x86/intel: Reset active_pebs_data_cfg on CPU teardown
Date: Tue,  1 Dec 2026 08:36:57 +0800
Message-Id: <20261201003708.1806748-6-dapeng1.mi@linux.intel.com>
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

cpuc->active_pebs_data_cfg tracks the PEBS data configuration currently
programmed into MSR_PEBS_DATA_CFG, and reprogramming is skipped when the
new value matches the cached one.

After a CPU offline/online cycle, MSR_PEBS_DATA_CFG may return to its
reset state, but active_pebs_data_cfg may still hold the pre-offline
value. If the next computed PEBS data configuration matches that stale
cache entry, the MSR update is incorrectly skipped, leaving
MSR_PEBS_DATA_CFG uninitialized for PEBS sampling and resulting in
incorrect PEBS records.

Clear active_pebs_data_cfg and MSR_PEBS_DATA_CFG during CPU teardown so
MSR_PEBS_DATA_CFG is always reprogrammed when the CPU comes back online.

Fixes: c22497f5838c ("perf/x86/intel: Support adaptive PEBS v4")
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/core.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 86521677d278..d634cc2ddcf9 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -6606,9 +6606,26 @@ static void fini_fixed_cntrs_on_cpu(int cpu)
 	wrmsrq_on_cpu(cpu, MSR_CORE_PERF_FIXED_CTR_CTRL, 0);
 }
 
+static void fini_adaptive_pebs_on_cpu(int cpu)
+{
+	struct cpu_hw_events *cpuc;
+
+	if (!x86_pmu.ds_pebs || !x86_pmu.intel_cap.pebs_baseline)
+		return;
+
+	/*
+	 * Clear active_pebs_data_cfg so MSR_PEBS_DATA_CFG can
+	 * be reprogrammed after CPU online.
+	 */
+	cpuc = &per_cpu(cpu_hw_events, cpu);
+	cpuc->active_pebs_data_cfg = 0;
+	wrmsrq_on_cpu(cpu, MSR_PEBS_DATA_CFG, 0);
+}
+
 static void intel_pmu_cpu_dying(int cpu)
 {
 	fini_fixed_cntrs_on_cpu(cpu);
+	fini_adaptive_pebs_on_cpu(cpu);
 	fini_debug_store_on_cpu(cpu);
 	fini_arch_pebs_on_cpu(cpu);
 }
-- 
2.34.1

