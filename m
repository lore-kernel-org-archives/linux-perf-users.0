Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085975;
	b=nSTJzN2c7kPLTRb7hVM6T5NW7gLVIfVAj7mHLDmLePKKgTjde1zvowXXaH07/yg/GMaf
	 4ODM6hmmdV93wnYzIncHoU+5ZyYSCL+HIsXbeb5Sp29vLdloS/5ZNaxZgrWo3isK3+dPF
	 QWq/eR+ewYKO/RsKOFqqPDC0r9W6Ey6TrGRrpb7mujbiusFJFtoSPX7XUHZwP4mpMcIC6
	 mt6ZDWpAhrHTKMQc7MqIlH9KuNfgvRStKFXpbNMyhti8F9xkjVTcuR23oWQ580IYayhCO
	 igHdhy6n4mI5TF3DFwz5IGCFgGl5p1zR58G9mVfMVYHFK8/rVhfeh4ZDLx4mwh90UQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085975;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nhmyTttMwH1VUhy3SefWUWymWzlKy7j4LYt2v6ViVCg=;
	b=YOgZuJZKsTtAsfuu9wNStj6uy5C8EUoStAe3ejnD5dOO8dNBXXLsX5tgXDCuFZrq626X
	 eyFbu403BEHRKQKe5dGbAU3dKnxu+ld4Y5g3UzMad/MT4imp+ZX2xKcwlGBZqh/MU+Jil
	 9UxWWLka2wpV9XU3xGtYBBFWV/4Wohh5CabPqsuVmVObGi1tLnQvymXt95phz9OPKdIOQ
	 qgXwgpDJf0LFuvqJpCdiQa/RtReW7xfU378HVM/m5ar7sIeHQ7tcPwN55PHe3kSS9MnAf
	 gJo9O0pIjDJS/I3cqy0rZt0Ur8jvQgGPlf4HveemkYJEw9WNRtxjIzu5s3/zFUGq7sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AY0dPIxU;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93288606A320;
	Tue,  1 Dec 2026 00:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93288606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AY0dPIxU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796085975; x=1827621975;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=nhmyTttMwH1VUhy3SefWUWymWzlKy7j4LYt2v6ViVCg=;
  b=AY0dPIxUioTzelPXJXcwALoRVKpz5cziQi/C+wy9lNtUQupgK5qQoExY
   l4xEYDI5pdyxu+uwTnewbY/+gHGml4HzgqsooWocYdmFiaIANIS6VpDdt
   vyp2AqNKXn40vy9E8OHataGnBLtufxwbAX7CDmxtYaeIUBq1/R0wgiF2S
   KN87meebE7Vy2TuS++Q1gPf8L7dLdkEJ5e5kvldcINOM5K/N0qNgn/ift
   5IgYtjEfvXufrJuEsqU+Mz2rR0cebIJlJyHKt7aoJ0brFDdom1GgoLzXU
   3CHgtklvr2lbLehXY6Jsb7DUwLmlc9ACDj5v/wjwgzdOWoh8WMorJQr66
   w==;
X-CSE-ConnectionGUID: N4ygENsDTbyrGAjviNXpxw==
X-CSE-MsgGUID: rV7F+r4nRp2/K9/SqiGO1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4845998"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4845998"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:46:15 -0800
X-CSE-ConnectionGUID: 4ldOJicpQIez7SAs7wEn7A==
X-CSE-MsgGUID: 9gpMFHQETyyF8pMtfXHqTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13678694"
Received: from spr.sh.intel.com ([10.112.229.196])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 16:46:07 -0800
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
Subject: [Patch v2 09/16] perf/x86/intel: Avoid calling perf_get_regs_user() for SIMD sampling
Date: Tue,  1 Dec 2026 08:37:01 +0800
Message-Id: <20261201003708.1806748-10-dapeng1.mi@linux.intel.com>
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

