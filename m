Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687699;
	b=znEO+6vBpNfk0Dff/PQSL4ZWniTW7IZjMr4PgetoLdQT1TM6WuBwHvNAHeWBeLv6Y48H
	 D/yVorXtRShr+HZwJn8qO5CjqC3Yfigpc4j9Z0EaDR+/6V6Dy5sLJ0KFpme4US7OUcnoD
	 8hHxz/GkCKf0zkg/8DR/fLa8df11eezII0Yx4l8IVfrVeuRFS7Dxqk+jAEX6s7d2a73lH
	 PU9ccWlGEvzSv85IxSgPDDZxSnbpbeje1FZNjBpSgIiG7eviAMQTKZl73Y8Y02jVu9fdI
	 A9r0h58uwQ7AFTfCesDlscw/RidKUv0UxcnkrTb+xGqFylwC2+ZSTgVuFFNLNFKPSIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687699;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=su31tH/TsBSli99+TOPTHIhy9xXLsAlRgrK+LyuQJUg=;
	b=t2xGT5EFdikZiH3zDskdmiOemjVvo4MkBLAqu3BvOFOJ5RU7oPkIq56s331AP6ne+DX0
	 zhhsrHM6c/PiPoo2MrAE95J7fZiBVmWmSWq+WWGVBv9TQrLlUfd2cjgYyTLDbOpeRhXM6
	 JD51bWzjAh9SAwadm3cG2NaT6TsEao2+2sKNlxmIjEDotHroqbli4TADwVSejSYcf+rxY
	 jDDsGH7JSXzGfvT6ncv+WY4c/g2TESaHNHazwv+S98apNfzMKWBYUKiojGSk/HGgTy99E
	 HJfRVfhYel2frMyejpHv4k55DJe7LdulzSzRnWmhGqz6ReWgVTVc4vAb7oQxIKtr6UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NcmX7H33;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC298606A31F;
	Thu, 31 Dec 2026 03:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC298606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NcmX7H33
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798687699; x=1830223699;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=su31tH/TsBSli99+TOPTHIhy9xXLsAlRgrK+LyuQJUg=;
  b=NcmX7H33evRqjtQMWQpE7CYqOI+ILi9T7vxPsMLtUnFN94DknpCkywvB
   sjzg73yvYERahIdu7XaEQLNw06XbYLVSAs2NNrhFHly6rHkgR9PuihbO9
   EcTGOTmdqEKj5EJMpFgPQyZ21OXoif4uQqv70nkeXJRBWibl/wMBeMSvM
   SVF9zxquvNqbxtHyzB6bg+3yd2vwdZCPDupuckIYacrLUyU+FvK4g9i2D
   nzaKTpOZ6WWpxKQ6kQV+tDgcYzrFZIpKI8ukb3e2z6tZJK3MBvOcTv+B3
   xlC/DfF7hjhcqzV1NmaV+tpfcCWo5hK9kWk/wR1wEHfzg32KhC/CNv8kc
   g==;
X-CSE-ConnectionGUID: TA9Jy+SjRru8UaUriV6euA==
X-CSE-MsgGUID: njOv+KdIRmmAYgUuFJMPZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522488"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522488"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:18 -0800
X-CSE-ConnectionGUID: Cit+z2tvQ+qhoKyaP9xNow==
X-CSE-MsgGUID: v59JBUOKSQitwBBDt1q2+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21153110"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:17 -0800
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
Subject: [PATCH 0/7] perf/x86/intel/uncore: Client and server MMIO fixes
Date: Wed, 30 Dec 2026 20:16:26 -0700
Message-ID: <20261231031634.538052-1-zide.chen@intel.com>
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

This series addresses several MMIO setup edge cases and adds sanity
checks in the Intel Uncore PMU driver identified through code audit:

- Drop a static specifier in MMIO init_box to ensure reentrancy.
- Fix address calculation and alignment edge cases on client MMIO.
- Unify client MMIO BAR reading and add sanity checks.
- Add sanity checks to Snow Ridge IMC MMIO base.

These fixes primarily target defensive sanity checks against unusual
firmware configurations and address calculation edge cases. On normal
production systems running 64-bit kernels, valid BARs are programmed,
so these issues are not encountered during typical operation.

Extensively tested across Lunar Lake, Alder Lake, Snow Ridge, Sapphire
Rapids, and Granite Rapids on the affected PMU boxes to verify zero
functional regressions.

base-commit: d3d51ef346fbc48a34b08a2e551a1fcb0bff7a52

Zide Chen (7):
  perf/x86/intel/uncore: Drop static specifier in MMIO init_box
  perf/x86/intel/uncore: Fix MMIO address wrap on negative step
  perf/x86/intel/uncore: Fix IMC BAR truncation on 32-bit PAE
  perf/x86/intel/uncore: Check MCHBAR enable bit in IMC init
  perf/x86/intel/uncore: Factor out uncore_read_mmio_bar()
  perf/x86/intel/uncore: Reject invalid client MMIO base
  perf/x86/intel/uncore: Reject invalid SNR IMC MMIO base

 arch/x86/events/intel/uncore_discovery.c |  2 +-
 arch/x86/events/intel/uncore_snb.c       | 73 ++++++++++++++++++-----------
 arch/x86/events/intel/uncore_snbep.c     | 14 ++++++
 3 files changed, 60 insertions(+), 29 deletions(-)

-- 
2.56.1
