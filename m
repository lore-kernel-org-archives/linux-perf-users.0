Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563446;
	b=ZjpkXuTzPJDx8gG62MIdwmwjz2xIb5xQWy5GT14QpMTU6T2WgRP8DF6PrcuBdozGQLDI
	 YWT/E3srITULlARDs8MDVGktr8nkCvHPM8BoBFTbjSiz/2F8FjoN/WLqXZHfyfCpvvJ3X
	 u41AApkppJl2zMpRzT2IBorEfi1YFVPT2I+xDgNYOb2Qo/T2wO3pQ+sshCKlrhQ/HGNr+
	 RlpMAt2kCEF5cPNT4X7RgYyC+T7nCh1TPpVPKxKuwkBOsMtmzbFC2IjKlADhjVOdHtarw
	 uxQ7wQtsEGYUmJIAgxkAVsYjDEVm5IuKcEJe+sREcdh2OfihcY3Ye8/ZLGzSqsqNYAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563446;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zGo4N2RY0l9mU1GD6ua0nktO2BltgMJCl3H5ewp2Xds=;
	b=XdDkk1j+ANtJXodlOGj8hmTCHHFS9ZzxVQ4uWh3Ek4bz3Co0chrTXq6R0RgSkNg8ZHya
	 720arjHJqRUfml96WQ93JXg9hHH1F+poR9uoGC3QrMg2YSWdi7qUYI/kV+zKe/NnV2PPW
	 sWrsiyvcmcQsGYoPv9Zi29h/73u5y6dzg4UkvEXrpRM349IfSk/FVJfwKdyTho88ujwQM
	 O7ia9resxuRThyi/83LS9QcWN93/KvLnca5tmJOSprXSfIrEy7Zfk5PwgPWMFn/+AMQi8
	 ZmcYHIucf+t6QB3VZ2VQnsTUPCQlGJsh2/t79AGk/0R2kCTsoNCDIF8xoowbXRMLY2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BS8z53pm;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6D760A2619;
	Fri, 18 Dec 2026 03:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B6D760A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BS8z53pm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563445; x=1829099445;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zGo4N2RY0l9mU1GD6ua0nktO2BltgMJCl3H5ewp2Xds=;
  b=BS8z53pmCypk520X5L9pP29sFtdbxrzYSRhTczOQELKwHMe5xeqMx/UV
   ltxOb3/ukD2zjjKr2eZ3GPg0MFMNIgvaYPaBifFlumvfE93HjF2RoLJFC
   KoailuwHK8EQ2ghXjmqU7IsQzy8pLHf7GCLzmRgRE/EKLXudpOShTMxVb
   +Wt2MrK+GExIt3X5TSC4tMryvkuoiLNQJVSebK8yY2vZBxnscd5OgQ8AA
   AL0WAY/6syl3/h+q/8Bqu870q58VcJmjY9mmbkfXX4dcDLjqXyZqjXeBx
   1stWTCo9Mj+wZD700PXuL1DQ2n2gxyqlVtHGMT98fwJY9bp3uNhyEi3BI
   Q==;
X-CSE-ConnectionGUID: ui8jjzBTRg2k9NPvwuyMyA==
X-CSE-MsgGUID: uz38lKXjSZWocjJbYMlBWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845498"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845498"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:37 -0800
X-CSE-ConnectionGUID: ZA0ofxjjTwi3Mjk11ueLyQ==
X-CSE-MsgGUID: cm0CMDMJQtWp9xp7UlVZvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627803"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:36 -0800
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
Subject: [PATCH 14/23] perf/x86/intel/uncore: Bound die IDs against uncore_max_dies()
Date: Thu, 17 Dec 2026 19:58:30 -0700
Message-ID: <20261218025839.6536-15-zide.chen@intel.com>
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

In topology_gidnid_map() and snbep_pci2phy_map_init(), die IDs are
stored in pbus_to_dieid[] and subsequently used to index fixed-size
arrays such as pmu->boxes[die] and type->topology[die].

On systems with sparse or out-of-spec node IDs, hardware die IDs could
exceed uncore_max_dies(), leading to out-of-bounds array indexing.

Introduce uncore_die_is_valid() to check that die IDs are within
[0, uncore_max_dies() - 1], and treat any out-of-range IDs as offline
(-1) as a defensive safeguard.

Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore.h       | 5 +++++
 arch/x86/events/intel/uncore_snbep.c | 7 ++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore.h b/arch/x86/events/intel/uncore.h
index e8a864f6e607..8b0f11d516f6 100644
--- a/arch/x86/events/intel/uncore.h
+++ b/arch/x86/events/intel/uncore.h
@@ -262,6 +262,11 @@ static inline struct intel_uncore_pmu *dev_to_uncore_pmu(struct device *dev)
 extern int __uncore_max_dies;
 #define uncore_max_dies()	(__uncore_max_dies)
 
+static inline bool uncore_die_is_valid(int die)
+{
+	return die >= 0 && die < uncore_max_dies();
+}
+
 #define INTEL_UNCORE_EVENT_DESC(_name, _config)			\
 {								\
 	.attr	= __ATTR(_name, 0444, uncore_event_show, NULL),	\
diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 034a1f743e79..3115bb625aad 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -1403,6 +1403,8 @@ static int topology_gidnid_map(int nodeid, u32 gidnid)
 				die_id = i;
 			else
 				die_id = topology_phys_to_logical_pkg(i);
+			if (!uncore_die_is_valid(die_id))
+				die_id = -1;
 			break;
 		}
 	}
@@ -1461,7 +1463,10 @@ static int snbep_pci2phy_map_init(int devid, int nodeid_loc, int idmap_loc, bool
 				break;
 			}
 
-			map->pbus_to_dieid[bus] = die_id = uncore_device_to_die(ubox_dev);
+			die_id = uncore_device_to_die(ubox_dev);
+			if (!uncore_die_is_valid(die_id))
+				die_id = -1;
+			map->pbus_to_dieid[bus] = die_id;
 			raw_spin_unlock(&pci2phy_map_lock);
 		}
 	}
-- 
2.56.1

