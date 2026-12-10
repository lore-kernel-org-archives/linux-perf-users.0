Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917136;
	b=SoFinXQNZgw6fnaWBhFR1Gs2BvTLTiWAzXOO8jaz7xqGajkA98b+3PpYUjP2XCGUSfCg
	 dkQ7LcuGPq9MA2Vx8idvcxMaC9J2j735tWmwhX8mu2dtdJueianGZtO0xeHwzInMK/b07
	 2Eb7N0aqfNYatlzNN7RfqZgckwb2+XOyTTikuWrImm/ndpG7vQ4R7LzBO7IcSRhiP4ZK0
	 2n2gB+Z7s/OKPPMMrRaTvKsDbF0EmBEtYihPN4aVnqV6O4s0LKEcUY7gAP1nGSrQV9hYM
	 rUuVhsM2W54glHtqnbH7FzhtH0wWNRzr/S9MlhFdvxfoaJQUmeoRqG1ubLW6rRrdevg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fqDrihKP01UXyfBV1I3R49jYEjB0ICEpmxtYJH1VUwo=;
	b=NlwsT89lAYpLZlnzxfncqm8hMrJSOV5/kXA8eMCuhVjfJiBHosQ7dNy3IEH/wkRo/wQT
	 Xfs34foCJx8SmoaJes23giUzfgU7KJnbxVDTPbxqjZkxUk5me04rDtxucc2oPmM+Wyx24
	 Ob3lmk1ikYqELJopIbwtPDsWWj+Ym9vO3fyyERv2VWCu3X0HU29f1CeEKY4YMxJirgzQ4
	 gGv/TmNuhgkmJmTwQShWiQN1e/eDvxr3Ucn5Mfv8z3C/mel/nL9B+zo81LQefvPJsFk+1
	 0hFSu2P93MOD4bXnXBjuQ00/dHQco+LygzYGA9WLlZigdKX39JjWKR1W2DgRPOrgzBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xh6aATnQ;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA17606A6A7
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA17606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xh6aATnQ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so726312f8f.3
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796917133; x=1797521933; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fqDrihKP01UXyfBV1I3R49jYEjB0ICEpmxtYJH1VUwo=;
        b=xh6aATnQ6kgAIe36WQ8bq19qTq6R10STL49BAuJQ8EewoQ5jac9a9p0gD/Sscx2UXY
         /WLzkRm5oYEEpa2ZVdnsZ2qAr4mTlS+sEbb5WnkVkoRvnAObTAjvvrSW4a0ZygRYV0nT
         w7EgjwBeM6ZWdX4W/ZKzt5mkXrShOdTyy/Jck9zZwoNXZnVBSYn3wavxfBL1NfQEl/39
         EBvQ5USIWHWLEZDYNDjVtHyhaJ5ABwegamMQZwSEfrMZz7Sos4pnFC8MqW87kTQDssaY
         jVC9frTcpa+mHgxqNNqVQtRvgV+QfwOIjpB72C9GZExv13XQ6NyqFa7m3zbpULrQXdsC
         GYqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917133; x=1797521933;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fqDrihKP01UXyfBV1I3R49jYEjB0ICEpmxtYJH1VUwo=;
        b=duHOIJmyz+wEBg1fABPWJRfEM+63kDWEL+1hjsuj52bNRvT0Qp+tctiliGxNfC3ba1
         Buw3pzMGkT5YVesmb3NM+JzpytMf/C/wqCGwC5g7YEXpVI1ST/CDBmFZuTmvZDXYLiiv
         KY+aDE9A6rQaKBPDOHPQCKXmixCCII3eD6dZRUZDf7MtpRMYX6l2btRdpuqrh0/rE3MW
         eMrTQ/pB2ceHhlzCZC59PMIcTQ0r2gOuimfrS17XJGCSUdhh5/AeZJnGSyOiEIaJlB/a
         3/oTI/GOLi6NuK78/abghYRsJdOtCUwMoGM3OHYAiPPTyhW8sY0CpurWamSLNK+DOBLg
         Pf3g==
X-Gm-Message-State: AB4q+uHAW2pa1axIC3sSrCvQSQpBsv9hWll6uciH4k2GN+Ut8QRUWznw
	MOpwtErLwcKWXDU6uQA3ZPiZf3Y/RShIiuTFAtKDufrnxBtjaIMBRU6L9saxXou0uFR1Dt+Pmni
	b5eVz914=
X-Gm-Gg: AZFdTZcM+U+hjxDz7lJwVQ58MjkpUlQ+47VSjcLE5EnoVcIkmKDgIajv/eDVeGPdfqd
	IdEO8U/t3tp5PFy6zTl3M4eedu74akh8g6YQDrkPHQ35xfuEyIpBehdJZD9BQTN2fgLUqgU+Yl0
	OOaiHfG/OMjPBLQmB8GQYT4NyU3rR7LBuViu+VTJ5n81iLLK7+wnfrq7XygHcs41w0MeIgAvred
	UqNLpw0u6L5PsmIycxoQ6OeRP+Q77yoEH01fPh1uM3pT4SFG2GjXkUFnbCmKCsMuAqfrhftTUhD
	1hAy7sIf/fA4VOlREPPomFkXChUsvflJru6tSLNLGuoRE0x3eGzo5Zo0QfhCyyHfVxjdUXi87bq
	cjP4/DkXUW+hgqFOgiwQXEOo7Kt3THhl/h+qIOdUuOEITkmbbtYu0zLvjBOg1OPxSj3Al9DbLTC
	SA4piGqFdBit6W5/25g7faFqrWztRSmvmvPfM6nDD/kp6egLx3Qbp35oCk3Rpl2GofAiOT8tZ3b
	6RwS3VXFLzEkPZIG5NU0u9vtX9Kf8YXJIRtfL+iI4RNp0qAnNW8TRcC9oRRSwCOHB2g8byNy3+W
	9z6jn7X939JLy6PyG8jj0nl5QLJhfzPk
