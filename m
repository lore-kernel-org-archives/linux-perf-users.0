Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648386;
	b=wwYV+1Jgmj3zNxEGEOVqBumSsjWRbhDJmRmBmYI8VtuBHNSDZC2yoYA6WJPHyr/dgkeo
	 CatLsDohdobStXHkrVoL9+8MfMEdmDv6+plG4/tjDd8276QIuyHUJJjy0t8gKzTTp+3Xz
	 1pkmSkRVQ93D+ToL1W3n86TiJPjmutVjsNrfOS/8O/f6czXvfbMYfCp8AbetWHTRLLwLp
	 HxLH+MvSIlw3xqCjFklMPvpu15qUdspC1TIyqnMPOYChyaWP/i+NYmFL4LEK1W+Q9dzAs
	 j0Z88BMaeH2Zd5Lra+uq9atI+/F27vQ9oKP2GdOvjjqCC2v3mI6OmfVuabK1m7G0+zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648386;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S3wSWorisPmieqWwhgfzOCcGBB741eSlEHkusP5av8Y=;
	b=o1i2eurHSzeVKrr2cZ9AjfcqoOh3buXhp6/xRdQnrhgIFb/BIfywVJa77NwqVqnwxjJu
	 IFq36eqHmb3/O1WVSm4ULhAqzcmFo23CXqGAqBWRXsvjDINzStwX25b30PN0Dc4PD5eWP
	 JJeImWjcmLOEKwAXJtUnYXsQE/nbIqudvN3ez9OmHE0Ihm5+Hh1id43P4OH8YX/9UK1SB
	 sxh6hAsrofWPACgHcLNmcoZW2VC3KwJ+1ZhSrsByQqdV2X2vJVEA2e1zBIvNsHbaWkpCX
	 hTc6k7AJurN6WqFtJ8YiT40hgWZpO15wbtRMTOnWOjcQc7ULRde4NT+IybY0VuobWKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NQjgJnId;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1268560A261D;
	Wed, 30 Dec 2026 16:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1268560A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NQjgJnId
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648386; x=1830184386;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=S3wSWorisPmieqWwhgfzOCcGBB741eSlEHkusP5av8Y=;
  b=NQjgJnId8a2ZOcmbqBbCAJqnyQkad8aBlgrgITG5tEETWJUduJUuEaBG
   O3SqK0Pg+jIYpbzH7YNIWFx4Aw/itO/MZB8Uv+TVg5HDyGNV565Okdk65
   xBbzClClfvOxEKaK2OYAgvJRUD0blpvmMN2i3w7GNxcqhcd2cvnDSHlbn
   6cnXyEyGNNvnONcBWYMM9yLapLwtwjtEK5HJSuMjBY28mDzrGi0W2vMQ4
   mMp1WO2GQUir89jpV75e3huWCwP2YS4YKRgd1YQdBZ7bSeM5zq6sYCpQp
   qog50xAjVxbtryRMrQhZZFyxikWbEGGVKCb4b1hQdy9V4QSD1z5DITE9S
   Q==;
X-CSE-ConnectionGUID: CGqULuGZR3+LHsXZ+rv5OQ==
X-CSE-MsgGUID: efqczs/nT4KhYrHbyholag==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492685"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492685"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:06 -0800
X-CSE-ConnectionGUID: vJaZwOUITLGkpAEBL0PMUQ==
X-CSE-MsgGUID: Dk+trAG6TO+Vuaqjx+op+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690430"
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
Subject: [PATCH v2 13/23] perf/x86/intel/uncore: Fix pci2phy_map for offline dies
Date: Wed, 30 Dec 2026 09:20:07 -0700
Message-ID: <20261230162017.511945-14-zide.chen@intel.com>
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

In __find_pci2phy_map(), pbus_to_dieid[] initializes all buses to -1 as
an unassigned sentinel.

On systems with offline dies, uncore_device_to_die() returns -1.
Storing -1 for an offline die collides with the unassigned sentinel,
causing the subsequent bus propagation loop to treat the offline bus as
unvisited and overwrite it with a preceding online die ID.

Use -ENODEV as the unassigned sentinel and update the propagation loop
condition to check '!= -ENODEV'.

In topology_gidnid_map(), negative die IDs were previously mapped to
-ENODEV to avoid colliding with the old -1 sentinel. Now that -ENODEV
is the sentinel, change them to -1 so offline dies are consistently
treated as visited anchors across both paths.

Fixes: ba9506be4e40 ("perf/x86/intel/uncore: Store the logical die id instead of the physical die id.")
Fixes: a16d1ec4dd0c ("perf/x86/intel/uncore: Fix die ID init and look up bugs")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
v2:
- In topology_gidnid_map(), change negative die IDs from -ENODEV to -1
  instead of dropping the check, preventing offline dies from colliding
  with the new -ENODEV unassigned sentinel. (Sashiko)
- Update second Fixes tag to cite a16d1ec4dd0c instead of 9a7832ce3d92.
  (Sashiko)
- Add comment explaining that -1 indicates an offline or invalid die.
---
 arch/x86/events/intel/uncore.c       |  7 ++++++-
 arch/x86/events/intel/uncore_snbep.c | 14 +++++++++++---
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
index b35a779e9b17..13e59695b7ab 100644
--- a/arch/x86/events/intel/uncore.c
+++ b/arch/x86/events/intel/uncore.c
@@ -140,8 +140,13 @@ struct pci2phy_map *__find_pci2phy_map(int segment)
 	map = alloc;
 	alloc = NULL;
 	map->segment = segment;
+
+	/*
+	 * -ENODEV is the unassigned sentinel; -1 indicates an offline or
+	 * invalid die.
+	 */
 	for (i = 0; i < 256; i++)
-		map->pbus_to_dieid[i] = -1;
+		map->pbus_to_dieid[i] = -ENODEV;
 	list_add_tail(&map->list, &pci2phy_map_head);
 
 end:
diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index fa043b3a441d..11c9f58cd8da 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -1403,8 +1403,13 @@ static int topology_gidnid_map(int nodeid, u32 gidnid)
 				die_id = i;
 			else
 				die_id = topology_phys_to_logical_pkg(i);
+
+			/*
+			 * -1 represents an offline die, distinct from the
+			 * unassigned sentinel -ENODEV.
+			 */
 			if (die_id < 0)
-				die_id = -ENODEV;
+				die_id = -1;
 			break;
 		}
 	}
@@ -1472,20 +1477,23 @@ static int snbep_pci2phy_map_init(int devid, int nodeid_loc, int idmap_loc, bool
 		/*
 		 * For PCI bus with no UBOX device, find the next bus
 		 * that has UBOX device and use its mapping.
+		 *
+		 * Note that -ENODEV is the unassigned sentinel and -1 refers
+		 * to an offline die.
 		 */
 		raw_spin_lock(&pci2phy_map_lock);
 		list_for_each_entry(map, &pci2phy_map_head, list) {
 			i = -1;
 			if (reverse) {
 				for (bus = 255; bus >= 0; bus--) {
-					if (map->pbus_to_dieid[bus] != -1)
+					if (map->pbus_to_dieid[bus] != -ENODEV)
 						i = map->pbus_to_dieid[bus];
 					else
 						map->pbus_to_dieid[bus] = i;
 				}
 			} else {
 				for (bus = 0; bus <= 255; bus++) {
-					if (map->pbus_to_dieid[bus] != -1)
+					if (map->pbus_to_dieid[bus] != -ENODEV)
 						i = map->pbus_to_dieid[bus];
 					else
 						map->pbus_to_dieid[bus] = i;
-- 
2.56.1

