Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917134;
	b=r8+WH3EeMXUeUzW9d/9p/ZenjbUnXdGPL390uQbiZDGmd1vtbc9MP+bOHTYoVsYMQt5p
	 +IheExdi1WgvbDzz9H015YFGblkFSRDPQbkR1GiqtpWuVJHT0zIQ64Pn7/m1XzskAWrxL
	 X7dS4rinKtqdrdNS+au9nwa6FXx6Jy3cGuS/pLrW6CdtH0cIN3mK9t7MshWek1X0GhcLm
	 qiVOnY+Ee3CSYg/nkODC3pwgwuZGGTu5yCg7h2C8baL1pDxyHxmu8pjK07kNoOJC13y3o
	 tRClK8xiRXzrReIJ/spSaaPEOc5XgWEowKd72vj1vKZOX3C48n4nojuWLj85kwGFQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=nLn+qqDQsMZYR0LStWxAdi60L9YErMAnNtRNoq/fIXw=;
	b=uiHxLE3KUSL9LxjPQv0H6iecSxQuVjDQgcCIMrYSNjmXWpQSAkClOI08z2m/fmmzHnmI
	 Ky+gwJo9wjh7ll244/rS7AgeYq2y0j7BhFivPkhqJFpaZGphoY+uOMwzL77VSYgurAcn8
	 VQ5AOZ5zUktBk/89ovk1mZExPeAHmTeA9wwhY5GCOYpJ28dyt6S0y1fFkpHGYI62bwAfJ
	 eVrR8SnreFCWgM8vxSt5lD3ndyBUb8XcOLNxmaRcM09GurNxHrirUzYWiTPsB6Vtr/kLA
	 IvXSfCuuacNTR6wXcmSKxHJHIy4Uq9Y2FSLXpuh6EIKIoT48n9Mduuvtu5iehF6HWrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="CtYy/scp";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74213606A6A9
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74213606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CtYy/scp
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so679155f8f.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796917132; x=1797521932; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLn+qqDQsMZYR0LStWxAdi60L9YErMAnNtRNoq/fIXw=;
        b=CtYy/scpR6Ws6ZRDeApp1x7PTgisIydTGVrhdzqL7VkjXsWFDonqZWeUlapCiWGQFw
         ZM/wZ2g5ATCaR65cJOywsJ2RedZDOGibP2q/1y8KBnJeSyDpmVfSsMqi3tnccl6ErjJW
         thlfo+rdSSotbrljFQ0MAQEQmwnaGWj1LAXwN3VUdVK+CaQome+HufB/Dja5HTQJay3q
         Hq5pHLY1aPjeSjREHamWamAIx79DGMaoTgp8CVr8s5B8ijvpwhuXDo96G+Gvf90pERw1
         Ea0TGrjybPKvbwGgqEERe2J3awQbQ+hankiNjO5Z33ib9UAC8K6jrOuDFlVZkaNqt0XU
         +TtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917132; x=1797521932;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nLn+qqDQsMZYR0LStWxAdi60L9YErMAnNtRNoq/fIXw=;
        b=pQoTLpGEgbWUifwnZ8TBymQFhs+lMl2gBg5ggh1du7GcoINLKZTcjuoQQ7iIMbdrMp
         tRfA7XVcsTku9z7XYbKyZYGeQtDZ0j+cLjsCjg4JpedknsyNIO5U0ybKvubLG1ebGVRU
         Ukc3J3r2R6Rt7bWu535Alj+n4flyaOf6k8bFmIc7bPMRdW6O+sVt9P33I0D9knHZoG5D
         Jjx0e45vPrnPRlJxH+XvFDiwJ9BDgl4ToYX2mRizlioGaQxyLdmC/dPPOCMBGuGmVwc5
         DluKIzrDvtlsEeDp5kAxeJz18YOQ03E13xAxfn75GuD2ZenPqBiZz0BJpSuh3NaJdGRS
         JWHw==
