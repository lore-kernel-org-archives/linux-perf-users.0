Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563445;
	b=VgPaMhItMyYb/ePdU/X4gfzUvCHXwnXlt2y10nStTBU7XWGJRMBAFDE2AMlsCFUToKjP
	 G7zAssr1GlEOmra9t27qjUiL60pEgi02AJSdGoceUqhRupbZmBH4yFZaYjpcqZvqx7nvi
	 X/40aUNwJ1wSrokCpJrmbOxfGTFmFbgYdZmgixCO5Kj/M8ehP2gcE4PBqvXv8UyhQzex6
	 0cASI+6GsZXHhiLtZCG6bViunkoAaD1g7EVh00/w9rotP1KhRo48oQV1njjuLRwpMnM9w
	 HxjNKDDh0TIvZkoQthvhPfI0bsy3K3nJndlKECZXbasi2vavt/e8gDJg41/Bg+4fdAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563445;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9G43EDpuzq/ALPwbLIRpX0nbz4QAysZ5nWLyRCvEwpA=;
	b=PVCAwA3AKudVDk0EVSgtwpUIaG0nypIsEPnZAHPh5jKfZJBZ0xBQrH/KMlbm+8ro/GG7
	 UI9PoBX6pDuHZIhrp3pEkk3S1+oBSoZt3ovtZPQYD+rWqegG+hXYTv2DNKNA+C+e9KPl4
	 z0qCEYMJLsKFsu5+scwwXzIymzu55eNslnfQIq2iVjoUu1mlz0EwMKjv75APZeAcmBti7
	 4nZZeYsE4o9PYObD69ug0QzHkYc6ayc0Q0BNdS64BMeN8NlCJjgx/5i0uJVsmpw9vic8s
	 +mIXsP+6jmNK88CKprEDdAjID5DFfe3uBEyEO9EdZjF45bxjHWY9YcgkLXFwgz/GeeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZS5TSLJV;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D13606A6B1;
	Fri, 18 Dec 2026 03:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D13606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZS5TSLJV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563445; x=1829099445;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=9G43EDpuzq/ALPwbLIRpX0nbz4QAysZ5nWLyRCvEwpA=;
  b=ZS5TSLJVR9ezZS3ivqol8BLheosj2hqXBhJWUrtN1RnoNcrfRI0UQ71h
   5RmxO0xHdZO0O32FfWbolLtsBXwLKuKYa1dWnDrjd08XqjBkW5CchIU6+
   hXsYsqRryCa1pOVM9v9xdg5AtC6zoGzHw07jXtX045FQ2B9S/xb4nft9c
   qYdTy2eX+s0wGdSu9PMkhyGonX5QJp3kc2pYsB/z6efkL9Lp5S42Br77a
   jGjzorD9Mi1eB2uNOFRwcSouuZtFes8s2o/EyxeBgKkSnY3rKupPt4EAo
   jhXYYnyJ7+lCpbcdRwBinPxvUMn6qz3aQ1paykE73Pa26yXlTNo/OhwM1
   Q==;
X-CSE-ConnectionGUID: M2+y/j9AQ2yl23aoPF4/rQ==
X-CSE-MsgGUID: PrOrPGc+SuGPzW7nPcmSzg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845472"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845472"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:36 -0800
X-CSE-ConnectionGUID: WctH4rk3R2Giy/ZURXjGBQ==
X-CSE-MsgGUID: iqB2BIcCSqCJ/So3Nx6J8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627786"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:35 -0800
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
Subject: [PATCH 09/23] perf/x86/intel/uncore: Do not clobber SPR CHA shared filter
Date: Thu, 17 Dec 2026 19:58:25 -0700
Message-ID: <20261218025839.6536-10-zide.chen@intel.com>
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
index d9eb268a7520..da100234d64a 100644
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

