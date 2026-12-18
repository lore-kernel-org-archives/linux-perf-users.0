Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563444;
	b=W2KVEwZ0x3ase4/GFwkhBHAu3MtEuTkpbXtA7GkK5Fy8NuHM30YnIeB+Lh6e2NATCNm7
	 K9ZNFW7So1CbiQt1tx2KtFBdFWotBfJTWVuixzMy1GJ/IJSsGntQiHyci4OeUMKSHO5dp
	 gXaSkEfv0swLrhKzqI/2NX/3CgTztOVRWz0EZLOfS8kn+mEfRZmujkt0YfppA6k4rQPDA
	 nxIDHyWhNy6wq0vg0ej7WlmOmZRONd7EvSnvLG+Mk1u/Xqw54c+Dci7hGpVBmtWiMz2/L
	 z2dlG5O2a4B3UWja96vssXuTKvAG3EXjxFQuiIDpOe/VdYttH28cf94GPHog34RRJ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563444;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3uzSZK4fGs3ICd1X4WZzCXw1ePRZ8nbchconz9485Fw=;
	b=E/1GmCV9pjRtzEygtwls6T4zJoKDxsEd3iw7PbMMesX8yPSep6JSlpiO9NB/qA2fJ++O
	 ySGOvYf/1+RzKI7iQhhRzTHr0y6OF2ZpDMPaL02xA5Vfp3AHg84ubXI1ROkibjuzO6hVd
	 nzc76RY+8+X5U57Gxnm5jtaXVKoZl3GllZ3jtLxLC+Rpe5ckbowi0s07DKMi7osGGnYI4
	 v+jkg7vybjKyL3Ss+oDam9VwtaThh/pJvRI0gbU07q/t+efJXqcHLo+mA2rTrDe5ap3VV
	 JoUhZxMOdP6DvcS5IywNkkPb4op2jESUixVFEYXn5nnudj4m05hCEH8mJYvHFl+Qotg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LSvCJZUr;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2887606A32F;
	Fri, 18 Dec 2026 03:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2887606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LSvCJZUr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563444; x=1829099444;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3uzSZK4fGs3ICd1X4WZzCXw1ePRZ8nbchconz9485Fw=;
  b=LSvCJZUrNnKgBJdjgo8gizdWOe6Frl99kzYsFOjmeI3X2/nTKwmjCnQT
   TEhtfa3ly+/CPWE8w/gHL7uyjkDn6BKPhiE20cyoEBoSGY7SrZuUaxbLk
   LwrUYaL0+17LiPLU8hI+M3FUJLcBS60ErYSCzG6g7TCQcmT2j3Kr754hI
   hjfW1pisADhcl9TUAKNV1Hz0+CKjJyU4z+tNTP33tqwq/IoAW4AIoAtD5
   7p6tpKhMRv5xSOd8N2aNWXY8eWPhihHpPYSGoC9TDbEynmTkq1kHKY8ZI
   ywsAQ2G0QUdNgJERuWKG/HiblSm1tQ6W3E68ZGWBVtg4lqZloh9CyrwyP
   A==;
X-CSE-ConnectionGUID: cKDPFyD0SJyR2nYIeG4O3w==
X-CSE-MsgGUID: s65fleDHS4u0OxbpXBJ39g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845441"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845441"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:34 -0800
X-CSE-ConnectionGUID: wyFvReEGTHmXFqnZIThiNA==
X-CSE-MsgGUID: BAeY9iG7S4S8i85GYR5eag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627763"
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
Subject: [PATCH 03/23] perf/x86/intel/uncore: Avoid signed shifts into bit 31
Date: Thu, 17 Dec 2026 19:58:19 -0700
Message-ID: <20261218025839.6536-4-zide.chen@intel.com>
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

SNBEP_PCU_MSR_PMON_CTL_OCC_EDGE_DET, SKX_PMON_CTL_TRESH_MASK,
IVBEP_U_PMON_GLOBAL_FRZ_ALL, and NHMEX_U_PMON_GLOBAL_FRZ_ALL shift a
signed 1 or 0xff into bit 31, which is undefined behavior in signed
arithmetic. Use unsigned constants (1U / 0xffU) so the shifts stay
in unsigned arithmetic.

