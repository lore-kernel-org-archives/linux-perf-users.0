Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563445;
	b=JGaTy2X5WamxF+0qk7XONR3VHflITjw7U3q2THQO55p5fxtp49NbZ0XabiM5Iz3fVuoZ
	 lNsm5qbhcux3lpWrhd6cjhiuU4G1TuPIKvF7GxLwz7QYuL6fPdJvmJq6KRyYsJGQuSqNw
	 /1+DsBPssSrxH52QnI2XL/8+Lk0GaG2N6qxnAiaTqw8bP8gh+N5wM/kSVqx88QNUDKmMb
	 6ZB1zdrK7mU2GNfx156i02yPXqKYOisUs89h9sy4d9yQaknhi27gKOPpqHk+LiGeKpa9a
	 ltrFHfrK3BAS2hxJXyDKxNHMO9T6ADHq3DzQ+XH3x7SXd9jCIs+NwflM8KNVox5g5sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563445;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+VrusztWcxAbFb2Ygjbm1Bd3NBqFjSGPUvC1bNE0cUE=;
	b=ai57XFaaPuc1CvY8jey7yC99DusNsI/nEoZg4nPPNsJkTa30ZnwAlfUoVJwo4ZV0OCcp
	 JIf1D6h1Y9J/nO3RzA9xnZf+vYabWoJJdTQ8ao+mh2FrJe/CrW0Xrg8F1PnEmforu9dzX
	 ZZYRhfBKK8lHMCE2PxXRw4q3RVNgll6d3SxIZWcciC5eVug2MDA/0UzAolJ/+V6eW5vFG
	 apTi7ebk+3Rx+GYaH+5toqcV7Ed2MZ0TTbzphtr7k8F2SK9V4g4d1bef6gLYz4uNWiyge
	 xQeQFWnQX1p098t2H15JtVZSlNukQoD6ZpvRk2extB1lDnsbrO22FYdkedGHuPRCCCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S39ihDnR;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982E8606A6A6;
	Fri, 18 Dec 2026 03:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 982E8606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S39ihDnR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563444; x=1829099444;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+VrusztWcxAbFb2Ygjbm1Bd3NBqFjSGPUvC1bNE0cUE=;
  b=S39ihDnRkp+aWESccvFp/tDur2+EXkZgYishvsvjYgCrCRklmwf0wPvI
   3Sne82IeUh9iiuiPsg75jJ40us+TGeg8LnZQWhK/9QiRZA1Es598lgDGS
   5oIIzQx/1ZTIdWZBdsSXSHBdMX1ZrzZg/l5Zdw1tRw9bfEgtQRZi9HKU3
   2r+MQ6f1u2rMmTV0So6FoDtdjuX25w1155KFZSQQ3s1O0rr+WaPhCQeBD
   r3Le3qQZVuHlpxpqBhrXIIgCG32OWbsRsn1wnvaO7YeVwoECU8MaDGFJA
   X1nBXwOJFWtH5+rIHpFSDSa4maRva4c5DicwRV9MfChCktpPzIf+DbBza
   Q==;
X-CSE-ConnectionGUID: QTnC2vMqSMStLCT9Acd+1Q==
X-CSE-MsgGUID: mkwEpB2YQ66nhBsrFe6eYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845467"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845467"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:35 -0800
X-CSE-ConnectionGUID: TUomgVOZTuefgHC8x9AAiA==
X-CSE-MsgGUID: kTMLyzQDRN2nla/AM212xQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627782"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:34 -0800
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
Subject: [PATCH 08/23] perf/x86/intel/uncore: Fix SNR and ICX CHA shared reg constraints
Date: Thu, 17 Dec 2026 19:58:24 -0700
Message-ID: <20261218025839.6536-9-zide.chen@intel.com>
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

On SNR and ICX, the CHA FILTER0 register is shared across all counters
within a box. Without specifying .num_shared_regs and constraint
callbacks, events with conflicting filter_tid can schedule concurrently
on the same box, corrupting each other's filter configuration.

Without this fix, the following command incorrectly succeeds with
events requesting conflicting TID filters on the same box:

  # E1='uncore_cha_0/event=0x0,tid_en=1,filter_tid=0x1/'
  # E2='uncore_cha_0/event=0x0,tid_en=1,filter_tid=0x2/'
  # perf stat -a -e "{$E1,$E2}" -- sleep 1

Track FILTER0 as a shared register and use generic uncore constraint
callbacks so conflicting TID filters are rejected.

Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index a77c86c7a3fb..d9eb268a7520 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4558,6 +4558,8 @@ static struct intel_uncore_ops snr_uncore_chabox_ops = {
 	.enable_event		= snr_cha_enable_event,
 	.read_counter		= uncore_msr_read_counter,
 	.hw_config		= snr_cha_hw_config,
+	.get_constraint		= uncore_get_constraint,
+	.put_constraint		= uncore_put_constraint,
 };
 
 static struct intel_uncore_type snr_uncore_chabox = {
@@ -4571,6 +4573,7 @@ static struct intel_uncore_type snr_uncore_chabox = {
 	.msr_offset		= HSWEP_CBO_MSR_OFFSET,
 	.event_mask		= HSWEP_S_MSR_PMON_RAW_EVENT_MASK,
 	.event_mask_ext		= SNR_CHA_RAW_EVENT_MASK_EXT,
+	.num_shared_regs	= 1,
 	.ops			= &snr_uncore_chabox_ops,
 	.format_group		= &snr_uncore_chabox_format_group,
 };
@@ -5149,6 +5152,7 @@ static struct intel_uncore_type icx_uncore_chabox = {
 	.msr_offsets		= icx_cha_msr_offsets,
 	.event_mask		= HSWEP_S_MSR_PMON_RAW_EVENT_MASK,
 	.event_mask_ext		= SNR_CHA_RAW_EVENT_MASK_EXT,
+	.num_shared_regs	= 1,
 	.constraints		= skx_uncore_chabox_constraints,
 	.ops			= &snr_uncore_chabox_ops,
 	.format_group		= &snr_uncore_chabox_format_group,
-- 
2.56.1

