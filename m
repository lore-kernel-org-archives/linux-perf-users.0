Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687701;
	b=XO+iVnwUxRqYGunpMwjZJ1JyWJC/0UvucbeuzZeDVBbDj5eu9RDDiwAOt4l6drvrTO5Y
	 JWATGY3ucr+eO5zF0DFkyC/05DAGQ3I4tu7UPMz2SZvwm/FDr+YMwTb3k6mH9eHn3OCX2
	 Zuk3sXDLuScxlCYDBoyvQJO1wpPnxc+OCVVAJRo6boIp8O3+1Iyz4wAfw47MvZdM0vpVi
	 vZpWAGepYQp/K6lOSTfzZ91c0TbVmsCLWMAautoojElqJR/+OxmtIHoGQJ4KLamHNNTLC
	 4zEfRdsNgDgE0Ss62lVZrhr5d9wO3HHbf/SU1PLR7GwOa0kO08utTDuvMGTt7e6qwXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687701;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/18P7M348JAZJzFYFMhSAtAg+0jA18cV2Ahxtd6dEkU=;
	b=uYw31vuXjdO/yKw4bKWVcC/T7tKmFiyAc//XCLnSpJ8+j1G3iKHp7g2FAejAF+1GzPHd
	 3N1pSket3Ua2ytybGgf0M5yTSr3gVhrdfRrLRVTdozSOK0JVuLrIscfTk7a2P4/220V1j
	 G3WWKIrWwRej4sSkzAHKlTcSOJDd4uCqPaxEvD/iaw4aThlwKJfHD+s8s3eSt6whQiHDM
	 4e8AaRrcL+RIMWB2/HTtVTFBwlkv7chTjk17vPKCuff43f+20kpWgcH8v/hmNV+fB2k1U
	 kEnQepgxt03PbkTqpzhKItGrkDY6VLPnDXlwG5k6w/CeHHAXiUg4EODpmx2BoZUtbkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mQX+1G7F;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B00606A6A0;
	Thu, 31 Dec 2026 03:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B00606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mQX+1G7F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798687701; x=1830223701;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/18P7M348JAZJzFYFMhSAtAg+0jA18cV2Ahxtd6dEkU=;
  b=mQX+1G7FZex4jXGivrreQhVD5nlBqH5Kl5gVXhgxsutVAsmzhbgDF3hZ
   6WpVjrYmRYb1GdgVnctHYUk4KiEF3nEcA7mp3tOnKK8g0wEyDJL15B8xk
   xaquEvlH2P+YAS3eUY2jMsEQObGZqS+ErD86IrgqNzhUHOIVrsQoHQvGg
   lUkA13D6OtE5iPOoaZ2dbGe4jt/GmgmnFrbELH7nVGeXQRuJ1sBYahop0
   G3I2qlR1XfompK9ot+Yy+sVFSjcxuHqUKN0EaSbjhFeSdh493ZHKiGe9E
   nWqiXEIRZ9rDuMwsN+ZPqovxoyRa/DZxUEKBgB+mmUuLze5ZuWTrF+vl3
   A==;
X-CSE-ConnectionGUID: B7sIqpKFQnScPfELwuP6Mg==
X-CSE-MsgGUID: M0cMnCqVR2eSJcirWxTmXw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522519"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522519"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:21 -0800
X-CSE-ConnectionGUID: j+PoRocpS4CvK4r9X+uQ8w==
X-CSE-MsgGUID: ri8mq8X/TEWyNbVXBB0Jdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21153152"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:20 -0800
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
Subject: [PATCH 6/7] perf/x86/intel/uncore: Reject invalid client MMIO base
Date: Wed, 30 Dec 2026 20:16:32 -0700
Message-ID: <20261231031634.538052-7-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231031634.538052-1-zide.chen@intel.com>
References: <20261231031634.538052-1-zide.chen@intel.com>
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

Client MCHBAR and SAFBAR are vendor-specific host bridge registers
(offsets 0x48/0x68) rather than standard PCIe BARs. Because they
bypass PCI resource management, the driver reads the raw registers
directly and must validate the base address before mapping it.

On x86, ioremap() does not fail for the reserved memory below 1 MiB, so
a bogus low base would silently map unrelated memory. Reject bases below
1 MiB.

Also fail if either PCI config read returns an error value (all 1s).

Fixes: b9e1ab6d4c05 ("perf/x86/uncore: add SNB/IVB/HSW client uncore memory controller support")
Fixes: fdb64822443e ("perf/x86: Add Intel Tiger Lake uncore support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snb.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
index 3853a8f7a878..195417e76d4e 100644
--- a/arch/x86/events/intel/uncore_snb.c
+++ b/arch/x86/events/intel/uncore_snb.c
@@ -890,6 +890,9 @@ static int uncore_read_mmio_bar(struct pci_dev *pdev, int bar_offset,
 	u32 bar;
 
 	pci_read_config_dword(pdev, bar_offset, &bar);
+	if (PCI_POSSIBLE_ERROR(bar))
+		return -ENODEV;
+
 	if (!(bar & BIT(0))) {
 		pr_warn("perf uncore: BAR 0x%x is disabled. Failed to map %s counters.\n",
 			bar_offset, name);
@@ -900,10 +903,19 @@ static int uncore_read_mmio_bar(struct pci_dev *pdev, int bar_offset,
 
 #ifdef CONFIG_PHYS_ADDR_T_64BIT
 	pci_read_config_dword(pdev, bar_offset + 4, &bar);
+	if (PCI_POSSIBLE_ERROR(bar))
+		return -ENODEV;
+
 	addr |= ((resource_size_t)bar << 32);
 #endif
 
-	*base = PAGE_ALIGN_DOWN(addr);
+	addr = PAGE_ALIGN_DOWN(addr);
+
+	/* ioremap() does not reject the reserved memory below 1 MiB */
+	if (addr < SZ_1M)
+		return -ENODEV;
+
+	*base = addr;
 	return 0;
 }
 
-- 
2.56.1

