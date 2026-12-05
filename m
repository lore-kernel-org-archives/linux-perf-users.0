Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441671;
	b=JMKQGKEhZqYtAri67AVTrOoUW+mYpv1+Gn4PDiwQsyFryFyQBbMjIQXr7Q2t9MFEBtUP
	 BY4u9XzYcOh5wT8LBLGqFhFImhTckjOlx8fzeJaah0+jGnZPoEJWRNZGXqiy0mTcFuEg1
	 YRrqeBPkqQwGpcEz4rYZxRDlBtNnSCHh0qBdvEGwIPcVyy2xaAvnO3OZMEMQxZ+wwqB6a
	 8bBOtxjHtyOGE6ZdWkgtjwL7QKwDCMX6P7WMqDMoo1njpNroEK74ZEObJnTHmyXSAtkuY
	 gSLdatKNHSUBrsDwTvqujr8TlbZACFJK1ytvzEOwbwn/r+irJ5E44gl2PXCFZf24EEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441671;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vHBHP3sGGwFA3KRBGokIw/uYGMj0J2Sd9qyZcXmApZE=;
	b=tBg5Qa8DkfrEaulh1oD6kjX0wDY9cdAIy3SWJ6x+RvjiH9qoyeorsmt/i7j0QhyndO2i
	 mz5nxm17inqJ0AtIVUMRE7zVHhInTVYhVv/lvdf4izEcAp4Pk0jdQHa+mD8MG5wAObiuq
	 FhYeVFX1vBns9bnNX8OZ7ldsdC3Edzvoqf2NrKdX73EZ97bdiskyZoRe18mUZFEGxpxsj
	 hgNQxSx9E+EZeKMno5H6/aC3h0D4oXOYukZnqM980gHyzAKkDIfnotC9VeNIX4hN7+tIu
	 xGt5nq/NPTC8clvIXmfQABYbQn9J7iRGhWSNgfbIyLkjpNdcONES9KklWfcxKR+XdWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwwyXfH6;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1E2606A6AB;
	Sat,  5 Dec 2026 03:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1E2606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwwyXfH6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796441671; x=1827977671;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vHBHP3sGGwFA3KRBGokIw/uYGMj0J2Sd9qyZcXmApZE=;
  b=mwwyXfH6lC3WWFisVkFmV/fw0zdRXqmrhOLMxUZdHkKs8fzCabmUKA+5
   B1+WdBOB2zSb6IqWT7yxqyZ6Kr5Fjtqv6a4lhfv+ka7Zi7Bs/X/+tQqwg
   jrFYUwWY8XPiy9yf4reKWCLjP7qRq3+4hQGqg+K2FstgbrR7uYwl7xPc6
   8w95Cb3gwPCEzDsTyBDeRNivN8grWCwUI3BVFMY4wPxtQQ9YF7Jd7mwpN
   nRCXaiFSKZZdCkrBhShy4esr1W61CZVtqgVus+qiLP82gkMBL+fnpV1aW
   UXkdRhvQURgPQIz9UEN/FGSpGB1Q7qGLZ/b8LixtDW3RoXe8uyxvfbnnA
   g==;
X-CSE-ConnectionGUID: A9BHp3cfQUSHYGOucnDrwA==
X-CSE-MsgGUID: kF005Ei6Q9+plMvQhBwfmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5439737"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5439737"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:30 -0800
X-CSE-ConnectionGUID: 19p/+GPxSFWL6lV09Y2WWw==
X-CSE-MsgGUID: sXYEzaTqRMKR48Tb43oHBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14787709"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:29 -0800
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
Subject: [PATCH 10/12] perf/x86/intel/uncore: Program SNR PCIe3 upper filter before enable
Date: Fri,  4 Dec 2026 20:22:51 -0700
Message-ID: <20261205032253.258646-11-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205032253.258646-1-zide.chen@intel.com>
References: <20261205032253.258646-1-zide.chen@intel.com>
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

snr_uncore_pci_enable_event() wrote the enable bit before programming
the upper filter dword, risking stale filtering. Switch snr_uncore_pcie3
to ivbep_uncore_pci_ops, which safely writes the upper dword first, and
drop the redundant custom ops.

Fixes: a3b1e8451d3f ("perf/x86/intel/uncore: Support PCIe3 unit on Snow Ridge")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 20 +-------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 3f6fd636829a..4bc7e10fcaba 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4885,24 +4885,6 @@ static struct intel_uncore_type snr_uncore_m2m = {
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
@@ -4914,7 +4896,7 @@ static struct intel_uncore_type snr_uncore_pcie3 = {
 	.event_mask_ext	= SKX_IIO_PMON_RAW_EVENT_MASK_EXT,
 	.box_ctl	= SNR_PCIE3_PCI_PMON_BOX_CTL,
 	.ctl_offs8	= 1,
-	.ops		= &snr_pcie3_uncore_pci_ops,
+	.ops		= &ivbep_uncore_pci_ops,
 	.format_group	= &skx_uncore_iio_format_group,
 };
 
-- 
2.56.1

