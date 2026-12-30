Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648386;
	b=h/WqiwTN7Tz/6N1gPzVesIUEhYQocMHtsMI9vJcqBsgh/02Cj3WpxxkBA6bNNKE/FdfQ
	 WcV77KbZdSlwozKMGccXV+t5buQdhqwXfhfmWBe6hFJjRtrA/WyoqD/2YSNpNiXbU+Qaa
	 8Us1f3L3S3z3bLWweVeyIvwRcab41K91yyVcmVJrPKXisFs4/vNYpaQQZS7MzNCsPKl0u
	 OmGKV2S+kwfyrbK18PmjCWLxO68kP55I5b/j8cLGTbiGtFUx+aE3SgUzLLzEdMzvvw9o9
	 nYSvaVRkj8wCYWuvbW75Uz51ZRQ75nfbqmgyAfyJFcFLtGSgEWA83y4PfbOp+UTzEQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648386;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EkT9ltmvk6HHy1iaTXw4TFk0i0Gc8gSXfbxqgijojJo=;
	b=g7hy0GVYm3WPULD+/1qjj4+nB5uj9a7tn0M49EcZnJ1OeM6ddFkmBSN8/WsAiFdYzi4N
	 3qOy6KE8RGVRmDM6xwyN/xT2cEBd0nri1EqpdZ0BfzvBXRXlXyvmOZs14Vfqd5uxpxiev
	 gMFJ/e89rPgnM6ZH3sPAZ/rZ8sIlPo07GgyWxtA0dNcIpBBu0kDCe2ccBEUfTB72nBKwy
	 Acx0lfcXYOAdinoUfJoYSZnUBUVYjcpAhfgwELdW7c26KWBydxEyXIMvX/kj2RuUShgUT
	 ArVZvPKo2vwvclTM/bBE4IpmeDnN7nTCqe/cgRThO74mcskOmYtvmc1HUMbevIQjsYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KuHt3K2B;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B375B60A2610;
	Wed, 30 Dec 2026 16:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B375B60A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KuHt3K2B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648386; x=1830184386;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=EkT9ltmvk6HHy1iaTXw4TFk0i0Gc8gSXfbxqgijojJo=;
  b=KuHt3K2BY3fg1yFx+NPKi3urg1H6t1kXnOlLz8kUSyjDMo+JeqdYfvWS
   pS8heuH6d+/taopHBZVW7QO56R+uQVOY2G6maKKPrKnQQs+s/6cb+mxnv
   itZ2ZkLdhRro1k4G2mnDM3Vwa4jxBrqUXKvOlJm8ozDBckhsfmMwE5JUY
   FQonfBdfkQK2D8D9Wh4eFpbyFx9B2dGqxkpf00zrVsZg524RT3PdQyv+4
   PhFpH2Q2oq2TMwJsAz85sPnpCSB6wy0FHm35gEhQv/CDJIq6gayqhNMUG
   SQJ2rX6B21Ei9tNiqJjSnyP31HIXkmcYI8/LDDJTMtWmQOfUzoooyERER
   w==;
X-CSE-ConnectionGUID: SRhx3qNySN+bJO/SqLWKgg==
X-CSE-MsgGUID: 4Q578xddS5iLu8s0PMDxGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492677"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492677"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:04 -0800
X-CSE-ConnectionGUID: of9V+CUKTJi21Cx34J+cfg==
X-CSE-MsgGUID: 5EeYmgqfTKyWzJ1J8wWs2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690417"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:04 -0800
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
Subject: [PATCH v2 09/23] perf/x86/intel/uncore: Do not clobber SPR CHA shared filter
Date: Wed, 30 Dec 2026 09:20:03 -0700
Message-ID: <20261230162017.511945-10-zide.chen@intel.com>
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

When disabling an event with an extra register configured,
spr_uncore_msr_disable_event() zeroes the filter MSR
(SPR_C0_MSR_PMON_BOX_FILTER0) without checking whether sibling events
on the same box are still using it. This silently clobbers the filter
for active sibling events that are still counting.

Disabling the event control MSR is sufficient to stop the counter.
Make intel_generic_uncore_msr_disable_event() non-static and reuse
it, and drop the now redundant spr_uncore_msr_disable_event().

Fixes: 949b11381f81 ("perf/x86/intel/uncore: Add Sapphire Rapids server CHA support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore_discovery.c |  4 ++--
 arch/x86/events/intel/uncore_discovery.h |  2 ++
 arch/x86/events/intel/uncore_snbep.c     | 14 +-------------
 3 files changed, 5 insertions(+), 15 deletions(-)

diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
index 7790901c10c2..48843c0a5363 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -523,8 +523,8 @@ static void intel_generic_uncore_msr_enable_event(struct intel_uncore_box *box,
 	wrmsrq(hwc->config_base, hwc->config);
 }
 
-static void intel_generic_uncore_msr_disable_event(struct intel_uncore_box *box,
-					     struct perf_event *event)
+void intel_generic_uncore_msr_disable_event(struct intel_uncore_box *box,
+					    struct perf_event *event)
 {
 	struct hw_perf_event *hwc = &event->hw;
 
diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/intel/uncore_discovery.h
index e588694a6c80..828536ee52b6 100644
--- a/arch/x86/events/intel/uncore_discovery.h
+++ b/arch/x86/events/intel/uncore_discovery.h
@@ -152,6 +152,8 @@ void intel_uncore_generic_uncore_mmio_init(void);
 int intel_generic_uncore_msr_init_box(struct intel_uncore_box *box);
 void intel_generic_uncore_msr_disable_box(struct intel_uncore_box *box);
 void intel_generic_uncore_msr_enable_box(struct intel_uncore_box *box);
+void intel_generic_uncore_msr_disable_event(struct intel_uncore_box *box,
+					    struct perf_event *event);
 extern struct intel_uncore_ops intel_generic_uncore_msr_ops;
 
 int intel_generic_uncore_mmio_init_box(struct intel_uncore_box *box);
diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index f6538ece0128..6941995ad473 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -5696,18 +5696,6 @@ static void spr_uncore_msr_enable_event(struct intel_uncore_box *box,
 	wrmsrq(hwc->config_base, hwc->config);
 }
 
-static void spr_uncore_msr_disable_event(struct intel_uncore_box *box,
-					 struct perf_event *event)
-{
-	struct hw_perf_event *hwc = &event->hw;
-	struct hw_perf_event_extra *reg1 = &hwc->extra_reg;
-
-	if (reg1->idx != EXTRA_REG_NONE)
-		wrmsrq(reg1->reg, 0);
-
-	wrmsrq(hwc->config_base, 0);
-}
-
 static int spr_cha_hw_config(struct intel_uncore_box *box, struct perf_event *event)
 {
 	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
@@ -5729,7 +5717,7 @@ static struct intel_uncore_ops spr_uncore_chabox_ops = {
 	.init_box		= intel_generic_uncore_msr_init_box,
 	.disable_box		= intel_generic_uncore_msr_disable_box,
 	.enable_box		= intel_generic_uncore_msr_enable_box,
-	.disable_event		= spr_uncore_msr_disable_event,
+	.disable_event		= intel_generic_uncore_msr_disable_event,
 	.enable_event		= spr_uncore_msr_enable_event,
 	.read_counter		= uncore_msr_read_counter,
 	.hw_config		= spr_cha_hw_config,
-- 
2.56.1

