Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687701;
	b=1iPUIc+vqo8wmBGHSc77ibGji8qFiGEVNmKvp2svvAPHIHG9DDL/eyqOkXHoUeb8LHbP
	 UrPFSm5m8+TBR3L4jL5VxiuHToVct3VPmagYsMiguK/bL2GGKiUxqsaM/57SLaVuFD8SO
	 MC4aVkyRY6rRX7aZ9aiTKqdMgtAsWYizIC3HkUXCd0tmJO6Josp58wiK9wjZNMkeGbYNH
	 2Xt2r8KQmfGYyQiXW6Ttc7u/VjUrV0WSjiy1btNxPnWoe06p3nKeNXg/useY/+GAfEaI4
	 /ftlbqe4kYVEQI+FlHfedXLVQDoIWDxA69yYMrayPAvKrFNFL9IN1zni78URTyjGc1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687701;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m6tVuvpxeHB9qVASSlFWYgqwA4zy8iuSqew+d8niskA=;
	b=IYt8z9xhbmmhRqysan51ueNzS6XPplWdkEHT6j7co1h0psEwCjibPAiv65ds/SFKqooB
	 7od0sq8iiVMGBSIHsTi7MfWreREFzWIuqo/+VRLGvpWPuZVVr/ZPZ8UXP5R9/cz+Q4hW4
	 nmP4NDxauya+pW3RrgLE1zRLN9Z5uSWEeoaQ7hG4gLTlO0UjzioHqt/AfZs83l7J9Furk
	 Bz3IV4oBYw2JthxNZ3gViUF64/01L3DCqJiGPBchEl8A+8lXurpjiuSxp91JZBRTyFOYU
	 shpAgfVrOCRJIQZzdmEIIgMHK2888bjghE9N1QaLsrLVFzSMtTn+LkFr2AN25PCxiXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KcoAO+5+;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C550606A698;
	Thu, 31 Dec 2026 03:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C550606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KcoAO+5+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798687701; x=1830223701;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=m6tVuvpxeHB9qVASSlFWYgqwA4zy8iuSqew+d8niskA=;
  b=KcoAO+5+qSmnW9wZrdQ0pisLtAuVcAsCZv6Jt7nd5BVOLGpnMfuo72ej
   YFxQqYDi7oSFjsVCLcrcaELr5yRxdXxayEId+XG0ms4Rf5XnTu5LHVT3v
   +HC0nb6BFPgI6FTfYQ+CtSRuTSDXBbRqZVA+WRy3jLf5Gkn3owzHW1dGY
   5hSh2C6ZENjuCK6TkDCaIBrt9Vw+7xTyxvmUaAHOLBxtl7rWIKPtIwCYr
   QAkpRUDd03E6NYI0/wjlhHnhwFNe0ZHRHHywWnm0Kzqb8MTUdU+nDl6VZ
   hjdUDF4rFjrKu0v7v2Xb+LNQXSibl50Q+hkTo1hurjIqfqTy+2h7Cr8N2
   g==;
X-CSE-ConnectionGUID: jMAEV5d6SzqpPO71u4nydg==
X-CSE-MsgGUID: t2K8co11S5iqQ9J75uFFfw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522514"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522514"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:20 -0800
X-CSE-ConnectionGUID: qIS7Ie7+QtGMxDibPPRM/A==
X-CSE-MsgGUID: Trayytb+R6a8TcPNFDSoOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21153145"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:19 -0800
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
Subject: [PATCH 5/7] perf/x86/intel/uncore: Factor out uncore_read_mmio_bar()
Date: Wed, 30 Dec 2026 20:16:31 -0700
Message-ID: <20261231031634.538052-6-zide.chen@intel.com>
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

snb_uncore_imc_init_box() and uncore_get_box_mmio_addr() share an
almost identical sequence of reading and validating the client MMIO BAR.
The only difference is that the former page-aligns the base, while the
latter only clears the enable bit (bit 0).

