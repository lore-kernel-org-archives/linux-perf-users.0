Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563445;
	b=cSxu7s7RHijed6toUPxfCKTXHu3AqlSFC86Wa4ZAIUJUbwPGOy/x2/PVghzVumH5eXNB
	 C1/6h7fFS9ruIwcwoRFggsE96krNGD6AMog8zvhnpUvskQwoVb78VgIdX8RfP5hc9MM0r
	 lC7GgubS+hgAgbzT1FHr54lz0y8OcQ9CxdbFdX3TfO1esGdAwxkeS0kLw8J9yR1rrSKeG
	 ta4kvmW6mA15r5W/3AoOmZRFijtUXTIeKgG0vAP0D5Hba/kMdKsE74KHVax21XgbHxn7f
	 yJmL68ZDg7+qHxyKKvm1GNjJK8E6A6aAF8tAsYx0JuetFKFxiEDcXFaBFGeSyeeTYOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563445;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8sCLbj2/c2iERIc4pr/QUuv4tAvcVbIsFiVpcVkL3D0=;
	b=BHL5MsqaR1g3NXvyucOcvPiW6AyGmpovNkCZR+N1uj9zjK2y1qlof+17YzWuWh80AK/w
	 SHvHMO7iVqwXhrP/VSstZT2Vj8VqTb5+8iaVzHEYqvkqAfY4QdEqaXnHevToTa5DSRcTx
	 QI40mJoG7OG3hxQ+6HtH5B7fwqh3NHzXMyJyqMW3P+XOJz3QiOMyB2Zi87VSNCYKA7ut3
	 tshO5+SmYfUZMP7x9e/3YFMT7LgchMBeIAJOHJWeGDwsATqbrhUyFoE8CqnHcC615/a83
	 9JFhSVozoEOC+O1ofplX+dhujgaydfr6vxUHGyjQBP8TIBl0wfISM6J/qPzb9O7Eyhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="PsBPOW/u";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEFC60A2613;
	Fri, 18 Dec 2026 03:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEFC60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PsBPOW/u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563445; x=1829099445;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8sCLbj2/c2iERIc4pr/QUuv4tAvcVbIsFiVpcVkL3D0=;
  b=PsBPOW/u5C0h7+Zl5ROCEHQbEMI21RnLei5/ya4SJ3o+B+qRsUiaFciq
   eb7KmINcTwnP9xbnRE0QHhjChq0iZSPAzd6IUzim9OGccVyac5Pqwlovs
   9OAoY0yOHN/y7ch2QiBtdJkCn6IaeWD9RZxb/UEklM1b7tQdmAuGrY8TY
   SMutQSfn5aEYRESTgjThw5OU4Sx+aJxbK5QbRUE9BFor1mYEDBtHgbXVq
   uMaxd1+2NPQvnbBcufboJNUULmxHpB8Sxltk4fBfkuVXoe3XZMEvMpAZi
   1hkXQ44dF62Nh8j5TUIWeL71/mgY9EwjgL4wUqRrSQ5beY1v82NWKhO0V
   w==;
X-CSE-ConnectionGUID: y99WqQPiTYCnlkzmbgWg5g==
X-CSE-MsgGUID: gQO4bJQ+TPSL3NZyhNicyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845493"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845493"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:37 -0800
X-CSE-ConnectionGUID: YnWo2V2xQe+xfnKxmod4YQ==
X-CSE-MsgGUID: zfiilLyxRf623RRL97GOnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627799"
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
Subject: [PATCH 13/23] perf/x86/intel/uncore: Fix pci2phy_map for offline dies
Date: Thu, 17 Dec 2026 19:58:29 -0700
Message-ID: <20261218025839.6536-14-zide.chen@intel.com>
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

In __find_pci2phy_map(), pbus_to_dieid[] initializes all buses to -1 as
an unassigned sentinel.

On systems with offline dies, uncore_device_to_die() returns -1.
Storing -1 for an offline die collides with the unassigned sentinel,
causing the subsequent bus propagation loop to treat the offline bus as
unvisited and overwrite it with a preceding online die ID.

Use -ENODEV as the unassigned sentinel, drop the legacy -ENODEV override
in topology_gidnid_map(), and update the propagation loop condition to
check '!= -ENODEV'. This ensures offline dies (-1) are treated as visited
anchors across both paths.

Fixes: ba9506be4e40 ("perf/x86/intel/uncore: Store the logical die id instead of the physical die id.")
Fixes: 9a7832ce3d92 ("perf/x86/intel/uncore: With > 8 nodes, get pci bus die id from NUMA info")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore.c       | 7 ++++++-
 arch/x86/events/intel/uncore_snbep.c | 9 +++++----
 2 files changed, 11 insertions(+), 5 deletions(-)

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
index db574e1304a3..034a1f743e79 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -1403,8 +1403,6 @@ static int topology_gidnid_map(int nodeid, u32 gidnid)
 				die_id = i;
 			else
 				die_id = topology_phys_to_logical_pkg(i);
-			if (die_id < 0)
-				die_id = -ENODEV;
 			break;
 		}
 	}
@@ -1472,20 +1470,23 @@ static int snbep_pci2phy_map_init(int devid, int nodeid_loc, int idmap_loc, bool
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

