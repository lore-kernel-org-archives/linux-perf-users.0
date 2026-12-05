Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441670;
	b=xburHt48Ye+sbvbOIauftrF/rWNNrbHqk1nKMJSGLGWXXDzuwUSGyrACrmaTPv/LyGx+
	 KjZKKlJ7+uZo2oM4PYSQi9rjx2mhVMac1zUhFeyaQLMf7nuPVuF1BbLFOS0OuPkWWUaNP
	 sOp/MMvaFvnPMKo4dOCXTUK1OjxzPVWOSmQiXjZIM/N8nFCqOmnHPwEAeuEEzzzFghZNT
	 7drC8bS0gZvswXn0vyjxNcL+annxKqLlhKXRZ+V3hQDyD4PfiOWyyxNnNQwgTvQGStiV1
	 KHnpv9ETOiBWppiHplrX2b1nZ7wBE1IOuqs9yW0T3AiKGwl5ILMXDA7oz6FaojFoftw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441670;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JgL/67619kQRA1KtyxjO/sDkwHP6dLa+4b21SMQ8tEQ=;
	b=EcHhBtwzK8HonzkJ4TJ3/Uf3oBIC28obXyo3iuoxX0WgIvA52HbXn/RCgllb1aBAAztw
	 8pycaKoOlgTJ2DbSVDKamWxVdmB4LF8MOGhzyBXHzWLI6wGQhM8LA7Ft7ZnIpXhV3D0p3
	 pYYRK9avKlYwPPyKLQnjVsWAfm1ggI2fuwBb/5+lZMFoj409iKCzoWqCBJSn5DB3R82h0
	 ksvZtoE/86MDc5O+xY/pl3AjH8eBx3uxz8l4Sdb4BU1TAzuxWN4mNIbdTl0ZlS4X7P/We
	 iyHWAG2nCg/UJrdP4sdAp4Q9tZM3rgktPoY0FlEEm+7kzc2vhPrEnreuEH7/HXeUP6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rd7fehdn;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DE5606A68A;
	Sat,  5 Dec 2026 03:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DE5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rd7fehdn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796441670; x=1827977670;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=JgL/67619kQRA1KtyxjO/sDkwHP6dLa+4b21SMQ8tEQ=;
  b=Rd7fehdnCyF12XLlNKfBntjVRvCb+UAg1GkVCcnu65ePoFgm5qwNW3ar
   NoMOHnlSMSAeDRyBMzSo/m+97PjvYljzo6paZa/6S6pkLKGOUTd1tTK12
   3TlK/0kG9WqQkWQHdYuo7PwTyznxpqlx+SsVJCslMmk7d2yjbxhd+dIgi
   ZSRFfTytZ7OXypXDUGWxLo2cLtUcHzFDNQ1mQowHNl1o/jEOmO4tHJ4lK
   OEg0L38pg088Gj4ElIWe+aa1bIGwQVh5p4XopSNI/jX8ey78M87HL1gBl
   C9stwHxQQOOQoytDRsj9lxkus+63UHeAGGx0NqRJW7rxJGbAoMutkh9t2
   g==;
X-CSE-ConnectionGUID: jDUPZEItQL6IV+EhlIDMZA==
X-CSE-MsgGUID: rnsqFxz+RGOx2OXqddwCtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5439717"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5439717"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:29 -0800
X-CSE-ConnectionGUID: dmlDWTRDTeqhBWjkFqJQmw==
X-CSE-MsgGUID: YCDegu9rRQ27EIdg3ved6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14787695"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:28 -0800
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
Subject: [PATCH 06/12] perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and HBM event formats
Date: Fri,  4 Dec 2026 20:22:47 -0700
Message-ID: <20261205032253.258646-7-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205032253.258646-1-zide.chen@intel.com>
References: <20261205032253.258646-1-zide.chen@intel.com>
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
registers with an 8-bit umask. However, their types inherited
SPR_UNCORE_COMMON_FORMAT(), erroneously setting event_mask_ext and
exposing non-existent extended umask bits 32-55 in sysfs.

Redefine SPR_UNCORE_MMIO_COMMON_FORMAT() using skx_uncore_format_group
without event_mask_ext, and switch spr_uncore_hbm to use it. This
narrows the sysfs umask attribute from "config:8-15,32-55" to
"config:8-15" to match hardware specs.

Fixes: 85f2e30f987e ("perf/x86/intel/uncore: Add Sapphire Rapids server IMC support")
Fixes: f8a86a9bb5f7 ("perf/x86/intel/uncore: Support HBM and CXL PMON counters")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 9e164beb32c5..14232ef4f77b 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -5926,8 +5926,11 @@ static struct uncore_event_desc spr_uncore_imc_events[] = {
 	{ /* end: all zeroes */ },
 };
 
+/* 32-bit MMIO counter control registers (4-byte stride, no upper dword) */
 #define SPR_UNCORE_MMIO_COMMON_FORMAT()				\
-	SPR_UNCORE_COMMON_FORMAT()
+	.event_mask		= SNBEP_PMON_RAW_EVENT_MASK,	\
+	.format_group		= &skx_uncore_format_group,	\
+	.attr_update		= uncore_alias_groups
 
 static struct intel_uncore_type spr_uncore_imc = {
 	SPR_UNCORE_MMIO_COMMON_FORMAT(),
@@ -6024,7 +6027,7 @@ static struct intel_uncore_type spr_uncore_cxldp = {
 };
 
 static struct intel_uncore_type spr_uncore_hbm = {
-	SPR_UNCORE_COMMON_FORMAT(),
+	SPR_UNCORE_MMIO_COMMON_FORMAT(),
 	.name			= "hbm",
 };
 
-- 
2.56.1

