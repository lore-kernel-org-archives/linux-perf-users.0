Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563447;
	b=SU2Y1SK1G231xwR7IIImb0J2neuoxExM/2yoRZTXKbOsGeZgEBYc4zWsT69VKGvdJ3u0
	 dElsToD8eMdfWUGaYnWGsLQlhhSA+7LLNJk4hsb4IOpJ6lct0drfBimScYje4/wnKScwc
	 P26DxGN/qOdxd1QCyklYjcByok4R3fM/h6EyoHFMbNjorM1hDy5GYbeHQmfRXDM9aCeSy
	 4xAS6rH1n3vK+gzURlOpsPDTlmFq971gBOiVZ3x+z99RkfNQPTYenJzaDgzejbh2if6uO
	 kjqmmNXI/AkbmfxSZc0oAWTdIsHDtlReChVNg4FoYD6TpSGfu0CN/2/isXCy0gnwlBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563447;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HngwBrJ8yjscuhvZHtlrCEV/UqeMQRkx4ex0KcoWuiU=;
	b=lEe9LG8Te/aPnFSNmDeF0yCT3uZeRvhJImCr+HP4ktCwAPwu1TkRScuNb5qqehb+WFlw
	 OPXEgIVVD809hUv1uZDoo0ZrC+oXc/PTT9Sue3Ob1W6meqWWjwTkDhr2wX2RN8/SRVE4f
	 voO0/djIqrMLxvaIlm6qRwBVIVt9oWRE6+WLlsyhiHO9d5CFITllB5t6yVv5NrPEyleS1
	 B9HG8bTEb1lJfvV2lhjTKSiKvYZ2CS8H1uUfaQoTYOlCGr/OZcdhSUHc8TeowbYCQXDry
	 +yLSV/g/O9qxBu7g//u3q9lzNtG25LHA42HtuCnt90MgxBsc21Kkdd2ifINUi3B0HVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JlQYPBoF;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA2860A3832;
	Fri, 18 Dec 2026 03:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA2860A3832
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JlQYPBoF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563447; x=1829099447;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HngwBrJ8yjscuhvZHtlrCEV/UqeMQRkx4ex0KcoWuiU=;
  b=JlQYPBoFMc0htnzsiLASPr6yquSrBzbyTxqdAdzuZTty2UIdgzX4BA4b
   UAkvNv8/EV00PNkybJUq7Th76oqw/llLqGteOc6yRVsanF63iiSXjRGiW
   51TvpDOYxxog+dYNlNNIFkabQ8TV2gFDpEehd1V1Yaue4g7TF0CMETp8B
   aiwPl1nurEIYTLL6rTCUh/0X64QMWfaRDQZcsmXLu2et9FDLbY+fTmokS
   Uqh+POIlI1EjygKQrJp8ZXBEgXpfQExZZAA0HPv2Jna7/+zmuMEb8dYkL
   +fJTGpDB0NDAvjgKgdIgk04F+p42UGxsTUEImnU4dEjPj7mWB8M591QqN
   Q==;
X-CSE-ConnectionGUID: cIg5t4X9ToC021Q8JxEK/w==
X-CSE-MsgGUID: 1XKT7OGJTyW4LHL1E78DEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845533"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845533"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:40 -0800
X-CSE-ConnectionGUID: RfLd2JT6QaOhegAhGfRs9Q==
X-CSE-MsgGUID: VkJ3quANSb+mzV60UtpHCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627833"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:39 -0800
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
Subject: [PATCH 21/23] perf/x86/intel/uncore: Initialize global control PMUs first
Date: Thu, 17 Dec 2026 19:58:37 -0700
Message-ID: <20261218025839.6536-22-zide.chen@intel.com>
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

Some client platforms have a global enable bit, and no uncore PMU can
function until the uncore is globally enabled through the box_ctl of a
designated PMU (such as cNCU or sNCU).

PMUs are registered in array order. If PMUs without box_ctl are placed
before the global control PMU, they are exposed to userspace while
global control is still disabled.

Theoretically, there is a short window during registration where
perf_event_open() could start an event on an already-registered PMU
while the hardware counter is still frozen.

Move the cNCU and sNCU global control PMUs to the front of the Meteor
Lake, Lunar Lake, Panther Lake, and Nova Lake uncore arrays so global
control is enabled before other PMUs in each array are registered.

Unlike discovery tables where array indices map to hardware unit IDs,
the order of these static arrays does not otherwise matter because PMUs
register independently by name.

Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snb.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
index 055131c508ff..15e48b13b568 100644
--- a/arch/x86/events/intel/uncore_snb.c
+++ b/arch/x86/events/intel/uncore_snb.c
@@ -756,13 +756,17 @@ static struct intel_uncore_type mtl_uncore_sncu = {
 	.event_descs	= icl_uncore_events,
 };
 
+/*
+ * Each uncore array must list its global control PMU (cNCU/sNCU) first
+ * to enable the uncore before other PMUs in the array are registered.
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

