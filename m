Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648390;
	b=zrVwoBx+rQphjmgdZO7qnGXiNOwUx41VY8lV8mbCuSGAByRndAwb81xMux0KcbsTJ66j
	 G4yzVkpwNQjuZErbmwb5jTNpx70BVQTQ8gDFDteXx3/SLKEXX0x8KQE8Fm2rUXaq9VO7K
	 SWKiVkpr11WKbShERdtQk31Z0a6EUmqf5Jx2Vyw4/tpqwffqS8GTSj+N3fLvVUTHswokS
	 SYA6vhaTfxaImd/yen41xr71d6mbYXNMGDuAh8+AWN/sTuZ4HgY8UEZnW6fPf8fefQnVj
	 D7aanOZGfGwmrXxapClWSYecFYV4h5+rc6uEF039zfOLYbVGWFHOkUJEnXpy2g26JDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648390;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qIm0OYM/6ODZriWZHhx032wle6vThed0ex5TvMv8l8Y=;
	b=5kguT58xtFeXYjg6Lz0/engKQLO37wM44D7rl4+Tdxr3+yzkRn7c8SmStZ4y3LlmmtQl
	 4Hl9TkA9UyD3SzCTT8gUt6p5lIGi/YM6vN7cOKb10Gk147mOkTHqKK26hA/XyaHXKm3nr
	 Se5iRTQo1Zalia2vdXe1kB6LzBUhPSmZ3+Hir3X2Cdche57IkLDkNKWhQFTYwDmvHb5Gu
	 r2Kg4JoWWI/YIMn3YJKIj0hsBuyr6SgktAtZYtUjtzh0b9w7MtScRaonv3oWSy5V0SppQ
	 AIMZtw1nbn9x8I8ujxzhn6xWSwBckk65aSKOvmajLCHQl7k+DNZRZJ8aOBzxW+Eabzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CMV5UsTG;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BB860A383F;
	Wed, 30 Dec 2026 16:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BB860A383F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CMV5UsTG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648390; x=1830184390;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qIm0OYM/6ODZriWZHhx032wle6vThed0ex5TvMv8l8Y=;
  b=CMV5UsTGXCilptXJ+IAa7sA7XYhNjXHhmU4bg9cPFop3nVLQL7CCexk+
   RpViJPi6aeWI5M9iB1744yB25oDDj/5AAEI+KG2FMTWvdS2UEvtX1OYeX
   A455myMSp2FCdU5YnoBvfvjz87c/ZMvYM3X2BIM38W+mBmxt4bGrrJ8Is
   aGO4/N5P/FEIR97N0g/gNhv9Z3LYuhR/2fa5hWdOnxQHNQPQ4mFoA3SkH
   SYsh98VyKRXflQgkWDjvvlZ9eA527BjtNTOJsnVv/AhyOa+RM8Q8hRFNs
   Zlfwr54ek0qz0FwVyBKpuJoeNPgFQjazRHeXrUyEphe+MSCTudFTgJ0T3
   A==;
X-CSE-ConnectionGUID: zuxXp8bPQ0y/ZVOJa4XeKA==
X-CSE-MsgGUID: B/jF3gCaRJubnCxy+3HDVA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492705"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492705"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:08 -0800
X-CSE-ConnectionGUID: 4qXidswMR1KYcknEyeLx/w==
X-CSE-MsgGUID: uAIsYxrTRTWKDJ7Xv4jn7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690458"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:07 -0800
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
Subject: [PATCH v2 21/23] perf/x86/intel/uncore: Initialize global control PMUs first
Date: Wed, 30 Dec 2026 09:20:15 -0700
Message-ID: <20261230162017.511945-22-zide.chen@intel.com>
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

Some client platforms have a global enable bit, and no uncore PMU can
function until it is set. The init_box() callback of a designated PMU
(such as cNCU or sNCU) sets this bit.

PMUs are registered in array order. Any PMU placed before the global
control PMU is exposed to userspace while global control is still
disabled.

Theoretically, there is a short window during registration where
perf_event_open() could start an event on an already-registered PMU
while the hardware counter is still frozen.

Move the cNCU and sNCU global control PMUs to the front of the Meteor
Lake, Lunar Lake, Panther Lake, and Nova Lake uncore arrays so global
control is enabled before other PMUs in each array are registered.

Unlike discovery tables where array indices map to hardware unit type
IDs, the order of these static arrays does not otherwise matter because
PMUs register independently by name.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Clarify in-code comment above mtl_msr_uncores[] that listing the PMU
  first applies when a cNCU or sNCU PMU owns the global enable bit,
  rather than unconditionally to all uncore arrays (sashiko).
---
 arch/x86/events/intel/uncore_snb.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
index 055131c508ff..4a810fc37457 100644
--- a/arch/x86/events/intel/uncore_snb.c
+++ b/arch/x86/events/intel/uncore_snb.c
@@ -756,13 +756,17 @@ static struct intel_uncore_type mtl_uncore_sncu = {
 	.event_descs	= icl_uncore_events,
 };
 
+/*
+ * When a cNCU or sNCU PMU owns the global enable bit, list it first so
+ * that the uncore is enabled before the other PMUs are registered.
+ */
 static struct intel_uncore_type *mtl_msr_uncores[] = {
+	&mtl_uncore_cncu,
+	&mtl_uncore_sncu,
 	&mtl_uncore_cbox,
 	&mtl_uncore_hac_arb,
 	&mtl_uncore_arb,
 	&mtl_uncore_hac_cbox,
-	&mtl_uncore_cncu,
-	&mtl_uncore_sncu,
 	NULL
 };
 
@@ -1879,9 +1883,9 @@ static struct intel_uncore_type lnl_uncore_sncu = {
 };
 
 static struct intel_uncore_type *lnl_mmio_uncores[] = {
-	&adl_uncore_imc,
-	&lnl_uncore_hbo,
 	&lnl_uncore_sncu,
+	&adl_uncore_imc,
+	&lnl_uncore_hbo,
 	&adl_uncore_imc_free_running,
 	NULL
 };
@@ -1986,10 +1990,10 @@ static struct intel_uncore_type ptl_uncore_santa = {
 };
 
 static struct intel_uncore_type *ptl_msr_uncores[] = {
+	&mtl_uncore_cncu,
 	&mtl_uncore_cbox,
 	&ptl_uncore_ia_core_bridge,
 	&ptl_uncore_santa,
-	&mtl_uncore_cncu,
 	NULL
 };
 
@@ -2011,9 +2015,9 @@ void ptl_uncore_cpu_init(void)
 /* Nova Lake uncore support */
 
 static struct intel_uncore_type *nvl_msr_uncores[] = {
+	&mtl_uncore_cncu,
 	&mtl_uncore_cbox,
 	&ptl_uncore_santa,
-	&mtl_uncore_cncu,
 	NULL
 };
 
-- 
2.56.1

