Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441670;
	b=2TftMUewtr6GXfE4WxMSDbiNVBKt6r/BPkbaoa25WohR1z+nDfyTr1MqucXe5a5VGyfD
	 ZcVQSB2l8e0YHlQuIVAnBc/i+tusNxT5d4ms665A5J8VEhUjAJiT2G7qBJz3ZlPQZ5KWe
	 aTfr6lVawNvJPjLT1cFbxfxCcCdiPe/UsjCfbtGOwgmHrsPfyHrLfiY4vFYxOgv5HMOll
	 eTyLxSPw342kDrpH8DeMbFEXSBvNDBudrLFHiB1lvtrbCfcpZWWNftF5ZK5TwAStF/pV6
	 qIWReyVuRLG4xii8KBGimprLIbG80SsLt6gUOeYVv898FFYbuJF9cKQONfi32MgpXoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441670;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=twSeJFE0wGkGCRn4b1L49SKidnWvXpvMGYKygE6rvHc=;
	b=EcfwFjccb2x1I++qLs1oxkl0542JPu0MJ1qDI5lhFdnY8od7UqpO/0hdo6QkeF8mA15O
	 y+/6w0glS029jeEhdiXHJKJopSXqVfKPw3WIEPvC379vRUDI0ktmIPud1M8CXo9ryxEhj
	 XTWD1qonYsvelZkbleYwiywqwu+VlnP5c54DOSGnMbnuu6E1llHrSdwz3FmZBnZLSo2Ou
	 FNhZmBXKfyBnZFMlEgDky979nHvu/Yqcx2lP/ewFdC0K3lKHvNsyGxSdYCvG8xgU1LwUZ
	 kUOA4VTP1+PFT3xUtVWBEbszYCM6zmhHXhoFcItEimWaNnOPotekZdpg0V9ty1Jq6Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O2zfYpzo;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F7E606A680;
	Sat,  5 Dec 2026 03:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F7E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O2zfYpzo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796441670; x=1827977670;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=twSeJFE0wGkGCRn4b1L49SKidnWvXpvMGYKygE6rvHc=;
  b=O2zfYpzo8aYj7/vNbvMBKQuC4uKapOzCR69SlKjrtumZ11Hd6TihbWBN
   mTCrW+AVyIwVZt3GsB0iNQ9V7qScEAgNv7ID5wgrDcGmcgFmPHOEdLvMN
   B9bW2xu81z+foBtCsZ+AZIsmfwKhcCyGc79H2v0t/CkjKkLvbm5sgOV/i
   7FXcN+3x0TUTUbS4d3U+EVk7ipO5taHTCN0aK64N8FYK1lO6e2dHAqelM
   KcjOSYVS8q6enA08ANGZCEzPvJAG9PP4DN2Gep3M/r/TkPqcSEs/nFyCv
   Q39r7M9xTJ5g034z55vYpzTIh0mOVFRtzkKX4tmSUCD0aWppofRZDb+It
   A==;
X-CSE-ConnectionGUID: NElzEorpQba3jlWgVwysVQ==
X-CSE-MsgGUID: 0f5MCzzETcGGXnwpaqiafQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5439707"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5439707"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:29 -0800
X-CSE-ConnectionGUID: n/eX/xr5Qx+f8p6utlIz6A==
X-CSE-MsgGUID: nmpkegvDQlyJPywXASv9mA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14787689"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:28 -0800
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
Subject: [PATCH 04/12] perf/x86/intel/uncore: Fix DMR MMIO counter control stride
Date: Fri,  4 Dec 2026 20:22:45 -0700
Message-ID: <20261205032253.258646-5-zide.chen@intel.com>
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

Unlike Sapphire Rapids and Granite Rapids, where MMIO counter control
registers are a mix of 32-bit (4-byte stride, e.g. IMC) and 64-bit
(8-byte stride, e.g. CXL) layouts, all Diamond Rapids MMIO uncore units
use 64-bit counter control registers spaced 8 bytes apart.

Because DMR MMIO types do not set ctl_offs8, uncore_pci_event_ctl()
addresses counter control registers with a 4-byte stride instead of 8.
As a result, counter 1's configuration is written to the upper 32 bits
of counter 0's control register, leaving counter 1 unprogrammed and
corrupting counter 0.

Rather than defining dozens of static intel_uncore_type structures
solely to set .ctl_offs8 = 1, introduce uncore_types_set_ctl_offs8()
to set the flag across an uncore type array.

Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Diamond Rapids")
Fixes: 66e2075426f3 ("perf/x86/intel/uncore: Add CBB PMON support for Diamond Rapids")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index e0be7a35baec..e73c028c9415 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -6991,6 +6991,15 @@ int dmr_uncore_pci_init(void)
 	return 0;
 }
 
+static void uncore_types_set_ctl_offs8(struct intel_uncore_type **types)
+{
+	if (!types)
+		return;
+
+	for (; *types; types++)
+		(*types)->ctl_offs8 = 1;
+}
+
 void dmr_uncore_mmio_init(void)
 {
 	uncore_mmio_uncores = uncore_get_uncores(UNCORE_ACCESS_MMIO,
@@ -6999,6 +7008,8 @@ void dmr_uncore_mmio_init(void)
 						UNCORE_DMR_NUM_UNCORE_TYPES,
 						dmr_uncores);
 
+	uncore_types_set_ctl_offs8(uncore_mmio_uncores);
+
 	dmr_uncore_iio_free_running.num_boxes =
 		uncore_type_max_boxes(uncore_mmio_uncores, UNCORE_DMR_ITC);
 }
-- 
2.56.1

