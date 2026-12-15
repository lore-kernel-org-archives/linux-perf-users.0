Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364044;
	b=tKD3POUlssYMN7FZuITU5RXc3bPQadFM8q33Ue1iKIp4fRkaO1Q7kN5vsjcVxrQDYS3g
	 icIXDIqe5AFaUhmHeVN3VMQdOIUZaQfmfAmwGFOXEBXvWpossbCMvKdCCXKIHxpxcIDzp
	 B7tBSVt++XkxG8zJBjgBXB/B7j3e6mzTeNrZsMGbO3QEkpxwOY224TbS6uolbO+gGOguL
	 DnXuMvAC4juLPgKPSXbJms0fixEjEesD5AhT2Ahm8xXIPcDFBwgHHdibBmDa7VRDraNVs
	 g1o8VqWp68WhIekJ/MdQf2L9UJadSG6qtIwVwW6euJpT6NlPi1uq+jfvHR6Qxz27C8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364044;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AG0epsQUmd0WhPuuX0qaCIfUTBZ8Z3IQGb812PSpbGc=;
	b=3RXFIq+Op0GMzQB5SLYc7zygEIRAhdXH+XDfbqieLMpyKR5OGG1WEwHgE+O9r0a6O4Hy
	 88YZj8C1rtgGSZfmDFPHK5SPg2LNO3trID2NFoH5pLdSBlb32xDQysKxl/jgOEkD7+GEn
	 xiXDLIgv7AsgwQqxB1WYJ4F/Te8o3CBFwR1k48r10TRSRKLVg+9Nk3pKP4nqL7SzmXz7K
	 xz7gNHCjsPk2IZ5dVrgucA7aL5pqJpZPsYTHaJ9Q4nj7CZYY60ao/UlUwl2b1hx/ZUoiG
	 4fmFTn3E/t7/Mtpdl97DatPzXP2fF84DqeKlQjE8gfHeg0Wjgv2FSN1N2IayiRno13Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YKxZo9JC;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374A8606A324;
	Tue, 15 Dec 2026 19:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 374A8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YKxZo9JC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364045; x=1828900045;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TC1yHC6XOyeObG6pZYNJ9bSxU2OpTGVDsNIgoI5gTgY=;
  b=YKxZo9JCaz+Bf2WohHAXiMp/nfLZZPvAUm5Kl0JA0VUECBJQOUPkdH+d
   jaDSltpiVVqKVV0ujjE1vWt3R4qMJXazYOwxkbxnp0CQcyELSLbZw4GVD
   fgh41v5DrbTDOl7se9Iuu7P3ryVNen7m5iOQDQ8b5jTOCjyaLOqKlxlIF
   QIlTfLnnPGQ/cNpePTkk71Ud1ZX0yI6SQv6ciwtui5jiCTDY5oz5wWlQ0
   Rv0XBrWLVvVu17ZjZBJSd87sYPvb07qs2oXCCbMFMptRxn/wqZn9VN2iK
   5Gjds1JebVFgUlAIgJBzSKiJtEO1irUoa7H+pJI7Jp6Ghv7qR/2Vh9/5x
   A==;
X-CSE-ConnectionGUID: 0rILPLCAQtiGpJvZSgBPog==
X-CSE-MsgGUID: hbg4bV98QEG72my1Dy0ATA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144193"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144193"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:21 -0800
X-CSE-ConnectionGUID: wDwzkV9RRVOxu8hI8K49mA==
X-CSE-MsgGUID: Rq0dX3phTeiCpbb9pjyG9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056752"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:21 -0800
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
Subject: [PATCH v2 02/14] perf/x86/intel/uncore: Fix PCU filter band mask calculation
Date: Tue, 15 Dec 2026 12:35:11 -0700
Message-ID: <20261215193523.985078-3-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193523.985078-1-zide.chen@intel.com>
References: <20261215193523.985078-1-zide.chen@intel.com>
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

Turn the unused SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK constant into a
per-band mask macro to correct the shift calculation across the PCU
callbacks, and use 0xffULL to avoid signed integer overflow on band 3.

Fixes: e735b9db12d7 ("perf/x86/intel/uncore: Add Haswell-EP uncore support")
Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Turn the unused SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK constant into a
  per-band mask macro to reduce duplication. (Dapeng)
- Collected Reviewed-by tag from Dapeng Mi.
---
 arch/x86/events/intel/uncore_snbep.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index a921b543f9ee..e1c098214be7 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -113,7 +113,7 @@
 #define SNBEP_PCU_MSR_PMON_CTL0			0xc30
 #define SNBEP_PCU_MSR_PMON_BOX_CTL		0xc24
 #define SNBEP_PCU_MSR_PMON_BOX_FILTER		0xc34
-#define SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK	0xffffffff
+#define SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK(idx)	(0xffULL << ((idx) * 8))
 #define SNBEP_PCU_MSR_CORE_C3_CTR		0x3fc
 #define SNBEP_PCU_MSR_CORE_C6_CTR		0x3fd
 
@@ -1130,7 +1130,8 @@ static int snbep_pcu_hw_config(struct intel_uncore_box *box, struct perf_event *
 	if (ev_sel >= 0xb && ev_sel <= 0xe) {
 		reg1->reg = SNBEP_PCU_MSR_PMON_BOX_FILTER;
 		reg1->idx = ev_sel - 0xb;
-		reg1->config = event->attr.config1 & (0xff << (reg1->idx * 8));
+		reg1->config = event->attr.config1 &
+			       SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK(reg1->idx);
 	}
 	return 0;
 }
@@ -2853,7 +2854,8 @@ static int hswep_pcu_hw_config(struct intel_uncore_box *box, struct perf_event *
 	if (ev_sel >= 0xb && ev_sel <= 0xe) {
 		reg1->reg = HSWEP_PCU_MSR_PMON_BOX_FILTER;
 		reg1->idx = ev_sel - 0xb;
-		reg1->config = event->attr.config1 & (0xff << reg1->idx);
+		reg1->config = event->attr.config1 &
+			       SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK(reg1->idx);
 	}
 	return 0;
 }
@@ -4763,7 +4765,8 @@ static int snr_pcu_hw_config(struct intel_uncore_box *box, struct perf_event *ev
 	if (ev_sel >= 0xb && ev_sel <= 0xe) {
 		reg1->reg = SNR_PCU_MSR_PMON_BOX_FILTER;
 		reg1->idx = ev_sel - 0xb;
-		reg1->config = event->attr.config1 & (0xff << reg1->idx);
+		reg1->config = event->attr.config1 &
+			       SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK(reg1->idx);
 	}
 	return 0;
 }
-- 
2.56.1

