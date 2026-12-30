Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648389;
	b=sReLHWZuO8oVCu4e0bCa9mVlg6jkLrVYA3EgzzCPlJF6pk8qtova3iJ0JlBiAdwU8+/1
	 /PfqCfi+HbCjx1tJIAKfnrvn2Rcb1NsIBOLBzdUmVmPVlc0hwrM8wmR/zsUHJlNZ5NwRe
	 fQO6bhJZY+Zu3BhFVbdJOT1Nx39wXN/xhqU4HOm+UaYHO5wR+IfbQprWkDGEWIyZ+gXs2
	 Ohu6OUfOwGkNLAOyGyZb36LABQTGe/Ahv5KVSljV3XM6r3fX61XwtE7MO5VU0IoSrtLBB
	 S66W61lOFK7T3QLQm3uTFRzhkMvu26KpRpEE4YqbgLZCkkk9JgbswOH2yi1WvTLrSaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648389;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zpQeTqtVJC0IbqWL+E/yLAbkhYiT4idJOpOwAX2MhTc=;
	b=WoG4EsdU11syx5dDDHvPPF5ys9870GgMo0zhU6fNBtd7UjIMfNSfkC4yOrAPqNii//To
	 BHPb7Gc2x8Iuz+d/8Xl4jTM6PRjd/egBnjj13p/5LenX+yfKRQ+4TkXF08L27c9PbliSt
	 vG0fYqsU9YYaDGd7PnBjAcK5RZjQJL9hG9LRN9seJJTtyMsfb6rvW8G8oZZWAsJSbaRja
	 ZdkCMKEjnTJD3qdxdeXQQg70lY0nLSxZG6LlW1/t7wsBf2ZdfnsQTey06AQ95a1+mW/T3
	 PEQhpv4OjD3tdR1YRNIiRQ9oXQ9NVjFGoL5YXm+uCT1CjQVb0peAsoMABpHs21InaYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FQu892qv;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BBC60A381C;
	Wed, 30 Dec 2026 16:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19BBC60A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FQu892qv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648390; x=1830184390;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zpQeTqtVJC0IbqWL+E/yLAbkhYiT4idJOpOwAX2MhTc=;
  b=FQu892qvcpXdDa/dGEXltp6Sz+oluZ6Wen27iyRNKX0yCp9+ZJ1UoA56
   g8lc+nod89cugZIWA42eqxRaLp+CrcfRxxQuneHfCXsvRM9Czrvy+9riE
   ddsU/2oYdHoANCZ17vaLHIByE9uRiB6yWbRozwV4esOhVv3C9n/3dxt83
   ymP7jw3QX8vO2c1JPTt5EQvkwUDy8WzaSfD20GVy/u5Jn1zLu6hGx6a8m
   PY5gfqc2Nol6EUF95v84kAKXK+q7Ey9ANaOGeBCxSnHAefKishrfA3xh2
   wW28txQ+TxBLOBfHOAfgNveXD+6R2xWPR7BzM2MeQE16lb67J28FEiumo
   g==;
X-CSE-ConnectionGUID: iHI6TpYCTfa9CDTn2Wa31w==
X-CSE-MsgGUID: C9/9bHxMQW++Z1yX2WDXeA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492696"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492696"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:07 -0800
X-CSE-ConnectionGUID: /cYAl3D5SpaQS952qMymEA==
X-CSE-MsgGUID: McNgf0m5Q4CpCRGIX3WkcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690445"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:06 -0800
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
Subject: [PATCH v2 17/23] perf/x86/intel/uncore: Skip offline dies in topology discovery
Date: Wed, 30 Dec 2026 09:20:11 -0700
Message-ID: <20261230162017.511945-18-zide.chen@intel.com>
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

In sad_cfg_iio_topology() and discover_upi_topology(), encountering an
offline or unpopulated die (negative die ID) aborts the discovery loop
with -EPERM, preventing remaining online dies from being discovered.

Skip offline dies with continue instead of aborting the walk, and return
-EPERM if no valid topology entries were populated for any die. In
sad_cfg_iio_topology(), check the die ID before reading SAD_CONTROL_CFG
so offline devices are skipped without unnecessary PCI config reads.

Fixes: c1777be3646b ("perf/x86/intel/uncore: Enable I/O stacks to IIO PMON mapping on SNR")
Fixes: 1692cf434ba1 ("perf/x86/intel/uncore: Fix NULL pointer dereference issue in upi_fill_topology()")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Reordered after "perf/x86/intel/uncore: Hide unpopulated IIO topology
  attributes" (sashiko).
---
 arch/x86/events/intel/uncore_snbep.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 789364031618..37667b2c3642 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4633,15 +4633,18 @@ static int sad_cfg_iio_topology(struct intel_uncore_type *type, u8 *sad_pmon_map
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
@@ -5417,6 +5420,7 @@ static int discover_upi_topology(struct intel_uncore_type *type, int ubox_did, i
 	int idx, lgc_pkg, ret = -EPERM;
 	struct intel_uncore_topology *upi;
 	unsigned int devfn;
+	bool found = false;
 
 	/* GIDNIDMAP method supports machines which have less than 8 sockets. */
 	if (uncore_max_dies() > 8)
@@ -5430,10 +5434,9 @@ static int discover_upi_topology(struct intel_uncore_type *type, int ubox_did, i
 		}
 
 		lgc_pkg = topology_gidnid_map(nid, gid);
-		if (lgc_pkg < 0) {
-			ret = -EPERM;
-			goto err;
-		}
+		if (lgc_pkg < 0)
+			continue;
+
 		for (idx = 0; idx < type->num_boxes; idx++) {
 			upi = &type->topology[lgc_pkg][idx];
 			devfn = PCI_DEVFN(dev_link0 + idx, ICX_UPI_REGS_ADDR_FUNCTION);
@@ -5445,9 +5448,13 @@ static int discover_upi_topology(struct intel_uncore_type *type, int ubox_did, i
 				pci_dev_put(dev);
 				if (ret)
 					goto err;
+				found = true;
 			}
 		}
 	}
+
+	if (!ret && !found)
+		ret = -EPERM;
 err:
 	pci_dev_put(ubox);
 	return ret;
-- 
2.56.1

