Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085993;
	b=N71Y02I0O7lgdeuXleo5w46DKm20MVzj47dU+g+FzQwkjhp2uoFiyZKkQluCnrouoojO
	 u0rBShNPy7i7RucJgPV+QryP78Czw5T9kUtMNOIRdbOZUnER39TZjI8LuSL9wVLkG1siv
	 DrgKUrOMFCrmxTBBKFSUz18xAgaeRyzSJ6tTpbs0rYTZJ2q1QNG/UKF3QZbWR6wg2K2mb
	 W6PnuagSaO3MhX0v31YgcSXj7mUWiWs2bQ9AHLkBCqKXX0yb9HZBQSHihoI/hQzNSYIJ6
	 XIK3AedTllArQldK+qkXqK9oh4FvOJcWgD3wShRoJXk1ERw2n5Z8lRet36STI1B1+fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085993;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vv98VZ7W6+zAse3GY3P3hbVkaDUD4STg54v8dqPIcfQ=;
	b=ag/MgPbag0wZFzhnGUNBnetLn+VU6PCmi3RPS3U62h/X5ZAgRgSN9JbssXsS0lQ3z3q2
	 rg3R4CVS/2RokY7P8Vy0VRfcOHIAVLUGAoXRY1JagAgjtulpe6D5bbwuN3d2NXuj69BmT
	 xwu4D6Q9z4ZL3X8/T+ei1c4L6quC4PJ40rTxPtheAZCXD7NNjYCTCtYiKlRQQsoL3o6BR
	 qx6V9s5PYW+IM/t7o7oryRN+3OevxLw1CXpcU9IFgMftM1N0dTQF8XTDlk/Gla4QjLoNN
	 4/gAeDokxhJsHO9gLY5X6xF2P9bz1SKZwuWUw2IYvUpOmADvVmKbg+8kPQ8zr8zkdHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lM1D5l7g;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609AC606A31A;
	Tue,  1 Dec 2026 00:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 609AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lM1D5l7g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796085994; x=1827621994;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vv98VZ7W6+zAse3GY3P3hbVkaDUD4STg54v8dqPIcfQ=;
  b=lM1D5l7gtqYP6K6q3B4MMMuVgblPk0bKhDeLvz385CByZU+whT2Ne6ch
   LRc2YfILV6z8nDr/olbuoQ4p1rSfJDxw47AytuwtV51IKthhc9Thf1zrn
   aAZ5MOURve0YAntcYNiLmywMBdEMatS+txmWomoySvrK4lzWRCGoLo2m2
   CcA61L7vmOfvKYaw7++rSk6/LUCKyg2DNLblGXe2ZJUOLBiOAlgXUP7xV
   AdITvWNomQl2Cz+f5H0A0lmId7rIbeEdR+JHtioOoi2SiLg7+beZOa2to
   iwy9y/023QT+kn1hetFI7NXjXmi9Ey5JqJd2GcQBQUm+KIw/NmdVDBUAa
   A==;
X-CSE-ConnectionGUID: 3d2IDClgQmOPtFFhCJYKWA==
X-CSE-MsgGUID: zTf1kbNlSMmAdv3avVwBaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4846043"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4846043"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:46:33 -0800
X-CSE-ConnectionGUID: RdaiLM6nTLSurocLyFM1Rw==
X-CSE-MsgGUID: Su/Hf9IqTYuP88YhgOpMmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13678853"
Received: from spr.sh.intel.com ([10.112.229.196])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 16:46:27 -0800
From: Dapeng Mi <dapeng1.mi@linux.intel.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Andi Kleen <ak@linux.intel.com>,
	Eranian Stephane <eranian@google.com>
Cc: linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Dapeng Mi <dapeng1.mi@intel.com>,
	Zide Chen <zide.chen@intel.com>,
	Falcon Thomas <thomas.falcon@intel.com>,
	Xudong Hao <xudong.hao@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [Patch v2 12/16] perf/x86/intel: Check period setting return value for PEBS events
Date: Tue,  1 Dec 2026 08:37:04 +0800
Message-Id: <20261201003708.1806748-13-dapeng1.mi@linux.intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201003708.1806748-1-dapeng1.mi@linux.intel.com>
References: <20261201003708.1806748-1-dapeng1.mi@linux.intel.com>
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

For a non-auto-reload PEBS event (typically used in sample frequency
mode), perf/core may calculate a target sample period that is much larger
than the maximum sample period supported by the PEBS counter.
Consequently, a PEBS counter overflow does not necessarily mean that the
overall sample period calculated by perf/core has fully elapsed.

Fix this by checking the return value of x86_perf_event_set_period() (or
intel_pmu_save_and_restart()). Only invoke perf_event_output() or
perf_event_overflow() when the returned value is 1, which indicates that
the full sample period has indeed elapsed, matching the logic already
used in handle_pmi_common().

Fixes: 3c00ed344cef ("perf/x86/intel/ds: Factor out functions for PEBS records processing")
Fixes: 7da9960b59fb ("perf/x86/intel/ds: Fix counter backwards of non-precise events counters-snapshotting")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/ds.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/ds.c b/arch/x86/events/intel/ds.c
index 98825d333ccb..bc44f507f872 100644
--- a/arch/x86/events/intel/ds.c
+++ b/arch/x86/events/intel/ds.c
@@ -2951,6 +2951,7 @@ __intel_pmu_pebs_last_event(struct perf_event *event,
 			    setup_fn setup_sample)
 {
 	struct hw_perf_event *hwc = &event->hw;
+	int ret = 0;
 
 	/* Skip parsing corrupted PEBS record. */
 	if (corrupted) {
@@ -2984,6 +2985,7 @@ __intel_pmu_pebs_last_event(struct perf_event *event,
 			 */
 			intel_pmu_save_and_restart_reload(event, count);
 		}
+		ret = 1;
 	} else {
 		/*
 		 * For a non-precise event, it's possible the
@@ -2997,13 +2999,19 @@ __intel_pmu_pebs_last_event(struct perf_event *event,
 		 * Since the event value has been updated when processing the
 		 * counters-snapshotting record, only needs to set the new
 		 * period for the counter.
+		 *
+		 * A return value of 1 indicates the full sample period has
+		 * indeed elapsed and the overflow handler should be invoked.
 		 */
 		if (is_pebs_counter_event_group(event) && !corrupted)
-			static_call(x86_pmu_set_period)(event);
+			ret = static_call(x86_pmu_set_period)(event);
 		else
-			intel_pmu_save_and_restart(event);
+			ret = intel_pmu_save_and_restart(event);
 	}
 
+	if (!ret)
+		return;
+
 	if (iregs == &dummy_iregs) {
 		/*
 		 * The PEBS records may be drained in the non-overflow context,
-- 
2.34.1

