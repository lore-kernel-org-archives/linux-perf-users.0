Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383293;
	b=2FHgLlu9u1h7VH1N/Kpts/qQWF1p4EpFa1pBt8H4N5Bg/wp11OTS4QAC8Zhj09h8Krre
	 Yy+58KC0ZMJ/90wQgknGcaSH9EwV71XsVRgQfd7PnMyn5nY5fvn74IaLK1W6m9rxMLFQJ
	 Ni4tZNl2FalmYONWuQE2lL2LiPYwSY5NF54BR5Gx0FT7QHMKYOmfCz0r0w0Ic3qEqJScv
	 v04mCmFrMeYmlSqzKk8LmCnXzR1N63O+nuG6MCiu81qqFQYrOsDHNRrBUgU7rNnulauol
	 +b3TFHnWzlcrXLZBrTgArIRSmanwYh9o1i0PcSj+kNeu7dAFcx1YMiAoVgS8VqWxJxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383293;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5+p16ToUXJi5mXm2wvN2spLK4Fk8rGL11+dFXvzIy6o=;
	b=jw2dmkmciaSXR7M9jXWD0YrLQLc6a9IrnEshm8sMjisK9cNXe5LTmJTW/vCwig4zgGXN
	 6fLr7BGCgtLLwo47Vhvwfdup4iHeR36reqss9xXVNDfJOi3HyD5UkRcRaKkdEdevmq0EJ
	 aabrOodNfLShLzNlfllx8ErbutTKU62ekbs5FPORhrUxPMucIrYbjMjGnCsZX/J2UT1OF
	 XYt8wle1bSlLX7VtaYq8bgyRXaWLWyNPv5pHRjxB5R+wWowt/o7Kmb5iWNUoacbqm5XQg
	 NhX1aRGKsdPMIclPt3bJhO6WTgRdz6pI4qE6/azxwoClcAeKtTLoZEYaNRMiSa3lJKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QLNa37Og;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D10606A31D;
	Wed, 16 Dec 2026 01:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QLNa37Og
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797383293; x=1828919293;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=5+p16ToUXJi5mXm2wvN2spLK4Fk8rGL11+dFXvzIy6o=;
  b=QLNa37OgqupsZrLp6Ctl4jHrfmoCDt904Zk1kye8no13v0ZhZjHrGFhi
   k2xuzEvs2sAK3y15Qs5NE8XuZsYIJu7Onc3iibnUQR7hbc9rbit0p+d4D
   4uSDcFRqs/qf1trskRRia9ivROUu9kHi9mhIJg1w0k7Vr8fGDQyAE/V9G
   TVWEyDfU+tyfTrgyfbGn/BnMNyw9ytxBaoGY1DdNhqiHfEeWT6DaAADts
   cHXnyoGwCFc5J0F4E3OhxnAvo4kmwk2/amFAA4JRFxfcid4OYGSVXoQ07
   isHzFYc35UXTyTAMzqooueGZxbKpfhJ9UeNENBM5NcTt0gGIB9YtRTqml
   Q==;
X-CSE-ConnectionGUID: byQKAIHvRnasO9ua+aKGSQ==
X-CSE-MsgGUID: Tw7JrD7KSG+Z0lB6jVnhNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6587112"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6587112"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:08:12 -0800
X-CSE-ConnectionGUID: RSzIWAKDQImmwOdBZIi0Xg==
X-CSE-MsgGUID: yKOyLLYwQKqKshg0VJz5CA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17427072"
Received: from spr.sh.intel.com ([10.112.230.239])
  by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 17:08:07 -0800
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
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Michael Petlan <mpetlan@redhat.com>
Subject: [PATCH] perf/x86/intel: Require PMU v6+ for Auto Counter Reload (ACR)
Date: Wed, 16 Dec 2026 09:00:00 +0800
Message-Id: <20261216010000.687194-1-dapeng1.mi@linux.intel.com>
X-Mailer: git-send-email 2.34.1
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

Auto Counter Reload (ACR) relies on the PMU v6 *_CFG_B and *_CFG_C MSRs
as well as PMU v6+ infrastructure (dynamic constraints, late_setup, and
v6 MSR aliasing/address offsets).

Currently, ACR enumeration only checks the CPUID ACR sub-leaf without
checking the PMU version. On ArrowLake-H (ARL-H), which reports PMU v5
while enumerating ACR only on E-cores, ACR is enabled even though the PMU
v6 infrastructure is never initialized. This can cause a kernel crash
when ACR events are created and scheduled on E-cores.

Since perf currently cannot enable the PMU v6 MSRs selectively per core
type, restrict ACR enumeration to PMU v6 and later.

Fixes: 1856c6c2f841 ("perf/x86/intel: Add CPUID enumeration for the auto counter reload")
Reported-by: Michael Petlan <mpetlan@redhat.com>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/core.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 4004ff31ddc4..0f353beab045 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -6339,7 +6339,14 @@ static void update_pmu_cap_from_perfmonext(struct pmu *pmu)
 		cntrs_mask = counter_mask(eax, ebx);
 	}
 
-	if (eax_0.split.acr_subleaf) {
+	/*
+	 * ACR needs the *_CFG_B and *_CFG_C MSRs, which only exist from
+	 * PMU v6 on. ARL-H reports PMU v5 but enumerates ACR on its
+	 * Skymont E-cores, while its Crestmont low-power E-cores lack
+	 * these MSRs. Perf currently cannot enable the PMU v6 MSRs
+	 * selectively per core type, so ignore ACR on pre-v6 PMUs.
+	 */
+	if (x86_pmu.version >= 6 && eax_0.split.acr_subleaf) {
 		cpuid_count(ARCH_PERFMON_EXT_LEAF, ARCH_PERFMON_ACR_LEAF,
 			    &eax, &ebx, &ecx, &edx);
 		/* The mask of the counters which can be reloaded */

base-commit: 9ab83cacdf4ce4e00c2240dd2e748166f6132b89
-- 
2.34.1