The 16-bit mask in nhmex_mbox_hw_config() has the same problem: it
shifts a signed 0xffff into the sign bit when reg_idx is 1. Use
0xffffU there as well.

Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_nhmex.c | 4 ++--
 arch/x86/events/intel/uncore_snbep.c | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/x86/events/intel/uncore_nhmex.c b/arch/x86/events/intel/uncore_nhmex.c
index 7a6855281102..4c9578020c1e 100644
--- a/arch/x86/events/intel/uncore_nhmex.c
+++ b/arch/x86/events/intel/uncore_nhmex.c
@@ -28,7 +28,7 @@
 #define NHMEX_U_PMON_GLOBAL_PMI_CORE_SEL	0x0000001e
 #define NHMEX_U_PMON_GLOBAL_EN_ALL		(1 << 28)
 #define NHMEX_U_PMON_GLOBAL_RST_ALL		(1 << 29)
-#define NHMEX_U_PMON_GLOBAL_FRZ_ALL		(1 << 31)
+#define NHMEX_U_PMON_GLOBAL_FRZ_ALL		(1U << 31)
 
 #define NHMEX_U_PMON_RAW_EVENT_MASK		\
 		(NHMEX_PMON_CTL_EV_SEL_MASK |	\
@@ -795,7 +795,7 @@ static int nhmex_mbox_hw_config(struct intel_uncore_box *box, struct perf_event
 			return -EINVAL;
 
 		reg1->idx &= ~(0xff << (reg_idx * 8));
-		reg1->reg &= ~(0xffff << (reg_idx * 16));
+		reg1->reg &= ~(0xffffU << (reg_idx * 16));
 		reg1->idx |= nhmex_mbox_extra_reg_idx(er) << (reg_idx * 8);
 		reg1->reg |= msr << (reg_idx * 16);
 		reg1->config = event->attr.config1;
diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 4d6f92a196ad..cd2676bb76ed 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -49,7 +49,7 @@
 #define SNBEP_PCU_MSR_PMON_CTL_OCC_SEL_MASK	0x0000c000
 #define SNBEP_PCU_MSR_PMON_CTL_TRESH_MASK	0x1f000000
 #define SNBEP_PCU_MSR_PMON_CTL_OCC_INVERT	(1 << 30)
-#define SNBEP_PCU_MSR_PMON_CTL_OCC_EDGE_DET	(1 << 31)
+#define SNBEP_PCU_MSR_PMON_CTL_OCC_EDGE_DET	(1U << 31)
 #define SNBEP_PCU_MSR_PMON_RAW_EVENT_MASK	\
 				(SNBEP_PMON_CTL_EV_SEL_MASK | \
 				 SNBEP_PCU_MSR_PMON_CTL_OCC_SEL_MASK | \
@@ -126,7 +126,7 @@
 					 SNBEP_PMON_CTL_TRESH_MASK)
 /* IVBEP Ubox */
 #define IVBEP_U_MSR_PMON_GLOBAL_CTL		0xc00
-#define IVBEP_U_PMON_GLOBAL_FRZ_ALL		(1 << 31)
+#define IVBEP_U_PMON_GLOBAL_FRZ_ALL		(1U << 31)
 #define IVBEP_U_PMON_GLOBAL_UNFRZ_ALL		(1 << 29)
 
 #define IVBEP_U_MSR_PMON_RAW_EVENT_MASK	\
@@ -321,7 +321,7 @@
 #define SKX_IIO0_MSR_PMON_BOX_CTL	0xa40
 #define SKX_IIO_MSR_OFFSET		0x20
 
-#define SKX_PMON_CTL_TRESH_MASK		(0xff << 24)
+#define SKX_PMON_CTL_TRESH_MASK		(0xffU << 24)
 #define SKX_PMON_CTL_TRESH_MASK_EXT	(0xf)
 #define SKX_PMON_CTL_CH_MASK		(0xff << 4)
 #define SKX_PMON_CTL_FC_MASK		(0x7 << 12)
-- 
2.56.1

