Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364045;
	b=g2UFxquFuaYxMLv57VlVpkgekeoHkfRSLr88tqNtaRlYzG+xanE0+4Bvx6t98JlNUZaf
	 f9yV7SFtTx6nkibFq2LNYMuCWEUQkwLY+TvAmdHYLTyAB96UXnmivR0cYyL6F0tETaXCn
	 vIpHlixEvZD/qN/dkoNxMzv0nNyAZSp79QBy1h8cQevfb9Mt8nsQmp76ahOZaH6Y8MGWB
	 /6uJYB5IGTd9PeE4oPIvS79gBxjo3iGIWHAEMZF4hLaUP4Tnft9ILdzndKXvBzBMSxHtF
	 K6JQo35g8s+HejDxTzTUuzU6Tv0k2he+MGNznjOWOc90G81Yez3fQK5lkAGKOB+ppXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364045;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A5Ps4etdAkUDO8mMZ0brK+75ylerouxuvTbmnG3Wcio=;
	b=Bt7d+fhePcBaVkARvSnlyPh2PU31NJ05+udVtQNojVycaEO6I3JkhUia7q9URDJI8f9y
	 ILCTh8riK/q2wIgPaqK/Wy2gwWWEzEEQqNT7B166PpWqab2CtVs/mUKPZPOfAg/Raw4xc
	 SoFt1z4cnJvhITx0Rn/pVn6k3M95u6+mxenttZQitodBjGHDZTJnLN722thKHi1GRissf
	 rmsUckDWRXooKUcSjiJBap6rx58ixDOc8sRZTgG8tr27BXlXLhyLPZCkBlR/3YfCueeU7
	 eZi4p2ADWe/GvrxRAmK9G4ffAFJKR2sH1weqPNJpHfdSpk17R+Ymz0/pykUJg7UOpfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gNPCi2Y5;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF54606A695;
	Tue, 15 Dec 2026 19:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF54606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gNPCi2Y5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364046; x=1828900046;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NE0XxUeRaMmdMQ8sE90VuR0xo2HYqYyLqFMjbsoqOwQ=;
  b=gNPCi2Y5aws7RRcNliY3l6jEzWt8jzgoSJ9YepZKL6+hYilNPKEv8v6f
   YilxAR5mcQdwZOSdwoOv7kNqTftLfWvYMNGiQjQHFayl1LsFWYXHUt7wy
   MdRKmvX+ptOKMPREsKUNkod4lk8IlpAF3jFsR9jcEoAJN7seIfZ0p7+77
   nh1ph+4UMteG5InroECMlaf8H148Gtl9MhBKHymSHbY84WnFp9xUc5PiJ
   sN8TAxYb4aXSmwX40fxHjLgrDQ9a4t0o3fK76el5RVWumb+aI0y/9PWGS
   5+tEBRyuC/t9q5SorkWpLfKzuv1TNBYS8Wqngrjv39JApNle1AxF0Lu9X
   A==;
X-CSE-ConnectionGUID: yKadxb3RSTGfAI4Ib8Tkwg==
X-CSE-MsgGUID: eNBQalupSx6POz1SF+Naog==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144224"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144224"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
X-CSE-ConnectionGUID: isJIWcXBSqyzmJrr8orS0A==
X-CSE-MsgGUID: lTZgRB0DTb6UkVlrc/xyGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056771"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:21 -0800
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
Subject: [PATCH v2 08/14] perf/x86/intel/uncore: Program upper dword in generic ops
Date: Tue, 15 Dec 2026 12:35:17 -0700
Message-ID: <20261215193523.985078-9-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193523.985078-1-zide.chen@intel.com>
References: <20261215193523.985078-1-zide.chen@intel.com>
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

Generic MMIO and PCI {enable,disable}_event() callbacks only write to
the lower 32 bits of counter control registers, truncating DMR MMIO
events that use config bits 32 and up, and forcing extra custom ops
on other types that support 64-bit registers.

Add uncore_box_has_ext_event_ctl() to check whether a box supports
upper control dwords: event_mask_ext indicates that the type supports
it, while ctl_offs8 serves as a safety guard against clobbering
neighboring registers on 4-byte stride units.

Add uncore_{pci,mmio}_{write,clear}_event_ctl() helpers and use them
in the generic PCI and MMIO ops to safely write and clear the upper 32
bits. Fixed counters keep the plain 32-bit clear in the MMIO disable
path, mirroring the fixed counter special case in the MMIO enable path.

This fixes the truncation on DMR MMIO, allows custom ops like
spr_uncore_pci_ops to be dropped, and handles 64-bit control registers
in a generic way for any type that sets both ctl_offs8 and event_mask_ext.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Minor code style cleanups: retain local hwc pointer and keep fixed
  counters symmetrical in MMIO disable.