Factor this shared sequence out into a helper, uncore_read_mmio_bar(),
that aligns the base down to a page boundary. In the Intel
specifications for both MCHBAR (offset 0x48) and SAFBAR (offset 0x68),
bits 11:1 are by definition read-only zeros. Clearing them via
PAGE_ALIGN_DOWN() therefore produces the exact same physical address,
resulting in no functional change.

Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snb.c | 64 +++++++++++++++---------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
index 39e3658b03d5..3853a8f7a878 100644
--- a/arch/x86/events/intel/uncore_snb.c
+++ b/arch/x86/events/intel/uncore_snb.c
@@ -883,28 +883,40 @@ static const struct attribute_group snb_uncore_imc_format_group = {
 	.attrs = snb_uncore_imc_formats_attr,
 };
 
+static int uncore_read_mmio_bar(struct pci_dev *pdev, int bar_offset,
+				const char *name, resource_size_t *base)
+{
+	resource_size_t addr;
+	u32 bar;
+
+	pci_read_config_dword(pdev, bar_offset, &bar);
+	if (!(bar & BIT(0))) {
+		pr_warn("perf uncore: BAR 0x%x is disabled. Failed to map %s counters.\n",
+			bar_offset, name);
+		return -ENODEV;
+	}
+
+	addr = bar;
+
+#ifdef CONFIG_PHYS_ADDR_T_64BIT
+	pci_read_config_dword(pdev, bar_offset + 4, &bar);
+	addr |= ((resource_size_t)bar << 32);
+#endif
+
+	*base = PAGE_ALIGN_DOWN(addr);
+	return 0;
+}
+
 static int snb_uncore_imc_init_box(struct intel_uncore_box *box)
 {
 	struct intel_uncore_type *type = box->pmu->type;
-	struct pci_dev *pdev = box->pci_dev;
-	int where = SNB_UNCORE_PCI_IMC_BAR_OFFSET;
 	resource_size_t addr;
-	u32 pci_dword;
+	int ret;
 
-	pci_read_config_dword(pdev, where, &pci_dword);
-	if (!(pci_dword & BIT(0))) {
-		pr_warn("perf uncore: BAR 0x%x is disabled. Failed to map %s counters.\n",
-			where, type->name);
-		return -ENODEV;
-	}
-	addr = pci_dword;
-
-#ifdef CONFIG_PHYS_ADDR_T_64BIT
-	pci_read_config_dword(pdev, where + 4, &pci_dword);
-	addr |= ((resource_size_t)pci_dword << 32);
-#endif
-
-	addr = PAGE_ALIGN_DOWN(addr);
+	ret = uncore_read_mmio_bar(box->pci_dev, SNB_UNCORE_PCI_IMC_BAR_OFFSET,
+				   type->name, &addr);
+	if (ret)
+		return ret;
 
 	box->io_addr = ioremap(addr, type->mmio_map_size);
 	if (!box->io_addr) {
@@ -1558,28 +1570,16 @@ uncore_get_box_mmio_addr(struct intel_uncore_box *box,
 	struct intel_uncore_pmu *pmu = box->pmu;
 	struct intel_uncore_type *type = pmu->type;
 	resource_size_t addr;
-	int ret = 0;
-	u32 bar;
+	int ret;
 
 	if (!pdev) {
 		pr_warn("perf uncore: Cannot find matched IMC device.\n");
 		return -ENODEV;
 	}
 
-	pci_read_config_dword(pdev, bar_offset, &bar);
-	if (!(bar & BIT(0))) {
-		pr_warn("perf uncore: BAR 0x%x is disabled. Failed to map %s counters.\n",
-			bar_offset, type->name);
-		ret = -ENODEV;
+	ret = uncore_read_mmio_bar(pdev, bar_offset, type->name, &addr);
+	if (ret)
 		goto out;
-	}
-	bar &= ~BIT(0);
-	addr = bar;
-
-#ifdef CONFIG_PHYS_ADDR_T_64BIT
-	pci_read_config_dword(pdev, bar_offset + 4, &bar);
-	addr |= ((resource_size_t)bar << 32);
-#endif
 
 	addr += base_offset + (s64)step * pmu->pmu_idx;
 	box->io_addr = ioremap(addr, type->mmio_map_size);
-- 
2.56.1

