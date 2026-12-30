Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648391;
	b=IiUXb9FFSvccH8cUafuVOi8VD71GHyZN8Qazj9BdB5LCSIctpCd+CCncd0kIWQ1/9vhU
	 T5SkqMSEmTMA6oLoiOe4VYkUMxX+3Ad8TxCEtmO2ZmlY60lmZtG1tsOiglrcZfM6UM1uO
	 OV9sV+vJh6IsIvydYzgIfvv3ftrB4Apt8ddJu//d29PSDFw1GkNTm3wWIPwhVV/A+f2dC
	 qDprIirBM/j+J/V6km/pMw84qdubiwm+kvielU1AAuCPJAkB3ZsJ8fV+PZVdZGUI45+Cy
	 uWO6rbFPvXXhpoIyT0gipbM/fwb2uAgfwxLSM1D+3i6i4vOCTIG7bN75/sv6uqHkUBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648391;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f7sXiGB+aOByOrHA4dZ+6qrw2qXfF2xP9CNjgEzD22s=;
	b=jJ2479OJsdSXkjHUJWNJKxRw3LKa4vv3nDnbYsoxG2I/vn+AJkgjFRUKEkKBxmEBg0bL
	 5LJxOq7F1Nbl/dRzmzwWJVOCL8HrkV5g1vy/5aaQZPkgGpqK5v6PpT9w757U3NKR3GsSl
	 xsNlNXsNHXs9QNiZxmy29LQg4sCr/nYPSnRGq5jjKE8Ey77LwTgMa5dDcS7mCepk18WNm
	 9akcRYhEjeHkrNhxr8YWEd3a6Y8oKDrcwVKw9f1ze6VgnZGU+X37EB5dEK4x798qddCsS
	 e3EZYhawv942/jBPFo6PT2pKNNVHIaNgIAfMwx0B3I9IcoG/uX8co7yijFNBUu9rvJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WoPo6wUf;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4037860A6F5A;
	Wed, 30 Dec 2026 16:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4037860A6F5A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WoPo6wUf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648392; x=1830184392;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=f7sXiGB+aOByOrHA4dZ+6qrw2qXfF2xP9CNjgEzD22s=;
  b=WoPo6wUf70u3G/lJrGX49mDfO1pxXUXRKmPtHyJOIembAKKOzwsHqylI
   tieuWWn3mlnUGLRQKvHNVO6Jqa8Wn1xVY8Lfo4TvK2Tkw4AARJtpSN1E1
   RlgEFA52B6ZhQsyA0E0uYLk0RdA+qqIMuRIdUY+zNGeeE9bEhJMB5LMSR
   RgSD/Nl1+KWmuraWt7q3CQtn13zA9WQc0CJJap5stIF7PAsUftA4xLrq/
   37JCoAEPSC5M5yXOHHRePEPm3V6fH/A4UKg9u4iukVrm+tmZ0SgB6EkYv
   Lg5f6SlKPoGQEnWLgztcXMWeT50QzZwsFj7caLxcesmmTV5CQf7Pv5Yk+
   w==;
X-CSE-ConnectionGUID: uf8EfJELSkSs//bjksI/lw==
X-CSE-MsgGUID: jX6HrfZKSnaUhaOTPMijDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492707"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492707"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:08 -0800
X-CSE-ConnectionGUID: QrAkd2F9Q3qXMtjWCYjoJg==
X-CSE-MsgGUID: W01opuDGR8mXGbOD3Gn4bg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690461"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:08 -0800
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
Subject: [PATCH v2 22/23] perf/x86/intel/uncore: Drop redundant CBOX ops for Panther Lake
Date: Wed, 30 Dec 2026 09:20:16 -0700
Message-ID: <20261230162017.511945-23-zide.chen@intel.com>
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

Panther Lake lists mtl_uncore_cncu first in ptl_msr_uncores[]. Its init
callback, mtl_uncore_msr_init_box(), already enables uncore global
control through the cNCU box_ctl register (MSR 0x240e).

There is no longer a need to rely on lnl_uncore_msr_ops to write the
global enable bit from CBOX box 0. Drop the redundant CBOX ops override
in ptl_uncore_cpu_init().

Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Clarify changelog phrasing to avoid dangling relative clause (sashiko).
---
 arch/x86/events/intel/uncore_snb.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
index 4a810fc37457..4a2595f760df 100644
--- a/arch/x86/events/intel/uncore_snb.c
+++ b/arch/x86/events/intel/uncore_snb.c
@@ -2000,7 +2000,6 @@ static struct intel_uncore_type *ptl_msr_uncores[] = {
 void ptl_uncore_cpu_init(void)
 {
 	mtl_uncore_cbox.num_boxes = 6;
-	mtl_uncore_cbox.ops = &lnl_uncore_msr_ops;
 
 	mtl_uncore_cncu.num_counters = 2;
 	mtl_uncore_cncu.num_boxes = 2;
-- 
2.56.1