X-Gm-Message-State: APuU4Z+3X5jvfDsWe2ETCfh2sLimjoI2gKqtaiudJxSUDqtBzx5kjy+w
	ZSDbg1a6BsF1HfG1aHCl44JQd9O9fzvehWCPEDqi0zrxVRcXaI+sekOTApPfSLKhAoo=
X-Gm-Gg: AZFdTZcqibge78Ssb6wZTriri74ZAJX0GsHuoPKLaemlZDzUG2AWnAND4493Z9cKm/A
	SX0h95vzRQew9TwkXVG9wXuqocE1/mrMcPSbYcFAohsS7+OusKiYxh9m/D+sHyfMIRDbzBkw9tP
	t3weAxc8cMHBPqruDptmlgrEwg3tK051TUV45RE9zQafKCmjAYg5aP0b/Zgo2CfVPQtUowL28dc
	q2usiY43sNfmIMSfFRP1MasHYz3T/rSiJjoXe6T+H5xHEr1rbuqXaZOKd3DemJQ2+YiswsATwgM
	sGqLyso6/jcWjvAcuF91gZWlzmBnC1N6sxjBR7mRDID4ohgyZEZlEw2oZLrdbyJvWu/u2KqJ9BG
	z7khIkiFWH9BG1ProMp1mufvYaona2ipa5K/AtMiaoeIlb27gCGP9EIPnlJJrXqVI3d9Oad29cS
	CCY0TYsZyweoIDt63+jXom5d8WX3OK1aVMrOoMefpcvc9pnhT4KgADcnaqsZYRs+xP3llA4hkO8
	8Q0HD+RNWuWTFig4jPLQX7uVOxwsC1Pj8N5jLeo+6lQuNTdP2jNZm3XafNYZ0y7wVU4xA7BWKb4
	z3R8UDW9u6CWbtGbrNnvLZFeHkHpSt0F
X-Received: by 2002:a05:600c:1988:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bc19d60831mr58929455e9.6.1796917131423;
        Thu, 10 Dec 2026 07:38:51 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm14372511f8f.5.2026.12.10.07.38.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:38:51 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 15:38:32 +0000
Subject: [PATCH 03/13] perf vendor events arm64: Update N3 events and
 metrics
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-james-perf-c1-events-v1-3-cd73d5864fa1@linaro.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
In-Reply-To: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
To: Leo Yan <leo.yan@arm.com>, John Garry <john.garry@linux.dev>, 
 Mike Leach <mike.leach@arm.com>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Update using the latest data from the telemetry-solution repo [1] which
mostly adds clarifications to event descriptions and fixes a typo in the
backend_mem_store_bound metric description.

The following command was used to generate this commit:

$ telemetry-solution/tools/perf_json_generator/generate.py \
  tools/perf/ --telemetry-files \
  telemetry-solution/data/pmu/cpu/specifications/neoverse/neoverse_n3_r0p0_pmu.json

[1]: https://gitlab.arm.com/telemetry-solution/telemetry-solution

Signed-off-by: James Clark <james.clark@linaro.org>
---
 .../arch/arm64/arm/neoverse-n3/l1d_cache.json      | 10 +++++-----
 .../arch/arm64/arm/neoverse-n3/l1i_cache.json      |  2 +-
 .../arch/arm64/arm/neoverse-n3/l2_cache.json       | 22 +++++++++++-----------
 .../arch/arm64/arm/neoverse-n3/l3_cache.json       |  6 +++---
 .../arch/arm64/arm/neoverse-n3/ll_cache.json       |  6 +++---
 .../arch/arm64/arm/neoverse-n3/memory.json         |  4 ++--
 .../arch/arm64/arm/neoverse-n3/metrics.json        |  2 +-
 .../arch/arm64/arm/neoverse-n3/stall.json          | 14 +++++++-------
 .../pmu-events/arch/arm64/arm/neoverse-n3/tlb.json |  6 +++---
 9 files changed, 36 insertions(+), 36 deletions(-)

diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l1d_cache.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l1d_cache.json
index ee04d9fe1a70..d264ccef718a 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l1d_cache.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l1d_cache.json
@@ -1,7 +1,7 @@
 [
     {
         "ArchStdEvent": "L1D_CACHE_REFILL",
-        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed load or store operations that missed in the level 1 data cache. This event only counts one event per cache line."
+        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed load or store operations that missed in the level 1 data cache. This event only counts one event per cache line. Since the caches are write-back only for this processor, there are no write-through cache accesses."
     },
     {
         "ArchStdEvent": "L1D_CACHE",
@@ -9,11 +9,11 @@
     },
     {
         "ArchStdEvent": "L1D_CACHE_WB",
-        "PublicDescription": "Counts write-backs of dirty data from the L1 data cache to the L2 cache. This occurs when either a dirty cache line is evicted from L1 data cache and allocated in the L2 cache or dirty data is written to the L2 and possibly to the next level of cache. This event counts both victim cache line evictions and cache write-backs from snoops or cache maintenance operations. The following cache operations are not counted:\n\n1. Invalidations which do not result in data being transferred out of the L1 (such as evictions of clean data),\n2. Full line writes which write to L2 without writing L1, such as write streaming mode."
+        "PublicDescription": "Counts write-backs of dirty data from the L1 data cache to the L2 cache. This occurs when either a dirty cache line is evicted from L1 data cache and allocated in the L2 cache or dirty data is written to the L2 and possibly to the next level of cache. This event counts both victim cache line evictions and cache write-backs from snoops or cache maintenance operations. The following cache operations are not counted:\n\n1. Invalidations which do not result in data being transferred out of the L1 (such as evictions of clean data),\n2. Full line writes which write to L2 without writing L1, such as write streaming mode. This event is the sum of the L1D_CACHE_WB_CLEAN and L1D_CACHE_WB_VICTIM events."
     },
     {
         "ArchStdEvent": "L1D_CACHE_LMISS_RD",
-        "PublicDescription": "Counts cache line refills into the level 1 data cache from any memory read operations, that incurred additional latency."
+        "PublicDescription": "Counts cache line refills into the level 1 data cache from any memory read operations, that incurred additional latency. Counts same as L1D_CACHE_REFILL_RD on this CPU."
     },
     {
         "ArchStdEvent": "L1D_CACHE_RD",
@@ -21,7 +21,7 @@
     },
     {
         "ArchStdEvent": "L1D_CACHE_WR",
-        "PublicDescription": "Counts level 1 data cache accesses generated by store operations. This event also counts accesses caused by a DC ZVA (data cache zero, specified by virtual address) instruction. Near atomic operations that resolve in the CPUs caches count as a write access and read access."
+        "PublicDescription": "Counts level 1 data cache accesses generated by store operations. This event also counts accesses caused by a DC ZVA (data cache zero, specified by virtual address) instruction. Near atomic operations that resolve in the CPUs caches count as a write access and read access. This event is a subset of the L1D_CACHE event, except this event only counts memory-write operations."
     },
     {
         "ArchStdEvent": "L1D_CACHE_REFILL_INNER",
@@ -37,7 +37,7 @@
     },
     {
         "ArchStdEvent": "L1D_CACHE_RW",
-        "PublicDescription": "Counts level 1 data demand cache accesses from any load or store operation. Near atomic operations that resolve in the CPUs caches counts as both a write access and read access."
+        "PublicDescription": "Counts level 1 data demand cache accesses from any load or store operation. Near atomic operations that resolve in the CPUs caches counts as both a write access and read access. This event is implemented as L1D_CACHE_RD + L1D_CACHE_WR"
     },
     {
         "ArchStdEvent": "L1D_CACHE_HWPRF",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l1i_cache.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l1i_cache.json
index 633f1030359d..f4f60e3140ed 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l1i_cache.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l1i_cache.json
@@ -9,6 +9,6 @@
     },
     {
         "ArchStdEvent": "L1I_CACHE_LMISS",
-        "PublicDescription": "Counts cache line refills into the level 1 instruction cache, that incurred additional latency."
+        "PublicDescription": "Counts cache line refills into the level 1 instruction cache, that incurred additional latency. Counts the same as L1I_CACHE_REFILL in this CPU."
     }
 ]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l2_cache.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l2_cache.json
