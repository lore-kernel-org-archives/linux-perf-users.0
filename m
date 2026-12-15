Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364045;
	b=Q/MUvtYv+IALDyJwgKGWROC0iF+GBWDuXv/d3/6EAP2hthtgQE6rgB9HaHIh+nr+9aVf
	 Zoq034KKRZkRRG2Uifd37SiFJ0K2fRHdxnm1dzFv2ZtnIr23JiHqwN7waSCOJCf0xUiaJ
	 zpUbnriKXwLzYWMr5YqavIE2kA7DMAgXk5AZJcFleb9/38Ij7BORuP6LqoT5bI1bao8qg
	 H/3uWppy2Zn5A+5M1VQMdVp/qzSHDXpYkcE2zcKoytALcqIM9agxZDN8rmWB244Aaq7AS
	 uErsLc5w946P4OYGyDjupbEG6X378+D2gSQ6fUATYlGh6/sH9vruSBEX4Fe0MeYhItg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364045;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q1qg7pBFJbYjdazUnQxiuPsisxtzMCs8NZ6Tn1nSYZg=;
	b=dvfJju3lKdA5vIf0za2AJ1wYFAexPYbqaWlN3R/x0BB0Pya2nzwi/5AB4+JKdXouedzS
	 Y7rueG6aaIHp5E2G+GNlaki3XSc0ErGXKACjsKfkohe9t/rPgVG+kzi8kYU7ExCTVh6W6
	 IM+HpirdeUGutQdyoGHo+NyWrL2djviedxSSdFsp+ACQVQ42rP+RoQPegMHBhFAPdSaTT
	 oIKFIs0FqejoweImofkdRQUont1mMjMxOKfQeJd1uLVUt+DXw9KZvCXpj7Hw+gxGt6YT+
	 Nzvv0EOy0fo+eX+JDVR5H31QPdZQrWTSf68Cx8LvmkA56Q+/M2lJE/zyCMNDc+slMyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GfZJqCQ6;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437EA606A68D;
	Tue, 15 Dec 2026 19:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 437EA606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GfZJqCQ6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364046; x=1828900046;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=VniMvSPZ+2xBdq1Z4EwjAhd+a7/M9wBBl6zXFukSle4=;
  b=GfZJqCQ6ha6E4cAgW7yPHElRYwWRz4QgTLnPjE5Fx0mNTobtFvWvuSM4
   vAdX4ZCdiYl4xqYAw0SGczREYr3J3jGwb83/dKfpoRIcCH5pLUMiCoKWB
   YuBVkTUzPmdcfjXe6URuwbCPQ+9CwX3w9s6Pqv2lijzs4iDxNLAHKCMiG
   2+CT6u84LmIf2i9bSsit/3oUkg+PBs0tsv6vlMHQpZScoiuCZrpE26Xok
   +kAyziUx9bhEyF+r6awX+8s4UJReSKZzbxlZr4ThPao9WYlD2ZY52Q2RR
   XPOww+DWSRYKTQhp1vvqcj3C216+M6VVvKeZrdSsGTYqMT8IP5PrdWlp/
   Q==;
X-CSE-ConnectionGUID: 6EaKgxotSmW+jtUIpXXZSg==
X-CSE-MsgGUID: 3XHA4v8nS5OS0q5caqRM9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144218"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144218"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
X-CSE-ConnectionGUID: iWwtCWbiQjOXdjB8CNv+jA==
X-CSE-MsgGUID: KRDRCOEpRCSyH0Dd4sGQDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056768"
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
Subject: [PATCH v2 07/14] perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and HBM event formats
Date: Tue, 15 Dec 2026 12:35:16 -0700
Message-ID: <20261215193523.985078-8-zide.chen@intel.com>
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

IMC on SPR/EMR/GNR/SRF and HBM on SPR have only 32-bit counter control
registers. However, their types inherited SPR_UNCORE_COMMON_FORMAT() or
SPR_UNCORE_MMIO_COMMON_FORMAT(), erroneously setting event_mask_ext and
exposing non-existent extended umask bits 32-55 in sysfs.

The generic discovery defaults (event_mask, ops, and format_group) are
already suitable for these uncore types. Let them inherit the defaults
with event_mask_ext left zeroed, assign .attr_update directly and drop
the now-redundant SPR_UNCORE_MMIO_COMMON_FORMAT().

This narrows the sysfs umask attribute from "config:8-15,32-55" to
"config:8-15" to match hardware specs.

Fixes: 85f2e30f987e ("perf/x86/intel/uncore: Add Sapphire Rapids server IMC support")
Fixes: f8a86a9bb5f7 ("perf/x86/intel/uncore: Support HBM and CXL PMON counters")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
v2:
- Drop SPR_UNCORE_MMIO_COMMON_FORMAT() completely and let the types
  inherit generic discovery defaults. (Sashiko)
---
 arch/x86/events/intel/uncore_snbep.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 48ee74bc27ec..6f02bed9bb97 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -5929,12 +5929,9 @@ static struct uncore_event_desc spr_uncore_imc_events[] = {
 	{ /* end: all zeroes */ },
 };
 
-#define SPR_UNCORE_MMIO_COMMON_FORMAT()				\
-	SPR_UNCORE_COMMON_FORMAT()
-
 static struct intel_uncore_type spr_uncore_imc = {
-	SPR_UNCORE_MMIO_COMMON_FORMAT(),
 	.name			= "imc",
+	.attr_update		= uncore_alias_groups,
 	.fixed_ctr_bits		= 48,
 	.fixed_ctr		= SNR_IMC_MMIO_PMON_FIXED_CTR,
 	.fixed_ctl		= SNR_IMC_MMIO_PMON_FIXED_CTL,
@@ -6027,8 +6024,8 @@ static struct intel_uncore_type spr_uncore_cxldp = {
 };
 
 static struct intel_uncore_type spr_uncore_hbm = {
-	SPR_UNCORE_COMMON_FORMAT(),
 	.name			= "hbm",
+	.attr_update		= uncore_alias_groups,
 };
 
 #define UNCORE_SPR_NUM_UNCORE_TYPES		15
@@ -6513,8 +6510,8 @@ static struct uncore_event_desc gnr_uncore_imc_events[] = {
 };
 
 static struct intel_uncore_type gnr_uncore_imc = {
-	SPR_UNCORE_MMIO_COMMON_FORMAT(),
 	.name			= "imc",
+	.attr_update		= uncore_alias_groups,
 	.fixed_ctr_bits		= 48,
 	.fixed_ctr		= SNR_IMC_MMIO_PMON_FIXED_CTR,
 	.fixed_ctl		= SNR_IMC_MMIO_PMON_FIXED_CTL,
-- 
2.56.1

