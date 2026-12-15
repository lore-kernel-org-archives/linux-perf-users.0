Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364046;
	b=DLH4nW451CAW4t9CfxKkfOnv7n4xUIgNi7IHwIFLcShPUAvWOaKLrm6tnsMMfTvSk9hd
	 ea2R8NiLlNfu40CrUOIsco8mY7xfx5hwfjiq/6xMdIPD8u1M1/lGhFcjpqEf4B4y0SZq8
	 //1NamnVrdSNGBelYkYklnk3srPmsiEKp1lNS9qo3FQscrGyZ+PessoIYrUFgMAMVQHGP
	 f6rHngzHm38e1ZlThMLI8R+VgbDVCe+ZeJqRxpEgI0Ktaxb0JTIhlc7IsZ/8Vq0RHRfsB
	 JFfmqwsKHBxckivf2ou5Tj0PYmH29iZPFgN8W99GzEFum1Izj07YoJvwI+in/PqBVbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364046;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NerYqXkDVUMpdsiEtuSWwmTlcV8TNOI8uGH/h0w1uoY=;
	b=qI4JK5LiuqnnL+EywCbqdWZBDiWiRCsWX4HbGTS3QCPitfzMe8FPbj95MJpkdNvkuL0a
	 nrEBNJWvbpizkRKmiYFjGptzdt+mxUIU1NBLDnF5PVn+cSDgJCzMVkvAN/wGwdXZy3OqR
	 vf8d5gOOOhcDZqC+loo4n6/FKQKr9Xgfo4O+/v8SCOlJhLpdiUnkdsaL8vXQ5OMut0/wU
	 SFzPF1kuY8YEIZbpEHwAZLx7C1gD+Ge5Uz+24Zc2ndJJOg5RoiH1oZOcU/rcWNw9MPO5U
	 +5mQ9H/q4mGUMGCcgWUS3wagLrX6fB+ZUSxwNWGUqMHuhRtjFUcQAVzsXcAlfsP62fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P9koZYQo;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D600A606A69D;
	Tue, 15 Dec 2026 19:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D600A606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P9koZYQo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364046; x=1828900046;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RIlJvJ6cDCNSMKvsRzMH1URyu0/mVR1G+HbL/6PKU5w=;
  b=P9koZYQoO/U9UWTJZjjWgMfQ1gQMsIk2MSLAHIF7sJ99OYuxaeBE/YDY
   B3Pj9VrzLuUg3ODEC56a7QW3pLFnY2V/x74+v79L1a7C+vgu7s5iSHRe7
   UrQZV2uSD3MCGmfnJPohekjz1sJyaXtTPDquDHEXnuyGK9/Cp9ZloKM9O
   7VVKpMd4FwJjjA9LDAa00bIDmNleokvasQ1lWx4/PHXwRJ9w7SjtiqCQ/
   BoqhgGsd/FMgr3kSYP2kcqNU9k+Ojpt1YUvQm5/e1OXzXQR3OPiHOYsKO
   gCInNBHg+mEbl/sd2FKS01JhlKYwOzQQpYp7MVu8Hv4/T2gH+fRvBOrIu
   g==;
X-CSE-ConnectionGUID: G1TJjbXXS8uEGAQe9Hv9oA==
X-CSE-MsgGUID: 4Oe2YyiQTdeQXS4AIuCIgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144232"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144232"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
X-CSE-ConnectionGUID: EiXP6UYgRrm/KDm1JTHEgA==
X-CSE-MsgGUID: hWHGceZwR36S99mi0b+UDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056774"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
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
Subject: [PATCH v2 09/14] perf/x86/intel/uncore: Drop spr_uncore_pci_ops for generic PCI
Date: Tue, 15 Dec 2026 12:35:18 -0700
Message-ID: <20261215193523.985078-10-zide.chen@intel.com>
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

Now that generic discovery PCI ops support 64-bit control registers,
spr_uncore_pci_ops is redundant and can be replaced with the generic
PCI ops.

Because SPR UPI and M3UPI bypass uncore_update_uncore_type() and do
not inherit default ops automatically, make generic_uncore_pci_ops
global and assign it explicitly to spr_uncore_upi and spr_uncore_m3upi.

Opportunistically, rename it to intel_generic_uncore_pci_ops to match
the generic discovery naming convention.

All other PCI types using SPR_UNCORE_PCI_COMMON_FORMAT() are discovered
and already inherit intel_generic_uncore_pci_ops from discovery, so
drop .ops from SPR_UNCORE_PCI_COMMON_FORMAT().

With spr_uncore_pci_ops removed, the individual PCI callbacks in
uncore_discovery.c no longer have any external callers. Make them
static and drop their declarations from uncore_discovery.h.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Make the five generic PCI callbacks static since generic ops is
  global and individual helpers can remain local. (Sashiko)
- Split dropping SPR_UNCORE_PCI_COMMON_FORMAT() into a separate patch.
  (Sashiko)
- Collected Reviewed-by tag from Dapeng Mi.
---
 arch/x86/events/intel/uncore_discovery.c | 18 ++++++++---------
 arch/x86/events/intel/uncore_discovery.h |  8 +-------
 arch/x86/events/intel/uncore_snbep.c     | 25 +++---------------------
 3 files changed, 13 insertions(+), 38 deletions(-)

diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
index 31b65d297ce6..7790901c10c2 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -578,7 +578,7 @@ static inline int intel_pci_uncore_box_ctl(struct intel_uncore_box *box)
 	return UNCORE_DISCOVERY_PCI_BOX_CTRL(intel_generic_uncore_box_ctl(box));
 }
 
