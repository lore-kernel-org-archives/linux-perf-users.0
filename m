Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648389;
	b=VKz8kzfF4nWOv6KxuKUDUpOcmrfhMxrwb/0xS559u9MFV3q+Pw5hEhL2kQXfv2+omsV3
	 9SG3BVhS56CvYOIAQsntniCv2lVP3KqMk9fFQg1pJJ6MLNvLm8jJ03R3MuQ0EyXXCHZ+f
	 FcDS4sIs9oZKmK8iKofBME74kHowHCgwjDz1g8yYKq45SrINNbUOiP+vXzNpepBilyXt1
	 rZViWnpysT2Z7ifPQLM4QoTqSW56zM0wXpFcvkhf3eLCyZi5pusN8S+bTXMqaZik4vIFY
	 SJ6B8t2C5TDNr53fHLmJjdDsCpkRwskFREsMo3MBKUpUSylS67eHIL+I/cxLdaETQjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648389;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0tWWFZD8r2Mp8PWQWcR+6dAyUIXh1vDuOJp4MrQvAyQ=;
	b=Cayo/GIwwyJ+lpGgJ0bFKG55FrVWSF59X/RSEbnjgELOuSML+Xrrk/JJ2IsoCK34/smM
	 Mng+0wghDwVnwq6/CR5dWckM7VI4SQuFPVRxolWWklZv2y0pwJul0GlaKyUfazk833s2g
	 /49iN8hphd+UuowP9+jFUGqPa8kPF3PVxafAlwIRzaxnaLcd8AQbjpZH5cJOK6DREDdNg
	 nne7adC6w1DVuAiBJZGAYBHzKZG1lxTcPWadj+WZWaulx+B8CHBiu7cG24LO3sj91CtcG
	 aj3cybKqtuAqx+S8Q0Uoi8BCEWHZp1TNBZPV0t1FMd+DrZvwKQf/4TPaitX4RooeWTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OVp0Cey+;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F90760A263C;
	Wed, 30 Dec 2026 16:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F90760A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OVp0Cey+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648388; x=1830184388;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0tWWFZD8r2Mp8PWQWcR+6dAyUIXh1vDuOJp4MrQvAyQ=;
  b=OVp0Cey+4z8tvCTeHOUIh6I3xTBTrxZbNID8C91Ffq38UITSPU0ajqa2
   OCVZTJZWqT8AjVZ3rVyaYwtifU+PnuYgLr5IGUihkELeMC5CRL+32KNqf
   tCS5YycIIKBrCLx5Djmb4ZOWHaPdO6osB8tVLitx9lVCNuAofjC4UeUMQ
   VYp0QEKjqbSKtcVK/dx4hIcEKbYf1LyIOArVTiJjvTFtafOfkD4kIUbT9
   Q9yrIkKHWzb0YJeogyGOqawks+r7UenxNUEG9nhHEa+e+6Gnwjhbhp8Xe
   gpcmMV1P2N9hBIdzVwYpCppZw8lNtaKUGMZZmCLDxiUbXyMNkYyo+3N/R
   w==;
X-CSE-ConnectionGUID: aVfrWdb6Q0yRbgIgXD+02g==
X-CSE-MsgGUID: n8vcOZvdQ16bp58iC3oVug==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492687"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492687"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:06 -0800
X-CSE-ConnectionGUID: yEBZmMdzR0ufmz8+AEoQlw==
X-CSE-MsgGUID: mUjJqhs0SbCcJCHcJp3b8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690433"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:05 -0800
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
Subject: [PATCH v2 14/23] perf/x86/intel/uncore: Bound die IDs against uncore_max_dies()
Date: Wed, 30 Dec 2026 09:20:08 -0700
Message-ID: <20261230162017.511945-15-zide.chen@intel.com>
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

In topology_gidnid_map() and snbep_pci2phy_map_init(), die IDs are
stored in pbus_to_dieid[] and subsequently used to index arrays with
uncore_max_dies() entries, such as pmu->boxes[die] and
type->topology[die].

On systems with sparse or out-of-spec node IDs, hardware die IDs could
exceed uncore_max_dies(), leading to out-of-bounds array indexing.

Introduce uncore_die_is_valid() to check that die IDs are within
[0, uncore_max_dies() - 1], and treat any out-of-range IDs as offline
(-1) as a defensive safeguard.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore.c       |  2 +-
 arch/x86/events/intel/uncore.h       |  5 +++++
 arch/x86/events/intel/uncore_snbep.c | 13 ++++++++-----
 3 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
index 13e59695b7ab..8dec1f56933a 100644
--- a/arch/x86/events/intel/uncore.c
+++ b/arch/x86/events/intel/uncore.c
@@ -143,7 +143,7 @@ struct pci2phy_map *__find_pci2phy_map(int segment)
 
 	/*
 	 * -ENODEV is the unassigned sentinel; -1 indicates an offline or
-	 * invalid die.
+	 * out-of-range die.
 	 */
 	for (i = 0; i < 256; i++)
 		map->pbus_to_dieid[i] = -ENODEV;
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
index 11c9f58cd8da..627c500673ea 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -1405,10 +1405,10 @@ static int topology_gidnid_map(int nodeid, u32 gidnid)
 				die_id = topology_phys_to_logical_pkg(i);
 
 			/*
-			 * -1 represents an offline die, distinct from the
-			 * unassigned sentinel -ENODEV.
+			 * -1 represents an offline or out-of-range die,
+			 * distinct from the unassigned sentinel -ENODEV.
 			 */
-			if (die_id < 0)
+			if (!uncore_die_is_valid(die_id))
 				die_id = -1;
 			break;
 		}
@@ -1468,7 +1468,10 @@ static int snbep_pci2phy_map_init(int devid, int nodeid_loc, int idmap_loc, bool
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
@@ -1479,7 +1482,7 @@ static int snbep_pci2phy_map_init(int devid, int nodeid_loc, int idmap_loc, bool
 		 * that has UBOX device and use its mapping.
 		 *
 		 * Note that -ENODEV is the unassigned sentinel and -1 refers
-		 * to an offline die.
+		 * to an offline or out-of-range die.
 		 */
 		raw_spin_lock(&pci2phy_map_lock);
 		list_for_each_entry(map, &pci2phy_map_head, list) {
-- 
2.56.1

