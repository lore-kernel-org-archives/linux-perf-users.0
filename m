Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687702;
	b=L7ucoN/1K7O0oGyyydl/5r1RBLveJzVudTwd3u1QPsVPfP0YFB857f1UXyaNeuf4feZB
	 C8fFPa19eSdqnJEgGwbzlAXptDi9UxvbgQ+Qa1dYu+hIyvcLAp1jL1ZdyBCbWyyAFd/+6
	 l9GdS2GJHU45NMcv8/LEEGA6XgGZUQPFEixpPpb99TDHpCyEs1SnVsz3yar/iHqyfXIgw
	 OIQtmgmsKIQtNtO5C4QTJX236sr7l1SV4JepN83wAY/99oTs4QE2TOq9fR22AYTbsPdEi
	 TCBXPKC7oOP16XyH67HU1l8Wcx/iiNZW7qw4oUmY5SzeR7ecDcT12i6urWITgBL2oCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687702;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D1XxjVV43TIGdknDyWeScNcb6gp07YzzsK48RUd/WJ8=;
	b=daQKTr0EdEw9p7dAIwnMhWF88QAcbTkp/y8qx6/SpBRko9Hy/MpeXWzqo1KwxLLg74M4
	 4VjEzDYag85t4SRsIdcGQZbF/F5V29OcpNpNX2cyVdmdFIbfdbGNUIXSih8o14jlMhp7x
	 fQqXaOjS72k0eIyJnUAxe/VLhI9kesGqKROuS49wNxk7HzVq1UgtMCEjCFnO5lyYNM0Lr
	 206jo30XQWVB+OguTPudXoLQjMlzLUirG0wzVV+KiGy8hquJWFauKCwN4gJRAsU8sVTQv
	 kmVovUtjwXHrFRiT2gxfdPpvtfy36WRmO3r4DYMfpTaD7TCMcUj7c0rNBJBU0+FvVCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Le/T2C5s";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACC0606A6AE;
	Thu, 31 Dec 2026 03:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACC0606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Le/T2C5s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798687702; x=1830223702;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=D1XxjVV43TIGdknDyWeScNcb6gp07YzzsK48RUd/WJ8=;
  b=Le/T2C5saa6lRim5djLF/q0ViO3sv5uhCWKIgYtvypYWXK2fjWYmAa3y
   x52mu2AbC8nZtCHcEw/vB/wuXg4yUf4neWFUBxKujQKTHHhw02qmQOin5
   81bH6vothHNeEiL+xrfzm7R5NdLOqkyjcxNdjZ/lbf7Zedi9PX9+X0Et2
   E4oXRDMaDgYj0PRREp0/wpwivnr5jKmuMcGGsZn04xgP22nuTYKhRY1fv
   ts+lzv1uvFlLsdC1k0PBmP3daxNj9ef8q+cX+Z3Uy4V3//d9JcnVizUOy
   XBwV1S116dmq8mLrVVgS155Zw7tcSSZNPh5Ycznbn7C7ngoZzbXq/DH8m
   g==;
X-CSE-ConnectionGUID: 7Vnlvs6CR8WUAaEFH/PMZg==
X-CSE-MsgGUID: riRpDCe4RDCTi5Wcktz0Rw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522524"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522524"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:21 -0800
X-CSE-ConnectionGUID: Bu57LI+yR7+YkBtMUJIT/Q==
X-CSE-MsgGUID: 8ZZCkKNkQZyHx32dM15FJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21153155"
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
Subject: [PATCH 7/7] perf/x86/intel/uncore: Reject invalid SNR IMC MMIO base
Date: Wed, 30 Dec 2026 20:16:33 -0700
Message-ID: <20261231031634.538052-8-zide.chen@intel.com>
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

The base address of the IMC MMIO registers on Snow Ridge, Ice Lake
server, and Sapphire Rapids comes from vendor-specific PCI config
registers rather than a standard PCIe BAR. Because they bypass PCI
resource management, the driver reads the raw registers directly and
must validate the base address before mapping it.

On x86, ioremap() does not fail for the reserved memory below 1 MiB, so
an unprogrammed base would silently map unrelated memory. Reject bases
below 1 MiB. The base register has 8 MiB granularity, so in practice
this only rejects a zero base.

Also fail if either PCI config read returns an error value (all 1s).

Fixes: ee49532b38dd ("perf/x86/intel/uncore: Add IMC uncore support for Snow Ridge")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 26bac8b06eb1..a5225d7354ce 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4938,9 +4938,19 @@ static int snr_uncore_mmio_map(struct intel_uncore_box *box,
 		return -ENODEV;
 
 	pci_read_config_dword(pdev, SNR_IMC_MMIO_BASE_OFFSET, &pci_dword);
+	if (PCI_POSSIBLE_ERROR(pci_dword))
+		goto err;
+
 	addr = ((resource_size_t)pci_dword & SNR_IMC_MMIO_BASE_MASK) << 23;
 
+	/* ioremap() does not reject the reserved memory below 1 MiB */
+	if (addr < SZ_1M)
+		goto err;
+
 	pci_read_config_dword(pdev, mem_offset, &pci_dword);
+	if (PCI_POSSIBLE_ERROR(pci_dword))
+		goto err;
+
 	addr |= (pci_dword & SNR_IMC_MMIO_MEM0_MASK) << 12;
 
 	addr += box_ctl;
@@ -4954,6 +4964,10 @@ static int snr_uncore_mmio_map(struct intel_uncore_box *box,
 	}
 
 	return 0;
+
+err:
+	pci_dev_put(pdev);
+	return -ENODEV;
 }
 
 static int __snr_uncore_mmio_init_box(struct intel_uncore_box *box,
-- 
2.56.1

