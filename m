Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563447;
	b=M3KhFrZpUeOUGX+zdaNnBF/D0PPjJbOJ0cuwcI6kUyhqjpc20LZ4iJBLSJDtskKOJkeC
	 PJOByM0Swq6hQgWMS/ZHpoNorlZEm8dsEV0oPmYW6gMkNawuTIheVDdjrHcLRpFaN2/h0
	 7iX9hqPHz51wXW0uwHBEZERZm7GabFQW7NVsg9dL4gypxGtTSlPlJ8Q3jh3vpqV04QBf5
	 HCoJkkTmZnpcl4CwBhMfMYjtgjzAtLErKV2TbUfZG2MwifhBmig4z2/UsI0kwmNjwQlsN
	 G3FyXeBPIpAfElE8jau1Nz352XnxIQzozb/Y6XvLc3HIJiE2CZ7wqVlBvI/pgnxasQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563447;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7kZREieFlyFe3sAI/lzkjCHvx6ixSpiZibaZQyGxGZw=;
	b=2GK/aNJNpjXFnj+RUyiSv9n+eS4CbBmKtgUKtX3uEk7axV2O13HAcbiU89imJ20iWCMq
	 mfopGrZdLlaVNYwXxsW1w+gBAkALQ5Nf01x4+sLJfQnng3HWFsftEFVlLj6XOfN20bz8D
	 X76H0DvT/8coCKgX37hej9XPQvaThr23sJC4vMYkalW+UIzk79n3pFmc79aA5rIebLXUk
	 RHQW2H/+nQl3KdQCacGP6PGh6js/Ex2P4O0lXVprXTPD+UcjGHyD7VPjo53I+YSX5NCyD
	 Wzjaqtr59dR9NEEKm7Z9mcoh8vw1nEHpWKPZgxa1xOCSU262UWWcYURZWm2lNHgvUkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=icRt3Gq4;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BC760A3819;
	Fri, 18 Dec 2026 03:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5BC760A3819
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=icRt3Gq4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563447; x=1829099447;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7kZREieFlyFe3sAI/lzkjCHvx6ixSpiZibaZQyGxGZw=;
  b=icRt3Gq4dLBOukT9bkTUpvvu+I5+sB8zUszzqZBoUwhDPr/ZTAQOBxJS
   Ftumy7jIe8ptkdVgRJIrR42L54xVXXaEmC93LvNDQbCwUGEiPQ/RMkpXC
   +Mgc3p8Cn2Uk+qxi1A0FzucXvOJlV+0Qn0IMcX+pmrafJt9u/HAscJO3M
   lcdWhmyOfzA+Fn3B9uVeQhrH4MfOVYKQ+ZT7IEohk1sK5z8Le3dtC+zov
   x6uBleCxGeHMQerWvQ7cVl9rSyczTiG1iPIQ8hiibQqZwrLDPCSsaiccz
   QvKOoDNZiUhGSw+TJFT6tU9sfL9xYp8NRAyCm97YQsdptCYRnbobeG0zB
   Q==;
X-CSE-ConnectionGUID: joCXXyCiR7ioeYJAPPOCDg==
X-CSE-MsgGUID: z1etyr2sT7WZAj6f53S39w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845528"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845528"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:40 -0800
X-CSE-ConnectionGUID: 4vJ7fY7iTzuK0EchvPnmkg==
X-CSE-MsgGUID: DLl8WOmsQI+tsyw5KNK1+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627829"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:38 -0800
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
Subject: [PATCH 20/23] perf/x86/intel/uncore: Reject generic events on fixed-only PMUs
Date: Thu, 17 Dec 2026 19:58:36 -0700
Message-ID: <20261218025839.6536-21-zide.chen@intel.com>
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

Fixed-counter-only PMUs do not define event_ctl registers.

When userspace requests UNCORE_FIXED_EVENT (e.g. clockticks), the driver
follows the dedicated fixed-counter path, which functions properly.

However, if a generic event is requested on such a PMU, the driver
evaluates the control and counter register offsets to 0x0. Depending
on the access type (MSR, MMIO or PCI), accessing register offset 0
causes unexpected behavior, and it may misleadingly report a count
of zero.

Since fixed counters cannot be programmed for generic events, reject
generic events with -EINVAL on PMUs that have a fixed counter but no
event_ctl.

With this fix, scheduling a generic event on a fixed-only PMU:
  # perf stat -e uncore_clock/event=0x01/ -- sleep 1
  Error:
  No supported events found.

Fixes: 6e394376ee89 ("perf/x86/intel/uncore: Add Intel Icelake uncore support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
index f0cb66a655dd..2b8c64101e69 100644
--- a/arch/x86/events/intel/uncore.c
+++ b/arch/x86/events/intel/uncore.c
@@ -811,6 +811,9 @@ static int uncore_pmu_event_init(struct perf_event *event)
 		 */
 		event->hw.event_base = uncore_freerunning_counter(box, event);
 	} else {
+		if (pmu->type->fixed_ctl && !pmu->type->event_ctl)
+			return -EINVAL;
+
 		hwc->config = event->attr.config &
 			      (pmu->type->event_mask | ((u64)pmu->type->event_mask_ext << 32));
 		if (pmu->type->ops->hw_config) {
-- 
2.56.1

