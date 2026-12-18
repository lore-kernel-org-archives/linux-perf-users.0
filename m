Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563444;
	b=J+HbpYucbnOvTQ1wwP1rB5MP8JWWrVTmEFJJ8H+cz3QeiCHUQ3r28xctvMw0LQgs4u+L
	 6qKoQ+3U+adEUj91wcrZtGvyti+u8SSMEO1ilHVaV9xIFBUDxFZ3FBfZsR4OiuHx7OiQ8
	 51k/ZOcLGrGCp4n0oeUOo1YgBnc2yAHk0YnTGf1Z8DW6yaPDqe3I8R28x5ODa/S88AjqA
	 mEAMAdXwM4zMGNCUDeQcQNCBlRzJZUTA678ry3BXTNgtxlwTK+2Ac7bGnwRjZdwledDV9
	 uelDyP3bDfC+/0ZXHkz2rWJVz6O8xre31BE6GrrwvTJeE1bWFQo/Opx/l4VxjX43zKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563444;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t6etuyHVkNF2lleQe4DXiHsoJXj0aZGWVpuru88DFcg=;
	b=3lL5tOe4ydz3njUmAU5TOhNiIEcFTMHKkgiRUEWztvO9awwCN0YBadTGfgxFRrtlMY4V
	 2zs41RjFXyhvxJemtDc/5QcQebt6qOD+1SkEklP0N/UnQeTd/pz/MzNW9+r0f6qBqacE0
	 TQo4qENt5ysnQevqhwpcRQaxaX5vCLDYvdl9svtbjMdfd5jND/7ilBBX+0fdzEN6fitwi
	 rsQxUPEM1y9/F5+kNGFtseIsY+cXiu8gHYYHPKvH37XCLPDJ7hiucGdXHiqh+hl/eP+kM
	 xaPOfoCDDbs/nCucodFPgeLX7yK61wNmBGmEywjkGNvZAFgLae9/mDzkA+YB+J9Vyow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XM2Hmgkn;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A28606A69F;
	Fri, 18 Dec 2026 03:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A28606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XM2Hmgkn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563444; x=1829099444;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=t6etuyHVkNF2lleQe4DXiHsoJXj0aZGWVpuru88DFcg=;
  b=XM2HmgknhEK/l2Ir8tUCkYoVT6Ai9PPqqgGMDcdUbdgRDPyPpN8Sbp/g
   7GgT3qOyqHJCS/LJoegqHb1Ay13UwzcV2qjkRwsUx1pm5eKEJAc/9ygtD
   19KoaS4oeXGZ53A7MFyURDLlkeAeKE5TrbncBw9xbMUFK4kn+lQ8eCoeR
   M2b2rIRN/KguNg6/LNIA2OFTfr1V7R2k9vmLcyz/DpUZxLFdXN5dQwWC+
   4o2KGt3HCU1NxPBgsyXOsf7WUjS5nRL0okFEGvVKod8ZKvAx1owLKfHqY
   1cUTaKPd89HfmCIv+jI2vsxaVRVBZgEj2g8htClNVhRpkKWRkknfuTuBm
   g==;
X-CSE-ConnectionGUID: ScPi/EjOStKrpjb1HxhE1Q==
X-CSE-MsgGUID: 4vDk5Lg2RoWAlTKEs78b2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845462"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845462"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:35 -0800
X-CSE-ConnectionGUID: DJn50Pp5SmyGHEkSQprNEA==
X-CSE-MsgGUID: RWQM6FfNS2eTyyxr2SX40g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627777"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:34 -0800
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
Subject: [PATCH 07/23] perf/x86/intel/uncore: Consolidate ICX CHA ops onto SNR CHA ops
Date: Thu, 17 Dec 2026 19:58:23 -0700
Message-ID: <20261218025839.6536-8-zide.chen@intel.com>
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

