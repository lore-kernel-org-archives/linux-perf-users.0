Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085999;
	b=g2+cw8Pc/vuL17RnMYtw0+JHBDcV/DqKPiuYsnoE0QU+e+LXRMN/rZlO1S5YBI/I8qPu
	 H8lOWpmeVlXUMnVBL5xzTr+K6suK7uFgrimeLxbhIE5EIsyP73V0n1lynLhiItQWnX/O3
	 sVPmKiGcbz0h8304HXdXI3ewLFQvNw3mxaXNocv+Y/OfCgIj+7EfQAFpq3UxG/Lid8V2s
	 yYtjVVsIU8yUFTdoBdTAFtA0WdmKTDCZRbDYeoPCLJ0f19Vg0yVY9xdEH5lyYzoxsJyKq
	 nQQk1ANkQUA7nghg3iDooKHZCfKzpX3FKS15/ly5mvwnR1EW/oVardY67mpgyX8LjDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085999;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z2QD0CZXhVdFpMKssiwIF7gZ4NMM/u/5aV7d6MkeHIE=;
	b=xgFnr0lLDu97OIwDsKbPbs1Sj/IJnqHBtA0iVhkuybfxtwnWbXtRZuuIdOhTRgxbcGrT
	 u7MP9xGnEoH9HK2L+FRn40nO/yaQdXDixqfHoOB6VfLuML5ArcsZ1BfQN2ftxygThrEEF
	 aqDDHozL69fREoRFWFm9n3O/vFty7KE2TDtT8bv6/levbVyOtPSxj+ZEeKbthDTXJf6UF
	 L4gofRf9jNjU/epWLJkFsqI/KMcGTF+oLcyCgda2UQ1Tspz5REGPJ4pX7XIF33AYrmsR4
	 Ro50sE9zn6ety00d9PCH3CWdJEbmiy1o+chI0oCL39qfvMzuL30RV//VhZEU2vOBGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ku4bZM1H;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BCC606A32A;
	Tue,  1 Dec 2026 00:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BCC606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ku4bZM1H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796086000; x=1827622000;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Z2QD0CZXhVdFpMKssiwIF7gZ4NMM/u/5aV7d6MkeHIE=;
  b=Ku4bZM1HZA7bPs3EFogLtKYM0O2qIzsVNgMouxMFdRtbjtK/paVjBbgS
   OjEjNJtnUZMzz2m4CRso+s7NXEON39EEFbU1sV9b6xXubKApMVZeKkyGM
   BQ8cfuZYBmLjgHxTVyLSQDmGpHRAPzq0ai8Ta/Nx5g4pJJjabMq4G2rQ9
   USONcn+OfBa9WRKud//uYTonqUctAaLRqI1paYCHa96twlwUNkUXVZVai
   ekcHI2PWjcogWv6jHx7Bgyf+Y3fnTvUUL9hSgNB4Xx03s27zvqlqFvHwt
   dkS4ZUbSXp129OMrtKDkW+4bUbaE6vj1epb74cds/a2ZXnCvBuBIE44OJ
   g==;
X-CSE-ConnectionGUID: kOMi7so8QVytcY3n+NVGZA==
X-CSE-MsgGUID: MgUe0aYVTYCz0Rt73QVAWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4846059"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4846059"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:46:39 -0800
X-CSE-ConnectionGUID: 5HtuPYhIQW6OEny+IgZEkA==
X-CSE-MsgGUID: Z4I/uHI+TrScDhwcxuoWlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13678862"
Received: from spr.sh.intel.com ([10.112.229.196])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 16:46:33 -0800
From: Dapeng Mi <dapeng1.mi@linux.intel.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Andi Kleen <ak@linux.intel.com>,
	Eranian Stephane <eranian@google.com>
Cc: linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Dapeng Mi <dapeng1.mi@intel.com>,
	Zide Chen <zide.chen@intel.com>,
	Falcon Thomas <thomas.falcon@intel.com>,
	Xudong Hao <xudong.hao@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [Patch v2 13/16] perf/x86/intel: Initialize arch_pebs_index to 0 before writing MSR
Date: Tue,  1 Dec 2026 08:37:05 +0800
Message-Id: <20261201003708.1806748-14-dapeng1.mi@linux.intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201003708.1806748-1-dapeng1.mi@linux.intel.com>
References: <20261201003708.1806748-1-dapeng1.mi@linux.intel.com>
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

Only the individual fields of the local arch_pebs_index 'new' are set
before it is written to the IA32_PEBS_INDEX MSR, so its reserved bits
are left uninitialized. Writing non-zero reserved bits to the MSR
triggers a #GP.

Initialize 'new' to 0 before filling in its fields.

Fixes: 52448a0a7390 ("perf/x86/intel: Setup PEBS data configuration and enable legacy groups")
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 3762f4a7ca2f..6d1038186197 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -3528,6 +3528,7 @@ static void intel_pmu_enable_event_ext(struct perf_event *event)
 				ext |= ARCH_PEBS_CNTR_METRICS & cap.caps;
 		}
 
+		new.whole = 0;
 		if (cpuc->n_pebs == cpuc->n_large_pebs)
 			new.thresh = ARCH_PEBS_THRESH_MULTI;
 		else
-- 
2.34.1

