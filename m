Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441672;
	b=bOgqHzCJ8xixUO0PUGOYryT4ztegEBFHr192upggY5I1nTbUBB65jRWDBcTZ8bHKuA3B
	 eCAP9VLkVqddJomI7RdwHGHsR2hOl1wYM30gdz0/C4pY3iWrxuRW2V5tngiCH7K8BgZxC
	 sU6zTCWiXpz0Iw8zT03ZCQwMXS/Xgn2nMhwp3JvCo3AMkJRwTyQvRPgaxgIF98gYclgui
	 QRxdc4O3j23dKqwSU8l4M5VXfO5OmGYyuYQ+RCJs4Ql7rlR/rie5wj85kJr440/JAGn+E
	 9gWYiEyzCuN36+k8LVHiaFnGUpXF1vytVWCyQBfYX/B5LfogYgFkK8JFp4GeH1rWi+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441672;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vHuS8Rd9XFMUOmXVMmC4wJ7Kg3OpfAo+PQKWjvqUu/Y=;
	b=R2KpN6fMblhfo9rzdwXjGbVG82ReRCX70niP+6ben3M4U/NQvHvE5vXqq1tmnwbf71iv
	 PAkxcGP8rKlT2K+YUncFfWZaV284bhQGpwT7ZsMqseNPx8S/jcMi4YTw0JBUL0zM/7uC/
	 rFBorWA+M8Koo5ZUgc5aM2rDCLENJ2YqvBIoZvK4fyf2lJ/aYM8eTFRbr3fLcb0adpQ74
	 /ima8yLVai/7CuHaNY0OGRFbHTu/PBQhfr3mBENk7oZ/EJSXudmg7coGJf14PSR+xMF/i
	 SpOmWOeUbN2eiHw6fko7nusM6j2zdNeGLXfvTftsXGuiEOuH35Z2ysVqz1CFxFOAWTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bqN4g5v6;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 905CF606A335;
	Sat,  5 Dec 2026 03:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 905CF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bqN4g5v6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796441671; x=1827977671;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vHuS8Rd9XFMUOmXVMmC4wJ7Kg3OpfAo+PQKWjvqUu/Y=;
  b=bqN4g5v6v4zw/ORrWtNGiDgAiaIQcASL5uHL7qithhd/KDY+8PXm8GfX
   JLXmmn2mPFmO6yQDmLIF4UngdryU8ve/vnAQ102vrZx+RW50gYKXmUPFC
   taXoZk7o8QYTbkNkUv1etQhWFnHU8BWytdfkZQIrta//wxhcsR3yhlReF
   K2MEXg3hn0XFGt5DQ+cq/M4TRGtWVLdb8qiQdFhv79WedhtaCTOn8Uhxr
   wbnkPXvENkLDF14S64ba4i9RpXiUqhys7gG2DK8VhdEd1CYv9BwdPzLvg
   uzg5xuA8XJRmfilU7L3jSqeUScCgGKd58M40hWKC2tjvp5EtJUpiySWuo
   A==;
X-CSE-ConnectionGUID: j1G6zXlWR3W1yjfiOy0faw==
X-CSE-MsgGUID: QtxSynBxTyudHHVcS+AZtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5439727"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5439727"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:30 -0800
X-CSE-ConnectionGUID: MMpk+tHASA6fr/E6g6tgVQ==
X-CSE-MsgGUID: zVItgFHdRkek1od8ghcALw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14787702"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:29 -0800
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
Subject: [PATCH 08/12] perf/x86/intel/uncore: Drop spr_uncore_pci_ops for generic PCI
Date: Fri,  4 Dec 2026 20:22:49 -0700
Message-ID: <20261205032253.258646-9-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205032253.258646-1-zide.chen@intel.com>
References: <20261205032253.258646-1-zide.chen@intel.com>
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

Now that generic discovery PCI ops support 64-bit control registers,
spr_uncore_pci_ops is redundant and can be replaced with the generic
PCI ops.

Because SPR UPI and M3UPI bypass uncore_update_uncore_type() and do
not inherit default ops automatically, make generic_uncore_pci_ops
global so that these extra types can assign it explicitly.