ICX implemented a dedicated icx_cha_hw_config() and
icx_uncore_chabox_ops solely to index icx_cha_msr_offsets[]. However,
uncore_msr_box_ctl() already handles both scalar msr_offset (SNR) and
array msr_offsets (ICX), and ICX uses the exact same +5 offset from
BOX_CTL to FILTER0 as SNR.

Derive FILTER0 dynamically from uncore_msr_box_ctl(box) in
snr_cha_hw_config(), consolidate ICX onto snr_uncore_chabox_ops, and
drop the redundant icx_cha_hw_config(), icx_uncore_chabox_ops, and
ICX_C34_MSR_PMON_BOX_FILTER0 definition.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 33 ++++------------------------
 1 file changed, 4 insertions(+), 29 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 1dd0707b6de5..a77c86c7a3fb 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -425,7 +425,6 @@
 #define ICX_C34_MSR_PMON_CTR0			0xb68
 #define ICX_C34_MSR_PMON_CTL0			0xb61
 #define ICX_C34_MSR_PMON_BOX_CTL		0xb60
-#define ICX_C34_MSR_PMON_BOX_FILTER0		0xb65
 
 /* ICX IIO */
 #define ICX_IIO_MSR_PMON_CTL0			0xa58
@@ -4529,8 +4528,9 @@ static int snr_cha_hw_config(struct intel_uncore_box *box, struct perf_event *ev
 	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
 
 	if (event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN) {
-		reg1->reg = SNR_C0_MSR_PMON_BOX_FILTER0 +
-			    box->pmu->type->msr_offset * box->pmu->pmu_idx;
+		/* On both SNR and ICX, FILTER0 is located at BOX_CTL + 5. */
+		reg1->reg = uncore_msr_box_ctl(box) +
+			    (SNR_C0_MSR_PMON_BOX_FILTER0 - SNR_CHA_MSR_PMON_BOX_CTL);
 		reg1->config = event->attr.config1 & SKX_CHA_MSR_PMON_BOX_FILTER_TID;
 		reg1->idx = 0;
 	}
@@ -5139,31 +5139,6 @@ static u64 icx_cha_msr_offsets[] = {
 	0x1c,  0x2a,  0x38,  0x46,
 };
 
-static int icx_cha_hw_config(struct intel_uncore_box *box, struct perf_event *event)
-{
-	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
-	bool tie_en = !!(event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN);
-
-	if (tie_en) {
-		reg1->reg = ICX_C34_MSR_PMON_BOX_FILTER0 +
-			    icx_cha_msr_offsets[box->pmu->pmu_idx];
-		reg1->config = event->attr.config1 & SKX_CHA_MSR_PMON_BOX_FILTER_TID;
-		reg1->idx = 0;
-	}
-
-	return 0;
-}
-
-static struct intel_uncore_ops icx_uncore_chabox_ops = {
-	.init_box		= ivbep_uncore_msr_init_box,
-	.disable_box		= snbep_uncore_msr_disable_box,
-	.enable_box		= snbep_uncore_msr_enable_box,
-	.disable_event		= snbep_uncore_msr_disable_event,
-	.enable_event		= snr_cha_enable_event,
-	.read_counter		= uncore_msr_read_counter,
-	.hw_config		= icx_cha_hw_config,
-};
-
 static struct intel_uncore_type icx_uncore_chabox = {
 	.name			= "cha",
 	.num_counters		= 4,
@@ -5175,7 +5150,7 @@ static struct intel_uncore_type icx_uncore_chabox = {
 	.event_mask		= HSWEP_S_MSR_PMON_RAW_EVENT_MASK,
 	.event_mask_ext		= SNR_CHA_RAW_EVENT_MASK_EXT,
 	.constraints		= skx_uncore_chabox_constraints,
-	.ops			= &icx_uncore_chabox_ops,
+	.ops			= &snr_uncore_chabox_ops,
 	.format_group		= &snr_uncore_chabox_format_group,
 };
 
-- 
2.56.1

