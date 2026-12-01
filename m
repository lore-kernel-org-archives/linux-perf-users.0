Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085941;
	b=nZ1aLmouALQTsiKJH9JATZHVP/HX/safOqtWMD3kXmL5mKjHVySGTQ38Fb0GO/VZ7e5V
	 zbiQB/OaWuE6aykB417b7KCIE6Zcddaxu3hb7lPo0gwQHVMHwfx9TlSrXkdKpm3I/rI3E
	 6WtzMjFCSGgaIhKfMVd69QXWdYS1advWRzPBIHCUr74zSonZdeaM0ZM/MNcuVLoHRQCv3
	 srrfMwUaJ5URO3MxCQPeOc5pHpwNlyHcyBIIYmvU5//iA963hAWpX4FW6qE+uyW/lypjg
	 x+d9UAKMPmp8tlnW6WuivwFHCLE5kZKWKBLihzTrdVGBLPhl8hZninMb143v0180tIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085941;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CeMvsz65udki1fPdOz5Sf7mCN/Rgzwg1L9SNoPOUXUo=;
	b=1PDTr0KNzc739trwuPoWViULa2Uhc/wZhXGLw2WAEDOW3xlBcAvYfZrNXit5Z66M/iZ3
	 gmK2Xn7xYRW7YvbWP/+LmM6pQ/du0vl+G3FzPCtQ58cSpt8upCxbMJ43mAPsSBjLtxtrU
	 L1uBbyN8/QyrdfOxtM40Vcvr7PTLqAvhSYphnyUu75M65LlsQvKPfwlc0dGdVYElJgS8l
	 mZ3GZ9KgZmrKnYAveSmLiV/XW1JvhHGBuTaHLwomM12+3b2EBRQ2XdFlX9qy3hGYgUdac
	 tXXSTkCKe+ANQl84Sb+8mICjast5MpOUlr2rTSK1afefaaNxDk4d5h0CBs0LaoxbqHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="k73Xl/Wr";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26366606A31A;
	Tue,  1 Dec 2026 00:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26366606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k73Xl/Wr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796085942; x=1827621942;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=CeMvsz65udki1fPdOz5Sf7mCN/Rgzwg1L9SNoPOUXUo=;
  b=k73Xl/WraBa7OOElnpjkgDEod+1E3oSnVE8UZZyIyQwQq+LioFTh81sJ
   uQpKx7dIIsCmjWQP+JVCpCjq+50dTT+JCmI5JIh2iyEQ3kXHL0HlbOT/n
   lJ5Nvbx32KtD+OrSlfnoIQqYEPJFE0L4Agsc/PeyOCho+wmSomhjQCSE3
   jf+kEXsuj4GPr2FO9OR6zBkaTDVLLcuM0inl67uUrrCDDhGQdFMf7iu8B
   5erqoMw8T9S854PgNrZmdTx0zztFlEEWXjfeGe1gr1wLQt37bIShzcDgM
   bMOaxm2CMJQDKBai+MzgoxZ4wxG3dGZ1J2SuFNHMj6EuIS4dRkdcGcyfA
   Q==;
X-CSE-ConnectionGUID: 2vlsQUI9Rn+NM7a53ndK4g==
X-CSE-MsgGUID: Sf5isRZQSAm2b9ktLH17JQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4845931"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4845931"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:45:41 -0800
X-CSE-ConnectionGUID: aD4RwTnhRiyBm7Xs3JkmBQ==
X-CSE-MsgGUID: u4+jfHybSbGQsAUTnsTfLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13678453"
Received: from spr.sh.intel.com ([10.112.229.196])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 16:45:31 -0800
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
Subject: [Patch v2 04/16] perf/x86/intel: Reset active_fixed_ctrl_val on CPU teardown
Date: Tue,  1 Dec 2026 08:36:56 +0800
Message-Id: <20261201003708.1806748-5-dapeng1.mi@linux.intel.com>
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

cpuc->active_fixed_ctrl_val tracks the value currently programmed into
MSR_CORE_PERF_FIXED_CTR_CTRL, and reprogramming is skipped when the new
value matches the cached one.

After a CPU offline/online cycle, MSR_CORE_PERF_FIXED_CTR_CTRL may return
to its reset state, but active_fixed_ctrl_val may still hold the
pre-offline value. If the next computed fixed_ctrl_val matches that stale
cache entry, the MSR update is incorrectly skipped, leaving
MSR_CORE_PERF_FIXED_CTR_CTRL uninitialized for fixed counters and
resulting in errors in fixed counter counting or sampling.

Clear active_fixed_ctrl_val and MSR_CORE_PERF_FIXED_CTR_CTRL during CPU
teardown so MSR_CORE_PERF_FIXED_CTR_CTRL is always reprogrammed when the
CPU comes back online.

Fixes: fae9ebde9696 ("perf/x86/intel: Optimize FIXED_CTR_CTRL access")
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/core.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 9fae7d83a6b4..86521677d278 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -6590,8 +6590,25 @@ static void free_excl_cntrs(struct cpu_hw_events *cpuc)
 	cpuc->constraint_list = NULL;
 }
 
+static void fini_fixed_cntrs_on_cpu(int cpu)
+{
+	struct cpu_hw_events *cpuc;
+
+	if (x86_pmu.version < 2)
+		return;
+
+	/*
+	 * Clear active_fixed_ctrl_val so MSR_CORE_PERF_FIXED_CTR_CTRL
+	 * can be reprogrammed after CPU online.
+	 */
+	cpuc = &per_cpu(cpu_hw_events, cpu);
+	cpuc->active_fixed_ctrl_val = 0;
+	wrmsrq_on_cpu(cpu, MSR_CORE_PERF_FIXED_CTR_CTRL, 0);
+}
+
 static void intel_pmu_cpu_dying(int cpu)
 {
+	fini_fixed_cntrs_on_cpu(cpu);
 	fini_debug_store_on_cpu(cpu);
 	fini_arch_pebs_on_cpu(cpu);
 }
-- 
2.34.1