The perf_get_regs_user() function should never be invoked for events
requiring SIMD register sampling. Doing so sets data->regs_user.regs to
either nmi_user_regs or task_pt_regs(current). Neither structure is
embedded within 'struct x86_perf_regs'. As a result, when container_of()
is subsequently invoked in perf_reg_value() and perf_simd_reg_value(), it
dereferences invalid register pointers, triggering out-of-bounds memory
accesses.

While most execution paths already call x86_pmu_update_perf_regs() to
bypass perf_get_regs_user() for SIMD register sampling, a few locations
in the PEBS error handling path fail to do so. Specifically, the
corrupted record case in __intel_pmu_pebs_last_event(), and the early
returns for a record without a basic group or with a zero size in the
PEBS sample setup helpers, do not call it.

Additionally, inside a guest VM configured with Architectural PerfMon v1
on an XSAVES-capable host, PERF_PMU_CAP_EXTENDED_REGS and
PERF_PMU_CAP_SIMD_REGS can be set, but x86_pmu_handle_irq() fails to
call x86_pmu_update_perf_regs().

Fix this by adding x86_pmu_update_perf_regs() to these overlooked paths,
preventing the risk of out-of-bounds memory accesses.

Fixes: edd9aec51213 ("perf/x86: Enable XMM register sampling for REGS_USER case")
Fixes: 68aca309e49c ("perf/x86/intel: Add sanity check for PEBS record/fragment size")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/core.c     |  2 ++
 arch/x86/events/intel/ds.c | 20 ++++++++++++++------
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
index c3d6b1c60bb2..eb51d69396b0 100644
--- a/arch/x86/events/core.c
+++ b/arch/x86/events/core.c
@@ -2195,7 +2195,9 @@ int x86_pmu_handle_irq(struct pt_regs *regs)
 		if (!static_call(x86_pmu_set_period)(event))
 			continue;
 
+		x86_pmu_clear_perf_regs(regs);
 		perf_sample_data_init(&data, 0, last_period);
+		x86_pmu_update_perf_regs(event, &data, regs, false);
 
 		perf_sample_save_brstack(&data, event, &cpuc->lbr_stack, NULL);
 
diff --git a/arch/x86/events/intel/ds.c b/arch/x86/events/intel/ds.c
index aa799a022966..8e13a322a922 100644
--- a/arch/x86/events/intel/ds.c
+++ b/arch/x86/events/intel/ds.c
@@ -2534,18 +2534,21 @@ static void setup_pebs_adaptive_sample_data(struct perf_event *event,
 	u64 format_group;
 	u16 retire;
 
-	if (basic == NULL)
-		return;
-
 	perf_regs = container_of(regs, struct x86_perf_regs, regs);
 	x86_pmu_clear_perf_regs(regs);
 
-	format_group = basic->format_group;
-
 	__setup_perf_sample_data(event, iregs, data);
 
 	*regs = *iregs;
 
+	if (basic == NULL) {
+		/* Bypass perf_get_regs_user(). */
+		x86_pmu_update_perf_regs(event, data, regs, true);
+		return;
+	}
+
+	format_group = basic->format_group;
+
 	/* basic group */
 	retire = x86_pmu.flags & PMU_FL_RETIRE_LATENCY ?
 			basic->retire_latency : 0;
@@ -2665,8 +2668,11 @@ static void setup_arch_pebs_sample_data(struct perf_event *event,
 
 again:
 	header = at;
-	if (!header->size)
+	if (!header->size) {
+		/* Bypass perf_get_regs_user(). */
+		x86_pmu_update_perf_regs(event, data, regs, true);
 		return;
+	}
 
 	next_record = at + sizeof(struct arch_pebs_header);
 	if (header->basic) {
@@ -2952,6 +2958,8 @@ __intel_pmu_pebs_last_event(struct perf_event *event,
 		memset(regs, 0, sizeof(*regs));
 		x86_pmu_clear_perf_regs(regs);
 		perf_sample_data_init(data, 0, event->hw.last_period);
+		/* Bypass perf_get_regs_user(). */
+		x86_pmu_update_perf_regs(event, data, regs, true);
 	} else {
 		setup_sample(event, iregs, at, data, regs);
 	}
-- 
2.34.1

