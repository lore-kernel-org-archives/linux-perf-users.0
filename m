Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441669;
	b=zue/daK91TuVAnUjpHb84vCHrWlSTBahr8Sq8wHFQKztPXRinXZ+hVEHGy232sy+TvP7
	 HGxTjNZm+/4Rdd2mgSKA0pkld1NtcAnbJ84rXs+Y3v2zlWEJi2Cn0cDbQVPFNCWTntMET
	 TrEWI6dAK+O0RlpYpJF07+Tott1Kj3i5pB9zWiXI4AeW6Xm1CJTdhL+nm4ew7tdTGGI2+
	 HZJx8FfneHsevP7GbQB1uegvqnYmKj/lRjOsmmitrfFHsS4o7R6sQH4R+WeJGWZa1GfAG
	 AU5eAyzb+0+3wvv+E6hTuZ2JvPHzGAUF2YZC9TewQznD9QF3P5eem45muAzQQjNCCig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441669;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z4dzy/bbshSZ605rrx+mFWiMta9d0oCJZIGw69g4oe8=;
	b=hD5zITBRnQLcOj/elhsJGTn9h98MXZnhc8YocsDfNbJsS2RN+yDnGnwNSL4jkmcLYH/Q
	 mRqpHeqhnE/iL2/XdNfaFUVlrZYtXFc/cXiC97e1zNWrPgpyDAhcgZbDAM7SSlz4ZGWIr
	 WkpTgo8c4bkyWhBeIYxNAvaUXAtmQ1D17EB0UJAzrF0W1+4qZzYrxUw/IiVel7IxOA4Um
	 My8qnLmt71sH4wq/TVnRCxGCNrFzoPfDF5Nd9ZHvHCDX5XVVKzGzuwcZN1RPgoX9/mNLD
	 SH1hSUuH4D4hsvtNkVW7K7JMcfnvbmj8+UP1f09qaQ1rKBmsb+XjmVpRpexTOOJCxoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e3dwzldg;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15184606A332;
	Sat,  5 Dec 2026 03:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15184606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e3dwzldg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796441669; x=1827977669;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Z4dzy/bbshSZ605rrx+mFWiMta9d0oCJZIGw69g4oe8=;
  b=e3dwzldgshsV0COH0umq30kAKskVl9FoZARY46/fYywP/dHx/CjBN6Om
   jiMAbvL+TluxxC7dNt9WsccImI/zes1W/wDLAml1jSsfz5wPPXhfbcI3t
   bnd8w8yNx1Py8slYXWh0mNY5fLC5R687vBXl5bPFeXfMVOuYM9Tl7vPvn
   ovgAHT4J+28yWxM0hJzns8jAwq86tjH18J1ho+LTmJOpUcqfizCdnYEFX
   72ydHfFbzukzn7tC0D2cd9rh9Bo7v9bSHSQvVXFtIBma+VWVIfeIcp8sL
   UYlQADfY9PzQh5mdYk3pwuc2EzAywH0WV1PguvVB/p5t5ECFTwzbCWbe1
   Q==;
X-CSE-ConnectionGUID: dnkMs76JRBuGL4+wMr2pqA==
X-CSE-MsgGUID: mA/+0q2CSbCysUpvUF4EcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5439696"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5439696"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:28 -0800
X-CSE-ConnectionGUID: oC1RQrRuSZqU9eIzhJVeMQ==
X-CSE-MsgGUID: xR6OU4VFQti82BBt3rNrTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14787682"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:27 -0800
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
Subject: [PATCH 02/12] perf/x86/intel/uncore: Fix ICX UPI and M3UPI box control offset
Date: Fri,  4 Dec 2026 20:22:43 -0700
Message-ID: <20261205032253.258646-3-zide.chen@intel.com>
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

skx_upi_uncore_pci_init_box() and ivbep_uncore_pci_init_box() hardcoded
SKX_UPI_PCI_PMON_BOX_CTL (0x378) and SNBEP_PCI_PMON_BOX_CTL (0xf4).
When shared with ICX (icx_uncore_upi and icx_uncore_m3upi), these
hardcoded offsets caused init writes to hit unrelated PCI configuration
space instead of the ICX-specific box control registers at 0x318 and
0xa0.

Use uncore_pci_box_ctl() to get the box control offset from the uncore
type. Existing IVB-EP and SKX users of ivbep_uncore_pci_init_box() are
unaffected because their box_ctl already equals
SNBEP_PCI_PMON_BOX_CTL (0xf4). skx_uncore_upi is likewise unaffected
because its box_ctl is SKX_UPI_PCI_PMON_BOX_CTL (0x378).

Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 36f56163e07e..35212195b379 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -1525,7 +1525,7 @@ static int ivbep_uncore_pci_init_box(struct intel_uncore_box *box)
 {
 	struct pci_dev *pdev = box->pci_dev;
 
-	return pci_write_config_dword(pdev, SNBEP_PCI_PMON_BOX_CTL,
+	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
 				      IVBEP_PMON_BOX_CTL_INT);
 }
 
@@ -4177,7 +4177,7 @@ static int skx_upi_uncore_pci_init_box(struct intel_uncore_box *box)
 	struct pci_dev *pdev = box->pci_dev;
 
 	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
-	return pci_write_config_dword(pdev, SKX_UPI_PCI_PMON_BOX_CTL,
+	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
 				      IVBEP_PMON_BOX_CTL_INT);
 }
 
-- 
2.56.1

