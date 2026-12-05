Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441670;
	b=FrZ3pOJx6hX/FcikgEGe4HrkToDwr5YwuppLeaoWUaNsRy2UlqP9ZSxBywkOYmhKGS9p
	 53mc9k0SYvOATNr5WkWv76ui5fGjMNeQotu0BPr9KaJiEJTRLtAPrCn4B8Ugme6tSf3wN
	 1GBwzDEdy1ecZhmwHFhy3EZ/nvvlXe/8EcmlY7X3FkZKwZ0nrnVC7JD1QfYm0FmoTQC2c
	 NC/HAUucpUe3EcyBQJjJwUqoyeG9X8rUSsxhYq+110D8yytkyO8a7iAt/2s8vnb0LCDWo
	 pM9pi/XMigHBJDcMO384zPWsM2v8UaEqbAWxYx7WpEVxrMk3zD1/SSabc5FeCirtp/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441670;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+T/kalcpcZ9h7af7arBduzxLf84T+Ol6cDWwEuTYv/c=;
	b=1cooIVK6RsMZQnvXiFuKQfMzwwIpeJy4aOunnJ9masFYEa07NKGLZXH6+BcpIU4opLbq
	 RRSCiKCrxNjvAvTOylrJjT2hCt0WGtsC9KxhX3C3bx25RRe4vd0MRWCWnEtWWjKM8CzvH
	 +xd4vyVEGzRwzhwieq3EIyqZBhVy/SnxyjNOxm37KCtDb+ZgPs5iqRsFpaA3oMi6x8789
	 ivEmnUXnL1MCzOYWp1UKEKDLWFMpL1cL/AJViQaMHqVqf2/nrJ+1aTCWrFgpL6f6VqdsE
	 GCVxVfi8c11To0+szbp4DVRGYSyXAMrXUCp1fLsAtWPmTPis92NczGqJ0dSyPtTy+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFMMLCs1;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C104606A68E;
	Sat,  5 Dec 2026 03:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C104606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFMMLCs1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796441670; x=1827977670;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+T/kalcpcZ9h7af7arBduzxLf84T+Ol6cDWwEuTYv/c=;
  b=KFMMLCs1ZihQv4MkpT4Do91knGJoojE3Ele7atqIPc1ODj6EfKCzOw3W
   GZ4bcUzFkkeEyO5sw7ZuJ1chOes7H3SX5cVKcp2HE0zZm2JQ0k49aM9jo
   KJMBt2XmiueXHW8QOfM/VKQJ5tUWKV8wf8svFLAZH8hAUZBAQYm2/u0zU
   AwjGnUdV/yL1UQ4m56EqnK2FeHhctr3BlyQIMbCjfULF0VIlqQbuHtxZ4
   9SlR3gRKlgL7B2JcXJkkLoELA/5avYkljU5LdtZmf+xxjycRU4aIem3QM
   4ovTqpwzuC8WqndbMkhJXPma3Ao8ayED4uNc6kaQzGPBUva+hcEcsMcw/
   g==;
X-CSE-ConnectionGUID: nRcQXLF9Tpujg9vIF97gSQ==
X-CSE-MsgGUID: LiqeutpEQzG0v6SW9nDYpg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5439712"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5439712"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:29 -0800
X-CSE-ConnectionGUID: oh8UjoSgTvCWgAyEyH2Tqw==
X-CSE-MsgGUID: /NbID/BVSjmjzeANZGys4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14787692"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:28 -0800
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
Subject: [PATCH 05/12] perf/x86/intel/uncore: Drop spr_uncore_mmio_ops for generic MMIO
Date: Fri,  4 Dec 2026 20:22:46 -0700
Message-ID: <20261205032253.258646-6-zide.chen@intel.com>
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
---
 arch/x86/events/intel/uncore_discovery.c |  5 +++++
 arch/x86/events/intel/uncore_discovery.h |  1 +
 arch/x86/events/intel/uncore_snbep.c     | 28 +-----------------------
 3 files changed, 7 insertions(+), 27 deletions(-)

diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
index 75fd3e52c540..979d3da466e3 100644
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
index 142e1b56cfc2..58746f9868a7 100644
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
index e73c028c9415..9e164beb32c5 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -5915,30 +5915,6 @@ static struct intel_uncore_type spr_uncore_pcu = {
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
@@ -5951,8 +5927,7 @@ static struct uncore_event_desc spr_uncore_imc_events[] = {
 };
 
 #define SPR_UNCORE_MMIO_COMMON_FORMAT()				\
-	SPR_UNCORE_COMMON_FORMAT(),				\
-	.ops			= &spr_uncore_mmio_ops
+	SPR_UNCORE_COMMON_FORMAT()
 
 static struct intel_uncore_type spr_uncore_imc = {
 	SPR_UNCORE_MMIO_COMMON_FORMAT(),
@@ -6639,7 +6614,6 @@ static struct intel_uncore_type dmr_uncore_imc = {
 	.fixed_ctr_bits		= 48,
 	.fixed_ctr		= DMR_IMC_PMON_FIXED_CTR,
 	.fixed_ctl		= DMR_IMC_PMON_FIXED_CTL,
-	.ops			= &spr_uncore_mmio_ops,
 	.format_group		= &dmr_imc_uncore_format_group,
 	.attr_update		= uncore_alias_groups,
 };
-- 
2.56.1

