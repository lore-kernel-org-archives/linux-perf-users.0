Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364044;
	b=mO8lzr48dC2t6Ezy9X5tcKzhUfv3A3SAuGTygsRWZwsmPZLF0dh5/8ghY4Wqy2NeoOwI
	 RWqAdvcXz7JnB93qIdsZjJMm2dJBf/f4QM6mHFqgt0m0PE0x6edb+FSFLO15P4IgqcB3p
	 HdENcVJOQLaRkAQIH124jvRRgf+iajyjvH7YTUbIjkUoivjPkUDvWCZHcmv3KxJsaWn/B
	 YMBHHBASG4Yk5IQ1Xv55cRDpXA3opn8qvuFgqtmk3FYwdBetPfxjUpKOCvfyXDDtzr53J
	 yse2U+i5PBEGvmqWgIRjvR3CEkEBrpqJdxtOXLyujQcguNC4+Gf7VBJ86jk97UvvVOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364044;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0QcSgdnHf8K8Lvb/82DeYhUxXFZ95ytGcIgI1ECAQP0=;
	b=aS4qqkP0xceIgnFSgQfiQGXHayqb9CTzfp1dTb3GdUrq995AC7YJ7wRrTaiHbfH0mLzP
	 3oaV++KvDfPC3b6OLQ0v90s4HRjJlS9BdoNpOAHuLoUOxZhysZpzdTXULgSJTD2cSR8fR
	 8x6eDf42dJlMozLdaL+SiOIoAfjQEhT8XhVcbm4vv4hEzQljD+Yju/pBL46y9nORbzubR
	 ZZljh3Ho5h3Bh4LlNWHVUvWp6NEiT8fidAimSjsp+JJewQv+UVE4jPmR9NZmbj9kOJ363
	 gAgYCwuURXSPgKAz+J+oDWgIv+i0ZQAh7q3VJk8pE5miZWI0t/9Izv+gguRHUeTv+EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eju0AThn;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9723B606A31D;
	Tue, 15 Dec 2026 19:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9723B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eju0AThn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364042; x=1828900042;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=pdrrmls6VPKVAj1STSI9WebHAr4P0geDsFKcq9UT81A=;
  b=eju0AThn9HxtNytpdyYoUKIgxEYgnssaStZZGIkWVu+1xMOw4KWtWuOt
   egDTfd+4FdjSZYqRmwHYFTTXsOfA0QTTHH/nLpDxOcFgLjMERJ5gaIOTH
   JYTvkmg1Pa0YgmL1G59fXXxB3HqaftiV6l/Kjmt2Esi/Z10Mp7aP8OG6l
   x1jOibfAkb/ZR+6DzcJxnU9FrZxkkGMjowUkipCWcw9x7it4qUkSR60aA
   xjGFu72gMbIlJXsrlUBLjAD2VR1Ia5jsnw6WGkDKB1lhkFnvDCmW+POiU
   MJPh1iJqPacZ2go2vYI+5V0Y1efBGA4f+B9OkMwG41NWzJ8vUR1OBj/Wk
   w==;
X-CSE-ConnectionGUID: CpggUOFiTaiNDrvqMe4VWQ==
X-CSE-MsgGUID: NbzDiGbMQR2KcQXdgqUj0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144181"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144181"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:21 -0800
X-CSE-ConnectionGUID: tc5rQR3mQSykRsgjDl7j8g==
X-CSE-MsgGUID: 1i90QNfJTlC9AuWYsxD+3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056745"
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
Subject: [PATCH v2 00/14] perf/x86/intel/uncore: Fix 64-bit counter config
Date: Tue, 15 Dec 2026 12:35:09 -0700
Message-ID: <20261215193523.985078-1-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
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

Prerequisites:
- Patch 01 ("perf/x86/intel/uncore: Add Granite Rapids CMS PMU support")
  was originally submitted as a standalone patch:
  https://lore.kernel.org/linux-perf-users/20261013194005.96615-1-zide.chen@intel.com/
  It is included here as Patch 01 to avoid merge conflicts.

Changes in v2 (no logical changes):

- Included the Granite Rapids CMS PMU patch as Patch 01.
- Split Patch 10 from v1 Patch 08 to cleanly separate dropping the
  redundant SPR_UNCORE_PCI_COMMON_FORMAT() macro from dropping the PCI ops.
  (Sashiko)
- Addressed review feedback and cleanup across patches. (Sashiko, Dapeng)
- Collected Reviewed-by tags from Dapeng Mi on Patches 02-06, 08-09,
  11-12, 14, and on Patch 01 from Dapeng Mi and Ian Rogers.

v1: https://lore.kernel.org/linux-perf-users/20261205032253.258646-1-zide.chen@intel.com/T/#t

Zide Chen (14):
  perf/x86/intel/uncore: Add Granite Rapids CMS PMU support
  perf/x86/intel/uncore: Fix PCU filter band mask calculation
  perf/x86/intel/uncore: Fix ICX UPI and M3UPI box control offset
  perf/x86/intel/uncore: Replace CTL_OFFS8 box flag with type flag
  perf/x86/intel/uncore: Fix DMR MMIO counter control stride
  perf/x86/intel/uncore: Drop spr_uncore_mmio_ops for generic MMIO
  perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and HBM event formats
  perf/x86/intel/uncore: Program upper dword in generic ops
  perf/x86/intel/uncore: Drop spr_uncore_pci_ops for generic PCI
  perf/x86/intel/uncore: Drop redundant SPR_UNCORE_PCI_COMMON_FORMAT()
  perf/x86/intel/uncore: Fix SKX/SNR/ICX PCI extended umask truncation
  perf/x86/intel/uncore: Program SNR PCIe3 upper filter before enable
  perf/x86/intel/uncore: Consolidate SKX, SNR and ICX PCI uncore ops
  perf/x86/intel/uncore: Fix DMR IMC threshold field

 arch/x86/events/intel/uncore.h           |  51 +++-
 arch/x86/events/intel/uncore_discovery.c |  44 ++--
 arch/x86/events/intel/uncore_discovery.h |  10 +-
 arch/x86/events/intel/uncore_snbep.c     | 304 ++++++++++-------------
 4 files changed, 209 insertions(+), 200 deletions(-)

base-commit: 9ab83cacdf4ce4e00c2240dd2e748166f6132b89

-- 
2.56.1