Opportunistically, rename it to intel_generic_uncore_pci_ops to match
the generic discovery naming convention.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_discovery.c |  4 ++--
 arch/x86/events/intel/uncore_discovery.h |  1 +
 arch/x86/events/intel/uncore_snbep.c     | 23 ++---------------------
 3 files changed, 5 insertions(+), 23 deletions(-)

diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
index 07df52e2e265..8e4053d7bbd9 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -633,7 +633,7 @@ u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
 	return count;
 }
 
-static struct intel_uncore_ops generic_uncore_pci_ops = {
+struct intel_uncore_ops intel_generic_uncore_pci_ops = {
 	.init_box	= intel_generic_uncore_pci_init_box,
 	.disable_box	= intel_generic_uncore_pci_disable_box,
 	.enable_box	= intel_generic_uncore_pci_enable_box,
@@ -743,7 +743,7 @@ static bool uncore_update_uncore_type(enum uncore_access_type type_id,
 		uncore->ops = &generic_uncore_msr_ops;
 		break;
 	case UNCORE_ACCESS_PCI:
-		uncore->ops = &generic_uncore_pci_ops;
+		uncore->ops = &intel_generic_uncore_pci_ops;
 		uncore->ctl_offs8 = 1;
 		break;
 	case UNCORE_ACCESS_MMIO:
diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/intel/uncore_discovery.h
index 58746f9868a7..04778b1c22a9 100644
--- a/arch/x86/events/intel/uncore_discovery.h
+++ b/arch/x86/events/intel/uncore_discovery.h
@@ -168,6 +168,7 @@ void intel_generic_uncore_pci_disable_event(struct intel_uncore_box *box,
 					    struct perf_event *event);
 u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
 					  struct perf_event *event);
+extern struct intel_uncore_ops intel_generic_uncore_pci_ops;
 
 struct intel_uncore_type **
 intel_uncore_generic_init_uncores(enum uncore_access_type type_id, int num_extra);
diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 14232ef4f77b..0b8057d142c1 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -5941,29 +5941,10 @@ static struct intel_uncore_type spr_uncore_imc = {
 	.event_descs		= spr_uncore_imc_events,
 };
 
-static void spr_uncore_pci_enable_event(struct intel_uncore_box *box,
-					struct perf_event *event)
-{
-	struct pci_dev *pdev = box->pci_dev;
-	struct hw_perf_event *hwc = &event->hw;
-
-	pci_write_config_dword(pdev, hwc->config_base + 4, (u32)(hwc->config >> 32));
-	pci_write_config_dword(pdev, hwc->config_base, (u32)hwc->config);
-}
-
-static struct intel_uncore_ops spr_uncore_pci_ops = {
-	.init_box		= intel_generic_uncore_pci_init_box,
-	.disable_box		= intel_generic_uncore_pci_disable_box,
-	.enable_box		= intel_generic_uncore_pci_enable_box,
-	.disable_event		= intel_generic_uncore_pci_disable_event,
-	.enable_event		= spr_uncore_pci_enable_event,
-	.read_counter		= intel_generic_uncore_pci_read_counter,
-};
-
 #define SPR_UNCORE_PCI_COMMON_FORMAT()			\
 	SPR_UNCORE_COMMON_FORMAT(),			\
 	.ctl_offs8		= 1,			\
-	.ops			= &spr_uncore_pci_ops
+	.ops			= &intel_generic_uncore_pci_ops
 
 static struct intel_uncore_type spr_uncore_m2m = {
 	SPR_UNCORE_PCI_COMMON_FORMAT(),
@@ -6093,7 +6074,7 @@ static struct intel_uncore_type spr_uncore_upi = {
 	.event_mask_ext		= SPR_RAW_EVENT_MASK_EXT,
 	.format_group		= &spr_uncore_raw_format_group,
 	.ctl_offs8		= 1,
-	.ops			= &spr_uncore_pci_ops,
+	.ops			= &intel_generic_uncore_pci_ops,
 	.name			= "upi",
 	.attr_update		= spr_upi_attr_update,
 	.get_topology		= spr_upi_get_topology,
-- 
2.56.1

