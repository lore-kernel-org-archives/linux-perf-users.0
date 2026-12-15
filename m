Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364046;
	b=i4p6G+Y5Fa/sbGc0iaby37q2MuQVlrwpeI/eifnLCJGxdw+W2neST1yHkUQKWzN7+raP
	 keQaGDT8yEJIH3LSWyaT95upKwpd0u6mOqgcmnknGp/foWW76LfZyPbgf6+mbFbgzBf7D
	 Jv/gVsyEaV1YS9Qrk0IuTT4VguwKX5ERDiSaD/w/WxlAX5lEFjejaR0o3pRnchTc+ejCn
	 sRAt+0f9jCFcqrl15h4HTHldICtiLK08wye50JYJRTBpejG+b78M5/syFirVeTp129EO5
	 ndfJRVWns3xgogjdYDZSp9SIoksAeWaMhWY0CXWweQuv/gvQvneVVthxF5909L7lzPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364046;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LEjhHla2o8alr9sRX8mZSlddLXGwsO2bdKOkn/Ksq6M=;
	b=zlIFMLakGQAN4C2YBN+tuOKgCbRLFloEHN2vMopPQPVsqomhXuuXxbtHSieRvCf+pdtz
	 /hXOI38dD3aVXObCWa0imjBQgoXXC1afZgh6J1aTCtHE5wcmefdU4geQ0QFLQXw5zJERd
	 GdtJNGKtStMJBnpXOL3LP0C0f3CMfi8uwtWuqiGc72gv4XHUL7CT6jcGiU5LdbZv4cixR
	 HmoGtsEJER0p/OKFgnX4/+A1/wQ4mjcYvZcJNpNyPGNcP/mCgR8YwRw6lzubtyJNhVgIm
	 9LtHWZV7hVpFCxGvpjkjhGW4mYbI1H5EtgLcP8a+gHg3aOqDy+tL2S0f44SPHGHiuAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="fhJ8K/HG";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E62606A6B5;
	Tue, 15 Dec 2026 19:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67E62606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fhJ8K/HG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364047; x=1828900047;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SYfPLeXuo/elXZWQqA+xp1xRuJOFAlt1p15Gd2FbpUc=;
  b=fhJ8K/HGpkES1vivyOmGfYqr2pRLTgfz2H/yVxw2JVSp16WkZHpUxtYc
   xLB9egg67Driu2zCC0XkvAlUM33K70zNhNeY8BUjx+CD+dvO1SPMEiT8U
   LfhEXQ+hYL3vVTUbM+F4IjVCGlRsVREOLSsovf5E4q9NDELi84CZ0O5Ez
   ofct4VzsawGnO/WO9TYjMWe0L+GSCEN4cHMX9qecu9CPchvFqgHdEp+Q6
   RV/JA0lLSzN5v9Qqo2JshLzER52fTkZmOZ4Ju+AlPrY/rMatGx5holr/x
   Y0iufJ6/YKwICDejwfp3CRTuNe1+2Pidm0J90EjB6Rnx83TtrG3gnZ+DH
   A==;
X-CSE-ConnectionGUID: G2aqyEoxSca/jbk887TrRg==
X-CSE-MsgGUID: GRpBbbZkTPO5rg3rdl+Kqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144246"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144246"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
X-CSE-ConnectionGUID: myBxYY4/RQmkV3LWl0ylIA==
X-CSE-MsgGUID: b7pyg+7iQgq29AQPVs6FLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056784"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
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
Subject: [PATCH v2 12/14] perf/x86/intel/uncore: Program SNR PCIe3 upper filter before enable
Date: Tue, 15 Dec 2026 12:35:21 -0700
Message-ID: <20261215193523.985078-13-zide.chen@intel.com>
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

snr_uncore_pci_enable_event() writes the enable bit before programming
the upper filter dword, risking stale filtering. Switch snr_uncore_pcie3
to ivbep_uncore_pci_ops, which safely writes the upper dword first, and
drop the redundant custom ops.

This switch also replaces snr_m2m_uncore_pci_init_box() with
ivbep_uncore_pci_init_box(); the two are equivalent as both use
uncore_pci_box_ctl() to write IVBEP_PMON_BOX_CTL_INT.

Fixes: a3b1e8451d3f ("perf/x86/intel/uncore: Support PCIe3 unit on Snow Ridge")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Collected Reviewed-by tag from Dapeng Mi.
- Minor update to changelog to mention implicitly replacing
  snr_m2m_uncore_pci_init_box.
---
 arch/x86/events/intel/uncore_snbep.c | 20 +-------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 9dda34dbae8b..cacc36a9512a 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4890,24 +4890,6 @@ static struct intel_uncore_type snr_uncore_m2m = {
 	.format_group	= &snr_m2m_uncore_format_group,
 };
 
-static void snr_uncore_pci_enable_event(struct intel_uncore_box *box, struct perf_event *event)
-{
-	struct pci_dev *pdev = box->pci_dev;
-	struct hw_perf_event *hwc = &event->hw;
-
-	pci_write_config_dword(pdev, hwc->config_base, (u32)(hwc->config | SNBEP_PMON_CTL_EN));
-	pci_write_config_dword(pdev, hwc->config_base + 4, (u32)(hwc->config >> 32));
-}
-
-static struct intel_uncore_ops snr_pcie3_uncore_pci_ops = {
-	.init_box	= snr_m2m_uncore_pci_init_box,
-	.disable_box	= snbep_uncore_pci_disable_box,
-	.enable_box	= snbep_uncore_pci_enable_box,
-	.disable_event	= snbep_uncore_pci_disable_event,
-	.enable_event	= snr_uncore_pci_enable_event,
-	.read_counter	= snbep_uncore_pci_read_counter,
-};
-
 static struct intel_uncore_type snr_uncore_pcie3 = {
 	.name		= "pcie3",
 	.num_counters	= 4,
@@ -4919,7 +4901,7 @@ static struct intel_uncore_type snr_uncore_pcie3 = {
 	.event_mask_ext	= SKX_IIO_PMON_RAW_EVENT_MASK_EXT,
 	.box_ctl	= SNR_PCIE3_PCI_PMON_BOX_CTL,
 	.ctl_offs8	= 1,
-	.ops		= &snr_pcie3_uncore_pci_ops,
+	.ops		= &ivbep_uncore_pci_ops,
 	.format_group	= &skx_uncore_iio_format_group,
 };
 
-- 
2.56.1

