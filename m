Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364046;
	b=pbCILlP9bo/nFWM0Ymyg4Hxrtf6yWvH2WY61rakAC+cWkduVd+qm4UQ9rTNSJEs0Irjk
	 oH5OSE5KmeB1UhlAUTpkNauoB7/rXlsrjESA8/fyUi/zR8NzcuCvp9VdzJFVR0EDzBfbZ
	 8IvldDXM8dIGinl5PGVxHiFkh5nO1Uo6odSwN0lKnMg39Ji1AJ6wNVAqVFmwJghsE9LPV
	 Tq+vlQBUWBa/xebvXSPt7ZEvNLiOipOzcysmalm6xyTX2RPiGz9NHHnPdWK9wkYh/vgTU
	 FCs90F1v27oW8uZJObmCcZ8ESwkkqLKXdAgFTBsDMupgb/x7ADI5ddVfBYw2S/hZ+Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364046;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SEdb1DLgWgZqYiW8vrqhO9oPzUD4DPDC3qh0lxaeRWs=;
	b=IVel/d73RXLsB0Leyy6lmtlkCne1McOv1U4SqU29DRTxsNJKtMuOt4S+3VBa61/hbA0y
	 zIZivfEbty/Au91RAmzjBIFHhJO/YPA4nDjaPzujIjZYN4iLN7tdQ22tZVEbWg6AQqu5B
	 0C2zQk17U5+fCg9PKeqURQi++qsxnKyfplJ8+8h/XJ/3H9JD33I14eC7qkUvxBFc7+U8A
	 ycl9/v5goySyI52jp3FEg99pgusFnjZQjP9/1utpJnMljjX7SLhYqjcRLE4796K8av4nd
	 v4Fd9ZDGGhhuuV95H8d0sr3pHq2GqfZce44otKkx9/jQ1od9dTMNsXymvWWndhBc+bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BApC9X6U;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18304606A6AB;
	Tue, 15 Dec 2026 19:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18304606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BApC9X6U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364046; x=1828900046;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6yWmR9NEZ3cOgtpomHsAqGkCVxx+vCUud/xj2BtcLXk=;
  b=BApC9X6USeoBLw9y0zGMM6vALp2obpfg6V02E+Buvas6rmNia9MuryEc
   cy8g/WtlvhjB64HIfqfZtbmAIwd6gc4AmBE9cOghSF/YP/jnxaFKqPz+4
   WBX/jxsAnPbBFoCSLeNuQmNSengLwKZ38+fS9AxcibDjHltRHX1QFCQS0
   REXHYTcLjZ/tKjx+iPiiw+GU5+iBAusmb1M3dw37kqMYFmjQ4QrFM32Rc
   OyvtZFVEfYivTAcfPywi/TKUHjCm3fyHJIjK6Wzmj759eVPG1qOjtJQ4q
   1uEy8pZf+ixxQgSWBj8KGbbjKjLD3mvM042PGMCyOfctdy8JBDqftOshb
   A==;
X-CSE-ConnectionGUID: i5aSthVaS4aWx6GMAlJefQ==
X-CSE-MsgGUID: DeTGBNbiR66symbpRL335A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144244"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144244"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
X-CSE-ConnectionGUID: 6WLuSNJkRh2k5eFWwjmoVA==
X-CSE-MsgGUID: ZzKvpLVhQrG9XDD6Ez3neg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056780"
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
Subject: [PATCH v2 11/14] perf/x86/intel/uncore: Fix SKX/SNR/ICX PCI extended umask truncation
Date: Tue, 15 Dec 2026 12:35:20 -0700
Message-ID: <20261215193523.985078-12-zide.chen@intel.com>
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

{icx,skx}_uncore_upi and {icx,snr}_uncore_m2m set event_mask_ext, but
the callbacks snbep_uncore_pci_{enable,disable}_event() only write the
lower config dword. As a result, extended umask bits are silently
dropped on enable and left uncleared on disable.

For example, on Ice Lake Server, the UNC_M2M_IMC_READS.TO_PMM event
(event=0x37, umask=0x0720) loses its filter, and the hardware counts
all reads instead of only PMM reads:

  # perf stat -a -e uncore_m2m_0/event=0x37,umask=0x0720/ -- sleep 1

Use uncore_pci_{write,clear}_event_ctl() to program and clear the upper
dword at config_base + 4.

Writing 0 to the lower dword on disable stops the counter by clearing
the enable bit (bit 22), matching generic discovery and other uncore
disable callbacks.

Fixes: cd34cd97b7b4 ("perf/x86/intel/uncore: Add Skylake server uncore support")
Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Minor code style cleanup: retain local hwc pointer.
- Collected Reviewed-by tag from Dapeng Mi.
---
 arch/x86/events/intel/uncore_snbep.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index b5f8d621f6f0..9dda34dbae8b 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -604,18 +604,16 @@ static void snbep_uncore_pci_enable_box(struct intel_uncore_box *box)
 
 static void snbep_uncore_pci_enable_event(struct intel_uncore_box *box, struct perf_event *event)
 {
-	struct pci_dev *pdev = box->pci_dev;
 	struct hw_perf_event *hwc = &event->hw;
 
-	pci_write_config_dword(pdev, hwc->config_base, hwc->config | SNBEP_PMON_CTL_EN);
+	uncore_pci_write_event_ctl(box, hwc, hwc->config | SNBEP_PMON_CTL_EN);
 }
 
 static void snbep_uncore_pci_disable_event(struct intel_uncore_box *box, struct perf_event *event)
 {
-	struct pci_dev *pdev = box->pci_dev;
 	struct hw_perf_event *hwc = &event->hw;
 
-	pci_write_config_dword(pdev, hwc->config_base, hwc->config);
+	uncore_pci_clear_event_ctl(box, hwc);
 }
 
 static u64 snbep_uncore_pci_read_counter(struct intel_uncore_box *box, struct perf_event *event)
-- 
2.56.1

