Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364045;
	b=coW4dtitjAsCLxNBlcJDkvY1G7DZbLM+wSXeHL9a1PO28ERg+OySQP8lJgG1j3YAbunS
	 oa9nXrI+TgWhTdEp1EUAEwbwqwMYr5ymMQoNSlGBn5kdDh/6CbLEXs8N+dTGJpwQrRGeR
	 8TqIPVpqsUuVMhpkQlk9QjFuB1GDa/t/aeV3ifc63ArkRK7uQp3QF5Rsy9VTdcuB94Meh
	 jGC4QlDRZJ+ZHGJRDehC2u6wg7AFHzdC+139L6RS8b9aAZ67GzKQqNgxBAY11Qc79zROn
	 XU2lSjFhUeFc3ofqoLLaLfcqm9nF5lNlm2aBUKY8LDa6jL1fQfEeR/qFpxJ4GCGhDDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364045;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8OoxSeA5vqPodwXSX+ooz020RaqLzicR6AqMP/fdwAI=;
	b=dS2mq8JRb4bBDhFpvFGvpW1i6+uPw/ElAB+U8S9v9R1zgCBTWR5rjTTMcbpdh5vDBcRV
	 m3NE11+as3OZmsnv5zGZ+r13W4mfmdajzj2yb+XKEeriIkBFrSHiImZjgZuh1+4VI0dwa
	 L/OgygINwvMr2Ud25GeMPs7fg270ZoX+mZnNyjwW29WK2eoQgHHzUCKjV5Qmp/K5E8KxD
	 qZhLOMRa8TULys+TIC7hC3CnpY0TMvzwmP8X/cbR0JvrzeCi6jxcY4mBigGdg5pe80/dD
	 rqcSh0bWU66KXMJ4l0RjHlJT6KNOkWi7InGRX3jBCEyAcdNCqYVBNadiwkZ3xjziN3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V7W9f3vf;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C52E606A32D;
	Tue, 15 Dec 2026 19:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C52E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V7W9f3vf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364045; x=1828900045;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=76gpQY+PmJRTqGk/0aiCQ0KJjK0s9iLmArqjVEOcxuA=;
  b=V7W9f3vf1tTmBt6LeLtu3l0RALdLxYlHht36VVAir//YA6meJEU/QGtc
   RUBjGCt/S59v+cSeRsgXauUKimaMeQxrFHlLYMp1V6AfVxilYKwccTi+z
   LAMmiRq68jI3izMrcuYTPmtursi/cE9XCDkfPSMH3HUR1wFbJe0KtAotS
   Q3TvPt+kasfBdanPQEWoGwE9kH7bR2dJfiyBGqfv4lOiOAhPOgFnvYf/o
   ijFyMECwpxxbhQVM51Qfej02I4x/BsEkOagr3DcXLSAvTfYzJvxMCSEos
   3GlrUrkM/tnu+73L3726tyX50N4MG0AxuA/RGZJ8NNKEHJ/hx2al9tA0/
   w==;
X-CSE-ConnectionGUID: MmjcBuSlT1upxor3Xi7g3A==
X-CSE-MsgGUID: K5BczXgfTICNiVMhqBDJVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144199"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144199"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:21 -0800
X-CSE-ConnectionGUID: ENUuaQqbTSqT7Gfo+Kg5ng==
X-CSE-MsgGUID: TBT+3GoASqWJ9wO16YDWOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056755"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:21 -0800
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
Subject: [PATCH v2 03/14] perf/x86/intel/uncore: Fix ICX UPI and M3UPI box control offset
Date: Tue, 15 Dec 2026 12:35:12 -0700
Message-ID: <20261215193523.985078-4-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193523.985078-1-zide.chen@intel.com>
References: <20261215193523.985078-1-zide.chen@intel.com>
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

skx_upi_uncore_pci_init_box() and ivbep_uncore_pci_init_box() hardcode
SKX_UPI_PCI_PMON_BOX_CTL (0x378) and SNBEP_PCI_PMON_BOX_CTL (0xf4).
When shared with ICX (icx_uncore_upi and icx_uncore_m3upi), these
hardcoded offsets cause init writes to hit unrelated PCI configuration
space instead of the ICX-specific box control registers at 0x318 and
0xa0.

Use uncore_pci_box_ctl() to get the box control offset from the uncore
type. Existing IVB-EP and SKX users of ivbep_uncore_pci_init_box() are
unaffected because their box_ctl already equals
SNBEP_PCI_PMON_BOX_CTL (0xf4). skx_uncore_upi is likewise unaffected
because its box_ctl is SKX_UPI_PCI_PMON_BOX_CTL (0x378).

Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Collected Reviewed-by tag from Dapeng Mi.
---
 arch/x86/events/intel/uncore_snbep.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index e1c098214be7..583082e808f2 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -1526,7 +1526,7 @@ static int ivbep_uncore_pci_init_box(struct intel_uncore_box *box)
 {
 	struct pci_dev *pdev = box->pci_dev;
 
-	return pci_write_config_dword(pdev, SNBEP_PCI_PMON_BOX_CTL,
+	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
 				      IVBEP_PMON_BOX_CTL_INT);
 }
 
@@ -4179,7 +4179,7 @@ static int skx_upi_uncore_pci_init_box(struct intel_uncore_box *box)
 	struct pci_dev *pdev = box->pci_dev;
 
 	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
-	return pci_write_config_dword(pdev, SKX_UPI_PCI_PMON_BOX_CTL,
+	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
 				      IVBEP_PMON_BOX_CTL_INT);
 }
 
-- 
2.56.1

