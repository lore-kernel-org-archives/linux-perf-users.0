Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648391;
	b=W9ViZ76KZVMqM4hpzj+HGeq9EVBaM1x9ogE2DWYnTFSAkN/3xE9VJmZnae3D+emC4qEy
	 VKR7PmMwOFFW4lo5XLLPEnHSxG3bB7VLno/zbwQVCVqrhBpn2OkhfmDM4hppMSJlp0Dv8
	 V/J4cFaN5PQTAgC3oNO78Emyk4TAI0x9B+0sqOLxFj8TioQmCWRFeEEbRh3lTLGy4FLdS
	 69GVFHEHpu/Myd8thJuAPDvYHEaTSlI6HQXGGKkOEWO+rg6xdR/RzsHMxTEEb7rWT6O+a
	 WfEwlLm/x8t39eQFSI8PGTkBLt46V1WGnrWy+8iIcPwKItO1KNgS2sQTvd5T5aSI50w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648391;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1cIiX5uedPITERHox8y0D6k5RSVUvZ6s6wkvihcXgqI=;
	b=5NlaWeSgWyzJJZUZR1Xy10a2A3kFtMwUflzotiJ6qDly3pSgaAeUjNTlREySm9bwppUU
	 KGB13odnlN1BpyA5PQi5zv/icSk7cI4DcIWj9AnkHve5HL/3T0LPQ8NH9mpsXe73XH12G
	 nTkZydVk0xGyP1LjlFsRPd4vcptg/QWJ/XqPbFvPC7l3LsNSqALCdxTtBXrhFlVMl/LXW
	 m+DhIxUMB6FVKmSV+zh2vZvd4AI3AwOFn7bH0ovFRbfqpfw4Lq1PPifu1gnkRwkzJByUu
	 cSjae5GXRusP4nHz+ObnUQyWXJfHhmF7DEZs7Jj5+4LkTQ1HDdqWJ8DjPXgydMDkw8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A4WWC8yW;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6996E606A31F;
	Wed, 30 Dec 2026 16:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6996E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A4WWC8yW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648391; x=1830184391;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1cIiX5uedPITERHox8y0D6k5RSVUvZ6s6wkvihcXgqI=;
  b=A4WWC8yWISZGL/rPWL/N0t3G9spMiDHjvCH6MKjsPqmZPYn5v5+wcas2
   1LsKPB3dkP/DXzhkYEW/dKJUkil/U0fBForJc3PPTLBq5BHpL2TokC6ho
   /wQW2wNeudT4FgltV2udctUPNQCHBUXfEmaE054we6XdEiAt305IrHxjY
   LfhVSgxjhNLk/7SLQtFcT/8DXhuiOv3HoQtgrW6dWlgCfdZ+Sp7jPhL+B
   XN0hlpuB7McPVnYCceHK3bvRqMa9N4z3wd9jaU0c6Gy4SCRWG891POErk
   ROLQR9q9L81llOFSldWvvb15z8Bk7FVJp6bs0byG+RAW0eNLqOcpCZTTD
   Q==;
X-CSE-ConnectionGUID: RYlwCA70QXitvdR4GV0yTA==
X-CSE-MsgGUID: HW5nFdGcTzyaDZPXjOxkhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492702"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492702"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:08 -0800
X-CSE-ConnectionGUID: xprvozYoS12fs69itPJJvg==
X-CSE-MsgGUID: e19WUrUORqaODvndYnUX4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690455"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:07 -0800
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
Subject: [PATCH v2 20/23] perf/x86/intel/uncore: Reject generic events on fixed-only PMUs
Date: Wed, 30 Dec 2026 09:20:14 -0700
Message-ID: <20261230162017.511945-21-zide.chen@intel.com>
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

With this fix, opening a generic event on a fixed-only PMU fails:
  # perf stat -e uncore_clock/event=0x01/ -- sleep 1
  Error:
  No supported events found.

Fixes: 6e394376ee89 ("perf/x86/intel/uncore: Add Intel Icelake uncore support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Add comment explaining that fixed-only PMUs have no event_ctl to
  program (sashiko).
---
 arch/x86/events/intel/uncore.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
index ee2a5d9af9fc..bdc27f8ae2cd 100644
--- a/arch/x86/events/intel/uncore.c
+++ b/arch/x86/events/intel/uncore.c
@@ -811,6 +811,10 @@ static int uncore_pmu_event_init(struct perf_event *event)
 		 */
 		event->hw.event_base = uncore_freerunning_counter(box, event);
 	} else {
+		/* Fixed-only PMUs have no event_ctl to program */
+		if (pmu->type->fixed_ctl && !pmu->type->event_ctl)
+			return -EINVAL;
+
 		hwc->config = event->attr.config &
 			      (pmu->type->event_mask | ((u64)pmu->type->event_mask_ext << 32));
 		if (pmu->type->ops->hw_config) {
-- 
2.56.1

