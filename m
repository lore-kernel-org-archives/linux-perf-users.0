Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648384;
	b=E6bjQsWJHwpiQ07p9NNXSe1tk5aCMjyLVTbOQ0OtJnlv+JfPbpdtjsbrpYcvqo+AAGoN
	 3lk3sHK6ScRIA4qpvYTiXPXeM607CvLR9HUS/A9O0RC1gNgOs/zBnNpbhTaIJvb3autd7
	 Eiqiu5Dro35xkI25zr9ZIF2/eKcfIbKjBRk00hlzaIKpLykig5LNSN/2JPLSbDojW6YTa
	 +a05Jnoxx97i5WEMgLLKL7iAjT7heH+LlWrPqXx3+a75jseuPbigW7X5MD/s75JMifRW6
	 KOjvoBLPCUFyL9MHAzN90ktvpguuyFaWvksRAycJ/piVGaSQmuBWnePtVMxQxGYqZmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648384;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8rkyEe5/6Kf90ogUflcozvw/Czav6vZSZBSm2FwraoU=;
	b=McRctLrk+PPUCDtlXKHoYolthbdDnKX+XMvifk+ezhObfJseisPXtS+QO7aDOdq/u9ks
	 9IyTesvNF/9htaLnVSX6+WA5mmAAkPEozFwJa8SmCJ5cY+WmY4fzXmj9iLMhKyOOOFkr5
	 lm5UECS58sHmeTfu66PEckMmMDWAW7BYAtRkd1plTuLeaOAmB9W/LZ3b3+SZt/xNtJeU6
	 et3IuQNU47lZ5k0kcwIIPPaN2QXXY9nX+qcJhhwwsvGR9TKGpw56HyhfIG4AtNAiRgjO2
	 Tt6x8anA0iZjrZ4EqUI5DeeAADrTIDoGsc06ZHxVUbAbl9X94at60DTk1QrVFUNjp5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j8jzyQ7q;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4C0606A696;
	Wed, 30 Dec 2026 16:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD4C0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j8jzyQ7q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648384; x=1830184384;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8rkyEe5/6Kf90ogUflcozvw/Czav6vZSZBSm2FwraoU=;
  b=j8jzyQ7qCRZWc8IgIQOZW6wFKifvdgaAiWHbE8ESvI4XXwIEO2dL5K4c
   URa3ivsEtTMmBzF5Ki9DzIzVWRzxql3xZcLReEXB3SOZTMEkPaRFE0Q6X
   pC99Km6QHxePjj6jmr6lHBAvt58O4uo7i6koHtH+m03PpIX6c0LvWVOvJ
   8rj/NxmW3/xkFz0tIC987ooe6XHEzfK9xPtGLCXMDnu3Zr/egfSDRWbMp
   QChVB+22Bouebr9NGG/xVAuJ9sIwfhfczrgjlAUK0D2euGj1rfBnIietz
   kDN7iNlfkO2Kecm/vZt5C304/tUUf1qdbAf8QDZABPyUIQynqCSmUGd4C
   g==;
X-CSE-ConnectionGUID: blmhljL1TxypYizqBMC9zQ==
X-CSE-MsgGUID: X7rslhEoTXaaFtcLlOoaFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492664"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492664"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:03 -0800
X-CSE-ConnectionGUID: L+0I7RpPRfK08suLYFJkCA==
X-CSE-MsgGUID: W+vtVkxKSNuj1Kad34yqRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690397"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:02 -0800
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
Subject: [PATCH v2 03/23] perf/x86/intel/uncore: Avoid signed shifts into bit 31
Date: Wed, 30 Dec 2026 09:19:57 -0700
Message-ID: <20261230162017.511945-4-zide.chen@intel.com>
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

SNBEP_PCU_MSR_PMON_CTL_OCC_EDGE_DET, SKX_PMON_CTL_TRESH_MASK,
IVBEP_U_PMON_GLOBAL_FRZ_ALL, and NHMEX_U_PMON_GLOBAL_FRZ_ALL shift a
signed 1 or 0xff into bit 31, which is undefined behavior in signed
arithmetic. Use unsigned constants (1U / 0xffU) so the shifts stay
in unsigned arithmetic.

The 16-bit mask in nhmex_mbox_hw_config() has the same problem: it
shifts a signed 0xffff into the sign bit when reg_idx is 1. Use
0xffffU there as well.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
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

