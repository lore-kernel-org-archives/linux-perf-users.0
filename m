Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085926;
	b=s0Ibtt+o3Ggh0V9GFQ6P7RvvRhA5e/GUCWw9OZNq2UPgeHCp1dNFkeDYCHYYQu7yTvkS
	 vWsFkjwOghKTg4NMvuXOaUPaxbOtt4pXVuZ7o2atXJun6NVsAVhql3Gyfp0C+cXbXLz6W
	 DeGPRQG+Uev18vaMl/lf9yxrzbO59RAF4KixtNAkX40w6Vw0go+ezMt6+qXk5w1p87V3m
	 aMqip+xWz+kOgObf0zhneaESMdGqer5Bj1qAHU6YcojTadghdX512cjfdHIiFD1kYMBFc
	 ic4VnjEcjqjSCP5rWuz0WoOXFStGOZnAB7ptXrIgDQBGinR5JfXq9Woybhn07LeAP/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085926;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VetWvXg28VmMFKyHjN1xX7QL/lR4KxenkQO8Ah0f8qA=;
	b=yhmsWdLRF9OH2FPSL9IfmuIxvAhiiNIBcjVnbxw3gpyGdhBZyUMwrXevFQ3OJ1BaYO2C
	 gDR66e42fYv6gbEENQQri2uSPiEv5AVIpr7SsO5i6fJuccR18k11h7mHO/qPO4ZFI0q9r
	 HuVxClKe2WY/814E3iaGwKRgEl0WsXBv5ynMKyGBE6F5xzT9JEsiPvALLNIS7zyV8P8QG
	 cXOkT5FwSERPDYaMUx2qhchQGpL5t2EyVU4iJypMb8OW5Gtfv3skJtPY4oCXNfeuYi44+
	 N05pGuBtVpwfF6QOkHysjl+6UPjiVbI6rifGke5nEqQRtgfSlaGuMTIL33VupXfH7Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=evfnp19E;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E40606A320;
	Tue,  1 Dec 2026 00:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E40606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=evfnp19E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796085926; x=1827621926;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=VetWvXg28VmMFKyHjN1xX7QL/lR4KxenkQO8Ah0f8qA=;
  b=evfnp19Ek+YxFxKOOjs7OyBARCzPvpzwQlcZoPoi2cYDgRhTpJrjn/V/
   nKPPUnXgAk0hkf7zuxqV+gC1xfUe+CjlYuyMrWy54ipSROiUXmS8oVcaj
   YwlJVnM/pf4u+dvRrzaj+zaG+EieX6INPS4lKykFXdl7pwoN/6TCW9P5Z
   5CQ9puKrk7XWQKf3x6e2g6v++9Isv88+Pt1leMl6ZB6FWf1NUMDop9Pdl
   yAjNA7rrv2fuizMSsLye/7IviW1AE4VaybrFMgWv1HO+6HgLp3FLfCx0m
   OgYCVD+OIqjT2/1MFNMuz0boofa38X8hErCHB8SRwoEqBZyn/QFNtnkoA
   Q==;
X-CSE-ConnectionGUID: Kk5c6G9LS2yBPr5hl2Zd/A==
X-CSE-MsgGUID: mtMI1CzCQ8iIaDvVrT69pw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4845900"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4845900"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:45:26 -0800
X-CSE-ConnectionGUID: E+WJsRLqT4+SXnBRqzVkUw==
X-CSE-MsgGUID: SgloW+UkRpSGk5V3Ch0ufw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13678398"
Received: from spr.sh.intel.com ([10.112.229.196])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 16:45:19 -0800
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
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [Patch v2 02/16] perf/x86/intel: Check if BTS is active before handling BTS interrupt
Date: Tue,  1 Dec 2026 08:36:54 +0800
Message-Id: <20261201003708.1806748-3-dapeng1.mi@linux.intel.com>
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

alloc_bts_buffer() may fail while the PEBS buffer allocation succeeds.
In that case cpu_hw_events.ds is non-NULL, but the BTS fields in the DS
area, e.g. bts_interrupt_threshold, are left zero-initialized.

With bts_interrupt_threshold being 0, intel_bts_interrupt() wrongly
treats the BTS buffer as ready to drain and returns 1 on every PMI even
though BTS is not in use. The PMI handler thus always reports one more
"handled" event, which defeats the NMI back-to-back detection in
default_do_nmi() and can swallow genuine unknown NMIs.

Fix it by checking bts_active before handling the BTS interrupt.

Fixes: 4d4c47412464 ("perf/x86/intel/bts: Fix BTS PMI detection")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c2fdfad5-341c-48c0-87ab-af4d31d19aee
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/bts.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/bts.c b/arch/x86/events/intel/bts.c
index d871799e4f79..4bc54614978f 100644
--- a/arch/x86/events/intel/bts.c
+++ b/arch/x86/events/intel/bts.c
@@ -464,7 +464,7 @@ int intel_bts_interrupt(void)
 	s64 old_head;
 	int err = -ENOSPC, handled = 0;
 
-	if (!bts_ctx)
+	if (!bts_ctx || !x86_pmu.bts_active)
 		return 0;
 
 	bts = this_cpu_ptr(bts_ctx);
-- 
2.34.1