- Collected Reviewed-by tag from Dapeng Mi.
---
 arch/x86/events/intel/uncore.h           | 44 ++++++++++++++++++++++++
 arch/x86/events/intel/uncore_discovery.c | 15 ++++----
 2 files changed, 53 insertions(+), 6 deletions(-)

diff --git a/arch/x86/events/intel/uncore.h b/arch/x86/events/intel/uncore.h
index c88949387b7c..e8a864f6e607 100644
--- a/arch/x86/events/intel/uncore.h
+++ b/arch/x86/events/intel/uncore.h
@@ -338,6 +338,50 @@ unsigned uncore_pci_perf_ctr(struct intel_uncore_box *box, int idx)
 	return idx * 8 + box->pmu->type->perf_ctr;
 }
 
+static inline bool uncore_box_has_ext_event_ctl(struct intel_uncore_box *box)
+{
+	return box->pmu->type->ctl_offs8 && box->pmu->type->event_mask_ext;
+}
+
+static inline void uncore_pci_write_event_ctl(struct intel_uncore_box *box,
+					      struct hw_perf_event *hwc, u64 config)
+{
+	/* Upper dword first so the counter does not use stale filters. */
+	if (uncore_box_has_ext_event_ctl(box))
+		pci_write_config_dword(box->pci_dev, hwc->config_base + 4,
+				       upper_32_bits(config));
+	pci_write_config_dword(box->pci_dev, hwc->config_base,
+			       lower_32_bits(config));
+}
+
+static inline void uncore_pci_clear_event_ctl(struct intel_uncore_box *box,
+					      struct hw_perf_event *hwc)
+{
+	/* Stop the counter before clearing upper dword filters. */
+	pci_write_config_dword(box->pci_dev, hwc->config_base, 0);
+	if (uncore_box_has_ext_event_ctl(box))
+		pci_write_config_dword(box->pci_dev, hwc->config_base + 4, 0);
+}
+
+static inline void uncore_mmio_write_event_ctl(struct intel_uncore_box *box,
+					       struct hw_perf_event *hwc, u64 config)
+{
+	/* Upper dword first so the counter does not use stale filters. */
+	if (uncore_box_has_ext_event_ctl(box))
+		writel(upper_32_bits(config),
+		       box->io_addr + hwc->config_base + 4);
+	writel(lower_32_bits(config), box->io_addr + hwc->config_base);
+}
+
+static inline void uncore_mmio_clear_event_ctl(struct intel_uncore_box *box,
+					       struct hw_perf_event *hwc)
+{
+	/* Stop the counter before clearing upper dword filters. */
+	writel(0, box->io_addr + hwc->config_base);
+	if (uncore_box_has_ext_event_ctl(box))
+		writel(0, box->io_addr + hwc->config_base + 4);
+}
+
 static inline unsigned uncore_msr_box_offset(struct intel_uncore_box *box)
 {
 	struct intel_uncore_pmu *pmu = box->pmu;
diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
index 438776487d93..31b65d297ce6 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -609,19 +609,17 @@ void intel_generic_uncore_pci_enable_box(struct intel_uncore_box *box)
 static void intel_generic_uncore_pci_enable_event(struct intel_uncore_box *box,
 					    struct perf_event *event)
 {
-	struct pci_dev *pdev = box->pci_dev;
 	struct hw_perf_event *hwc = &event->hw;
 
-	pci_write_config_dword(pdev, hwc->config_base, hwc->config);
+	uncore_pci_write_event_ctl(box, hwc, hwc->config);
 }
 
 void intel_generic_uncore_pci_disable_event(struct intel_uncore_box *box,
 					    struct perf_event *event)
 {
-	struct pci_dev *pdev = box->pci_dev;
 	struct hw_perf_event *hwc = &event->hw;
 
-	pci_write_config_dword(pdev, hwc->config_base, 0);
+	uncore_pci_clear_event_ctl(box, hwc);
 }
 
 u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
@@ -708,7 +706,7 @@ void intel_generic_uncore_mmio_enable_event(struct intel_uncore_box *box,
 		return;
 	}
 
-	writel(hwc->config, box->io_addr + hwc->config_base);
+	uncore_mmio_write_event_ctl(box, hwc, hwc->config);
 }
 
 void intel_generic_uncore_mmio_disable_event(struct intel_uncore_box *box,
@@ -719,7 +717,12 @@ void intel_generic_uncore_mmio_disable_event(struct intel_uncore_box *box,
 	if (!box->io_addr)
 		return;
 
-	writel(0, box->io_addr + hwc->config_base);
+	if (uncore_pmc_fixed(hwc->idx)) {
+		writel(0, box->io_addr + hwc->config_base);
+		return;
+	}
+
+	uncore_mmio_clear_event_ctl(box, hwc);
 }
 
 static struct intel_uncore_ops generic_uncore_mmio_ops = {
-- 
2.56.1

