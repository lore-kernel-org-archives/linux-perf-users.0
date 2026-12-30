Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648384;
	b=SF1Wkn09ON/uv4wgEnMFbB4JLvWkekG+oTZAk9VwFpb2UEiB7g52rkBLpE8kbYxoOjMK
	 L8RsFbffVdWD2yMpMUMGlR+5bePCQDlB8cF79jDdhkRKuf1Iqu88RihtrUOhRbhjdLbvf
	 t7IWQ5icg45Im022RHqi6acuYTqni5/XY92oS0uXKVtKa+qXrJskR+oQ097zSr/hmq5Ia
	 hvhAVokiFCMbdNg+WDvYheepITChyt+hpJY449HX2jiI6SDku3bSLvAQx3LBOlB+1+Gej
	 pLUnBNyXkWRsZXDHx6S63vGqt+exC7SKxYS7ztOXRbyaw7pEsK3oTk9r9CGKXXjSI+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648384;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FLt6Z8PS8AQ8bBwGRww9g0iLH+k1GxzLQOo3CxLj3As=;
	b=NYbyURVOlqdrCBAHNeXxhnSEqamEYrx+vEIx/dVPXB8cJJi7tDrVWMY5SKUK5nt9WUlc
	 PGjhhzUZbu1lCl2/cOgifP4zfIE0G/6n6hNXuGQstwb6omogKXZ4EFM9dsHBgR5gNAAeA
	 HnxfUKSldff97oq8Y0YEm5ZCadZ5Smau4ewZtgEJC20GPuLUl5KSl2M9vBYalSHPU7iuL
	 6uL/l77ws6gKpecmI3hj2OKfQpFIVWThkQAwb5KSM07VrDOHeMS/s78gLFwk+6vtd8nHa
	 rMENfGerlbEpN/sqkcA/CS+4fEBzGaIFgTGH//sNjwUZ9tYRAE3P9zYWk+Que84mHMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ouitfs7+;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AE7606A693;
	Wed, 30 Dec 2026 16:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AE7606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ouitfs7+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648384; x=1830184384;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=FLt6Z8PS8AQ8bBwGRww9g0iLH+k1GxzLQOo3CxLj3As=;
  b=Ouitfs7+DfZL8N5WgflfbLtZ27GRSte/V+WVJGsujZus67Mvi0kQ1Ff+
   oS2mVwnrm2mQpUNVkMEimrUl6XQNEMyl9fwCgBDq4eZWYprgci+jK9q+S
   EABkYsiixS3PGIiSZ4UT+yOvLsAXTooKn8C3voobF97Cvl4+q2HmUCjFF
   g0Os0zb0nnA2BnVKx+FLuHn722EGBbTwEFi60SxYwmrS1Osqs+wGqalWV
   wqUIGxC+5GScWD2sOrjsJcbkWIddoWV6N253fmY1UxBmuDeC21NRZ7CGD
   WpIPKnnAZUVayjxfRb6tr+2kVoKZyRmm8kySCPm7qYaHLerLycKWTjJ2U
   A==;
X-CSE-ConnectionGUID: h7pCr+f4SSWPJqep1jyXuQ==
X-CSE-MsgGUID: X2pWmBICSmCvu2TW81+e6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492665"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492665"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:03 -0800
X-CSE-ConnectionGUID: OrHjFtXZSBCJEr1CHwivSg==
X-CSE-MsgGUID: eendlA+qQhq5hd69h+J5oA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690401"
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
Subject: [PATCH v2 04/23] perf/x86/intel/uncore: Fix SKX CHA TID filter domain index
Date: Wed, 30 Dec 2026 09:19:58 -0700
Message-ID: <20261230162017.511945-5-zide.chen@intel.com>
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

In skx_cha_hw_config(), the TID filter domain index was set to
SKX_CHA_MSR_PMON_BOX_FILTER_TID (0x1ff). However, the constraint
allocator __snbep_cbox_get_constraint() treats reg1->idx as a bitmask
of logical filter domains (bit 0 for TID, bit 1 for LINK, bit 2 for
STATE, etc.).

Setting 0x1ff claims ownership of all filter domains, preventing
concurrent events on the same CHA box from using other filters and
forcing unnecessary event multiplexing. For example:

  $ perf stat -a \
    -e uncore_cha_0/event=0x35,umask=0x31,tid_en=1,filter_tid=0/ \
    -e uncore_cha_0/event=0x34,umask=0x31,filter_state=1/ \
    -- sleep 1

Without this fix, the two events time-multiplex (~50% time each)
instead of counting concurrently at 100% time.

Set bit 0 (idx = 0x1) for the TID filter domain so that a TID filter
event on SKX claims only the TID filter domain instead of all of them.

Fixes: e324234e0aa8 ("perf/x86/intel/uncore: Fix filter_tid mask for CHA events on Skylake Server")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index cd2676bb76ed..1c2ae3d58df0 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -3573,9 +3573,13 @@ static int skx_cha_hw_config(struct intel_uncore_box *box, struct perf_event *ev
 	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
 	struct extra_reg *er;
 	int idx = 0;
-	/* Any of the CHA events may be filtered by Thread/Core-ID.*/
+
+	/*
+	 * Any of the CHA events may be filtered by Thread/Core-ID,
+	 * which corresponds to filter domain bit 0.
+	 */
 	if (event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN)
-		idx = SKX_CHA_MSR_PMON_BOX_FILTER_TID;
+		idx = 0x1;
 
 	for (er = skx_uncore_cha_extra_regs; er->msr; er++) {
 		if (er->event != (event->hw.config & er->config_mask))
-- 
2.56.1

