Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085961;
	b=MAfmNYeAxdUcpWdOmbO1FgO5F4BjFvis5W3IJ5r8EAZeyGTRZKdH7wEpbx7IgJTi7JK2
	 R7TAMJgxM6TV7TreNSKeuLK3PYTd9uQjdjCWM06k8q0Hfe3dDHaF5SXtHktEyca4pctow
	 Omyusny50fOFxhkmcqbCBmSK1EfuSSfCLwwga7hQsCNlqZ6wrsM18KWOYZIXnGaofqZI/
	 +BP7acjzZL4ef/Ge7SP4XMe3qjqLvGIi9tO1qV87HXHY+8s9hDSarwqsfpZ3Z5SWx5gm/
	 jJYTpS5sklkS5h7JUmB29Wf0GvKrk8SjrL2Y1G2IMIGgnE3pPMW+EB18GbY0erEhVyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085961;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RcS1UXRt9AANq8llwGY5uYTOPryCehNKBK5unvhrDHQ=;
	b=z7agKx1vo63VG3VYdzUfHydPxxVw6njODpKu1MPzxaTzocrXxD/ko92/1R12BgpCFHFZ
	 bHdWE+/ge8IG8XcyaHvL+Lh/DPNQ3LBcrHdrNrV8cWL9JELEFqO9TT5oowkaCszXBjLZC
	 wklcprey0PT6DdTB8wdtHqeRHPa9EQa1JYVKV4oz7nYkXstIdiuZP+jseR6fdB+kQOlBK
	 ovPReyju1tDzXa2uN1OaThnN9FHmWw0FdJ+igDys1YvVrBp9jT7XmIQybCx3PrrHeEcuw
	 8i5zpZOAyxVkkd3l1SXKXkfs7NNIGpZfl5VRTfCHx0GFfZAKGZd9nmtXmpN6OwYSWhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PLcsGGmi;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7B6606A31A;
	Tue,  1 Dec 2026 00:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C7B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PLcsGGmi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796085962; x=1827621962;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RcS1UXRt9AANq8llwGY5uYTOPryCehNKBK5unvhrDHQ=;
  b=PLcsGGmi/htdvcI4JimEClzodqgVMaRVIlV6yVpFyfM49LdwnJmadXrA
   +dx11qfkSxdqMNnwDdB88aUwNcGlvsVXFsFK0enBPK6LUWk+qAdB7Ls1l
   BAefBgn6MWKt/SW4XWoHtvSAypi6qek053E5TXqyEMW4453bzlCVD8qFS
   QbwIKgNrr4bWEPm2ZpxSl6CZUjGb9Bdx+6CLaNgQuL/BNVRdBLfgoRGcr
   +UYg7R75NkMuDr52O1FBaiyTOinBjMT9xX+v0fOH0GXJfBsiRkNlNbCl5
   G6ZhR8+NR2SLPAKpuxRQvtBVUWlZXi2Z/1RkfnbDgq9tdIsBkuUgda7ux
   Q==;
X-CSE-ConnectionGUID: HhpxxZNGQ5eO9nph5QfbBA==
X-CSE-MsgGUID: pAB1d4LNTD2NhMevrVaPZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4845967"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4845967"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:46:01 -0800
X-CSE-ConnectionGUID: SzUaOj1dQfKxskzgMzw5wA==
X-CSE-MsgGUID: WEtmNOEcTgKn85sC1ePLxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13678594"
Received: from spr.sh.intel.com ([10.112.229.196])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 16:45:55 -0800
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
Subject: [Patch v2 07/16] perf/x86/intel: Pass correct PEBS counter mask to no-drain update path
Date: Tue,  1 Dec 2026 08:36:59 +0800
Message-Id: <20261201003708.1806748-8-dapeng1.mi@linux.intel.com>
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

intel_pmu_drain_arch_pebs() calls intel_pmu_pebs_event_update_no_drain()
with X86_PMC_IDX_MAX, but that parameter is a counter bitmask, not a
max index value. As a result, PEBS event state is not updated/restored
correctly on the no-drain path.

Pass the PEBS counter mask to intel_pmu_pebs_event_update_no_drain().

Fixes: d21954c8a0ff ("perf/x86/intel: Process arch-PEBS records or record fragments")
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/ds.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/x86/events/intel/ds.c b/arch/x86/events/intel/ds.c
index f094c6c7518b..bc9a4ad7ec80 100644
--- a/arch/x86/events/intel/ds.c
+++ b/arch/x86/events/intel/ds.c
@@ -3358,8 +3358,9 @@ static int intel_pmu_drain_arch_pebs(struct pt_regs *iregs,
 
 	rdmsrq(MSR_IA32_PEBS_INDEX, index.whole);
 
+	mask = hybrid(cpuc->pmu, arch_pebs_cap).counters & cpuc->pebs_enabled;
 	if (unlikely(!index.wr)) {
-		intel_pmu_pebs_event_update_no_drain(cpuc, X86_PMC_IDX_MAX);
+		intel_pmu_pebs_event_update_no_drain(cpuc, mask);
 		return 0;
 	}
 
@@ -3375,8 +3376,6 @@ static int intel_pmu_drain_arch_pebs(struct pt_regs *iregs,
 		index.thresh = ARCH_PEBS_THRESH_SINGLE;
 	wrmsrq(MSR_IA32_PEBS_INDEX, index.whole);
 
-	mask = hybrid(cpuc->pmu, arch_pebs_cap).counters & cpuc->pebs_enabled;
-
 	if (!iregs)
 		iregs = &dummy_iregs;
 
-- 
2.34.1