index e6cce710c560..6074e468a62c 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l2_cache.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l2_cache.json
@@ -1,15 +1,15 @@
 [
     {
         "ArchStdEvent": "L2D_CACHE",
-        "PublicDescription": "Counts accesses to the level 2 cache due to data accesses. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the first level data cache or translation resolutions due to accesses. This event also counts write back of dirty data from level 1 data cache to the L2 cache."
+        "PublicDescription": "Counts accesses to the level 2 cache due to data accesses. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the first level data cache or translation resolutions due to accesses. This event also counts write back of dirty data from level 1 data cache to the L2 cache. This event is the sum of the L2D_CACHE_RD, L2D_CACHE_WR, and L2D_CACHE_PRF events."
     },
     {
         "ArchStdEvent": "L2D_CACHE_REFILL",
-        "PublicDescription": "Counts cache line refills into the level 2 cache. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts cache line refills into the level 2 cache. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event is the sum of L2D_CACHE_REFILL_RD, L2D_CACHE_REFILL_WR, L2D_CACHE_REFILL_PRF events."
     },
     {
         "ArchStdEvent": "L2D_CACHE_WB",
-        "PublicDescription": "Counts write-backs of data from the L2 cache to outside the CPU. This includes snoops to the L2 (from other CPUs) which return data even if the snoops cause an invalidation. L2 cache line invalidations which do not write data outside the CPU and snoops which return data from an L1 cache are not counted. Data would not be written outside the cache when invalidating a clean cache line."
+        "PublicDescription": "Counts write-backs of data from the L2 cache to outside the CPU. This includes snoops to the L2 (from other CPUs) which return data even if the snoops cause an invalidation. L2 cache line invalidations which do not write data outside the CPU and snoops which return data from an L1 cache are not counted. Data would not be written outside the cache when invalidating a clean cache line. This event is the sum of the L2D_CACHE_WB_VICTIM and L2D_CACHE_WB_CLEAN events."
     },
     {
         "ArchStdEvent": "L2D_CACHE_ALLOCATE",
@@ -25,27 +25,27 @@
     },
     {
         "ArchStdEvent": "L2D_CACHE_RD",
-        "PublicDescription": "Counts level 2 data cache accesses due to memory read operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts level 2 data cache accesses due to memory read operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event is a subset of the L2D_CACHE event, but this event only counts memory read operations."
     },
     {
         "ArchStdEvent": "L2D_CACHE_WR",
-        "PublicDescription": "Counts level 2 cache accesses due to memory write operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts level 2 cache accesses due to memory write operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event is a subset of the L2D_CACHE event, but this event only counts memory write operations."
     },
     {
         "ArchStdEvent": "L2D_CACHE_REFILL_RD",
-        "PublicDescription": "Counts refills for memory accesses due to memory read operation counted by L2D_CACHE_RD. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts refills for memory accesses due to memory read operation counted by L2D_CACHE_RD. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event is a subset of the L2D_CACHE_REFILL event. This event does not count L2 refills caused by stashes into L2."
     },
     {
         "ArchStdEvent": "L2D_CACHE_REFILL_WR",
-        "PublicDescription": "Counts refills for memory accesses due to memory write operation counted by L2D_CACHE_WR. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts refills for memory accesses due to memory write operation counted by L2D_CACHE_WR. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event does not count on this CPU"
     },
     {
         "ArchStdEvent": "L2D_CACHE_WB_VICTIM",
-        "PublicDescription": "Counts evictions from the level 2 cache because of a line being allocated into the L2 cache."
+        "PublicDescription": "Counts evictions from the level 2 cache because of a line being allocated into the L2 cache. This event is a subset of the L2D_CACHE_WB event."
     },
     {
         "ArchStdEvent": "L2D_CACHE_WB_CLEAN",
-        "PublicDescription": "Counts write-backs from the level 2 cache that are a result of either:\n\n1. Cache maintenance operations,\n\n2. Snoop responses or,\n\n3. Direct cache transfers to another CPU due to a forwarding snoop request."
+        "PublicDescription": "Counts write-backs from the level 2 cache that are a result of either:\n\n1. Cache maintenance operations,\n\n2. Snoop responses or,\n\n3. Direct cache transfers to another CPU due to a forwarding snoop request. This event is a subset of the L2D_CACHE_WB event."
     },
     {
         "ArchStdEvent": "L2D_CACHE_INVAL",
@@ -53,7 +53,7 @@
     },
     {
         "ArchStdEvent": "L2D_CACHE_LMISS_RD",
-        "PublicDescription": "Counts cache line refills into the level 2 unified cache from any memory read operations that incurred additional latency."
+        "PublicDescription": "Counts cache line refills into the level 2 unified cache from any memory read operations that incurred additional latency. Counts the same as L2D_CACHE_REFILL_RD in this CPU"
     },
     {
         "ArchStdEvent": "L2I_CACHE_LMISS",
@@ -61,7 +61,7 @@
     },
     {
         "ArchStdEvent": "L2D_CACHE_RW",
-        "PublicDescription": "Counts level 2 cache demand accesses from any load/store operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts level 2 cache demand accesses from any load/store operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event is the sum of the L2D_CACHE_RD and L2D_CACHE_WR events."
     },
     {
         "ArchStdEvent": "L2I_CACHE_RD",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l3_cache.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l3_cache.json
index 8fe51a628419..c6408d29b070 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l3_cache.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/l3_cache.json
@@ -5,11 +5,11 @@
     },
     {
         "ArchStdEvent": "L3D_CACHE_REFILL",
-        "PublicDescription": "Counts level 3 accesses that receive data from outside the L3 cache."
+        "PublicDescription": "Counts level 3 accesses that receive data from outside the L3 cache. This is implemented as the sum of L3D_CACHE_MISS and L3D_CACHE_REFILL_PRFM"
     },
     {
         "ArchStdEvent": "L3D_CACHE",
-        "PublicDescription": "Counts level 3 cache accesses. Level 3 cache is a unified cache for data and instruction accesses. Accesses are for misses in the lower level caches or translation resolutions due to accesses."
+        "PublicDescription": "Counts level 3 cache accesses. Level 3 cache is a unified cache for data and instruction accesses. Accesses are for misses in the lower level caches or translation resolutions due to accesses. This is implemented as the sum of L3D_CACHE_RD, L3D_CACHE_PRFM and L3D_CACHE_ALLOCATE."
     },
     {
         "ArchStdEvent": "L3D_CACHE_RD",
@@ -17,7 +17,7 @@
     },
     {
         "ArchStdEvent": "L3D_CACHE_LMISS_RD",
-        "PublicDescription": "Counts any cache line refill into the level 3 cache from memory read operations that incurred additional latency."
+        "PublicDescription": "Counts any cache line refill into the level 3 cache from memory read operations that incurred additional latency. This event counts the same as L3D_CACHE_REFILL for this CPU."
     },
     {
         "ArchStdEvent": "L3D_CACHE_MISS",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/ll_cache.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/ll_cache.json
index c9259682d39e..40a20218feff 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/ll_cache.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/ll_cache.json
@@ -1,7 +1,7 @@
 [
     {
         "ArchStdEvent": "LL_CACHE",
-        "PublicDescription": "Counts transactions that were returned from outside the core cluster. This event counts transactions for external last level cache when the system register CPUECTLR.EXTLLC bit is set, otherwise it counts transactions for L3 cache."
+        "PublicDescription": "Counts transactions that were returned from outside the core cluster. This event counts transactions for external last level cache when the system register CPUECTLR.EXTLLC bit is set."
     },
     {
         "ArchStdEvent": "LL_CACHE_MISS",
@@ -9,11 +9,11 @@
     },
     {
         "ArchStdEvent": "LL_CACHE_RD",
-        "PublicDescription": "Counts read transactions that were returned from outside the core cluster. This event counts for external last level cache  when the system register CPUECTLR.EXTLLC bit is set, otherwise it counts for the L3 cache. This event counts read transactions returned from outside the core if those transactions are either hit in the system level cache or missed in the SLC and are returned from any other external sources."
+        "PublicDescription": "Counts read transactions that were returned from outside the core cluster. This event counts for external last level cache  when the system register CPUECTLR.EXTLLC bit is set. This event counts read transactions returned from outside the core if those transactions are either hit in the system level cache or missed in the SLC and are returned from any other external sources. This event counts the same as the L3D_CACHE event if CPUECTLR.EXTLLC bit is not set. This event is a superset of the LL_CACHE_MISS_RD event."
     },
     {
         "ArchStdEvent": "LL_CACHE_MISS_RD",
-        "PublicDescription": "Counts read transactions that were returned from outside the core cluster but missed in the system level cache. This event counts for external last level cache when the system register CPUECTLR.EXTLLC bit is set, otherwise it counts for L3 cache. This event counts read transactions returned from outside the core if those transactions are missed in the System level Cache. The data source of the transaction is indicated by a field in the CHI transaction returning to the CPU. This event does not count reads caused by cache maintenance operations."
+        "PublicDescription": "Counts read transactions that were returned from outside the core cluster but missed in the system level cache. This event counts for external last level cache when the system register CPUECTLR.EXTLLC bit is set. This event counts read transactions returned from outside the core if those transactions are missed in the System level Cache. The data source of the transaction is indicated by a field in the CHI transaction returning to the CPU. This event does not count reads caused by cache maintenance operations. This event counts the same as the L3D_CACHE_REFILL event if CPUECTLR.EXTLLC bit is not set. This event is a subset of the LL_CACHE_RD event."
     },
     {
         "ArchStdEvent": "LL_CACHE_REFILL",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/memory.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/memory.json
index f19204a5faae..6cbd7f8768ae 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/memory.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/memory.json
@@ -1,7 +1,7 @@
 [
     {
         "ArchStdEvent": "MEM_ACCESS",
-        "PublicDescription": "Counts memory accesses issued by the CPU load store unit, where those accesses are issued due to load or store operations. This event counts memory accesses no matter whether the data is received from any level of cache hierarchy or external memory. If memory accesses are broken up into smaller transactions than what were specified in the load or store instructions, then the event counts those smaller memory transactions."
+        "PublicDescription": "Counts memory accesses issued by the CPU load store unit, where those accesses are issued due to load or store operations. This event counts memory accesses no matter whether the data is received from any level of cache hierarchy or external memory. If memory accesses are broken up into smaller transactions than what were specified in the load or store instructions, then the event counts those smaller memory transactions. Memory accesses generated by the following instructions or activity are not counted:  Instruction fetches, Cache maintenance\ninstructions, Translation table walks or prefetches, Memory prefetch operations. This event counts the sum of the MEM_ACCESS_RD and MEM_ACCESS_WR events."
     },
     {
         "ArchStdEvent": "REMOTE_ACCESS",
@@ -9,7 +9,7 @@
     },
     {
         "ArchStdEvent": "MEM_ACCESS_RD",
-        "PublicDescription": "Counts memory accesses issued by the CPU due to load operations. The event counts any memory load access, no matter whether the data is received from any level of cache hierarchy or external memory. The event also counts atomic load operations. If memory accesses are broken up by the load/store unit into smaller transactions that are issued by the bus interface, then the event counts those smaller transactions."
+        "PublicDescription": "Counts memory accesses issued by the CPU due to load operations. The event counts any memory load access, no matter whether the data is received from any level of cache hierarchy or external memory. The event also counts atomic load operations. If memory accesses are broken up by the load/store unit into smaller transactions that are issued by the bus interface, then the event counts those smaller transactions. The following instructions are not counted: 1) Instruction fetches, 2) Cache maintenance instructions,\n3) Translation table walks or prefetches, 4) Memory prefetch operations. This event is a subset of the MEM_ACCESS event\nbut the event only counts memory-read operations."
     },
     {
         "ArchStdEvent": "MEM_ACCESS_WR",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/metrics.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/metrics.json
index eb3a35f244e7..bc343fb7d7ed 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/metrics.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/metrics.json
@@ -54,7 +54,7 @@
     {
         "MetricName": "backend_mem_store_bound",
         "MetricExpr": "STALL_BACKEND_ST / STALL_BACKEND_MEMBOUND * 100",
-        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend due to memory write pending caused by stores stalled in the pre-commit stage.",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to memory write pending caused by stores stalled in the pre-commit stage.",
         "MetricGroup": "Topdown_Backend",
         "ScaleUnit": "1percent of cycles"
     },
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/stall.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/stall.json
index 51cda27880b9..003de6d77002 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/stall.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/stall.json
@@ -1,7 +1,7 @@
 [
     {
         "ArchStdEvent": "STALL_FRONTEND",
-        "PublicDescription": "Counts cycles when frontend could not send any micro-operations to the rename stage because of frontend resource stalls caused by fetch memory latency or branch prediction flow stalls. STALL_FRONTEND_SLOTS counts SLOTS during the cycle when this event counts."
+        "PublicDescription": "Counts cycles when frontend could not send any micro-operations to the rename stage because of frontend resource stalls caused by fetch memory latency or branch prediction flow stalls. STALL_FRONTEND_SLOTS counts SLOTS during the cycle when this event counts. STALL_SLOT_FRONTEND will count SLOTS when this event is counted on this CPU."
     },
     {
         "ArchStdEvent": "STALL_BACKEND",
@@ -9,23 +9,23 @@
     },
     {
         "ArchStdEvent": "STALL",
-        "PublicDescription": "Counts cycles when no operations are sent to the rename unit from the frontend or from the rename unit to the backend for any reason (either frontend or backend stall). This event is the sum of STALL_FRONTEND and STALL_BACKEND"
+        "PublicDescription": "Counts cycles when no operations are sent to the rename unit from the frontend or from the rename unit to the backend for any reason (either frontend or backend stall). This event is the sum of STALL_FRONTEND and STALL_BACKEND STALL is a sum of STALL_FRONTEND and STALL_BACKEND on this CPU"
     },
     {
         "ArchStdEvent": "STALL_SLOT_BACKEND",
-        "PublicDescription": "Counts slots per cycle in which no operations are sent from the rename unit to the backend due to backend resource constraints. STALL_BACKEND counts during the cycle when STALL_SLOT_BACKEND counts at least 1."
+        "PublicDescription": "Counts slots per cycle in which no operations are sent from the rename unit to the backend due to backend resource constraints. STALL_BACKEND counts during the cycle when STALL_SLOT_BACKEND counts at least 1. STALL_BACKEND counts during the cycle when STALL_SLOT_BACKEND is SLOTS"
     },
     {
         "ArchStdEvent": "STALL_SLOT_FRONTEND",
-        "PublicDescription": "Counts slots per cycle in which no operations are sent to the rename unit from the frontend due to frontend resource constraints."
+        "PublicDescription": "Counts slots per cycle in which no operations are sent to the rename unit from the frontend due to frontend resource constraints. STALL_FRONTEND counts during the cycle when STALL_SLOT_FRONTEND is SLOTS"
     },
     {
         "ArchStdEvent": "STALL_SLOT",
-        "PublicDescription": "Counts slots per cycle in which no operations are sent to the rename unit from the frontend or from the rename unit to the backend for any reason (either frontend or backend stall). STALL_SLOT is the sum of STALL_SLOT_FRONTEND and STALL_SLOT_BACKEND."
+        "PublicDescription": "Counts slots per cycle in which no operations are sent to the rename unit from the frontend or from the rename unit to the backend for any reason (either frontend or backend stall). STALL_SLOT is the sum of STALL_SLOT_FRONTEND and STALL_SLOT_BACKEND. STALL_SLOT is a sum of STALL_SLOT_FRONTEND and STALL_SLOT_BACKEND on this CPU"
     },
     {
         "ArchStdEvent": "STALL_BACKEND_MEM",
-        "PublicDescription": "Counts cycles when the backend is stalled because there is a pending demand load request in progress in the last level core cache."
+        "PublicDescription": "Counts cycles when the backend is stalled because there is a demand data miss in the last level core cache."
     },
     {
         "ArchStdEvent": "STALL_FRONTEND_MEMBOUND",
@@ -61,7 +61,7 @@
     },
     {
         "ArchStdEvent": "STALL_BACKEND_L1D",
-        "PublicDescription": "Counts cycles when the backend is stalled because there is a pending demand load request in progress in the level 1 data cache."
+        "PublicDescription": "Counts cycles when the backend is stalled because there is a demand data miss in the level 1 data cache."
     },
     {
         "ArchStdEvent": "STALL_BACKEND_TLB",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/tlb.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/tlb.json
index c7aa89c2f19f..d3db524a2611 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/tlb.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/tlb.json
@@ -13,7 +13,7 @@
     },
     {
         "ArchStdEvent": "L1I_TLB",
-        "PublicDescription": "Counts level 1 instruction TLB accesses, whether the access hits or misses in the TLB. This event counts both demand accesses and prefetch or preload generated accesses."
+        "PublicDescription": "Counts level 1 instruction TLB accesses, whether the access hits or misses in the TLB. This event counts both demand accesses and prefetch or preload generated accesses. This event is a superset of the L1I_TLB_REFILL event."
     },
     {
         "ArchStdEvent": "L2D_TLB_REFILL",
@@ -25,11 +25,11 @@
     },
     {
         "ArchStdEvent": "DTLB_WALK",
-        "PublicDescription": "Counts number of demand data translation table walks caused by a miss in the L2 TLB and performing at least one memory access. Translation table walks are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD. Note that partial translations that cause a translation table walk are also counted. Also note that this event counts walks triggered by software preloads, but not walks triggered by hardware prefetchers, and that this event does not count walks triggered by TLB maintenance operations."
+        "PublicDescription": "Counts number of demand data translation table walks caused by a miss in the L2 TLB and performing at least one memory access. Translation table walks are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD. Note that partial translations that cause a translation table walk are also counted. Also note that this event counts walks triggered by software preloads, but not walks triggered by hardware prefetchers, and that this event does not count walks triggered by TLB maintenance operations. This event does not include prefetches."
     },
     {
         "ArchStdEvent": "ITLB_WALK",
-        "PublicDescription": "Counts number of instruction translation table walks caused by a miss in the L2 TLB and performing at least one memory access. Translation table walks are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD. Note that partial translations that cause a translation table walk are also counted. Also note that this event does not count walks triggered by TLB maintenance operations."
+        "PublicDescription": "Counts number of instruction translation table walks caused by a miss in the L2 TLB and performing at least one memory access. Translation table walks are counted even if the translation ended up taking a translation fault for reasons different than EPD, E0PD and NFD. Note that partial translations that cause a translation table walk are also counted. Also note that this event does not count walks triggered by TLB maintenance operations. This event does not include prefetches."
     },
     {
         "ArchStdEvent": "DTLB_WALK_PERCYC",

-- 
2.43.0

