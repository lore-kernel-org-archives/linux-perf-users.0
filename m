Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364047;
	b=2nyuJEUd9WLAeUB6Qf3ss/hcU9u6hzNLTodnSrApvgAoJLVpkCesGpdErCOIbI2WSgzb
	 k3hyvgvvvofpjSH0tjZ00pZxo1qslmxmxtR5LFgYTsdB3HpW6mhn/Sdz6d1KyXflkIqQR
	 CVZWVkUcU0QSpoxbG/iLo470fkeaIHXa4yXVfm2AypUiTH9k5Th2rtmmrfTmyu2sFjk4j
	 qz3K6cU/1+326Hu2GWVU79zQgy8MhEmt0/j+Pc5FdB8WrscZJC87z+Lo7DtV09IktLh5Q
	 9xnpZ+fz37Sf7JamYsN8bICmC4uerbuyOeQaxSdXxQsdOMQqg0FDrcHL7cEcoGuykJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364047;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ARGcOhwBApTkHYB6D8f01x4e5ffX0V6ofq3oEB9fGOo=;
	b=FT1ko4uFq8GIDf1sqtgFo9iYdV2hVCLt5JGIWjFSIFaGKWL8NTsA9c1F7p6bcEAMmmgq
	 GhcVh5F6DoCeSXEiC0QvnMuRFH87dHBT0u5lyymRsby/mn8VZ3UNgKFt6OZ4SKQ2VBuqg
	 jZz0EQJVPMUPH7X9WWkhiUai9zMykUY6RB2fy6WIu9btY2ejYotjUD/jiH4rNDMjsVXft
	 Xm39JDU68KLVOyrlEXSTuhnCTMaxceK5IztOkM5p4rInopdUR5YXfy3881YgDx26QPlnz
	 lbVp2wGVUMV5d8me1Mwlf4inJQ7pVDyi3I4erdMExtbtxZRKiVg4Lae4xMTMYXXk1HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PkZG8+Ks;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC39B606A6BC;
	Tue, 15 Dec 2026 19:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC39B606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PkZG8+Ks
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364047; x=1828900047;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TTPTgpJwBGkRVyiGurZImqlwHuO66gVQy0hsckMbzlQ=;
  b=PkZG8+KsMucWenQ7tE6yb6m1WZvpbq85a5KsT6Cd9Fa/GghFbbUY1vfb
   bABmF8iR1Z4NBU614Q8agCDHJ7hGiUVKHJ9wM/q0uQEurBOBMtTYYYkeL
   E+J1GYqFpNq96+0Qez68BTH+nPWaG+bmahxgW/UfL5jySCuZyjMqLCFeH
   oYzjxiLl/0z1lj0OX7Wq4zUJMnfUGMNa22+0gizyizvucuRnHkb4Uxwil
   4vye9qV9mOTnyO2A9TYiU537/9uijcPTgr4aE6m8II0UrRgLoftC/MTru
   sL3aFa9OcRNDf1s8sTbBk/UZ4UpDHUWcVYHoN9krTEdRzKAmccjZhPd7p
   A==;
X-CSE-ConnectionGUID: bS+o9NnGQpSkjZhlt4/Egg==
X-CSE-MsgGUID: ouGtD4MsQP2UOH69UBTYfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144253"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144253"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:23 -0800
X-CSE-ConnectionGUID: EvK6h0RpTo+gOsP5VfGuWA==
X-CSE-MsgGUID: SBr6ieE7QPODLdWZ0jzmBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056789"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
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
Subject: [PATCH v2 14/14] perf/x86/intel/uncore: Fix DMR IMC threshold field
Date: Tue, 15 Dec 2026 12:35:23 -0700
Message-ID: <20261215193523.985078-15-zide.chen@intel.com>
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

The DMR IMC threshold format (RES_THRESHOLD, EDS 23.3.51) should be
a 9-bit field spanning bits 24-32. Currently it is defined as thresh10,
erroneously overlapping bit 23 (inv).

Fix this by defining thresh9_3 (config:24-32) and setting
event_mask_ext so that bit 32 is not masked off by perf.

This is a user-visible change to the sysfs format ABI: the "thresh"
attribute changes from "config:23-32" to "config:24-32".

Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Diamond Rapids")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Collected Reviewed-by tag from Dapeng Mi.
---
 arch/x86/events/intel/uncore_snbep.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index aab7abfa69b8..26bac8b06eb1 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -480,6 +480,7 @@
 #define DMR_CXLCM_EVENT_MASK_EXT		0xf
 #define DMR_HAMVF_EVENT_MASK_EXT		0xffffffff
 #define DMR_PCIE4_EVENT_MASK_EXT		0xffffff
+#define DMR_IMC_EVENT_MASK_EXT			0x1
 
 #define UNCORE_DMR_ITC				0x30
 
@@ -503,7 +504,7 @@ DEFINE_UNCORE_FORMAT_ATTR(tid_en2, tid_en, "config:16");
 DEFINE_UNCORE_FORMAT_ATTR(inv, inv, "config:23");
 DEFINE_UNCORE_FORMAT_ATTR(inv2, inv, "config:21");
 DEFINE_UNCORE_FORMAT_ATTR(thresh_ext, thresh_ext, "config:32-35");
-DEFINE_UNCORE_FORMAT_ATTR(thresh10, thresh, "config:23-32");
+DEFINE_UNCORE_FORMAT_ATTR(thresh9_3, thresh, "config:24-32");
 DEFINE_UNCORE_FORMAT_ATTR(thresh9_2, thresh, "config:23-31");
 DEFINE_UNCORE_FORMAT_ATTR(thresh9, thresh, "config:24-35");
 DEFINE_UNCORE_FORMAT_ATTR(thresh8, thresh, "config:24-31");
@@ -6584,7 +6585,7 @@ static struct attribute *dmr_imc_uncore_formats_attr[] = {
 	&format_attr_umask.attr,
 	&format_attr_edge.attr,
 	&format_attr_inv.attr,
-	&format_attr_thresh10.attr,
+	&format_attr_thresh9_3.attr,
 	NULL,
 };
 
@@ -6598,6 +6599,7 @@ static struct intel_uncore_type dmr_uncore_imc = {
 	.fixed_ctr_bits		= 48,
 	.fixed_ctr		= DMR_IMC_PMON_FIXED_CTR,
 	.fixed_ctl		= DMR_IMC_PMON_FIXED_CTL,
+	.event_mask_ext		= DMR_IMC_EVENT_MASK_EXT,
 	.format_group		= &dmr_imc_uncore_format_group,
 	.attr_update		= uncore_alias_groups,
 };
-- 
2.56.1

