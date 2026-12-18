Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563442;
	b=QZ5UhsQDiPWPkA+WZQ15wQhw5xIfqPQC0KQq+p292fVNzSqDuDM+hAfdGmfHC5D8AEZD
	 fzpclwaCBQB3PLR/akyo3mIqjbKlaPqIhmCURC2tiHAIQIUPMHA4Ug/kDzx/G7EwTi0lA
	 H8TwrkGkye6SeeCgmmHLKc571F5nXIoDdUca5dQes7fXCnyMZoIJS7Zl2OJrrDkKK41ou
	 Bzm65rTMpnrk+GDbjLw+0QFgcU1+6PcvaGpoM5pvQNPm7U1+pOAjvJjk7eIyv7gru1VAm
	 /EbkMtNkESJMiVBRYvdZMzU73aMXKq8524WmEJTbhIsnjlgs2ccM2BHAal6+Z6CRogQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563442;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mKf0FlUS6hZjrexp7jPyoujLwdIyHCiSvlUjwx1M2Jk=;
	b=rkF4rI4Rp0mY4pBVJYqPGIkqDRuLyMRjH+cxnVkkSqE/K9tKYcUsU9D3XKp/iZ7wn9HY
	 9mw3U+oA11IvAWl0/ppIs+eSxdEZfophNErwX85auoEsPSrmeebk+SYKFcJ1HWecoROMf
	 Z9clTgwEzfZhX1UbvaRoFJS/+Myw/jucXPLLgW/PDB9U1GdE5bZ+Q0+2g5/qDR+4fb/FK
	 UDN4pZsMBdgjvtHozXSyv8LFX4i1btd4ds/xZNnQRXNzzdGK9nNcawd2c351gEWXraEKy
	 GeR5Dm/VrkUVelMuvSHoqf3Deh3FGZt31uCzVB9ZbWnDJRn/EGwEhSTiRPR6WIo4RDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KEQlyDtO;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF509606A31D;
	Fri, 18 Dec 2026 03:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF509606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KEQlyDtO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563443; x=1829099443;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=mKf0FlUS6hZjrexp7jPyoujLwdIyHCiSvlUjwx1M2Jk=;
  b=KEQlyDtOdHwF1OBEi6/Ikz0pJianfIHnd11hr4c31V2bQe53RmFk/8PX
   4JNsBXmTidnRsnzB7CiWSbT2nXMv74hG47pHzNCveWGqWFXLlXGb2RBY7
   rad+RwP0UF7tIDVO6qf4M4pRRxSI8crRKTEsiSKnO2eSm8OnZEPN56t68
   KKiqyjkz94XarsAF5nEmN+4AiH14/vJ5+c1gHLHanvw3X7MfJ6JcDutr3
   tYww/SXVGMcndrRKrsTJBrgoLfrsCcqsNlLwwLSz/58DKxN8PA5Gq7fyx
   xFlI96zDmbEVZkaBNlLkCQNmrZDHyI6DqGhyaXfkHwb30XCOpY6w4zLpm
   A==;
X-CSE-ConnectionGUID: Xb5wfT9xSP+PaYftxFvebA==
X-CSE-MsgGUID: COkKAmONRluTYSbnbEzAWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845426"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845426"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:33 -0800
X-CSE-ConnectionGUID: Zb9nmGW0SCOXEGkLdo/7FQ==
X-CSE-MsgGUID: 7HrdahE7Rs+739Qje0IjMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627752"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:32 -0800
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
Subject: [PATCH 00/23] perf/x86/intel/uncore: Assorted fixes and Lunar Lake cNCU
Date: Thu, 17 Dec 2026 19:58:16 -0700
Message-ID: <20261218025839.6536-1-zide.chen@intel.com>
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

This series fixes a batch of miscellaneous bugs that are identified
through code review (of course with helps from AI tools), followed by
the addition of cNCU fixed counter PMU support for Lunar Lake.

Every patch is designed to be small enough, and logically grouped for
easy review.

Overview of Changes by Group
============================

Group 1 (patch 1-9): Control register layout and manipulation
  - SNB-EP/IVB-EP/HSW-EP/BDX-EP: Fix incorrect occ_edge and threshold
    format.
  - SKX/CLX: Fix PCU threshold format issue.
  - NHM-EX/IVB-EP/SNB-EP/SKX: Fix signed shifts into bit 31.
  - SKX/SNR/ICX: Fix CHA TID filter configuration.
  - SNR/ICX/SPR: Fix shared filter register configurations.

Group 2 (patch 10-12): Register Offsets and Freerunning Bounds
  - DMR: Fix swapped IMC fixed counter registers and safeguard
    freerunning box bounds.
  - SPR/GNR/DMR: Make uncore_type_max_boxes() more robust.

Group 3 (patch 13-19): Topology, Discovery, and Sysfs
  - Multi-die/offline: Fix pci2phy bus propagation and skip offline
    dies in discovery.
  - Multi-die: Bound hardware die IDs against uncore_max_dies().
  - IIO topology: Hide sysfs attributes for unpopulated stacks.

