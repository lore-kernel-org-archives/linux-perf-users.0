Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364045;
	b=egpd//H9xffuKGYfmBm+ARUQ75TP/vQhCmwVJ0JEllGtfBfjfZwWuYOJOKOvlfBMtevl
	 Npl8Q2+5gq+TBiCPMrst522mJ+8IJxBKzG2ZZ/1gDPDUWkXamW8aXm49UYXDl7efx3R9m
	 dqmMpRNuz90gY77C824J6lV/2gGhgwStV58JoTqGm/ypF5EF+8dINEmYboG7w231isTOo
	 /D35Wh7x+VD5KWyRsWxZ1Y5bXnTrKifWfP4t/2QQaOHekzCaJVhGxFPH4jNuMsGmc/Kti
	 Ri60InlPoKcfboG+4kvtOSkdUTR01k6+swOwvAY8n7wH/JGj+F0iSk9Lth6bJPZBBHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364045;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QKLnNhFVsYNfdtzDn99u7mT9/85r/lzdz4GQdYqZPLI=;
	b=zqlL+jYBwv9lwyGGcyi/hN4JiqI8GzDpmr7c+gE3nyp/dlevclMgmJjIdOeVU9chLVWv
	 ae0pgdzX2OUgrYPtkgh+uHu2oQIVGwaJBAXUFej/nWN5KwgeiZGf85sU14tEkkaus4vcT
	 2ccCvKNn+PWZsC8aq70iHUuQUsOBK2PTGRysEdeznQHQXlD7GBAgTi22tMWgULAFZD0iD
	 XMUPAnxdybB2emk3MKsWj7btd9eYr+q1bdIhAqHGL8nIdDFneQ4DtU8np8/4SaOc6VgRn
	 4HLi1tmPMYYRHzyaodBmFyfcun8UfWZc5FqEop5PFKuAeSMcGuiPaMFoPU9uvql15Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g7JAOrve;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3501E606A688;
	Tue, 15 Dec 2026 19:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3501E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g7JAOrve
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364046; x=1828900046;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qyuDvEs6Pggjo44BUigS+1LdamuEcAumiz9iBc9Sfw8=;
  b=g7JAOrveHJlw3Bgfi0ovn4YPZeyiKvRnmXlJ+zovf7hJOX6dSOyf23gM
   YuF6H0AyfOt1e0RaPMotLhF+g84Sz4WUP6PxDaDwG1G6C73VChzOnPns2
   aSO/0TX+GXlb806aQgzeCW2YRRZ8f5p14CG6wtPbX1aKWta1U4J5LOzj+
   x++k+xAu8LsoJggRCfNQrnAXKcivTjRK4mjkFNbo/z1YVWQLhSn0QK6CG
   tQMnVV2h7Wh5p82i1/9w+d8SHDNAHGCQ74ri7HEYcqn6qzg8ReW+sknnT
   OMa2zmG4eJRwzloKpfT8EGw6DXYtA7eBlXpdKUX6rYH4fmVWGrwPOYV8M
   Q==;
X-CSE-ConnectionGUID: Yhp4r7OeRWSYp6PQZSOvSg==
X-CSE-MsgGUID: 5QgnydloQYuSHsfzzvaY3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144213"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144213"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
X-CSE-ConnectionGUID: l61vWtWWQGWY1gNN3oJydg==
X-CSE-MsgGUID: KROwNhb8SlCHaAEDgVtwwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056765"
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
Subject: [PATCH v2 06/14] perf/x86/intel/uncore: Drop spr_uncore_mmio_ops for generic MMIO
Date: Tue, 15 Dec 2026 12:35:15 -0700
Message-ID: <20261215193523.985078-7-zide.chen@intel.com>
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

Under the discovery PMON architecture, programmable counters count as
long as the box is unfrozen via the box control register and a valid
event encoding is programmed.

However, fixed counters have no event select or unit mask fields, and
require the enable bit (GENERIC_PMON_CTL_EN, bit 22) to be set to
start counting.

Move fixed counter handling into intel_generic_uncore_mmio_enable_event(),
making spr_uncore_mmio_enable_event() and spr_uncore_mmio_ops redundant.
Because GENERIC_PMON_CTL_EN is the same bit (bit 22) as SNBEP_PMON_CTL_EN,
IMC types behave exactly as before. Drop spr_uncore_mmio_ops and let IMC
types inherit generic MMIO ops from discovery.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Collected Reviewed-by tag from Dapeng Mi.
---
 arch/x86/events/intel/uncore_discovery.c |  5 +++++
 arch/x86/events/intel/uncore_discovery.h |  1 +
 arch/x86/events/intel/uncore_snbep.c     | 28 +-----------------------
 3 files changed, 7 insertions(+), 27 deletions(-)

diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
index 93f5519dc676..438776487d93 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -703,6 +703,11 @@ void intel_generic_uncore_mmio_enable_event(struct intel_uncore_box *box,
 	if (!box->io_addr)
 		return;
 
+	if (uncore_pmc_fixed(hwc->idx)) {
+		writel(GENERIC_PMON_CTL_EN, box->io_addr + hwc->config_base);
+		return;
+	}
+
 	writel(hwc->config, box->io_addr + hwc->config_base);
 }
 
diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/intel/uncore_discovery.h
index cececf6ecdc5..b5d55393c1d2 100644
--- a/arch/x86/events/intel/uncore_discovery.h
+++ b/arch/x86/events/intel/uncore_discovery.h
@@ -50,6 +50,7 @@
 #define GENERIC_PMON_CTL_EV_SEL_MASK	0x000000ff
 #define GENERIC_PMON_CTL_UMASK_MASK	0x0000ff00
 #define GENERIC_PMON_CTL_EDGE_DET	(1 << 18)
+#define GENERIC_PMON_CTL_EN		(1 << 22)
 #define GENERIC_PMON_CTL_INVERT		(1 << 23)
 #define GENERIC_PMON_CTL_TRESH_MASK	0xff000000
 #define GENERIC_PMON_RAW_EVENT_MASK	(GENERIC_PMON_CTL_EV_SEL_MASK | \
diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index c543228db841..48ee74bc27ec 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -5918,30 +5918,6 @@ static struct intel_uncore_type spr_uncore_pcu = {
 	.attr_update		= uncore_alias_groups,
 };
 
-static void spr_uncore_mmio_enable_event(struct intel_uncore_box *box,
-					 struct perf_event *event)
-{
-	struct hw_perf_event *hwc = &event->hw;
-
-	if (!box->io_addr)
-		return;
-
-	if (uncore_pmc_fixed(hwc->idx))
-		writel(SNBEP_PMON_CTL_EN, box->io_addr + hwc->config_base);
-	else
-		writel(hwc->config, box->io_addr + hwc->config_base);
-}
-
-static struct intel_uncore_ops spr_uncore_mmio_ops = {
-	.init_box		= intel_generic_uncore_mmio_init_box,
-	.exit_box		= uncore_mmio_exit_box,
-	.disable_box		= intel_generic_uncore_mmio_disable_box,
-	.enable_box		= intel_generic_uncore_mmio_enable_box,
-	.disable_event		= intel_generic_uncore_mmio_disable_event,
-	.enable_event		= spr_uncore_mmio_enable_event,
-	.read_counter		= uncore_mmio_read_counter,
-};
-
 static struct uncore_event_desc spr_uncore_imc_events[] = {
 	INTEL_UNCORE_EVENT_DESC(clockticks,      "event=0x01,umask=0x00"),
 	INTEL_UNCORE_EVENT_DESC(cas_count_read,  "event=0x05,umask=0xcf"),
@@ -5954,8 +5930,7 @@ static struct uncore_event_desc spr_uncore_imc_events[] = {
 };
 
 #define SPR_UNCORE_MMIO_COMMON_FORMAT()				\
-	SPR_UNCORE_COMMON_FORMAT(),				\
-	.ops			= &spr_uncore_mmio_ops
+	SPR_UNCORE_COMMON_FORMAT()
 
 static struct intel_uncore_type spr_uncore_imc = {
 	SPR_UNCORE_MMIO_COMMON_FORMAT(),
@@ -6719,7 +6694,6 @@ static struct intel_uncore_type dmr_uncore_imc = {
 	.fixed_ctr_bits		= 48,
 	.fixed_ctr		= DMR_IMC_PMON_FIXED_CTR,
 	.fixed_ctl		= DMR_IMC_PMON_FIXED_CTL,
-	.ops			= &spr_uncore_mmio_ops,
 	.format_group		= &dmr_imc_uncore_format_group,
 	.attr_update		= uncore_alias_groups,
 };
-- 
2.56.1

