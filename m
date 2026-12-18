Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563447;
	b=GGPmN+EHAftTAAmMB6o5B35urvIOAt2WZ8PpeoV8iQRUgfB2BhDSWOLARKjFKk6dncQU
	 uYXlW8K2zHry0BlwxVXx+n5TYCKf1ewNd09Q0yuqoFGqyq3x5hbWeavzT27NxJ++scDws
	 b37yjn5yqBOkLG9gxwnfj8ZG2+6YTBTNFIUPe/jycmAWhbS5LIQZlfCZZGNdlcboS19iL
	 LeAMXmhJgvP3peNRmqjcjJIsDg04qlCh+EzQwgP+tpATsJw5+MWC2AeoFE92gqxd35H0h
	 tltpJWrSWODO1hl9cCBGuY1jaWwaq4rVuLDJAkkZsNJcpisar55jXAXQD5iISNBV8Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563447;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cfQB6oYGSzQU64w5D+5RQqb9Yn4qKO00msYM5h1DCAA=;
	b=qUNvFhhJ2N6cwUk4ztBSCdmHCpqnvDCQkriBqxZ3WJj53XmG3n6WfiOxmCya7Wl33PJy
	 KBN1qbMvl1/+54mGWhz+J2agZgIIbLDOIPwBZM2emlfEIZrqhPg/NF7hMjTAQ0LkNZSWL
	 bfQtMr4V8mxng0bZJfN+mTroXkUYwJrXE/xeNbkxVr/WDPpqiDM+3j/CMdltw9L8pvxqW
	 3OUh6z94TsC/iwKJLvK+bEtMeLXWrQMweeol9Tkyv71V7OcgkSVVuVgbvW74VapRznktw
	 YlEfdaPzIR10fB+/dQn7NDDkowF+78zR1xMdbmRjm/QsU7cdV+sXbR1ryw0Lx0QZqhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DkZ8wHbb;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A3A60A2627;
	Fri, 18 Dec 2026 03:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A3A60A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DkZ8wHbb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563446; x=1829099446;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=cfQB6oYGSzQU64w5D+5RQqb9Yn4qKO00msYM5h1DCAA=;
  b=DkZ8wHbbHxK/kgOZyQzpPFJUTBCIZJ5ZWc/AWm9xihN40/voTmGNNHE3
   Gfpf2UVxQbDjitaiC1ef/MwhOD36DEj6hmFM2S6emjggsBzhQaed4I3SR
   60DkT6xUBThXw3bD3KWuRqMFXGT57J7CNLREZ3Fe9rIIvXalVdf5Xeqoi
   eTQmNQk82FgW23nhBd4gcb8T+LATTWMdLc5W0JJ973CrVMY04wfcv/cMo
   GVoQovvpXi9FBQcHN+tVwvr6VUxZGkNU/0++74WYuJTVFAREzwwbXbi2P
   ifUtBQ4KRhy3LT/kSDzXh7SVIYumqlpLHWdWSb8A/5KrLG7riV6INMP6J
   w==;
X-CSE-ConnectionGUID: DlPInfjvRV+SfEwNyVGikQ==
X-CSE-MsgGUID: Hz+PmGFZQJK8fcsns6iDpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845508"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845508"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:38 -0800
X-CSE-ConnectionGUID: FXj3UDNBR/ubbJquqLG8vA==
X-CSE-MsgGUID: i036ylzwTwuow7rffCTktw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627811"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:37 -0800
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
Subject: [PATCH 16/23] perf/x86/intel/uncore: Skip offline dies in topology discovery
Date: Thu, 17 Dec 2026 19:58:32 -0700
Message-ID: <20261218025839.6536-17-zide.chen@intel.com>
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

In sad_cfg_iio_topology() and discover_upi_topology(), encountering an
offline or unpopulated die (negative die ID) aborts the discovery loop
with -EPERM, preventing remaining online dies from being discovered.

Skip offline dies with continue instead of aborting the walk, and return
-EPERM if no valid topology entries were populated for any die. In
sad_cfg_iio_topology(),  check the die ID before reading SAD_CONTROL_CFG
so offline devices are skipped without unnecessary PCI config reads.

Fixes: c1777be3646b ("perf/x86/intel/uncore: Enable I/O stacks to IIO PMON mapping on SNR")
Fixes: 1692cf434ba1 ("perf/x86/intel/uncore: Fix NULL pointer dereference issue in upi_fill_topology()")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 3115bb625aad..2096c30ede23 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4623,15 +4623,18 @@ static int sad_cfg_iio_topology(struct intel_uncore_type *type, u8 *sad_pmon_map
 	struct pci_dev *dev = NULL;
 
 	while ((dev = pci_get_device(PCI_VENDOR_ID_INTEL, SNR_ICX_MESH2IIO_MMAP_DID, dev))) {
+		die = uncore_pcibus_to_dieid(dev->bus);
+		if (die < 0)
+			continue;
+
 		ret = pci_read_config_dword(dev, SNR_ICX_SAD_CONTROL_CFG, &sad_cfg);
 		if (ret) {
 			ret = pcibios_err_to_errno(ret);
 			break;
 		}
 
-		die = uncore_pcibus_to_dieid(dev->bus);
 		stack_id = SAD_CONTROL_STACK_ID(sad_cfg);
-		if (die < 0 || stack_id >= type->num_boxes) {
+		if (stack_id >= type->num_boxes) {
 			ret = -EPERM;
 			break;
 		}
@@ -5407,6 +5410,7 @@ static int discover_upi_topology(struct intel_uncore_type *type, int ubox_did, i
 	int idx, lgc_pkg, ret = -EPERM;
 	struct intel_uncore_topology *upi;
 	unsigned int devfn;
+	bool found = false;
 
 	/* GIDNIDMAP method supports machines which have less than 8 sockets. */
 	if (uncore_max_dies() > 8)
@@ -5420,10 +5424,8 @@ static int discover_upi_topology(struct intel_uncore_type *type, int ubox_did, i
 		}
 
 		lgc_pkg = topology_gidnid_map(nid, gid);
-		if (lgc_pkg < 0) {
-			ret = -EPERM;
-			goto err;
-		}
+		if (lgc_pkg < 0)
+			continue;
 		for (idx = 0; idx < type->num_boxes; idx++) {
 			upi = &type->topology[lgc_pkg][idx];
 			devfn = PCI_DEVFN(dev_link0 + idx, ICX_UPI_REGS_ADDR_FUNCTION);
@@ -5435,12 +5437,17 @@ static int discover_upi_topology(struct intel_uncore_type *type, int ubox_did, i
 				pci_dev_put(dev);
 				if (ret)
 					goto err;
+				found = true;
 			}
 		}
 	}
 err:
 	pci_dev_put(ubox);
-	return ret;
+
+	if (ret)
+		return ret;
+
+	return found ? 0 : -EPERM;
 }
 
 static int icx_upi_get_topology(struct intel_uncore_type *type)
-- 
2.56.1