Group 4 (patch 20-23): Client uncore, fixed counters, and Lunar Lake cNCU
  - Reject generic events on fixed-only PMUs.
  - Client uncore: Register global control PMUs first and clean up
    PTL CBOX ops.
  - Lunar Lake: Add missing cNCU fixed clock PMU.

Tests
=====

Tested on DMR, SPR, GNR, ICX, CLX, HSW, SNR, SRF, and ADL hardware,
confirming bug fixes and observing zero regressions.

(Note: The >8 NUMA nodes code path in pci2phy_map (Patch 13) was not
empirically tested as a machine with >8 nodes was not available.)

Some representative verification cases:

1. HSW/BDX PCU occ_edge format & occ_edge_det alias (Patch 01):
   # perf stat -a -e uncore_pcu/event=0x80,occ_edge_det=1/ -- sleep 1
   Exposes config:31 format and counts edge transitions without syntax
   error.

2. SKX/SNR/ICX/CLX PCU threshold narrowing (Patch 02):
   # perf stat -a -e uncore_pcu/event=0x80,umask=0x40,thresh=64/ -- sleep 1
   Strictly rejects invalid threshold > 63.

3. SNR/ICX CHA filter_tid 9-bit format narrowing (Patch 05):
   # perf stat -a -e uncore_cha_0/event=0x50,tid_en=1,filter_tid=0x200/ -- sleep 1
   Strictly rejects invalid filter_tid > 0x1ff.

4. SPR/EMR CHA shared FILTER0 preservation (Patch 09):
   # perf stat -a -e uncore_cha_0/event=0x50,umask=0x01,tid_en=1,filter_tid=0x1/ -- sleep 2 &
   # perf stat -a -e uncore_cha_0/event=0x50,umask=0x01,tid_en=1,filter_tid=0x1/ -- sleep 4 &
   When the first session exits at 2s, preserves shared BOX_FILTER0 for the
   active sibling event instead of zeroing the hardware filter MSR.

5. DMR IMC fixed counter register offsets (Patch 10):
   # perf stat -a -e uncore_imc_0/event=0xff/ -- sleep 1
   Counts active clockticks (~1.00B cycles/s) instead of reading zero.

6. Skip offline dies in topology discovery (Patch 16):
   # cat /sys/bus/event_source/devices/uncore_upi_0/die0
   With Socket 1 offline, displays the active socket's mapping instead
   of reporting "No such file or directory".

Notes
=====

There are more Intel uncore fixes in the pipeline:
- Another miscellaneous bug fixes series.
- Memory leak and device lifecycle fixes.
- Code cleanup series expected to cut ~300 LOC.

base-commit: 8d651c434340e0b101276e0f9b7a72fe7598be2f

Zide Chen (23):
  perf/x86/intel/uncore: Fix PCU occ_edge format and add occ_edge_det
  perf/x86/intel/uncore: Fix SKX PCU threshold format and event mask
  perf/x86/intel/uncore: Avoid signed shifts into bit 31
  perf/x86/intel/uncore: Fix SKX CHA TID filter domain index
  perf/x86/intel/uncore: Fix SNR and ICX CHA filter_tid format
  perf/x86/intel/uncore: Program SNR CHA FILTER0 only on tid_en
  perf/x86/intel/uncore: Consolidate ICX CHA ops onto SNR CHA ops
  perf/x86/intel/uncore: Fix SNR and ICX CHA shared reg constraints
  perf/x86/intel/uncore: Do not clobber SPR CHA shared filter
  perf/x86/intel/uncore: Fix DMR IMC fixed counter register offsets
  perf/x86/intel/uncore: Fix DMR freerunning box bounds check
  perf/x86/intel/uncore: Fix uncore_type_max_boxes() calculation
  perf/x86/intel/uncore: Fix pci2phy_map for offline dies
  perf/x86/intel/uncore: Bound die IDs against uncore_max_dies()
  perf/x86/intel/uncore: Use uncore_die_is_valid() helper
  perf/x86/intel/uncore: Skip offline dies in topology discovery
  perf/x86/intel/uncore: Hide unpopulated IIO topology attributes
  perf/x86/intel/uncore: Fix pmu_alloc_topology() cleanup
  perf/x86/intel/uncore: Fix untyped topology allocation size
  perf/x86/intel/uncore: Reject generic events on fixed-only PMUs
  perf/x86/intel/uncore: Initialize global control PMUs first
  perf/x86/intel/uncore: Drop redundant CBOX ops for Panther Lake
  perf/x86/intel/uncore: Add cNCU fixed clock PMU for Lunar Lake

 arch/x86/events/intel/uncore.c           |  18 +--
 arch/x86/events/intel/uncore.h           |   5 +
 arch/x86/events/intel/uncore_discovery.c |   6 +-
 arch/x86/events/intel/uncore_discovery.h |   2 +
 arch/x86/events/intel/uncore_nhmex.c     |   4 +-
 arch/x86/events/intel/uncore_snb.c       |  36 ++----
 arch/x86/events/intel/uncore_snbep.c     | 151 +++++++++++------------
 7 files changed, 108 insertions(+), 114 deletions(-)

-- 
2.56.1
