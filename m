Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648382;
	b=AhzO1UYXzkEhgumgEpnUk4ww7Gqjw18IasK2eWgSTXSVBVmNUh9dy7mntOmXBhg7cp5V
	 rzx7/kocp1TwidrddPNPldeb1xzL4DjWM98NIGRUHQ0EdvliQJEqYmJAoLwAx6FgVwlWv
	 9xtUKlNwr1NXWT+IYu+ChXpAUZHXQowLAcIutZx3/MPc3vfqf9WK3k1eG+nYBcIv1gTza
	 I29WTjCaLn3OOmI8jMkxdakE51b0Yo8MYP0CLL4aSFTluhg/qKcVxIQVOAecRsHOystk1
	 eAe94NayPBojjNE8jFkdh5D7m5vYsNf8ExqL0DtkByswX9+nzyhneoTE6RxFUfb3mNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648382;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ggs3B6aOyEJbSEqeI3O3G09EU8LG+FZ2NiT9LBKYER0=;
	b=UZxKLP218h/2pqe4cFl5sk9beRUG3F6n3X4ib7NdfaMJQelObQ9iPjdp/g5qI3sWa6CU
	 HONyZa2o4Mh2VoYBPy6gjVPW6ODfKtxzdOeCPeZXNDJXVuqArcuLgzHyw1hkL3lG7m+94
	 9uFgYMbkhpzf8QT7fC48qv/cYh/cBzWjOS4p61c7miivr8ehdsz+3Y/OXyEYDIAYIerPh
	 RcvcL6/9nYsjZYqdaT69RxeLJ+9mhigw+0c3P3OrLGTOJn4pakBfXHsJALE50MmSEOaCZ
	 GKubcTN+lSb+KKLVXgAyaE1jXVLo4Rf2r7EeuUkV/aUx6OxhbnkRIn7XgSIwnlvPyqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VM2f+unc;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB6D606A31F;
	Wed, 30 Dec 2026 16:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VM2f+unc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648382; x=1830184382;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Ggs3B6aOyEJbSEqeI3O3G09EU8LG+FZ2NiT9LBKYER0=;
  b=VM2f+uncY6cLQUPUH8ToV5su2dv+3CkHaHbBRHUCdI5lrzorNEz+58UR
   0lNfvnw9X4aNUvWvnjDYP8PJ5Vlk8VZ/MNvWKyYSdUD8JFXZ87YH++G4q
   ynw6qnpoDvFhep+lWRH5nF+xauF8wWxnKjA+XjbVXCq0eh7IlfJXOPYW/
   +QrtGKtnsMKLpqVeMlx9f2NAcP/JQyw56Si3S5YGcN439sA8GoyiK4SkD
   egbZcXuFytL/a06moW9wC/z2gmeBvKVdJllSM1LKCG8WFL0rRmzKEy3rq
   3Hgv8GoS4uOTHqFdYFQfV8fbdQQ0xlhmfVjdkJQy/Da6dbbSsKNYKYM/f
   Q==;
X-CSE-ConnectionGUID: JUJdP6DdRcK5vAMxH3mvJQ==
X-CSE-MsgGUID: wEHnIwFNTHC31gwNAWtQhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492657"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492657"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:02 -0800
X-CSE-ConnectionGUID: /NAZETVuSZyV0vGgdGzE2A==
X-CSE-MsgGUID: 3KnlTnNpRziDluL+p1VLJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690386"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:01 -0800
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
Subject: [PATCH v2 00/23] perf/x86/intel/uncore: Assorted fixes and Lunar Lake cNCU
Date: Wed, 30 Dec 2026 09:19:54 -0700
Message-ID: <20261230162017.511945-1-zide.chen@intel.com>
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

6. Skip offline dies in topology discovery (Patch 17):
   # cat /sys/bus/event_source/devices/uncore_upi_0/die0
   With Socket 1 offline, displays the active socket's mapping instead
   of reporting "No such file or directory".

Changes in v2
=============

- Reordered patch 16 ahead of patch 17 to prevent intermediate commits
  from exposing bogus 0000:00 attributes during bisection.
- Minor code comment and commit message cleanups across the series.
- Collected Reviewed-by tags from Dapeng Mi.

v1: https://lore.kernel.org/linux-perf-users/20261218025839.6536-1-zide.chen@intel.com/T/#m29ddbb04bf4c43954ea6b86b9725df92808b5f9e

Notes
=====

There are more Intel uncore fixes in the pipeline:
- Another miscellaneous bug fixes series.
- Memory leak and device lifecycle fixes.
- Code cleanup series expected to cut ~300 LOC.

base-commit: d3d51ef346fbc48a34b08a2e551a1fcb0bff7a52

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
  perf/x86/intel/uncore: Fix DMR free-running box bounds check
  perf/x86/intel/uncore: Fix uncore_type_max_boxes() calculation
  perf/x86/intel/uncore: Fix pci2phy_map for offline dies
  perf/x86/intel/uncore: Bound die IDs against uncore_max_dies()
  perf/x86/intel/uncore: Use uncore_die_is_valid() helper
  perf/x86/intel/uncore: Hide unpopulated IIO topology attributes
  perf/x86/intel/uncore: Skip offline dies in topology discovery
  perf/x86/intel/uncore: Fix pmu_alloc_topology() cleanup
  perf/x86/intel/uncore: Fix untyped topology allocation size
  perf/x86/intel/uncore: Reject generic events on fixed-only PMUs
  perf/x86/intel/uncore: Initialize global control PMUs first
  perf/x86/intel/uncore: Drop redundant CBOX ops for Panther Lake
  perf/x86/intel/uncore: Add cNCU fixed clock PMU for Lunar Lake

 arch/x86/events/intel/uncore.c           |  19 ++-
 arch/x86/events/intel/uncore.h           |   5 +
 arch/x86/events/intel/uncore_discovery.c |   6 +-
 arch/x86/events/intel/uncore_discovery.h |   2 +
 arch/x86/events/intel/uncore_nhmex.c     |   4 +-
 arch/x86/events/intel/uncore_snb.c       |  36 ++----
 arch/x86/events/intel/uncore_snbep.c     | 155 ++++++++++++-----------
 7 files changed, 114 insertions(+), 113 deletions(-)

-- 
2.56.1