X-Received: by 2002:a05:6000:2201:b0:4a6:8012:19a with SMTP id ffacd0b85a97d-4e047fecec3mr12609814f8f.22.1796917132589;
        Thu, 10 Dec 2026 07:38:52 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm14372511f8f.5.2026.12.10.07.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:38:52 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 15:38:33 +0000
Subject: [PATCH 04/13] perf vendor events arm64: Update V3 events and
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
Message-Id: <20261210-james-perf-c1-events-v1-4-cd73d5864fa1@linaro.org>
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
backend_mem_store_bound metric description. Consistently with other
cores, now events that aren't documented in the TRM are prefixed with
IMP_.

The following command was used to generate this commit:

$ telemetry-solution/tools/perf_json_generator/generate.py \
  tools/perf/ --telemetry-files \
  telemetry-solution/data/pmu/cpu/specifications/neoverse/neoverse_v3_r0p0_pmu.json

[1]: https://gitlab.arm.com/telemetry-solution/telemetry-solution

Signed-off-by: James Clark <james.clark@linaro.org>
---
 .../arch/arm64/arm/neoverse-v3/general.json        | 30 ++++++------
 .../arch/arm64/arm/neoverse-v3/l1d_cache.json      | 20 ++++----
 .../arch/arm64/arm/neoverse-v3/l1i_cache.json      |  2 +-
 .../arch/arm64/arm/neoverse-v3/l2_cache.json       | 40 ++++++++--------
 .../arch/arm64/arm/neoverse-v3/ll_cache.json       |  4 +-
 .../arch/arm64/arm/neoverse-v3/memory.json         |  6 +--
 .../arch/arm64/arm/neoverse-v3/metrics.json        |  2 +-
 .../arch/arm64/arm/neoverse-v3/spec_operation.json |  8 ++--
 .../arch/arm64/arm/neoverse-v3/stall.json          | 54 +++++++++-------------
 .../pmu-events/arch/arm64/arm/neoverse-v3/tlb.json | 24 +++++-----
 10 files changed, 93 insertions(+), 97 deletions(-)

diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/general.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/general.json
index 4d816015b8c2..0fbcda12ecc5 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/general.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/general.json
@@ -4,34 +4,34 @@
         "PublicDescription": "Counts CPU clock cycles (not timer cycles). The clock measured by this event is defined as the physical clock driving the CPU logic."
     },
     {
-        "PublicDescription": "Count of RXDAT or RXRSP responses received with indication completer fullness indicator set to 0",
+        "PublicDescription": "Counts the number of RXDAT or RXRSP responses received with a CBusy value of 0. Note that if an RXDAT flit and RXRSP flit,\nboth with a CBusy value of 0 arrive at the same time this event increments only once.",
         "EventCode": "0x198",
-        "EventName": "L2_CHI_CBUSY0",
-        "BriefDescription": "Number of RXDAT or RXRSP response received with CBusy of 0"
+        "EventName": "IMP_L2_CHI_RX_CBUSY_0",
+        "BriefDescription": "Received RXDAT or RXRSP responses, with CBusy 0"
     },
     {
-        "PublicDescription": "Count of RXDAT or RXRSP responses received with indication completer fullness indicator set to 1",
+        "PublicDescription": "Counts the number of RXDAT or RXRSP responses received with a CBusy value of 1. Note that if an RXDAT flit and RXRSP flit,\nboth with a CBusy value of 1 arrive at the same time this event increments only once.",
         "EventCode": "0x199",
-        "EventName": "L2_CHI_CBUSY1",
-        "BriefDescription": "Number of RXDAT or RXRSP response received with CBusy of 1"
+        "EventName": "IMP_L2_CHI_RX_CBUSY_1",
+        "BriefDescription": "Received RXDAT or RXRSP responses, with CBusy 1"
     },
     {
-        "PublicDescription": "Count of RXDAT or RXRSP responses received with indication completer fullness indicator set to 2",
+        "PublicDescription": "Counts the number of RXDAT or RXRSP responses received with a CBusy value of 2. Note that if an RXDAT flit and RXRSP flit,\nboth with a CBusy value of 2 arrive at the same time this event increments only once.",
         "EventCode": "0x19A",
-        "EventName": "L2_CHI_CBUSY2",
-        "BriefDescription": "Number of RXDAT or RXRSP response received with CBusy of 2"
+        "EventName": "IMP_L2_CHI_RX_CBUSY_2",
+        "BriefDescription": "Received RXDAT or RXRSP responses, with CBusy 2"
     },
     {
-        "PublicDescription": "Count of RXDAT or RXRSP responses received with indication completer fullness indicator set to 3",
+        "PublicDescription": "Counts the number of RXDAT or RXRSP responses received with a CBusy value of 3. Note that if an RXDAT flit and RXRSP flit,\nboth with a CBusy value of 3 arrive at the same time this event increments only once.",
         "EventCode": "0x19B",
-        "EventName": "L2_CHI_CBUSY3",
-        "BriefDescription": "Number of RXDAT or RXRSP response received with CBusy of 3"
+        "EventName": "IMP_L2_CHI_RX_CBUSY_3",
+        "BriefDescription": "Received RXDAT or RXRSP responses, with CBusy 3"
     },
     {
-        "PublicDescription": "Count of RXDAT or RXRSP responses received with indication completer indicating multiple cores actively making requests",
+        "PublicDescription": "Counts the number of RXDAT or RXRSP responses received with CBusy multi-threaded set. Note that if an RXDAT flit and RXRSP flit,\nboth with a CBusy multi-threaded set arrive at the same time this event increments only once.",
         "EventCode": "0x19C",
-        "EventName": "L2_CHI_CBUSY_MT",
-        "BriefDescription": "Number of RXDAT or RXRSP response received with CBusy Multi-threaded set"
+        "EventName": "IMP_L2_CHI_RX_CBUSY_MT",
+        "BriefDescription": "Received RXDAT or RXRSP responses, with CBusy multi-threaded set"
     },
     {
         "ArchStdEvent": "CNT_CYCLES",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/l1d_cache.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/l1d_cache.json
index 891e07631c6e..e3971469c466 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/l1d_cache.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/l1d_cache.json
@@ -1,19 +1,19 @@
 [
     {
         "ArchStdEvent": "L1D_CACHE_REFILL",
-        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed load or store operations that missed in the level 1 data cache. This event only counts one event per cache line."
+        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed load or store operations that missed in the level 1 data cache. This event only counts one event per cache line. This event does not count cache line allocations from preload instructions or from hardware cache prefetching. Since the caches are write-back only for this processor, there are no write-through cache accesses."
     },
     {
         "ArchStdEvent": "L1D_CACHE",
-        "PublicDescription": "Counts level 1 data cache accesses from any load/store operations. Atomic operations that resolve in the CPUs caches (near atomic operations) counts as both a write access and read access. Each access to a cache line is counted including the multiple accesses caused by single instructions such as LDM or STM. Each access to other level 1 data or unified memory structures, for example refill buffers, write buffers, and write-back buffers, are also counted."
+        "PublicDescription": "Counts level 1 data cache accesses from any load/store operations. Atomic operations that resolve in the CPUs caches (near atomic operations) counts as both a write access and read access. Each access to a cache line is counted including the multiple accesses caused by single instructions such as LDM or STM. Each access to other level 1 data or unified memory structures, for example refill buffers, write buffers, and write-back buffers, are also counted. This event counts the sum of L1D_CACHE_RD and L1D_CACHE_WR."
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
@@ -21,15 +21,15 @@
     },
     {
         "ArchStdEvent": "L1D_CACHE_WR",
-        "PublicDescription": "Counts level 1 data cache accesses generated by store operations. This event also counts accesses caused by a DC ZVA (data cache zero, specified by virtual address) instruction. Near atomic operations that resolve in the CPUs caches count as a write access and read access."
+        "PublicDescription": "Counts level 1 data cache accesses generated by store operations. This event also counts accesses caused by a DC ZVA (data cache zero, specified by virtual address) instruction. Near atomic operations that resolve in the CPUs caches count as a write access and read access. This event is a subset of the L1D_CACHE event, except this event only counts memory-write operations."
     },
     {
         "ArchStdEvent": "L1D_CACHE_REFILL_RD",
-        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed load instructions where the memory read operation misses in the level 1 data cache. This event only counts one event per cache line."
+        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed load instructions where the memory read operation misses in the level 1 data cache. This event only counts one event per cache line. This event is a subset of the L1D_CACHE_REFILL event, but only counts memory read operations.\nThis event does not count reads caused by cache maintenance operations or preload instructions."
     },
     {
         "ArchStdEvent": "L1D_CACHE_REFILL_WR",
-        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed store instructions where the memory write operation misses in the level 1 data cache. This event only counts one event per cache line."
+        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed store instructions where the memory write operation misses in the level 1 data cache. This event only counts one event per cache line. This event is a subset of the L1D_CACHE_REFILL event, but only counts memory write operations."
     },
     {
         "ArchStdEvent": "L1D_CACHE_REFILL_INNER",
@@ -41,11 +41,11 @@
     },
     {
         "ArchStdEvent": "L1D_CACHE_WB_VICTIM",
-        "PublicDescription": "Counts dirty cache line evictions from the level 1 data cache caused by a new cache line allocation. This event does not count evictions caused by cache maintenance operations."
+        "PublicDescription": "Counts dirty cache line evictions from the level 1 data cache caused by a new cache line allocation. This event does not count evictions caused by cache maintenance operations. This event is a subset of the L1D_CACHE_WB event, but the event only counts write-backs that are a result\nof the line being allocated for an access made by the CPU."
     },
     {
         "ArchStdEvent": "L1D_CACHE_WB_CLEAN",
-        "PublicDescription": "Counts write-backs from the level 1 data cache that are a result of a coherency operation made by another CPU. Event count includes cache maintenance operations."
+        "PublicDescription": "Counts write-backs from the level 1 data cache that are a result of a coherency operation made by another CPU. Event count includes cache maintenance operations. This event is a subset of the L1D_CACHE_WB event."
     },
     {
         "ArchStdEvent": "L1D_CACHE_INVAL",
@@ -53,7 +53,7 @@
     },
     {
         "ArchStdEvent": "L1D_CACHE_RW",
-        "PublicDescription": "Counts level 1 data demand cache accesses from any load or store operation. Near atomic operations that resolve in the CPUs caches counts as both a write access and read access."
+        "PublicDescription": "Counts level 1 data demand cache accesses from any load or store operation. Near atomic operations that resolve in the CPUs caches counts as both a write access and read access. This event is implemented as L1D_CACHE_RD + L1D_CACHE_WR"
     },
     {
         "ArchStdEvent": "L1D_CACHE_PRFM",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/l1i_cache.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/l1i_cache.json
index fc511c5d2021..adc861fb1237 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/l1i_cache.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/l1i_cache.json
@@ -9,7 +9,7 @@
     },
     {
         "ArchStdEvent": "L1I_CACHE_LMISS",
-        "PublicDescription": "Counts cache line refills into the level 1 instruction cache, that incurred additional latency."
+        "PublicDescription": "Counts cache line refills into the level 1 instruction cache, that incurred additional latency. Counts the same as L1I_CACHE_REFILL in this CPU."
     },
     {
         "ArchStdEvent": "L1I_CACHE_RD",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/l2_cache.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/l2_cache.json
index b38d71fd1136..69c2c29e30f0 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/l2_cache.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/l2_cache.json
@@ -1,39 +1,39 @@
 [
     {
         "ArchStdEvent": "L2D_CACHE",
-        "PublicDescription": "Counts accesses to the level 2 cache due to data accesses. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the first level data cache or translation resolutions due to accesses. This event also counts write back of dirty data from level 1 data cache to the L2 cache."
+        "PublicDescription": "Counts accesses to the level 2 cache due to data accesses. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the first level data cache or translation resolutions due to accesses. This event also counts write back of dirty data from level 1 data cache to the L2 cache. This CPU includes instruction cache accesses in this counter as L2I equivalent event was not implemented.\nThis event is the sum of the L2D_CACHE_RD, L2D_CACHE_WR, L2D_CACHE_PRFM, IMP_L2D_CACHE_L1HWPRF, and L2D_CACHE_HWPRF events."
     },
     {
         "ArchStdEvent": "L2D_CACHE_REFILL",
-        "PublicDescription": "Counts cache line refills into the level 2 cache. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts cache line refills into the level 2 cache. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This CPU includes instruction cache refills in this counter as L2I equivalent event was not implemented.\nThis event is the sum of L2D_CACHE_REFILL_RD, L2D_CACHE_REFILL_WR, L2D_CACHE_REFILL_L1HWPRF, L2D_CACHE_REFILL_HWPRF, and L2D_CACHE_REFILL_PRFM."
     },
     {
         "ArchStdEvent": "L2D_CACHE_WB",
-        "PublicDescription": "Counts write-backs of data from the L2 cache to outside the CPU. This includes snoops to the L2 (from other CPUs) which return data even if the snoops cause an invalidation. L2 cache line invalidations which do not write data outside the CPU and snoops which return data from an L1 cache are not counted. Data would not be written outside the cache when invalidating a clean cache line."
+        "PublicDescription": "Counts write-backs of data from the L2 cache to outside the CPU. This includes snoops to the L2 (from other CPUs) which return data even if the snoops cause an invalidation. L2 cache line invalidations which do not write data outside the CPU and snoops which return data from an L1 cache are not counted. Data would not be written outside the cache when invalidating a clean cache line. This event is the sum of the L2D_CACHE_WB_VICTIM and L2D_CACHE_WB_CLEAN events."
     },
     {
         "ArchStdEvent": "L2D_CACHE_RD",
-        "PublicDescription": "Counts level 2 data cache accesses due to memory read operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts level 2 data cache accesses due to memory read operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This CPU includes instruction cache accesses in this counter as L2I equivalent event was not implemented.\nThis event is a subset of the L2D_CACHE event, but this event only counts memory read operations."
     },
     {
         "ArchStdEvent": "L2D_CACHE_WR",
-        "PublicDescription": "Counts level 2 cache accesses due to memory write operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts level 2 cache accesses due to memory write operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event is a subset of the L2D_CACHE event, but this event only counts memory write operations."
     },
     {
         "ArchStdEvent": "L2D_CACHE_REFILL_RD",
-        "PublicDescription": "Counts refills for memory accesses due to memory read operation counted by L2D_CACHE_RD. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts refills for memory accesses due to memory read operation counted by L2D_CACHE_RD. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This CPU includes instruction cache refills in this counter as L2I equivalent event was not implemented.\nThis event is a subset of the L2D_CACHE_REFILL event. This event does not count L2 refills caused by stashes into L2."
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
@@ -42,37 +42,41 @@
     {
         "PublicDescription": "Counts level 2 cache accesses due to level 1 data cache hardware prefetcher.",
         "EventCode": "0x1B8",
-        "EventName": "L2D_CACHE_L1HWPRF",
+        "EventName": "IMP_L2D_CACHE_L1HWPRF",
         "BriefDescription": "L2D cache access due to L1 hardware prefetch"
     },
     {
-        "PublicDescription": "Counts level 2 cache refills where the cache line is requested by a level 1 data cache hardware prefetcher.",
+        "PublicDescription": "Counts any level 1 hardware prefetch requests that result in a cache line allocation to the L2 cache",
         "EventCode": "0x1B9",
-        "EventName": "L2D_CACHE_REFILL_L1HWPRF",
-        "BriefDescription": "L2D cache refill due to L1 hardware prefetch"
+        "EventName": "IMP_L2D_CACHE_REFILL_L1HWPRF",
+        "BriefDescription": "Refills to L2 cache caused by L1 data cache hardware prefetches"
     },
     {
         "ArchStdEvent": "L2D_CACHE_LMISS_RD",
-        "PublicDescription": "Counts cache line refills into the level 2 unified cache from any memory read operations that incurred additional latency."
+        "PublicDescription": "Counts cache line refills into the level 2 unified cache from any memory read operations that incurred additional latency. Counts the same as L2D_CACHE_REFILL_RD in this CPU"
     },
     {
         "ArchStdEvent": "L2D_CACHE_RW",
-        "PublicDescription": "Counts level 2 cache demand accesses from any load/store operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts level 2 cache demand accesses from any load/store operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This CPU includes instruction cache accesses in this counter as L2I equivalent event was not implemented.\nThis event is the sum of the L2D_CACHE_RD and L2D_CACHE_WR events."
     },
     {
         "ArchStdEvent": "L2D_CACHE_PRFM",
-        "PublicDescription": "Counts level 2 data cache accesses generated by software preload or prefetch instructions."
+        "PublicDescription": "Counts level 2 data cache accesses generated by software preload or prefetch instructions. This CPU includes instruction cache accesses in this counter as L2I equivalent event was not implemented."
     },
     {
         "ArchStdEvent": "L2D_CACHE_MISS",
-        "PublicDescription": "Counts cache line misses in the level 2 cache. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts cache line misses in the level 2 cache. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the level 1 data cache or translation resolutions due to accesses. Counts same as L2D_CACHE_REFILL in this CPU"
     },
     {
         "ArchStdEvent": "L2D_CACHE_REFILL_PRFM",
-        "PublicDescription": "Counts refills due to accesses generated as a result of software preload or prefetch instructions as counted by L2D_CACHE_PRFM."
+        "PublicDescription": "Counts refills due to accesses generated as a result of software preload or prefetch instructions as counted by L2D_CACHE_PRFM. This CPU includes instruction cache refills in this counter as L2I equivalent event was not implemented."
     },
     {
         "ArchStdEvent": "L2D_CACHE_HWPRF",
         "PublicDescription": "Counts level 2 data cache accesses generated by L2D hardware prefetchers."
+    },
+    {
+        "ArchStdEvent": "L2D_CACHE_REFILL_HWPRF",
+        "PublicDescription": "Counts level 2 data cache refills where the cache line is requested by a hardware prefetcher."
     }
 ]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/ll_cache.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/ll_cache.json
index fd5a2e0099b8..e83668c22f43 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/ll_cache.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/ll_cache.json
@@ -1,10 +1,10 @@
 [
     {
         "ArchStdEvent": "LL_CACHE_RD",
-        "PublicDescription": "Counts read transactions that were returned from outside the core cluster. This event counts for external last level cache  when the system register CPUECTLR.EXTLLC bit is set, otherwise it counts for the L3 cache. This event counts read transactions returned from outside the core if those transactions are either hit in the system level cache or missed in the SLC and are returned from any other external sources."
+        "PublicDescription": "Counts read transactions that were returned from outside the core cluster. This event counts for external last level cache  when the system register CPUECTLR.EXTLLC bit is set. This event counts read transactions returned from outside the core if those transactions are either hit in the system level cache or missed in the SLC and are returned from any other external sources. This event is a superset of the LL_CACHE_MISS_RD event."
     },
     {
         "ArchStdEvent": "LL_CACHE_MISS_RD",
-        "PublicDescription": "Counts read transactions that were returned from outside the core cluster but missed in the system level cache. This event counts for external last level cache when the system register CPUECTLR.EXTLLC bit is set, otherwise it counts for L3 cache. This event counts read transactions returned from outside the core if those transactions are missed in the System level Cache. The data source of the transaction is indicated by a field in the CHI transaction returning to the CPU. This event does not count reads caused by cache maintenance operations."
+        "PublicDescription": "Counts read transactions that were returned from outside the core cluster but missed in the system level cache. This event counts for external last level cache when the system register CPUECTLR.EXTLLC bit is set. This event counts read transactions returned from outside the core if those transactions are missed in the System level Cache. The data source of the transaction is indicated by a field in the CHI transaction returning to the CPU. This event does not count reads caused by cache maintenance operations. This event is a subset of the LL_CACHE_RD event."
     }
 ]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/memory.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/memory.json
index 0454ffc1d364..25d534eb6df7 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/memory.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/memory.json
@@ -1,7 +1,7 @@
 [
     {
         "ArchStdEvent": "MEM_ACCESS",
-        "PublicDescription": "Counts memory accesses issued by the CPU load store unit, where those accesses are issued due to load or store operations. This event counts memory accesses no matter whether the data is received from any level of cache hierarchy or external memory. If memory accesses are broken up into smaller transactions than what were specified in the load or store instructions, then the event counts those smaller memory transactions."
+        "PublicDescription": "Counts memory accesses issued by the CPU load store unit, where those accesses are issued due to load or store operations. This event counts memory accesses no matter whether the data is received from any level of cache hierarchy or external memory. If memory accesses are broken up into smaller transactions than what were specified in the load or store instructions, then the event counts those smaller memory transactions. Memory accesses generated by the following instructions or activity are not counted:  Instruction fetches, Cache maintenance\ninstructions, Translation table walks or prefetches, Memory prefetch operations. This event counts the sum of the MEM_ACCESS_RD and MEM_ACCESS_WR events."
     },
     {
         "ArchStdEvent": "MEMORY_ERROR",
@@ -13,7 +13,7 @@
     },
     {
         "ArchStdEvent": "MEM_ACCESS_RD",
-        "PublicDescription": "Counts memory accesses issued by the CPU due to load operations. The event counts any memory load access, no matter whether the data is received from any level of cache hierarchy or external memory. The event also counts atomic load operations. If memory accesses are broken up by the load/store unit into smaller transactions that are issued by the bus interface, then the event counts those smaller transactions."
+        "PublicDescription": "Counts memory accesses issued by the CPU due to load operations. The event counts any memory load access, no matter whether the data is received from any level of cache hierarchy or external memory. The event also counts atomic load operations. If memory accesses are broken up by the load/store unit into smaller transactions that are issued by the bus interface, then the event counts those smaller transactions. The following instructions are not counted: 1) Instruction fetches, 2) Cache maintenance instructions,\n3) Translation table walks or prefetches, 4) Memory prefetch operations. This event is a subset of the MEM_ACCESS event\nbut the event only counts memory-read operations."
     },
     {
         "ArchStdEvent": "MEM_ACCESS_WR",
@@ -21,7 +21,7 @@
     },
     {
         "ArchStdEvent": "LDST_ALIGN_LAT",
-        "PublicDescription": "Counts the number of memory read and write accesses in a cycle that incurred additional latency, due to the alignment of the address and the size of data being accessed, which results in store crossing a single cache line."
+        "PublicDescription": "Counts the number of memory read and write accesses in a cycle that incurred additional latency, due to the alignment of the address and the size of data being accessed, which results in store crossing a single cache line. This event is implemented as the sum of LD_ALIGN_LAT and ST_ALIGN_LAT on this CPU"
     },
     {
         "ArchStdEvent": "LD_ALIGN_LAT",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/metrics.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/metrics.json
index 4a671f55eaf3..e40e3786f11f 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/metrics.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/metrics.json
@@ -54,7 +54,7 @@
     {
         "MetricName": "backend_mem_store_bound",
         "MetricExpr": "STALL_BACKEND_ST / STALL_BACKEND_MEMBOUND * 100",
-        "BriefDescription": "This metric is the percentage of total cycles stalled in the frontend due to memory write pending caused by stores stalled in the pre-commit stage.",
+        "BriefDescription": "This metric is the percentage of total cycles stalled in the backend due to memory write pending caused by stores stalled in the pre-commit stage.",
         "MetricGroup": "Topdown_Backend",
         "ScaleUnit": "1percent of cycles"
     },
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/spec_operation.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/spec_operation.json
index 7d7359402e9e..18a32477916b 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/spec_operation.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/spec_operation.json
@@ -17,15 +17,15 @@
     },
     {
         "ArchStdEvent": "UNALIGNED_LD_SPEC",
-        "PublicDescription": "Counts unaligned memory read operations issued by the CPU. This event counts unaligned accesses (as defined by the actual instruction), even if they are subsequently issued as multiple aligned accesses. The event does not count preload operations (PLD, PLI)."
+        "PublicDescription": "Counts unaligned memory read operations issued by the CPU. This event counts unaligned accesses (as defined by the actual instruction), even if they are subsequently issued as multiple aligned accesses. The event does not count preload operations (PLD, PLI). This event is a subset of the UNALIGNED_LDST_SPEC event."
     },
     {
         "ArchStdEvent": "UNALIGNED_ST_SPEC",
-        "PublicDescription": "Counts unaligned memory write operations issued by the CPU. This event counts unaligned accesses (as defined by the actual instruction), even if they are subsequently issued as multiple aligned accesses."
+        "PublicDescription": "Counts unaligned memory write operations issued by the CPU. This event counts unaligned accesses (as defined by the actual instruction), even if they are subsequently issued as multiple aligned accesses. This event is a subset of the UNALIGNED_LDST_SPEC event."
     },
     {
         "ArchStdEvent": "UNALIGNED_LDST_SPEC",
-        "PublicDescription": "Counts unaligned memory operations issued by the CPU. This event counts unaligned accesses (as defined by the actual instruction), even if they are subsequently issued as multiple aligned accesses."
+        "PublicDescription": "Counts unaligned memory operations issued by the CPU. This event counts unaligned accesses (as defined by the actual instruction), even if they are subsequently issued as multiple aligned accesses. This event is the sum of the UNALIGNED_ST_SPEC and UNALIGNED_LD_SPEC events."
     },
     {
         "ArchStdEvent": "LDREX_SPEC",
@@ -41,7 +41,7 @@
     },
     {
         "ArchStdEvent": "STREX_SPEC",
-        "PublicDescription": "Counts store-exclusive operations that have been speculatively executed."
+        "PublicDescription": "Counts store-exclusive operations that have been speculatively executed. This event is the sum of STREX_PASS_SPEC and STREX_FAIL_SPEC events."
     },
     {
         "ArchStdEvent": "LD_SPEC",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/stall.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/stall.json
index cafa73508db6..f27428a2233a 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/stall.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/stall.json
@@ -1,7 +1,7 @@
 [
     {
         "ArchStdEvent": "STALL_FRONTEND",
-        "PublicDescription": "Counts cycles when frontend could not send any micro-operations to the rename stage because of frontend resource stalls caused by fetch memory latency or branch prediction flow stalls. STALL_FRONTEND_SLOTS counts SLOTS during the cycle when this event counts."
+        "PublicDescription": "Counts cycles when frontend could not send any micro-operations to the rename stage because of frontend resource stalls caused by fetch memory latency or branch prediction flow stalls. STALL_FRONTEND_SLOTS counts SLOTS during the cycle when this event counts. STALL_SLOT_FRONTEND will count SLOTS when this event is counted on this CPU."
     },
     {
         "ArchStdEvent": "STALL_BACKEND",
@@ -9,53 +9,53 @@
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
-        "PublicDescription": "Counts cycles counted by STALL_BACKEND_BUSY when the backend could not accept any micro-operations\nbecause the simple integer issue queues are full to take any operations for execution.",
+        "PublicDescription": "Counts the number of dispatch stall cycles due to simple integer issue queues (SX IQ) which cannot take any operations for execution.\nThis event counts when the oldest operation is waiting to issue to the SX IQ but it is full.",
         "EventCode": "0x15C",
-        "EventName": "DISPATCH_STALL_IQ_SX",
-        "BriefDescription": "Dispatch stalled due to IQ full,SX"
+        "EventName": "IMP_STALL_BACKEND_IQ_SX",
+        "BriefDescription": "Backend dispatch stall due to no room for operations in simple integer issue queues"
     },
     {
-        "PublicDescription": "Counts cycles counted by STALL_BACKEND_BUSY when the backend could not accept any micro-operations\nbecause the complex integer issue queues are full and can not take any operations for execution.",
+        "PublicDescription": "Counts the number of dispatch stall cycles due to complex integer issue queues (MX IQ) which cannot take any operations for execution.\nThis event counts when the oldest operation is waiting to issue to the MX IQ but it is full.",
         "EventCode": "0x15D",
-        "EventName": "DISPATCH_STALL_IQ_MX",
-        "BriefDescription": "Dispatch stalled due to IQ full,MX"
+        "EventName": "IMP_STALL_BACKEND_IQ_MX",
+        "BriefDescription": "Backend dispatch stall due to no room for operations in complex integer issue queues"
     },
     {
-        "PublicDescription": "Counts cycles when the backend could not accept any micro-operations\nbecause the load/store issue queues are full and can not take any operations for execution.",
+        "PublicDescription": "Counts the number of dispatch stall cycles due to load store issue queues (LS IQ) which cannot take any operations for execution.\nThis event counts when the oldest operation is waiting to issue to the LS IQ but it is full.",
         "EventCode": "0x15E",
-        "EventName": "DISPATCH_STALL_IQ_LS",
-        "BriefDescription": "Dispatch stalled due to IQ full,LS"
+        "EventName": "IMP_STALL_BACKEND_IQ_LS",
+        "BriefDescription": "Backend dispatch stall due to no room for operations in load store issue queues"
     },
     {
-        "PublicDescription": "Counts cycles counted by STALL_BACKEND_BUSY when the backend could not accept any micro-operations\nbecause the vector issue queues are full and can not take any operations for execution.",
+        "PublicDescription": "Counts the number of dispatch stall cycles due to vector issue queues (VX IQ) which cannot take any operations for execution.\nThis event counts when the oldest operation is waiting to issue to the VX IQ but it is full.",
         "EventCode": "0x15F",
-        "EventName": "DISPATCH_STALL_IQ_VX",
-        "BriefDescription": "Dispatch stalled due to IQ full,VX"
+        "EventName": "IMP_STALL_BACKEND_IQ_VX",
+        "BriefDescription": "Backend dispatch stall due to no room for operations in vector issue queues"
     },
     {
-        "PublicDescription": "Counts cycles counted by STALL_BACKEND_BUSY when the backend could not accept any micro-operations\nbecause the commit queue is full and can not take any operations for execution.",
+        "PublicDescription": "Counts cycles where the dispatch stage is stalled because the commit queue (MCQ) is full and cannot take any operations for execution.\nThe commit queue is responsible for managing the final stage of instruction execution, where instructions are retired in program order\nafter completing execution.",
         "EventCode": "0x160",
-        "EventName": "DISPATCH_STALL_MCQ",
-        "BriefDescription": "Dispatch stalled due to MCQ full"
+        "EventName": "IMP_STALL_BACKEND_MCQ",
+        "BriefDescription": "Backend dispatch stage stall, due to full commit queue"
     },
     {
         "ArchStdEvent": "STALL_BACKEND_MEM",
-        "PublicDescription": "Counts cycles when the backend is stalled because there is a pending demand load request in progress in the last level core cache."
+        "PublicDescription": "Counts cycles when the backend is stalled because there is a demand data miss in the last level core cache. Last level cache in this CPU is Level 2, hence this event counts in place of STALL_BACKEND_L2D"
     },
     {
         "ArchStdEvent": "STALL_FRONTEND_MEMBOUND",
@@ -67,7 +67,7 @@
     },
     {
         "ArchStdEvent": "STALL_FRONTEND_MEM",
-        "PublicDescription": "Counts cycles when the frontend is stalled because there is an instruction fetch request pending in the last level core cache."
+        "PublicDescription": "Counts cycles when the frontend is stalled because there is an instruction fetch request pending in the last level core cache. Last level cache in this CPU is Level 2, hence this event counts rather than STALL_FRONTEND_L2I"
     },
     {
         "ArchStdEvent": "STALL_FRONTEND_TLB",
@@ -91,11 +91,7 @@
     },
     {
         "ArchStdEvent": "STALL_BACKEND_L1D",
-        "PublicDescription": "Counts cycles when the backend is stalled because there is a pending demand load request in progress in the level 1 data cache."
-    },
-    {
-        "ArchStdEvent": "STALL_BACKEND_L2D",
-        "PublicDescription": "Counts cycles when the backend is stalled because there is a pending demand load request in progress in the level 2 data cache."
+        "PublicDescription": "Counts cycles when the backend is stalled because there is a demand data miss in the level 1 data cache."
     },
     {
         "ArchStdEvent": "STALL_BACKEND_TLB",
@@ -113,10 +109,6 @@
         "ArchStdEvent": "STALL_BACKEND_BUSY",
         "PublicDescription": "Counts cycles when the backend could not accept any micro-operations because the issue queues are full to take any operations for execution."
     },
-    {
-        "ArchStdEvent": "STALL_BACKEND_ILOCK",
-        "PublicDescription": "Counts cycles when the backend could not accept any micro-operations due to resource constraints imposed by input dependency."
-    },
     {
         "ArchStdEvent": "STALL_BACKEND_RENAME",
         "PublicDescription": "Counts cycles when backend is stalled even when operations are available from the frontend but at least one is not ready to be sent to the backend because no rename register is available."
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/tlb.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/tlb.json
index 41c5472c1def..a057627a08fa 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/tlb.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-v3/tlb.json
@@ -5,7 +5,7 @@
     },
     {
         "ArchStdEvent": "L1D_TLB_REFILL",
-        "PublicDescription": "Counts level 1 data TLB accesses that resulted in TLB refills. If there are multiple misses in the TLB that are resolved by the refill, then this event only counts once. This event counts for refills caused by preload instructions or hardware prefetch accesses. This event counts regardless of whether the miss hits in L2 or results in a translation table walk. This event will not count if the translation table walk results in a fault (such as a translation or access fault), since there is no new translation created for the TLB. This event will not count on an access from an AT(address translation) instruction."
+        "PublicDescription": "Counts level 1 data TLB accesses that resulted in TLB refills. If there are multiple misses in the TLB that are resolved by the refill, then this event only counts once. This event counts for refills caused by preload instructions or hardware prefetch accesses. This event counts regardless of whether the miss hits in L2 or results in a translation table walk. This event will not count if the translation table walk results in a fault (such as a translation or access fault), since there is no new translation created for the TLB. This event will not count on an access from an AT(address translation) instruction. This event is the sum of the L1D_TLB_REFILL_RD and L1D_TLB_REFILL_WR events."
     },
     {
         "ArchStdEvent": "L1D_TLB",
@@ -13,31 +13,31 @@
     },
     {
         "ArchStdEvent": "L1I_TLB",
-        "PublicDescription": "Counts level 1 instruction TLB accesses, whether the access hits or misses in the TLB. This event counts both demand accesses and prefetch or preload generated accesses."
+        "PublicDescription": "Counts level 1 instruction TLB accesses, whether the access hits or misses in the TLB. This event counts both demand accesses and prefetch or preload generated accesses. This event is a superset of the L1I_TLB_REFILL event."
     },
     {
         "ArchStdEvent": "L2D_TLB_REFILL",
-        "PublicDescription": "Counts level 2 TLB refills caused by memory operations from both data and instruction fetch, except for those caused by TLB maintenance operations and hardware prefetches."
+        "PublicDescription": "Counts level 2 TLB refills caused by memory operations from both data and instruction fetch, except for those caused by TLB maintenance operations and hardware prefetches. This event is the sum of the L2D_TLB_REFILL_RD and L2D_TLB_REFILL_WR events"
     },
     {
         "ArchStdEvent": "L2D_TLB",
-        "PublicDescription": "Counts level 2 TLB accesses except those caused by TLB maintenance operations."
+        "PublicDescription": "Counts level 2 TLB accesses except those caused by TLB maintenance operations. This event is the sum of the L2D_TLB_RD and L2D_TLB_WR events."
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
         "ArchStdEvent": "L1D_TLB_REFILL_RD",
-        "PublicDescription": "Counts level 1 data TLB refills caused by memory read operations. If there are multiple misses in the TLB that are resolved by the refill, then this event only counts once. This event counts for refills caused by preload instructions or hardware prefetch accesses. This event counts regardless of whether the miss hits in L2 or results in a translation table walk. This event will not count if the translation table walk results in a fault (such as a translation or access fault), since there is no new translation created for the TLB. This event will not count on an access from an Address Translation (AT) instruction."
+        "PublicDescription": "Counts level 1 data TLB refills caused by memory read operations. If there are multiple misses in the TLB that are resolved by the refill, then this event only counts once. This event counts for refills caused by preload instructions or hardware prefetch accesses. This event counts regardless of whether the miss hits in L2 or results in a translation table walk. This event will not count if the translation table walk results in a fault (such as a translation or access fault), since there is no new translation created for the TLB. This event will not count on an access from an Address Translation (AT) instruction. This event is a subset of the L1D_TLB_REFILL event."
     },
     {
         "ArchStdEvent": "L1D_TLB_REFILL_WR",
-        "PublicDescription": "Counts level 1 data TLB refills caused by data side memory write operations. If there are multiple misses in the TLB that are resolved by the refill, then this event only counts once. This event counts for refills caused by preload instructions or hardware prefetch accesses. This event counts regardless of whether the miss hits in L2 or results in a translation table walk. This event will not count if the table walk results in a fault (such as a translation or access fault), since there is no new translation created for the TLB. This event will not count with an access from an Address Translation (AT) instruction."
+        "PublicDescription": "Counts level 1 data TLB refills caused by data side memory write operations. If there are multiple misses in the TLB that are resolved by the refill, then this event only counts once. This event counts for refills caused by preload instructions or hardware prefetch accesses. This event counts regardless of whether the miss hits in L2 or results in a translation table walk. This event will not count if the table walk results in a fault (such as a translation or access fault), since there is no new translation created for the TLB. This event will not count with an access from an Address Translation (AT) instruction. This event is a subset of the L1D_TLB_REFILL event."
     },
     {
         "ArchStdEvent": "L1D_TLB_RD",
@@ -49,19 +49,19 @@
     },
     {
         "ArchStdEvent": "L2D_TLB_REFILL_RD",
-        "PublicDescription": "Counts level 2 TLB refills caused by memory read operations from both data and instruction fetch except for those caused by TLB maintenance operations or hardware prefetches."
+        "PublicDescription": "Counts level 2 TLB refills caused by memory read operations from both data and instruction fetch except for those caused by TLB maintenance operations or hardware prefetches. This event is a subset of the L2D_TLB_REFILL event."
     },
     {
         "ArchStdEvent": "L2D_TLB_REFILL_WR",
-        "PublicDescription": "Counts level 2 TLB refills caused by memory write operations from both data and instruction fetch except for those caused by TLB maintenance operations."
+        "PublicDescription": "Counts level 2 TLB refills caused by memory write operations from both data and instruction fetch except for those caused by TLB maintenance operations. This event is a subset of the L2D_TLB_REFILL event."
     },
     {
         "ArchStdEvent": "L2D_TLB_RD",
-        "PublicDescription": "Counts level 2 TLB accesses caused by memory read operations from both data and instruction fetch except for those caused by TLB maintenance operations."
+        "PublicDescription": "Counts level 2 TLB accesses caused by memory read operations from both data and instruction fetch except for those caused by TLB maintenance operations. This event is a subset of the L2D_TLB event."
     },
     {
         "ArchStdEvent": "L2D_TLB_WR",
-        "PublicDescription": "Counts level 2 TLB accesses caused by memory write operations from both data and instruction fetch except for those caused by TLB maintenance operations."
+        "PublicDescription": "Counts level 2 TLB accesses caused by memory write operations from both data and instruction fetch except for those caused by TLB maintenance operations. This event is a subset of the L2D_TLB event."
     },
     {
         "ArchStdEvent": "DTLB_WALK_PERCYC",

-- 
2.43.0