-int intel_generic_uncore_pci_init_box(struct intel_uncore_box *box)
+static int intel_generic_uncore_pci_init_box(struct intel_uncore_box *box)
 {
 	int box_ctl = intel_pci_uncore_box_ctl(box);
 
@@ -589,7 +589,7 @@ int intel_generic_uncore_pci_init_box(struct intel_uncore_box *box)
 				      GENERIC_PMON_BOX_CTL_INT);
 }
 
-void intel_generic_uncore_pci_disable_box(struct intel_uncore_box *box)
+static void intel_generic_uncore_pci_disable_box(struct intel_uncore_box *box)
 {
 	int box_ctl = intel_pci_uncore_box_ctl(box);
 
@@ -598,7 +598,7 @@ void intel_generic_uncore_pci_disable_box(struct intel_uncore_box *box)
 				       GENERIC_PMON_BOX_CTL_FRZ);
 }
 
-void intel_generic_uncore_pci_enable_box(struct intel_uncore_box *box)
+static void intel_generic_uncore_pci_enable_box(struct intel_uncore_box *box)
 {
 	int box_ctl = intel_pci_uncore_box_ctl(box);
 
@@ -614,16 +614,16 @@ static void intel_generic_uncore_pci_enable_event(struct intel_uncore_box *box,
 	uncore_pci_write_event_ctl(box, hwc, hwc->config);
 }
 
-void intel_generic_uncore_pci_disable_event(struct intel_uncore_box *box,
-					    struct perf_event *event)
+static void intel_generic_uncore_pci_disable_event(struct intel_uncore_box *box,
+						   struct perf_event *event)
 {
 	struct hw_perf_event *hwc = &event->hw;
 
 	uncore_pci_clear_event_ctl(box, hwc);
 }
 
-u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
-					  struct perf_event *event)
+static u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
+						 struct perf_event *event)
 {
 	struct pci_dev *pdev = box->pci_dev;
 	struct hw_perf_event *hwc = &event->hw;
@@ -635,7 +635,7 @@ u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
 	return count;
 }
 
-static struct intel_uncore_ops generic_uncore_pci_ops = {
+struct intel_uncore_ops intel_generic_uncore_pci_ops = {
 	.init_box	= intel_generic_uncore_pci_init_box,
 	.disable_box	= intel_generic_uncore_pci_disable_box,
 	.enable_box	= intel_generic_uncore_pci_enable_box,
@@ -752,7 +752,7 @@ static bool uncore_update_uncore_type(enum uncore_access_type type_id,
 		uncore->ops = &intel_generic_uncore_msr_ops;
 		break;
 	case UNCORE_ACCESS_PCI:
-		uncore->ops = &generic_uncore_pci_ops;
+		uncore->ops = &intel_generic_uncore_pci_ops;
 		uncore->ctl_offs8 = 1;
 		break;
 	case UNCORE_ACCESS_MMIO:
diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/intel/uncore_discovery.h
index b5d55393c1d2..e588694a6c80 100644
--- a/arch/x86/events/intel/uncore_discovery.h
+++ b/arch/x86/events/intel/uncore_discovery.h
@@ -162,13 +162,7 @@ void intel_generic_uncore_mmio_disable_event(struct intel_uncore_box *box,
 void intel_generic_uncore_mmio_enable_event(struct intel_uncore_box *box,
 					    struct perf_event *event);
 
-int intel_generic_uncore_pci_init_box(struct intel_uncore_box *box);
-void intel_generic_uncore_pci_disable_box(struct intel_uncore_box *box);
-void intel_generic_uncore_pci_enable_box(struct intel_uncore_box *box);
-void intel_generic_uncore_pci_disable_event(struct intel_uncore_box *box,
-					    struct perf_event *event);
-u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
-					  struct perf_event *event);
+extern struct intel_uncore_ops intel_generic_uncore_pci_ops;
 
 struct intel_uncore_type **
 intel_uncore_generic_init_uncores(enum uncore_access_type type_id, int num_extra);
diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 6f02bed9bb97..0c4aa7d4bec7 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -5938,29 +5938,9 @@ static struct intel_uncore_type spr_uncore_imc = {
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
-	.ctl_offs8		= 1,			\
-	.ops			= &spr_uncore_pci_ops
+	.ctl_offs8		= 1
 
 static struct intel_uncore_type spr_uncore_m2m = {
 	SPR_UNCORE_PCI_COMMON_FORMAT(),
@@ -6090,7 +6070,7 @@ static struct intel_uncore_type spr_uncore_upi = {
 	.event_mask_ext		= SPR_RAW_EVENT_MASK_EXT,
 	.format_group		= &spr_uncore_raw_format_group,
 	.ctl_offs8		= 1,
-	.ops			= &spr_uncore_pci_ops,
+	.ops			= &intel_generic_uncore_pci_ops,
 	.name			= "upi",
 	.attr_update		= spr_upi_attr_update,
 	.get_topology		= spr_upi_get_topology,
@@ -6109,6 +6089,7 @@ static struct intel_uncore_type spr_uncore_upi = {
 
 static struct intel_uncore_type spr_uncore_m3upi = {
 	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	.ops			= &intel_generic_uncore_pci_ops,
 	.name			= "m3upi",
 	.type_id		= UNCORE_SPR_M3UPI,
 	.num_counters		= 4,
-- 
2.56.1

