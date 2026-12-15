Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370415;
	b=XVkLL/W6M3HoQR2QjY8rakJAV4SFR3jPeozyC8bSh+KNRPC3i3P82Tt1N+BJ+iseDoIs
	 +6CvxFVPeWVggao2n+W7kVnUwLfCY9xxNvcDDtaF+3bDh3npoazOxH9r1QO//35th4bes
	 IsSuc1wuhUNOF2ZuIU1nmrnp4wvZfALPj3u2lneisjAYCM6JCK64AIA8gOiZL6B5toLMq
	 cQWxlaw+LoLBYXkYSs+96jh2vGpu+DcWEZcNEZgmTN80R1r75lGsVGIUoOr3I/jkilPmq
	 NTT0GBoceIS+s0t+DEP8FP9Z/OTrx+SkgUsgdflOoHsAMXU0jsP5co2VL8EuJHgLeDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=I1VNBddQvpGP9rqLUFgHRqdVxN1R5uHSUjcmksIMsWs=;
	b=aoOdB6lRgYg5NxAMqjjX3Xp8CGuKW5TOya3yCYO8WYqTqkGpHO0HHXnF2SS6ddiFtVIU
	 HLc/suUF/A4pvDrwxS9p8H0w9rKdxaSChYooHQe+gZmt57xAatPj8jd3BaIR6WlzIvmpn
	 cy8o+JQqY1MqLdLxsCZ8bDfKobRK+aXrfpBvw5rHNrDrKKDQrMMEhRwu1j3qsDEU0PlhC
	 A3T1j7jdE7RAyqwNc3rVlHvwkyMsYIDv9vpIx1K3w4zsRFEA6PtxFgBg0jpaYAadlNFb5
	 /VXzIy0Wfl3hw4rJs0KfWetjiHgpY/V4RMxVval8Ps6xn7jOHKA6+Ziq5vbSCa5l0sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GIxpqqz8;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB10E606A321
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB10E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GIxpqqz8
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f0e191so941285c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 13:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370413; x=1797975213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I1VNBddQvpGP9rqLUFgHRqdVxN1R5uHSUjcmksIMsWs=;
        b=GIxpqqz8tx9NSoLWG+/GiHi3QxSCXgsSmMcnCZUV1lHlET6Mh+EhYxBqXBn1+Hgxuy
         wgXz5S1G0KORaSswaooLXqyjA8V89VtjfXJexWH77Lz1dBEjTgvFUYAtHFhYiJVXr6yA
         A3666A8LGV6xxIuqZ0N8erUNeyWuM2DezlaxDXfeoqW9BJjxQGMfRUd99IaHU/qLAR+t
         anPsm/RR2iEnIUqv1z4tLfIJZ1ri41akC3PcB2v6B7mIcLdJpa5MnWdzhYmvCqRjOK0l
         mLxqDubbb++RbJ6tHqTmiUrLJ349sUw6J1L/w/BhDq/nfI3pttzCSwYqe5YR2rtL002O
         Ewnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370413; x=1797975213;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1VNBddQvpGP9rqLUFgHRqdVxN1R5uHSUjcmksIMsWs=;
        b=ya2SPZm0HZC0LCl99CdXAB2acIrpz8B3yF6uhLqsLPOmbEdBTZvZQnEGNSJyrptKeX
         d1AJUanC2IZWgr4ZEtuJLfUvBBLCF99vKFc/inZHgb9+rGZT55/0TC1gTx+bEMX2Prbw
         51sDNg9817QxwSlxECfO8HpdiY5JycYUmT0CksXT+p/OpRVsR1aRV11U+yXXyYpRsFmm
         2euyzg4BonKdPxHeGKE+gyl75tj93J9WAkBME0pEbsYAnFkvAXdzvOPDtm6JAnQyFJ4l
         kq5hThvZuQActfyyReSVwWIqrgWd6hwnLf4iuXY6fih427U0k17Ky68mpotQokmYxJvJ
         TzEw==
X-Forwarded-Encrypted: i=1; AL+hErEZY41w8Orv4wjLTNilwjk5cj9Nzjn0TBNUe83PyuvqLzAD6xw3iwGdONVgnFzEm6/ixcv1yY7VNVU+T+aqZ6G2@vger.kernel.org
X-Gm-Message-State: AB4q+uGDeoC2/4f1lngYEjnwsoFTxPODiPmIep/SHteb3GqjZzptX5qt
	qPUde7Kw/Pwsl9pOGHVlfKrxm03OXVi/GnspvxB+pFgJfbF2ZjUDr50AepdV8qiHIXt/X2yxorD
	52c8n6nwYAw==
X-Received: from dlgs19-n2.prod.google.com ([2002:a05:701a:cc53:20b0:1b7:7e95:6188])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc19:20b0:1b7:7e58:2643
 with SMTP id a92af1059eb24-1b858f4d6f1mr788084c88.14.1797370411603; Tue, 15
 Dec 2026 13:33:31 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:24 -0800
In-Reply-To: <cover.1797367001.git.irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797367001.git.irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <8c98118864f162d6f24a0a99d88541ba0f7e5006.1797367001.git.irogers@google.com>
Subject: [PATCH v2 05/11] perf vendor events intel: Update diamondrapids
 events to 1.03 and add metrics v1.0
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Thomas Falcon <thomas.falcon@intel.com>, Perry Taylor <perry.taylor@intel.com>, 
	Ed Baker <edward.baker@intel.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The updated events and metrics were published in:

  https://github.com/intel/perfmon/commit/725e926806d70aa1d5dc18397fa8bae2e=
b777c8c
  https://github.com/intel/perfmon/commit/73ca12e6a86b2eecf3be3a2bc3d199c53=
d1a1a03
  https://github.com/intel/perfmon/commit/878ee10c734140df8d2c393500e49d0b4=
a859a0e

Re-generate diamondrapids events and metrics with create_perf_json.py:

- Add uncore events for the cbo, sbo, CMS, CNCU, CPC, CRS, DDA, HAMVF,
  IMC, ITC, OTC, PCU, SANTA, SCA, SNCU, UBR and ULA PMUs, adding
  uncore-other.json and uncore-power.json, and update counter.json.
- Add the v1.0 platform metrics to dmr-metrics.json.
- Only list PDIST counters the MEM_TRANS_RETIRED.LOAD_LATENCY* events
  can be scheduled on, dropping counters outside the event's Counter
  list from the "Available PDIST counters" text.
- Update the ARITH.IDIV_ACTIVE description.

Fixes: d75808230021 ("perf vendor events intel: Add diamondrapids v1.00 eve=
nts")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../arch/x86/diamondrapids/counter.json       |   45 +
 .../arch/x86/diamondrapids/dmr-metrics.json   |  284 ++++
 .../arch/x86/diamondrapids/memory.json        |   24 +-
 .../arch/x86/diamondrapids/pipeline.json      |    4 +-
 .../arch/x86/diamondrapids/uncore-cache.json  | 1340 ++++++++++++++++-
 .../diamondrapids/uncore-interconnect.json    | 1255 ++++++++++++++-
 .../arch/x86/diamondrapids/uncore-io.json     |  305 ++++
 .../arch/x86/diamondrapids/uncore-memory.json | 1197 ++++++++++++++-
 .../arch/x86/diamondrapids/uncore-other.json  |   89 ++
 .../arch/x86/diamondrapids/uncore-power.json  |   11 +
 tools/perf/pmu-events/arch/x86/mapfile.csv    |    2 +-
 11 files changed, 4448 insertions(+), 108 deletions(-)
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-oth=
er.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-pow=
er.json

diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/counter.json b/to=
ols/perf/pmu-events/arch/x86/diamondrapids/counter.json
index 85e199e46d84..43fd5c2a32e5 100644
--- a/tools/perf/pmu-events/arch/x86/diamondrapids/counter.json
+++ b/tools/perf/pmu-events/arch/x86/diamondrapids/counter.json
@@ -34,6 +34,16 @@
         "CountersNumFixed": "0",
         "CountersNumGeneric": "4"
     },
+    {
+        "Unit": "sbo",
+        "CountersNumFixed": "0",
+        "CountersNumGeneric": "4"
+    },
+    {
+        "Unit": "SANTA",
+        "CountersNumFixed": "0",
+        "CountersNumGeneric": "4"
+    },
     {
         "Unit": "OTC",
         "CountersNumFixed": "0",
@@ -44,9 +54,44 @@
         "CountersNumFixed": "0",
         "CountersNumGeneric": "4"
     },
+    {
+        "Unit": "PCU",
+        "CountersNumFixed": "0",
+        "CountersNumGeneric": "4"
+    },
     {
         "Unit": "ULA",
         "CountersNumFixed": "0",
         "CountersNumGeneric": "4"
+    },
+    {
+        "Unit": "SNCU",
+        "CountersNumFixed": "0",
+        "CountersNumGeneric": "4"
+    },
+    {
+        "Unit": "CNCU",
+        "CountersNumFixed": "0",
+        "CountersNumGeneric": "4"
+    },
+    {
+        "Unit": "CRS",
+        "CountersNumFixed": "0",
+        "CountersNumGeneric": "4"
+    },
+    {
+        "Unit": "CMS",
+        "CountersNumFixed": "0",
+        "CountersNumGeneric": "4"
+    },
+    {
+        "Unit": "CPC",
+        "CountersNumFixed": "0",
+        "CountersNumGeneric": "4"
+    },
+    {
+        "Unit": "DDA",
+        "CountersNumFixed": "0",
+        "CountersNumGeneric": "4"
     }
 ]
\ No newline at end of file
diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/dmr-metrics.json =
b/tools/perf/pmu-events/arch/x86/diamondrapids/dmr-metrics.json
index 10c0011437ca..f7169a645352 100644
--- a/tools/perf/pmu-events/arch/x86/diamondrapids/dmr-metrics.json
+++ b/tools/perf/pmu-events/arch/x86/diamondrapids/dmr-metrics.json
@@ -34,6 +34,284 @@
         "MetricName": "C6_Pkg_Residency",
         "ScaleUnit": "100%"
     },
+    {
+        "BriefDescription": "The ratio of number of completed memory load =
instructions to the total number completed instructions",
+        "MetricExpr": "MEM_INST_RETIRED.ALL_LOADS / INST_RETIRED.ANY",
+        "MetricName": "core_loads_per_instr",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "The ratio of number of completed memory store=
 instructions to the total number completed instructions",
+        "MetricExpr": "MEM_INST_RETIRED.ALL_STORES / INST_RETIRED.ANY",
+        "MetricName": "core_stores_per_instr",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Cycles per instruction (CPI) retired; indicat=
ing how much time each executed instruction took; in units of cycles",
+        "MetricExpr": "CPU_CLK_UNHALTED.THREAD / INST_RETIRED.ANY",
+        "MetricName": "cpi",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "CPU operating frequency (in GHz)",
+        "MetricExpr": "CPU_CLK_UNHALTED.THREAD / CPU_CLK_UNHALTED.REF_TSC =
* #SYSTEM_TSC_FREQ / 1e9",
+        "MetricName": "cpu_operating_frequency",
+        "ScaleUnit": "1GHz"
+    },
+    {
+        "BriefDescription": "Percentage of time spent in the active CPU po=
wer state C0",
+        "MetricExpr": "tma_info_system_cpus_utilized",
+        "MetricName": "cpu_utilization",
+        "ScaleUnit": "100%"
+    },
+    {
+        "BriefDescription": "Bandwidth observed by the integrated Compute =
Express Link (CXL) controller of memory data received from the CXL device (=
inbound)",
+        "MetricExpr": "UNC_CXLCM_RX_PACK_BUF_INSERTS.MEM_DATA * 64 / 1e6 /=
 duration_time",
+        "MetricName": "cxl_bandwidth_inbound",
+        "ScaleUnit": "1MB/s"
+    },
+    {
+        "BriefDescription": "Bandwidth observed by the integrated Compute =
Express Link (CXL) controller of memory data transmitted to the CXL device =
(outbound)",
+        "MetricExpr": "UNC_CXLCM_TX_PACK_BUF_INSERTS.MEM_DATA * 64 / 1e6 /=
 duration_time",
+        "MetricName": "cxl_bandwidth_outbound",
+        "ScaleUnit": "1MB/s"
+    },
+    {
+        "BriefDescription": "Ratio of the number of completed page walks (=
for all page sizes) caused by demand data loads to the total number of comp=
leted instructions",
+        "MetricExpr": "DTLB_LOAD_MISSES.WALK_COMPLETED / INST_RETIRED.ANY"=
,
+        "MetricName": "dtlb_2nd_level_load_mpi",
+        "PublicDescription": "Ratio of the number of completed page walks =
(for all page sizes) caused by demand data loads to the total number of com=
pleted instructions. This implies it missed in the DTLB and further levels =
of TLB",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Ratio of the number of completed page walks (=
for all page sizes) caused by demand data stores to the total number of com=
pleted instructions",
+        "MetricExpr": "DTLB_STORE_MISSES.WALK_COMPLETED / INST_RETIRED.ANY=
",
+        "MetricName": "dtlb_2nd_level_store_mpi",
+        "PublicDescription": "Ratio of the number of completed page walks =
(for all page sizes) caused by demand data stores to the total number of co=
mpleted instructions. This implies it missed in the DTLB and further levels=
 of TLB",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Bandwidth of IO reads in MB/sec that are init=
iated by end device controllers that are requesting data from the CPU memor=
y, has a data granularity of 64 bytes",
+        "MetricExpr": "UNC_OTC_DRAM_CPL_DATA.CPL_ALL_PARTS * 64 / 1e6 / du=
ration_time",
+        "MetricName": "io_bandwidth_read",
+        "ScaleUnit": "1MB/s"
+    },
+    {
+        "BriefDescription": "Bandwidth of IO writes in MB/sec that are ini=
tiated by end device controllers that are writing data to the CPU memory, h=
as a data granularity of 4 bytes",
+        "MetricExpr": "UNC_ITC_INB_DATA_MEM.MWR_POSTED_ALL_PARTS * 4 / 1e6=
 / duration_time",
+        "MetricName": "io_bandwidth_write",
+        "ScaleUnit": "1MB/s"
+    },
+    {
+        "BriefDescription": "Bandwidth of PCIe peer-to-peer writes in MB/s=
ec as measured at the initiator port, counting posted write data (MWr) sent=
 by the initiator OTC to the target device, has a data granularity of 4 byt=
es",
+        "MetricExpr": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_ALL_PARTS * 4 / 1e=
6 / duration_time",
+        "MetricName": "io_p2p_write_bandwidth",
+        "ScaleUnit": "1MB/s"
+    },
+    {
+        "BriefDescription": "Percentage of inbound IO memory reads that mi=
ss the Scalable Caching Agent (SCA) IO cache",
+        "MetricExpr": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_MISS_FSRDCUR / UNC_SCA=
_TOR_INSERTS.PRQ_HIOP_FSRDCUR",
+        "MetricName": "io_read_sca_cache_miss",
+        "PublicDescription": "Percentage of inbound IO memory reads that m=
iss the Scalable Caching Agent (SCA) IO cache. A read that misses here can =
still be resolved by a hit in the core building block (CBB) cache rather th=
an reaching system memory , see metric_IO read CBB cache hit % for that bre=
akdown. Inbound reads are issued by PCIe devices requesting data from syste=
m memory",
+        "ScaleUnit": "100%"
+    },
+    {
+        "BriefDescription": "Ratio of the number of completed page walks (=
for all page sizes) caused by a code fetch to the total number of completed=
 instructions",
+        "MetricExpr": "ITLB_MISSES.WALK_COMPLETED / INST_RETIRED.ANY",
+        "MetricName": "itlb_2nd_level_mpi",
+        "PublicDescription": "Ratio of the number of completed page walks =
(for all page sizes) caused by a code fetch to the total number of complete=
d instructions. This implies it missed in the ITLB (Instruction TLB) and fu=
rther levels of TLB",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Ratio of the number of code read requests mis=
sing in L1 instruction cache (includes prefetches) to the total number of c=
ompleted instructions",
+        "MetricExpr": "L2_RQSTS.ALL_CODE_RD / INST_RETIRED.ANY",
+        "MetricName": "l1_i_code_read_misses_with_prefetches_per_instr",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Ratio of the number of demand load requests h=
itting in L1 data cache to the total number of completed instructions",
+        "MetricExpr": "MEM_LOAD_RETIRED.L1_HIT / INST_RETIRED.ANY",
+        "MetricName": "l1d_demand_data_read_hits_per_instr",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Ratio of the number of requests missing L1 da=
ta cache (includes data+rfo w/ prefetches) to the total number of completed=
 instructions",
+        "MetricExpr": "L1D.L1_REPLACEMENT / INST_RETIRED.ANY",
+        "MetricName": "l1d_mpi",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Ratio of the number of code read requests mis=
sing L2 cache to the total number of completed instructions",
+        "MetricExpr": "L2_RQSTS.CODE_RD_MISS / INST_RETIRED.ANY",
+        "MetricName": "l2_demand_code_mpi",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Ratio of the number of completed demand load =
requests hitting in L2 cache to the total number of completed instructions"=
,
+        "MetricExpr": "MEM_LOAD_RETIRED.L2_HIT_LOCAL / INST_RETIRED.ANY",
+        "MetricName": "l2_demand_data_read_hits_per_instr",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Ratio of the number of completed data read re=
quests missing L2 cache to the total number of completed instructions",
+        "MetricExpr": "MEM_LOAD_RETIRED.L2_MISS / INST_RETIRED.ANY",
+        "MetricName": "l2_demand_data_read_mpi",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Core read requests that HIT an ESF (exclusive=
, shared, forward) cacheline in another core module's L2 cache in a differe=
nt CBB on the same socket and forwards the line to requesting core",
+        "MetricExpr": "OMR.READS_TO_CORE.L2_HITESF_OTHER_CBB_LOCAL_SOCKET =
/ INST_RETIRED.ANY",
+        "MetricName": "l2_hit_esf_other_cbb_local_socket",
+        "PublicDescription": "Core read requests that HIT an ESF (exclusiv=
e, shared, forward) cacheline in another core module's L2 cache in a differ=
ent CBB on the same socket and forwards the line to requesting core. Includ=
es Demand Data Read, Demand RFO, Demand Code Read, Software Prefetch, L1 Ha=
rdware Prefetch(Data Read, RFO, Code Read) and L2 Hardware Prefetch(Data Re=
ad, RFO, Code Read)",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Core read requests that HIT an ESF (exclusive=
, shared, forward) cacheline in another core module's L2 cache within the s=
ame CBB and forwards the line to requesting core",
+        "MetricExpr": "OMR.READS_TO_CORE.OTHER_MODULE_L2_HITESF_SAME_CBB /=
 INST_RETIRED.ANY",
+        "MetricName": "l2_hit_esf_other_module_same_cbb",
+        "PublicDescription": "Core read requests that HIT an ESF (exclusiv=
e, shared, forward) cacheline in another core module's L2 cache within the =
same CBB and forwards the line to requesting core. Includes Demand Data Rea=
d, Demand RFO, Demand Code Read, Software Prefetch, L1 Hardware Prefetch(Da=
ta Read, RFO, Code Read) and L2 Hardware Prefetch(Data Read, RFO, Code Read=
)",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Core read requests that HIT a modified cachel=
ine in another core module's L2 cache in different CBB on the same socket a=
nd forwards the line to requesting core",
+        "MetricExpr": "OMR.READS_TO_CORE.L2_HITM_OTHER_CBB_LOCAL_SOCKET / =
INST_RETIRED.ANY",
+        "MetricName": "l2_hitm_other_cbb_local_socket",
+        "PublicDescription": "Core read requests that HIT a modified cache=
line in another core module's L2 cache in different CBB on the same socket =
and forwards the line to requesting core. Includes Demand Data Read, Demand=
 RFO, Demand Code Read, Software Prefetch, L1 Hardware Prefetch(Data Read, =
RFO, Code Read) and L2 Hardware Prefetch(Data Read, RFO, Code Read)",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Core read requests that HIT a modified cachel=
ine in another core module's L2 cache within the same CBB and forwards the =
line to requesting core",
+        "MetricExpr": "OMR.READS_TO_CORE.OTHER_MODULE_L2_HITM_SAME_CBB / I=
NST_RETIRED.ANY",
+        "MetricName": "l2_hitm_other_module_same_cbb",
+        "PublicDescription": "Core read requests that HIT a modified cache=
line in another core module's L2 cache within the same CBB and forwards the=
 line to requesting core. Includes Demand Data Read, Demand RFO, Demand Cod=
e Read, Software Prefetch, L1 Hardware Prefetch(Data Read, RFO, Code Read) =
and L2 Hardware Prefetch(Data Read, RFO, Code Read)",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Ratio of the number of requests missing L2 ca=
che (includes code+data+rfo w/ prefetches) to the total number of completed=
 instructions",
+        "MetricExpr": "L2_LINES_IN.ALL / INST_RETIRED.ANY",
+        "MetricName": "l2_mpi",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Ratio of the number of code read requests mis=
sing last level core cache (LLC) to the total number of completed instructi=
ons, includes demand, prefetch and LLC prefetch code reads",
+        "MetricExpr": "(UNC_CBO_TOR_ALLOCATION.MISS_CRD + UNC_CBO_TOR_ALLO=
CATION.MISS_CRD_PREF + UNC_CBO_TOR_ALLOCATION.MISS_LLCPREFCODE) / INST_RETI=
RED.ANY",
+        "MetricName": "llc_code_read_mpi_demand_plus_prefetch",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Ratio of the number of data read requests mis=
sing last level core cache (LLC) to the total number of completed instructi=
ons",
+        "MetricExpr": "(UNC_CBO_TOR_ALLOCATION.MISS_LLCPREFDATA + UNC_CBO_=
TOR_ALLOCATION.MISS_DRD_OPT + UNC_CBO_TOR_ALLOCATION.MISS_DRD_OPT_PREF) / I=
NST_RETIRED.ANY",
+        "MetricName": "llc_data_read_mpi_demand_plus_prefetch",
+        "PublicDescription": "Ratio of the number of data read requests mi=
ssing last level core cache (LLC) to the total number of completed instruct=
ions. Includes LLC data prefetches, demand reads and prefetch reads",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Average latency of a last level cache (LLC) d=
emand data read (DRD_OPT) miss in nanoseconds",
+        "MetricExpr": "1e9 * (UNC_CBO_TOR_OCCUPANCY.MISS_DRD_OPT / UNC_CBO=
_TOR_ALLOCATION.MISS_DRD_OPT) / (UNC_CBO_CLOCKTICKS / aggr_nr(UNC_CBO_TOR_O=
CCUPANCY.MISS_DRD_OPT)) * duration_time",
+        "MetricName": "llc_demand_data_read_miss_latency",
+        "ScaleUnit": "1ns"
+    },
+    {
+        "BriefDescription": "Core read requests that HIT an ESF (exclusive=
, shared, forward) cacheline in the last level cache (LLC) in a different C=
BB on the same socket and forwards the line to requesting core",
+        "MetricExpr": "OMR.READS_TO_CORE.L3_HITESF_OTHER_CBB_LOCAL_SOCKET =
/ INST_RETIRED.ANY",
+        "MetricName": "llc_hit_esf_other_cbb_local_socket",
+        "PublicDescription": "Core read requests that HIT an ESF (exclusiv=
e, shared, forward) cacheline in the last level cache (LLC) in a different =
CBB on the same socket and forwards the line to requesting core. Includes D=
emand Data Read, Demand RFO, Demand Code Read, Software Prefetch, L1 Hardwa=
re Prefetch(Data Read, RFO, Code Read) and L2 Hardware Prefetch(Data Read, =
RFO, Code Read)",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Core read requests that HIT an ESF (exclusive=
, shared, forward) cacheline in the last level cache (LLC) within the same =
CBB and forwards the line to requesting core",
+        "MetricExpr": "OMR.READS_TO_CORE.L3_HITESF_SAME_CBB / INST_RETIRED=
.ANY",
+        "MetricName": "llc_hit_esf_same_cbb",
+        "PublicDescription": "Core read requests that HIT an ESF (exclusiv=
e, shared, forward) cacheline in the last level cache (LLC) within the same=
 CBB and forwards the line to requesting core. Includes Demand Data Read, D=
emand RFO, Demand Code Read, Software Prefetch, L1 Hardware Prefetch(Data R=
ead, RFO, Code Read) and L2 Hardware Prefetch(Data Read, RFO, Code Read)",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Core read requests that HIT a modified cachel=
ine in the last level cache (LLC) within a different CBB on the same socket=
 and forwards the line to requesting core",
+        "MetricExpr": "OMR.READS_TO_CORE.L3_HITM_OTHER_CBB_LOCAL_SOCKET / =
INST_RETIRED.ANY",
+        "MetricName": "llc_hitm_other_cbb_local_socket",
+        "PublicDescription": "Core read requests that HIT a modified cache=
line in the last level cache (LLC) within a different CBB on the same socke=
t and forwards the line to requesting core. Includes Demand Data Read, Dema=
nd RFO, Demand Code Read, Software Prefetch, L1 Hardware Prefetch(Data Read=
, RFO, Code Read) and L2 Hardware Prefetch(Data Read, RFO, Code Read)",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Core read requests that HIT a modified cachel=
ine in the last level cache (LLC) within the same CBB and forwards the line=
 to requesting core",
+        "MetricExpr": "OMR.READS_TO_CORE.L3_HITM_SAME_CBB / INST_RETIRED.A=
NY",
+        "MetricName": "llc_hitm_same_cbb",
+        "PublicDescription": "Core read requests that HIT a modified cache=
line in the last level cache (LLC) within the same CBB and forwards the lin=
e to requesting core. Includes Demand Data Read, Demand RFO, Demand Code Re=
ad, Software Prefetch, L1 Hardware Prefetch(Data Read, RFO, Code Read) and =
L2 Hardware Prefetch(Data Read, RFO, Code Read)",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Ratio of the last level cache (LLC) misses to=
 the number of completed instructions, including requests that are code rea=
ds, LLC data prefetches, data reads, data read prefetches, LLC read for own=
ership (RFO) prefetches, demand RFOs, RFO prefetches and LLC prefetch code =
reads",
+        "MetricExpr": "(UNC_CBO_TOR_ALLOCATION.MISS_CRD + UNC_CBO_TOR_ALLO=
CATION.MISS_LLCPREFDATA + UNC_CBO_TOR_ALLOCATION.MISS_DRD_OPT + UNC_CBO_TOR=
_ALLOCATION.MISS_DRD_OPT_PREF + UNC_CBO_TOR_ALLOCATION.MISS_LLCPREFRFO + UN=
C_CBO_TOR_ALLOCATION.MISS_READFOROWNERSHIP + UNC_CBO_TOR_ALLOCATION.MISS_RF=
O_PREF + UNC_CBO_TOR_ALLOCATION.MISS_LLCPREFCODE + UNC_CBO_TOR_ALLOCATION.M=
ISS_CRD_PREF) / INST_RETIRED.ANY",
+        "MetricName": "llc_mpi",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Last level cache (LLC) page walk misses per i=
nstruction",
+        "MetricExpr": "UNC_CBO_TOR_ALLOCATION.MISS_DRDPTE / INST_RETIRED.A=
NY",
+        "MetricName": "llc_page_walk_mpi",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "Ratio of the number of read for ownership req=
uests (RFO) missing last level core cache (LLC) to the total number of comp=
leted instructions",
+        "MetricExpr": "(UNC_CBO_TOR_ALLOCATION.MISS_LLCPREFRFO + UNC_CBO_T=
OR_ALLOCATION.MISS_READFOROWNERSHIP + UNC_CBO_TOR_ALLOCATION.MISS_RFO_PREF)=
 / INST_RETIRED.ANY",
+        "MetricName": "llc_rfo_read_mpi_demand_plus_prefetch",
+        "PublicDescription": "Ratio of the number of read for ownership re=
quests (RFO) missing last level core cache (LLC) to the total number of com=
pleted instructions. Includes LLC RFO prefetches, demand RFOs and RFO prefe=
tches",
+        "ScaleUnit": "1per_instr"
+    },
+    {
+        "BriefDescription": "DDR memory read bandwidth (MB/sec)",
+        "MetricExpr": "UNC_M_CAS_COUNT.RD * 64 / 1e6 / duration_time",
+        "MetricName": "memory_bandwidth_read",
+        "ScaleUnit": "1MB/s"
+    },
+    {
+        "BriefDescription": "DDR memory bandwidth (MB/sec)",
+        "MetricExpr": "(UNC_M_CAS_COUNT.RD + UNC_M_CAS_COUNT.WR) * 64 / 1e=
6 / duration_time",
+        "MetricName": "memory_bandwidth_total",
+        "ScaleUnit": "1MB/s"
+    },
+    {
+        "BriefDescription": "DDR memory write bandwidth (MB/sec)",
+        "MetricExpr": "UNC_M_CAS_COUNT.WR * 64 / 1e6 / duration_time",
+        "MetricName": "memory_bandwidth_write",
+        "ScaleUnit": "1MB/s"
+    },
+    {
+        "BriefDescription": "The percent of memory DDR requests that are p=
age empty, requiring ACT and CAS DDR commands",
+        "MetricExpr": "(UNC_M_PRE_COUNT.PGT + UNC_M_CAS_COUNT.ALL_PRE_REG =
+ (UNC_M_ACT_COUNT.ALL - (UNC_M_PRE_COUNT.ALL + UNC_M_CAS_COUNT.ALL_PRE_REG=
))) / (UNC_M_CAS_COUNT.RD + UNC_M_CAS_COUNT.WR)",
+        "MetricName": "memory_page_empty",
+        "ScaleUnit": "100%"
+    },
+    {
+        "BriefDescription": "The percent of memory DDR requests that are p=
age hits, requiring only a CAS DDR command",
+        "MetricExpr": "1 - UNC_M_ACT_COUNT.ALL / (UNC_M_CAS_COUNT.RD + UNC=
_M_CAS_COUNT.WR)",
+        "MetricName": "memory_page_hit",
+        "ScaleUnit": "100%"
+    },
+    {
+        "BriefDescription": "The percent of memory DDR requests that are p=
age misses, requiring PRE, ACT and CAS DDR commands",
+        "MetricExpr": "(UNC_M_PRE_COUNT.ALL - UNC_M_PRE_COUNT.PGT) / (UNC_=
M_CAS_COUNT.RD + UNC_M_CAS_COUNT.WR)",
+        "MetricName": "memory_page_miss",
+        "ScaleUnit": "100%"
+    },
+    {
+        "BriefDescription": "Uops delivered from decoded instruction cache=
 (decoded stream buffer or DSB) as a percent of total uops delivered to Ins=
truction Decode Queue",
+        "MetricExpr": "IDQ.DSB_UOPS / (IDQ.DSB_UOPS + IDQ.MITE_UOPS + IDQ.=
MS_UOPS + LSD.UOPS)",
+        "MetricName": "percent_uops_delivered_from_decoded_icache",
+        "ScaleUnit": "100%"
+    },
+    {
+        "BriefDescription": "Uops delivered from legacy decode pipeline (M=
icro-instruction Translation Engine or MITE) as a percent of total uops del=
ivered to Instruction Decode Queue",
+        "MetricExpr": "IDQ.MITE_UOPS / (IDQ.DSB_UOPS + IDQ.MITE_UOPS + IDQ=
.MS_UOPS + LSD.UOPS)",
+        "MetricName": "percent_uops_delivered_from_legacy_decode_pipeline"=
,
+        "ScaleUnit": "100%"
+    },
+    {
+        "BriefDescription": "Uops delivered from microcode sequencer (MS) =
as a percent of total uops delivered to Instruction Decode Queue",
+        "MetricExpr": "IDQ.MS_UOPS / (IDQ.DSB_UOPS + IDQ.MITE_UOPS + IDQ.M=
S_UOPS + LSD.UOPS)",
+        "MetricName": "percent_uops_delivered_from_microcode_sequencer",
+        "ScaleUnit": "100%"
+    },
     {
         "BriefDescription": "Percentage of cycles spent in System Manageme=
nt Interrupts.",
         "MetricExpr": "((msr@aperf@ - cycles) / msr@aperf@ if msr@smi@ > 0=
 else 0)",
@@ -2162,5 +2440,11 @@
         "MetricThreshold": "tma_x87_use > 0.1 & (tma_fp_arith > 0.2 & tma_=
light_operations > 0.6)",
         "PublicDescription": "This metric serves as an approximation of le=
gacy x87 usage. It accounts for instructions beyond X87 FP arithmetic opera=
tions; hence may be used as a thermometer to avoid X87 high usage and prefe=
rably upgrade to modern ISA. See Tip under Tuning Hint.",
         "ScaleUnit": "100%"
+    },
+    {
+        "BriefDescription": "Intel(R) Ultra Path Interconnect (UPI) transm=
it bandwidth (MB/sec)",
+        "MetricExpr": "(ula_0@UNC_ULA_UFI_F2A_TXN_COUNT.DATA_CH@ + ula_13@=
UNC_ULA_UFI_F2A_TXN_COUNT.DATA_CH@) * 64 / 1e6 / duration_time",
+        "MetricName": "upi_transmit_bw",
+        "ScaleUnit": "1MB/s"
     }
 ]
diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/memory.json b/too=
ls/perf/pmu-events/arch/x86/diamondrapids/memory.json
index ec98addb2765..3e78fc9fde2a 100644
--- a/tools/perf/pmu-events/arch/x86/diamondrapids/memory.json
+++ b/tools/perf/pmu-events/arch/x86/diamondrapids/memory.json
@@ -23,7 +23,7 @@
         "EventCode": "0xcd",
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT",
         "MSRIndex": "0x3F6",
-        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than any number of cycles.=
  Reported latency may be longer than just the memory latency. Available PD=
IST counters: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than any number of cycles.=
  Reported latency may be longer than just the memory latency.",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -35,7 +35,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_1024",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x400",
-        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 1024 cycles.  Reporte=
d latency may be longer than just the memory latency. Available PDIST count=
ers: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 1024 cycles.  Reporte=
d latency may be longer than just the memory latency.",
         "SampleAfterValue": "53",
         "UMask": "0x1"
     },
@@ -47,7 +47,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_128",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x80",
-        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 128 cycles.  Reported=
 latency may be longer than just the memory latency. Available PDIST counte=
rs: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 128 cycles.  Reported=
 latency may be longer than just the memory latency.",
         "SampleAfterValue": "1009",
         "UMask": "0x1"
     },
@@ -59,7 +59,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_16",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x10",
-        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 16 cycles.  Reported =
latency may be longer than just the memory latency. Available PDIST counter=
s: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 16 cycles.  Reported =
latency may be longer than just the memory latency.",
         "SampleAfterValue": "20011",
         "UMask": "0x1"
     },
@@ -71,7 +71,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_2",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x2",
-        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 2 cycles.  Reported l=
atency may be longer than just the memory latency. Available PDIST counters=
: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 2 cycles.  Reported l=
atency may be longer than just the memory latency.",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -83,7 +83,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_2048",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x800",
-        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 2048 cycles.  Reporte=
d latency may be longer than just the memory latency. Available PDIST count=
ers: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 2048 cycles.  Reporte=
d latency may be longer than just the memory latency.",
         "SampleAfterValue": "23",
         "UMask": "0x1"
     },
@@ -95,7 +95,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_256",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x100",
-        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 256 cycles.  Reported=
 latency may be longer than just the memory latency. Available PDIST counte=
rs: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 256 cycles.  Reported=
 latency may be longer than just the memory latency.",
         "SampleAfterValue": "503",
         "UMask": "0x1"
     },
@@ -107,7 +107,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_32",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x20",
-        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 32 cycles.  Reported =
latency may be longer than just the memory latency. Available PDIST counter=
s: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 32 cycles.  Reported =
latency may be longer than just the memory latency.",
         "SampleAfterValue": "100007",
         "UMask": "0x1"
     },
@@ -119,7 +119,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_4",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x4",
-        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 4 cycles.  Reported l=
atency may be longer than just the memory latency. Available PDIST counters=
: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 4 cycles.  Reported l=
atency may be longer than just the memory latency.",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -131,7 +131,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_512",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x200",
-        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 512 cycles.  Reported=
 latency may be longer than just the memory latency. Available PDIST counte=
rs: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 512 cycles.  Reported=
 latency may be longer than just the memory latency.",
         "SampleAfterValue": "101",
         "UMask": "0x1"
     },
@@ -143,7 +143,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_64",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x40",
-        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 64 cycles.  Reported =
latency may be longer than just the memory latency. Available PDIST counter=
s: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 64 cycles.  Reported =
latency may be longer than just the memory latency.",
         "SampleAfterValue": "2003",
         "UMask": "0x1"
     },
@@ -155,7 +155,7 @@
         "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_8",
         "MSRIndex": "0x3F6",
         "MSRValue": "0x8",
-        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 8 cycles.  Reported l=
atency may be longer than just the memory latency. Available PDIST counters=
: 0,1",
+        "PublicDescription": "Counts randomly selected loads when the late=
ncy from first dispatch to completion is greater than 8 cycles.  Reported l=
atency may be longer than just the memory latency.",
         "SampleAfterValue": "50021",
         "UMask": "0x1"
     },
diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/pipeline.json b/t=
ools/perf/pmu-events/arch/x86/diamondrapids/pipeline.json
index cde1e1047612..97d9d3efd881 100644
--- a/tools/perf/pmu-events/arch/x86/diamondrapids/pipeline.json
+++ b/tools/perf/pmu-events/arch/x86/diamondrapids/pipeline.json
@@ -45,12 +45,12 @@
         "UMask": "0x9"
     },
     {
-        "BriefDescription": "Cycles when integer divide unit is busy execu=
ting divide or square root operations.",
+        "BriefDescription": "Cycles when integer divide unit is busy execu=
ting divide operations.",
         "Counter": "0,1,2,3,4,5,6,7",
         "CounterMask": "1",
         "EventCode": "0xb0",
         "EventName": "ARITH.IDIV_ACTIVE",
-        "PublicDescription": "Counts cycles when divide unit is busy execu=
ting divide or square root operations. Accounts for integer operations only=
.",
+        "PublicDescription": "Counts cycles when divide unit is busy execu=
ting divide operations. Accounts for integer operations only.",
         "SampleAfterValue": "1000003",
         "UMask": "0x8"
     },
diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-cache.json=
 b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-cache.json
index db5c201fddd0..55a48601a1ed 100644
--- a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-cache.json
+++ b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-cache.json
@@ -1,132 +1,1067 @@
 [
+    {
+        "BriefDescription": "LLC Lookup request that access cache and have=
 the CRD opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.CRD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.CRD",
+        "UMask": "0xc0a00ff",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and have=
 the CRd_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.CRD_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.CRD_PREF",
+        "UMask": "0xc8a00ff",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and have=
 the CRd_UC opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.CRD_UC",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.CRD_UC",
+        "UMask": "0xc2a00ff",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and have=
 the DRd_Opt opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.DRD_OPT",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.DRD_OPT",
+        "UMask": "0xc2200ff",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and have=
 the DRd_Opt_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.DRD_OPT_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.DRD_OPT_PREF",
+        "UMask": "0xca200ff",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in E-state",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.E",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.E",
+        "UMask": "0xf2",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in E-state with the CRD opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.E_CRD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.E_CRD",
+        "UMask": "0xc0a00f2",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in E-state with the CRD_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.E_CRD_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.E_CRD_PREF",
+        "UMask": "0xc8a00f2",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in E-state with the DRd_Opt opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.E_DRD_OPT",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.E_DRD_OPT",
+        "UMask": "0xc2200f2",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in E-state with the DRd_Opt_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.E_DRD_OPT_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.E_DRD_OPT_PREF",
+        "UMask": "0xca200f2",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in E-state with the LlcPrefCode opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.E_LLCPREFCODE",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.E_LLCPREFCODE",
+        "UMask": "0xcea00f2",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in E-state with the LlcPrefData opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.E_LLCPREFDATA",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.E_LLCPREFDATA",
+        "UMask": "0xed200f2",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in E-state with the LlcPrefRFO opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.E_LLCPREFRFO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.E_LLCPREFRFO",
+        "UMask": "0xec200f2",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in E-state with the RFO_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.E_RFO_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.E_RFO_PREF",
+        "UMask": "0xc8200f2",
+        "Unit": "cbo"
+    },
     {
         "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the CRD opcode",
         "Counter": "0,1,2,3",
-        "EventCode": "0x34",
-        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_CRD",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_CRD",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_CRD",
+        "UMask": "0xc0a00f7",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the CRD_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_CRD_PREF",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_CRD_PREF",
+        "UMask": "0xc8a00f7",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the DRd_Opt opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_DRD_OPT",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_DRD_OPT",
+        "UMask": "0xc2200f7",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the DRd_Opt_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_DRD_OPT_PREF",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_DRD_OPT_PREF",
+        "UMask": "0xca200f7",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the LlcPrefCode opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_LLCPREFCODE",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_LLCPREFCODE",
+        "UMask": "0xcea00f7",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the LlcPrefData opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_LLCPREFDATA",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_LLCPREFDATA",
+        "UMask": "0xed200f7",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the LlcPrefRFO opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_LLCPREFRFO",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_LLCPREFRFO",
+        "UMask": "0xec200f7",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the ReadForOwnership opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_READFOROWNERSHIP",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_READFOROWNERSHIP",
+        "UMask": "0xc0200f7",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the RFO_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_RFO_PREF",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_RFO_PREF",
+        "UMask": "0xc8200f7",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in I-state",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.I",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.I",
+        "UMask": "0xf8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in I-state with the CRD opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.I_CRD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.I_CRD",
+        "UMask": "0xc0a00f8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in I-state with the CRD_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.I_CRD_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.I_CRD_PREF",
+        "UMask": "0xc8a00f8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in I-state with the DRd_Opt opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.I_DRD_OPT",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.I_DRD_OPT",
+        "UMask": "0xc2200f8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in I-state with the DRd_Opt_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.I_DRD_OPT_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.I_DRD_OPT_PREF",
+        "UMask": "0xca200f8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in I-state with the LlcPrefCode opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.I_LLCPREFCODE",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.I_LLCPREFCODE",
+        "UMask": "0xcea00f8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in I-state with the LlcPrefData opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.I_LLCPREFDATA",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.I_LLCPREFDATA",
+        "UMask": "0xed200f8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in I-state with the LlcPrefRFO opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.I_LLCPREFRFO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.I_LLCPREFRFO",
+        "UMask": "0xec200f8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in I-state with the RFO_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.I_RFO_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.I_RFO_PREF",
+        "UMask": "0xc8200f8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and have=
 the LlcPrefCode opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.LLCPREFCODE",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.LLCPREFCODE",
+        "UMask": "0xcea00ff",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and have=
 the LlcPrefData opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.LLCPREFDATA",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.LLCPREFDATA",
+        "UMask": "0xed200ff",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and have=
 the LlcPrefRFO opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.LLCPREFRFO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.LLCPREFRFO",
+        "UMask": "0xec200ff",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in M-state",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.M",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.M",
+        "UMask": "0xf1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in M-state with the CRD opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.M_CRD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.M_CRD",
+        "UMask": "0xc0a00f1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in M-state with the CRD_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.M_CRD_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.M_CRD_PREF",
+        "UMask": "0xc8a00f1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in M-state with the DRd_Opt opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.M_DRD_OPT",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.M_DRD_OPT",
+        "UMask": "0xc2200f1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in M-state with the DRd_Opt_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.M_DRD_OPT_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.M_DRD_OPT_PREF",
+        "UMask": "0xca200f1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in M-state with the LlcPrefCode opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.M_LLCPREFCODE",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.M_LLCPREFCODE",
+        "UMask": "0xcea00f1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in M-state with the LlcPrefData opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.M_LLCPREFDATA",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.M_LLCPREFDATA",
+        "UMask": "0xed200f1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in M-state with the LlcPrefRFO opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.M_LLCPREFRFO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.M_LLCPREFRFO",
+        "UMask": "0xec200f1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in M-state with the RFO_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.M_RFO_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.M_RFO_PREF",
+        "UMask": "0xc8200f1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and have=
 the RFO_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.RFO_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.RFO_PREF",
+        "UMask": "0xc8200ff",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in S-state",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.S",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.S",
+        "UMask": "0xf4",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in S-state with the CRD opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.S_CRD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.S_CRD",
+        "UMask": "0xc0a00f4",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in S-state with the CRD_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.S_CRD_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.S_CRD_PREF",
+        "UMask": "0xc8a00f4",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in S-state with the DRd_Opt opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.S_DRD_OPT",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.S_DRD_OPT",
+        "UMask": "0xc2200f4",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in S-state with the DRd_Opt_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.S_DRD_OPT_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.S_DRD_OPT_PREF",
+        "UMask": "0xca200f4",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in S-state with the LlcPrefCode opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.S_LLCPREFCODE",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.S_LLCPREFCODE",
+        "UMask": "0xcea00f4",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in S-state with the LlcPrefData opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.S_LLCPREFDATA",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.S_LLCPREFDATA",
+        "UMask": "0xed200f4",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in S-state with the LlcPrefRFO opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.S_LLCPREFRFO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.S_LLCPREFRFO",
+        "UMask": "0xec200f4",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "LLC Lookup request that access cache and foun=
d line in S-state with the RFO_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_CBO_CACHE_LOOKUP.S_RFO_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.S_RFO_PREF",
+        "UMask": "0xc8200f4",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Increments once per CBO clock, runs at UCLK (=
2700Mhz default)",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x01",
+        "EventName": "UNC_CBO_CLOCKTICKS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_CLOCKTICKS",
+        "UMask": "0x1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Sent RspI as a response for UpdateM ( all cas=
es)",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x29",
+        "EventName": "UNC_CBO_DDIO_NACK.ANY",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_DDIO_NACK.ANY",
+        "UMask": "0x1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Cache line in the E-state was victimized due =
to replacement.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x37",
+        "EventName": "UNC_CBO_LINES_VICTIMIZED.E",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_LINES_VICTIMIZED.E",
+        "UMask": "0x2",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Snoop filter entry in the E-state was victimi=
zed due to replacement.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x37",
+        "EventName": "UNC_CBO_LINES_VICTIMIZED.E_SF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_LINES_VICTIMIZED.E_SF",
+        "UMask": "0x12",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Cache line in the I-state was victimized due =
to replacement.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x37",
+        "EventName": "UNC_CBO_LINES_VICTIMIZED.I",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_LINES_VICTIMIZED.I",
+        "UMask": "0x8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Snoop filter entry in the I-state was victimi=
zed due to replacement.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x37",
+        "EventName": "UNC_CBO_LINES_VICTIMIZED.I_SF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_LINES_VICTIMIZED.I_SF",
+        "UMask": "0x18",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Cache line in the M-state was victimized due =
to replacement.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x37",
+        "EventName": "UNC_CBO_LINES_VICTIMIZED.M",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_LINES_VICTIMIZED.M",
+        "UMask": "0x1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Snoop filter entry in the M-state was victimi=
zed due to replacement.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x37",
+        "EventName": "UNC_CBO_LINES_VICTIMIZED.M_SF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_LINES_VICTIMIZED.M_SF",
+        "UMask": "0x11",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Cache line in the S-state was victimized due =
to replacement.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x37",
+        "EventName": "UNC_CBO_LINES_VICTIMIZED.S",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_LINES_VICTIMIZED.S",
+        "UMask": "0x4",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Snoop filter entry in the S-state was victimi=
zed due to replacement.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x37",
+        "EventName": "UNC_CBO_LINES_VICTIMIZED.S_SF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_LINES_VICTIMIZED.S_SF",
+        "UMask": "0x14",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "A request in ring targeted for this IRQ but n=
o place in IRQ. The count is done at the target Cbo. (P2C)",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x05",
+        "EventName": "UNC_CBO_RING_BOUNCES.AD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_RING_BOUNCES.AD",
+        "UMask": "0x1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of times Responses (GO, WR-Pull) to Co=
re bounce on that ring. (C2P)",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x05",
+        "EventName": "UNC_CBO_RING_BOUNCES.AK",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_RING_BOUNCES.AK",
+        "UMask": "0x2",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of times Data to core bounce on BL rin=
g. (C2P)",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x05",
+        "EventName": "UNC_CBO_RING_BOUNCES.BL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_RING_BOUNCES.BL",
+        "UMask": "0x4",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of times Requests (snoops) to Core bou=
nce on that ring. (C2P)",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x05",
+        "EventName": "UNC_CBO_RING_BOUNCES.IV",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_RING_BOUNCES.IV",
+        "UMask": "0x8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of all entries allocated. Includes als=
o retries.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL",
+        "UMask": "0x8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the CLDemote opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_CLDEMOTE",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_CLDEMOTE",
+        "UMask": "0xe020008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the CLFlush opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_CLFLUSH",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_CLFLUSH",
+        "UMask": "0xcc20008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the CLFlushOpt opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_CLFLUSHOPT",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_CLFLUSHOPT",
+        "UMask": "0xcd20008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the CRD opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_CRD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_CRD",
+        "UMask": "0xc0a0008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the CRd_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_CRD_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_CRD_PREF",
+        "UMask": "0xc8a0008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the DRdPTE opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_DRDPTE",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_DRDPTE",
+        "UMask": "0xc320008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the DRd_Opt opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_DRD_OPT",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_DRD_OPT",
+        "UMask": "0xc220008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the DRd_Opt_Pref opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_DRD_OPT_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_DRD_OPT_PREF",
+        "UMask": "0xca20008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the ItoM opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_ITOM",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_ITOM",
+        "UMask": "0xe420008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the LlcPrefCode opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_LLCPREFCODE",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_LLCPREFCODE",
+        "UMask": "0xcea0008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the LlcPrefData opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_LLCPREFDATA",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_LLCPREFDATA",
+        "UMask": "0xed20008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the LlcPrefRFO opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_LLCPREFRFO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_LLCPREFRFO",
+        "UMask": "0xec20008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the No_Rsp opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_NO_RSP",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_NO_RSP",
+        "UMask": "0x4fa0008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the PRd opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_PRD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_PRD",
+        "UMask": "0xc3a0008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the ReadForOwnership opcode",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_READFOROWNERSHIP",
+        "Experimental": "1",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_CRD",
-        "UMask": "0xc0a00f7",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_READFOROWNERSHIP"=
,
+        "UMask": "0xc020008",
         "Unit": "cbo"
     },
     {
-        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the CRD_Pref opcode",
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the RFO_Pref opcode",
         "Counter": "0,1,2,3",
-        "EventCode": "0x34",
-        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_CRD_PREF",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_RFO_PREF",
+        "Experimental": "1",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_CRD_PREF",
-        "UMask": "0xc8a00f7",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_RFO_PREF",
+        "UMask": "0xc820008",
         "Unit": "cbo"
     },
     {
-        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the DRd_Opt opcode",
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the SpecItoM opcode",
         "Counter": "0,1,2,3",
-        "EventCode": "0x34",
-        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_DRD_OPT",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_SPECITOM",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_DRD_OPT",
-        "UMask": "0xc2200f7",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_SPECITOM",
+        "UMask": "0xe520008",
         "Unit": "cbo"
     },
     {
-        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the DRd_Opt_Pref opcode",
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the UpdateM opcode",
         "Counter": "0,1,2,3",
-        "EventCode": "0x34",
-        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_DRD_OPT_PREF",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_UPDATEM",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_DRD_OPT_PREF",
-        "UMask": "0xca200f7",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_UPDATEM",
+        "UMask": "0x7a0008",
         "Unit": "cbo"
     },
     {
-        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the LlcPrefCode opcode",
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the WbEFtoE opcode",
         "Counter": "0,1,2,3",
-        "EventCode": "0x34",
-        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_LLCPREFCODE",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_WBEFTOE",
+        "Experimental": "1",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_LLCPREFCODE",
-        "UMask": "0xcea00f7",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_WBEFTOE",
+        "UMask": "0xe3a0008",
         "Unit": "cbo"
     },
     {
-        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the LlcPrefData opcode",
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the WbEFtoI opcode",
         "Counter": "0,1,2,3",
-        "EventCode": "0x34",
-        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_LLCPREFDATA",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_WBEFTOI",
+        "Experimental": "1",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_LLCPREFDATA",
-        "UMask": "0xed200f7",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_WBEFTOI",
+        "UMask": "0xe320008",
         "Unit": "cbo"
     },
     {
-        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the LlcPrefRFO opcode",
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the WbInvd opcode",
         "Counter": "0,1,2,3",
-        "EventCode": "0x34",
-        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_LLCPREFRFO",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_WBINVD",
+        "Experimental": "1",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_LLCPREFRFO",
-        "UMask": "0xec200f7",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_WBINVD",
+        "UMask": "0xd4a0008",
         "Unit": "cbo"
     },
     {
-        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the ReadForOwnership opcode",
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the WbMtoE opcode",
         "Counter": "0,1,2,3",
-        "EventCode": "0x34",
-        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_READFOROWNERSHIP",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_WBMTOE",
+        "Experimental": "1",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_READFOROWNERSHIP",
-        "UMask": "0xc0200f7",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_WBMTOE",
+        "UMask": "0xe2a0008",
         "Unit": "cbo"
     },
     {
-        "BriefDescription": "LLC Lookup request that access cache and hit =
the LLC with the RFO_Pref opcode",
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the WbMtoI opcode",
         "Counter": "0,1,2,3",
-        "EventCode": "0x34",
-        "EventName": "UNC_CBO_CACHE_LOOKUP.HIT_RFO_PREF",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_WBMTOI",
+        "Experimental": "1",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_CACHE_LOOKUP.HIT_RFO_PREF",
-        "UMask": "0xc8200f7",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_WBMTOI",
+        "UMask": "0xe220008",
         "Unit": "cbo"
     },
     {
-        "BriefDescription": "Increments once per CBO clock, runs at UCLK (=
2700Mhz default)",
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the WCiL opcode",
         "Counter": "0,1,2,3",
-        "EventCode": "0x01",
-        "EventName": "UNC_CBO_CLOCKTICKS",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_WCIL",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_CLOCKTICKS",
-        "UMask": "0x1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_WCIL",
+        "UMask": "0xc6a0008",
         "Unit": "cbo"
     },
     {
-        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the CLFlush opcode",
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the WCiLF opcode",
         "Counter": "0,1,2,3",
         "EventCode": "0x35",
-        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_CLFLUSH",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_WCILF",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_CLFLUSH",
-        "UMask": "0xcc20008",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_WCILF",
+        "UMask": "0xc620008",
         "Unit": "cbo"
     },
     {
-        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the CLFlushOpt opcode",
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the WiL opcode",
         "Counter": "0,1,2,3",
         "EventCode": "0x35",
-        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_CLFLUSHOPT",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_WIL",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_CLFLUSHOPT",
-        "UMask": "0xcd20008",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_WIL",
+        "UMask": "0xc7a0008",
         "Unit": "cbo"
     },
     {
-        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the SpecItoM opcode",
+        "BriefDescription": "This event is deprecated. Refer to new event =
UNC_CBO_TOR_ALLOCATION.ALL_DRD_OPT",
         "Counter": "0,1,2,3",
+        "Deprecated": "1",
         "EventCode": "0x35",
-        "EventName": "UNC_CBO_TOR_ALLOCATION.ALL_SPECITOM",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.DRD_OPT",
         "PerPkg": "1",
-        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.ALL_SPECITOM",
-        "UMask": "0xe520008",
+        "UMask": "0xc2200ff",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of LLC evictions",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.EVICTIONS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.EVICTIONS",
+        "UMask": "0x4",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of allocations to SnoopReservedSlot",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.EXT_SNP_RSVD_SLOT",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.EXT_SNP_RSVD_SLOT",
+        "UMask": "0x40",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of read requests sent to iMH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.MISS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.MISS",
+        "UMask": "0x2",
         "Unit": "cbo"
     },
     {
@@ -229,6 +1164,228 @@
         "UMask": "0xc820002",
         "Unit": "cbo"
     },
+    {
+        "BriefDescription": "Cacheable Core WB allocated",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_CBO_TOR_ALLOCATION.WB",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_ALLOCATION.WB",
+        "UMask": "0x10",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Each cycle count number of all valid entries =
from Allocation till Deallocation.",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL",
+        "UMask": "0x8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the CRD opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_CRD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_CRD",
+        "UMask": "0xc0a0008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the CRd_Pref opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_CRD_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_CRD_PREF",
+        "UMask": "0xc8a0008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the DRdPTE opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_DRDPTE",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_DRDPTE",
+        "UMask": "0xc320008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the DRd_Opt opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_DRD_OPT",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_DRD_OPT",
+        "UMask": "0xc220008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the DRd_Opt_Pref opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_DRD_OPT_PREF",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_DRD_OPT_PREF",
+        "UMask": "0xca20008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the PRd opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_PRD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_PRD",
+        "UMask": "0xc3a0008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the ReadForOwnership opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_READFOROWNERSHIP",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_READFOROWNERSHIP",
+        "UMask": "0xc020008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the RFO_Pref opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_RFO_PREF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_RFO_PREF",
+        "UMask": "0xc820008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the SnpCur opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_SNPCUR",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_SNPCUR",
+        "UMask": "0x8020008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the SnpInvMig opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_SNPINVMIG",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_SNPINVMIG",
+        "UMask": "0x82a0008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the SnpInvOwn opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_SNPINVOWN",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_SNPINVOWN",
+        "UMask": "0x8220008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the SnpLDrop opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_SNPLDROP",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_SNPLDROP",
+        "UMask": "0x8a20008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the UpdateM opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_UPDATEM",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_UPDATEM",
+        "UMask": "0x7a0008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the WCiL opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_WCIL",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_WCIL",
+        "UMask": "0xc6a0008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle wit=
h the WCiLF opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.ALL_WCILF",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.ALL_WCILF",
+        "UMask": "0xc620008",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "This event is deprecated. Refer to new event =
UNC_CBO_TOR_OCCUPANCY.ALL_DRD_OPT",
+        "Counter": "0",
+        "Deprecated": "1",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.DRD_OPT",
+        "PerPkg": "1",
+        "UMask": "0xc2200ff",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "This event is deprecated. Refer to new event =
UNC_CBO_TOR_OCCUPANCY.ALL_DRD_OPT_PREF",
+        "Counter": "0",
+        "Deprecated": "1",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.DRD_OPT_PREF",
+        "PerPkg": "1",
+        "UMask": "0xca200ff",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Counting starts when we send a read request t=
o the IMH and ends when the TOR entry is deallocated",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.MISS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.MISS",
+        "UMask": "0x2",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Number of valid TOR entries in each cycle whi=
ch miss the cache and have the CRD opcode",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.MISS_CRD",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.MISS_CRD",
+        "UMask": "0xc0a0002",
+        "Unit": "cbo"
+    },
     {
         "BriefDescription": "Number of valid TOR entries in each cycle whi=
ch miss the cache and have the DRd_Opt opcode",
         "Counter": "0",
@@ -288,5 +1445,66 @@
         "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.MISS_RFO_PREF",
         "UMask": "0xc820002",
         "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Each cycle count number of all valid entries =
in TOR IFA from Allocation till Deallocation.",
+        "Counter": "0",
+        "EventCode": "0x36",
+        "EventName": "UNC_CBO_TOR_OCCUPANCY.TORIFA",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_TOR_OCCUPANCY.TORIFA",
+        "UMask": "0x40",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Snoop responses received from cores to reques=
ts initiated by this CBO due to LLC evictions.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x22",
+        "EventName": "UNC_CBO_XSNP_RESPONSE.RSPIFWDM",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_XSNP_RESPONSE.RSPIFWDM",
+        "UMask": "0xf0",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Snoop responses received from cores to reques=
ts initiated by this CBO due to LLC evictions.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x22",
+        "EventName": "UNC_CBO_XSNP_RESPONSE.RSPIHITFSE",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_XSNP_RESPONSE.RSPIHITFSE",
+        "UMask": "0xe2",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Snoop responses received from cores to reques=
ts initiated by this CBO due to LLC evictions.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x22",
+        "EventName": "UNC_CBO_XSNP_RESPONSE.RSPIHITI",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_XSNP_RESPONSE.RSPIHITI",
+        "UMask": "0xe1",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Snoop responses received from cores to reques=
ts initiated by this CBO due to LLC evictions.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x22",
+        "EventName": "UNC_CBO_XSNP_RESPONSE.RSPSFWDM",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_XSNP_RESPONSE.RSPSFWDM",
+        "UMask": "0xe8",
+        "Unit": "cbo"
+    },
+    {
+        "BriefDescription": "Snoop responses received from cores to reques=
ts initiated by this CBO due to LLC evictions.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x22",
+        "EventName": "UNC_CBO_XSNP_RESPONSE.RSPSHITFSE",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CBO_XSNP_RESPONSE.RSPSHITFSE",
+        "UMask": "0xe4",
+        "Unit": "cbo"
     }
 ]
diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconne=
ct.json b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.=
json
index b5723a69725a..31601565a120 100644
--- a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.json
+++ b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.json
@@ -1,30 +1,813 @@
 [
+    {
+        "BriefDescription": "Clockticks of the CMS Unit",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x01",
+        "EventName": "UNC_CMS_CLOCKTICKS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_CLOCKTICKS",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time a pac=
ket is inserted into the Turn agent",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x54",
+        "EventName": "UNC_CMS_TA_AGT_INSERTS.AD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TA_AGT_INSERTS.AD",
+        "UMask": "0x1",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time a pac=
ket is inserted into the Turn agent",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x54",
+        "EventName": "UNC_CMS_TA_AGT_INSERTS.AK",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TA_AGT_INSERTS.AK",
+        "UMask": "0x4",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time a pac=
ket is inserted into the Turn agent",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x54",
+        "EventName": "UNC_CMS_TA_AGT_INSERTS.BL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TA_AGT_INSERTS.BL",
+        "UMask": "0x2",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "Occupancy of Turn agent buffer i.e. the event=
 increments by N every cycle, where N is the number of buffer entries occup=
ied on that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x53",
+        "EventName": "UNC_CMS_TA_AGT_OCCUPANCY.AD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TA_AGT_OCCUPANCY.AD",
+        "UMask": "0x1",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "Occupancy of Turn agent buffer i.e. the event=
 increments by N every cycle, where N is the number of buffer entries occup=
ied on that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x53",
+        "EventName": "UNC_CMS_TA_AGT_OCCUPANCY.AK",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TA_AGT_OCCUPANCY.AK",
+        "UMask": "0x4",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "Occupancy of Turn agent buffer i.e. the event=
 increments by N every cycle, where N is the number of buffer entries occup=
ied on that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x53",
+        "EventName": "UNC_CMS_TA_AGT_OCCUPANCY.BL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TA_AGT_OCCUPANCY.BL",
+        "UMask": "0x2",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time somet=
hing is inserted into the TGR",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x41",
+        "EventName": "UNC_CMS_TGR_CSB_INSERTS.AD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TGR_CSB_INSERTS.AD",
+        "UMask": "0x1",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time somet=
hing is inserted into the TGR",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x41",
+        "EventName": "UNC_CMS_TGR_CSB_INSERTS.AK",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TGR_CSB_INSERTS.AK",
+        "UMask": "0x4",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time somet=
hing is inserted into the TGR",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x41",
+        "EventName": "UNC_CMS_TGR_CSB_INSERTS.BL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TGR_CSB_INSERTS.BL",
+        "UMask": "0x2",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "Occupancy of Transgress i.e. the event increm=
ents by N every cycle, where N is the number of buffer entries occupied on =
that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x40",
+        "EventName": "UNC_CMS_TGR_CSB_OCCUPANCY.AD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TGR_CSB_OCCUPANCY.AD",
+        "UMask": "0x1",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "Occupancy of Transgress i.e. the event increm=
ents by N every cycle, where N is the number of buffer entries occupied on =
that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x40",
+        "EventName": "UNC_CMS_TGR_CSB_OCCUPANCY.AK",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TGR_CSB_OCCUPANCY.AK",
+        "UMask": "0x4",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "Occupancy of Transgress i.e. the event increm=
ents by N every cycle, where N is the number of buffer entries occupied on =
that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x40",
+        "EventName": "UNC_CMS_TGR_CSB_OCCUPANCY.BL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TGR_CSB_OCCUPANCY.BL",
+        "UMask": "0x2",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time somet=
hing is inserted into the CMS Egress",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1E",
+        "EventName": "UNC_CMS_TXR_INSERTS.AD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TXR_INSERTS.AD",
+        "UMask": "0x1",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time somet=
hing is inserted into the CMS Egress",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1E",
+        "EventName": "UNC_CMS_TXR_INSERTS.AK",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TXR_INSERTS.AK",
+        "UMask": "0x4",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time somet=
hing is inserted into the CMS Egress",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1E",
+        "EventName": "UNC_CMS_TXR_INSERTS.BL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TXR_INSERTS.BL",
+        "UMask": "0x2",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "Occupancy of CMS Egress i.e. the event increm=
ents by N every cycle, where N is the number of buffer entries occupied on =
that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1D",
+        "EventName": "UNC_CMS_TXR_OCCUPANCY.AD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TXR_OCCUPANCY.AD",
+        "UMask": "0x1",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "Occupancy of CMS Egress i.e. the event increm=
ents by N every cycle, where N is the number of buffer entries occupied on =
that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1D",
+        "EventName": "UNC_CMS_TXR_OCCUPANCY.AK",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TXR_OCCUPANCY.AK",
+        "UMask": "0x4",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "Occupancy of CMS Egress i.e. the event increm=
ents by N every cycle, where N is the number of buffer entries occupied on =
that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1D",
+        "EventName": "UNC_CMS_TXR_OCCUPANCY.BL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CMS_TXR_OCCUPANCY.BL",
+        "UMask": "0x2",
+        "Unit": "CMS"
+    },
+    {
+        "BriefDescription": "Clockticks of the CRS Unit",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x01",
+        "EventName": "UNC_CRS_CLOCKTICKS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_CLOCKTICKS",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time somet=
hing is inserted into the TGR",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x41",
+        "EventName": "UNC_CRS_TGR_CSB_INSERTS.AD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_TGR_CSB_INSERTS.AD",
+        "UMask": "0x1",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time somet=
hing is inserted into the TGR",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x41",
+        "EventName": "UNC_CRS_TGR_CSB_INSERTS.AK",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_TGR_CSB_INSERTS.AK",
+        "UMask": "0x4",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time somet=
hing is inserted into the TGR",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x41",
+        "EventName": "UNC_CRS_TGR_CSB_INSERTS.BL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_TGR_CSB_INSERTS.BL",
+        "UMask": "0x2",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "Occupancy of Transgress i.e. the event increm=
ents by N every cycle, where N is the number of buffer entries occupied on =
that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x40",
+        "EventName": "UNC_CRS_TGR_CSB_OCCUPANCY.AD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_TGR_CSB_OCCUPANCY.AD",
+        "UMask": "0x1",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "Occupancy of Transgress i.e. the event increm=
ents by N every cycle, where N is the number of buffer entries occupied on =
that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x40",
+        "EventName": "UNC_CRS_TGR_CSB_OCCUPANCY.AK",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_TGR_CSB_OCCUPANCY.AK",
+        "UMask": "0x4",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "Occupancy of Transgress i.e. the event increm=
ents by N every cycle, where N is the number of buffer entries occupied on =
that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x40",
+        "EventName": "UNC_CRS_TGR_CSB_OCCUPANCY.BL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_TGR_CSB_OCCUPANCY.BL",
+        "UMask": "0x2",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time somet=
hing is inserted into the CMS Egress",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1E",
+        "EventName": "UNC_CRS_TXR_INSERTS.AD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_TXR_INSERTS.AD",
+        "UMask": "0x1",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time somet=
hing is inserted into the CMS Egress",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1E",
+        "EventName": "UNC_CRS_TXR_INSERTS.AK",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_TXR_INSERTS.AK",
+        "UMask": "0x4",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "INSERT count increments by 1 every time somet=
hing is inserted into the CMS Egress",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1E",
+        "EventName": "UNC_CRS_TXR_INSERTS.BL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_TXR_INSERTS.BL",
+        "UMask": "0x2",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "Occupancy of CMS Egress i.e. the event increm=
ents by N every cycle, where N is the number of buffer entries occupied on =
that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1D",
+        "EventName": "UNC_CRS_TXR_OCCUPANCY.AD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_TXR_OCCUPANCY.AD",
+        "UMask": "0x1",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "Occupancy of CMS Egress i.e. the event increm=
ents by N every cycle, where N is the number of buffer entries occupied on =
that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1D",
+        "EventName": "UNC_CRS_TXR_OCCUPANCY.AK",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_TXR_OCCUPANCY.AK",
+        "UMask": "0x4",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "Occupancy of CMS Egress i.e. the event increm=
ents by N every cycle, where N is the number of buffer entries occupied on =
that cycle",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1D",
+        "EventName": "UNC_CRS_TXR_OCCUPANCY.BL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CRS_TXR_OCCUPANCY.BL",
+        "UMask": "0x2",
+        "Unit": "CRS"
+    },
+    {
+        "BriefDescription": "Number of lclk ticks",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x01",
+        "EventName": "UNC_DDA_CLOCKTICKS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_DDA_CLOCKTICKS",
+        "Unit": "DDA"
+    },
+    {
+        "BriefDescription": "Counts UCLK cycles",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x01",
+        "EventName": "UNC_SANTA_CLOCKTICKS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_CLOCKTICKS",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count allocations in DataQ of coherent RspDat=
a only",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x84",
+        "EventName": "UNC_SANTA_RXQ_ALLOCATION.COH_RSP_DATA",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_RXQ_ALLOCATION.COH_RSP_DATA",
+        "UMask": "0x40",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count all allocations in DataQ (Coherent rsp =
data, NC Rsp Data, UpdateM)",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x84",
+        "EventName": "UNC_SANTA_RXQ_ALLOCATION.DATA",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_RXQ_ALLOCATION.DATA",
+        "UMask": "0x1",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count allocations in ReqQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x84",
+        "EventName": "UNC_SANTA_RXQ_ALLOCATION.REQ",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_RXQ_ALLOCATION.REQ",
+        "UMask": "0x8",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count allocations in RspQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x84",
+        "EventName": "UNC_SANTA_RXQ_ALLOCATION.RSP",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_RXQ_ALLOCATION.RSP",
+        "UMask": "0x4",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count allocations in DataQ of UpdateM only",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x84",
+        "EventName": "UNC_SANTA_RXQ_ALLOCATION.UPDATEM",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_RXQ_ALLOCATION.UPDATEM",
+        "UMask": "0x20",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Each cycle count number of allocated entries =
in DataQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x83",
+        "EventName": "UNC_SANTA_RXQ_OCCUPANCY.DATA",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_RXQ_OCCUPANCY.DATA",
+        "UMask": "0x1",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Each cycle count number of allocated entries =
in NcQ on D2D interface",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x83",
+        "EventName": "UNC_SANTA_RXQ_OCCUPANCY.NC",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_RXQ_OCCUPANCY.NC",
+        "UMask": "0x10",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Each cycle count number of allocated entries =
in ReqQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x83",
+        "EventName": "UNC_SANTA_RXQ_OCCUPANCY.REQ",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_RXQ_OCCUPANCY.REQ",
+        "UMask": "0x8",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Each cycle count number of allocated entries =
in RspQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x83",
+        "EventName": "UNC_SANTA_RXQ_OCCUPANCY.RSP",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_RXQ_OCCUPANCY.RSP",
+        "UMask": "0x4",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Counts number of RspE sent to UXI port",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x88",
+        "EventName": "UNC_SANTA_SNP_RSP.RSPE",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_SNP_RSP.RSPE",
+        "UMask": "0x40",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Counts number of RspFwd sent to UXI port",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x88",
+        "EventName": "UNC_SANTA_SNP_RSP.RSPFWD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_SNP_RSP.RSPFWD",
+        "UMask": "0x4",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Counts number of RspFwdI-C sent to UXI port",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x88",
+        "EventName": "UNC_SANTA_SNP_RSP.RSPFWDI_C",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_SNP_RSP.RSPFWDI_C",
+        "UMask": "0x8",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Counts number of RspFwdI-D sent to UXI port",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x88",
+        "EventName": "UNC_SANTA_SNP_RSP.RSPFWDI_D",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_SNP_RSP.RSPFWDI_D",
+        "UMask": "0x10",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Counts number of RspFwdS sent to UXI port",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x88",
+        "EventName": "UNC_SANTA_SNP_RSP.RSPFWDS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_SNP_RSP.RSPFWDS",
+        "UMask": "0x20",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Counts number of RspI sent to UXI port",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x88",
+        "EventName": "UNC_SANTA_SNP_RSP.RSPI",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_SNP_RSP.RSPI",
+        "UMask": "0x1",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Counts number of RspM sent to UXI port",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x88",
+        "EventName": "UNC_SANTA_SNP_RSP.RSPM",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_SNP_RSP.RSPM",
+        "UMask": "0x80",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Counts number of RspS sent to UXI port",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x88",
+        "EventName": "UNC_SANTA_SNP_RSP.RSPS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_SNP_RSP.RSPS",
+        "UMask": "0x2",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count allocations in NCQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7F",
+        "EventName": "UNC_SANTA_TXQ_ALLOCATION.NCQ",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_ALLOCATION.NCQ",
+        "UMask": "0x4",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count allocations in RdIFA (Read req + Wb)",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7F",
+        "EventName": "UNC_SANTA_TXQ_ALLOCATION.RDIFA",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_ALLOCATION.RDIFA",
+        "UMask": "0x10",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count allocations of reads only to  RdIFA (no=
t including WB, Inv*to*)",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7F",
+        "EventName": "UNC_SANTA_TXQ_ALLOCATION.RDIFA_READS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_ALLOCATION.RDIFA_READS",
+        "UMask": "0x40",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count allocations in RDQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7F",
+        "EventName": "UNC_SANTA_TXQ_ALLOCATION.RDQ",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_ALLOCATION.RDQ",
+        "UMask": "0x1",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count allocations in RspQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7F",
+        "EventName": "UNC_SANTA_TXQ_ALLOCATION.RSP",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_ALLOCATION.RSP",
+        "UMask": "0x8",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count allocations in WRIFA",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7F",
+        "EventName": "UNC_SANTA_TXQ_ALLOCATION.WRIFA",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_ALLOCATION.WRIFA",
+        "UMask": "0x20",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count all allocations in WRQ (WB + DRS)",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7F",
+        "EventName": "UNC_SANTA_TXQ_ALLOCATION.WRQ",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_ALLOCATION.WRQ",
+        "UMask": "0x2",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Count allocations of WB transactions to  WRQ"=
,
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7F",
+        "EventName": "UNC_SANTA_TXQ_ALLOCATION.WRQ_WB",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_ALLOCATION.WRQ_WB",
+        "UMask": "0x80",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Each cycle count number of allocated entries =
in NCQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7E",
+        "EventName": "UNC_SANTA_TXQ_OCCUPANCY.NCQ",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_OCCUPANCY.NCQ",
+        "UMask": "0x4",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Each cycle count number of allocated entries =
in RdIFA",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7E",
+        "EventName": "UNC_SANTA_TXQ_OCCUPANCY.RDIFA",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_OCCUPANCY.RDIFA",
+        "UMask": "0x10",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Each cycle count number of allocated reads in=
 RdIFA",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7E",
+        "EventName": "UNC_SANTA_TXQ_OCCUPANCY.RDIFA_READS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_OCCUPANCY.RDIFA_READS",
+        "UMask": "0x40",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Each cycle count number of allocated entries =
in RDQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7E",
+        "EventName": "UNC_SANTA_TXQ_OCCUPANCY.RDQ",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_OCCUPANCY.RDQ",
+        "UMask": "0x1",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Each cycle count number of allocated entries =
in RspQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7E",
+        "EventName": "UNC_SANTA_TXQ_OCCUPANCY.RSP",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_OCCUPANCY.RSP",
+        "UMask": "0x8",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Each cycle count number of allocated entries =
in WRIFA",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7E",
+        "EventName": "UNC_SANTA_TXQ_OCCUPANCY.WRIFA",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_OCCUPANCY.WRIFA",
+        "UMask": "0x20",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "Each cycle count number of allocated entries =
in WRQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x7E",
+        "EventName": "UNC_SANTA_TXQ_OCCUPANCY.WRQ",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SANTA_TXQ_OCCUPANCY.WRQ",
+        "UMask": "0x2",
+        "Unit": "SANTA"
+    },
+    {
+        "BriefDescription": "SBO UCLK Clock Cycles, runs at UCLK (2700Mhz =
default)",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x01",
+        "EventName": "UNC_SBO_CLOCKTICKS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SBO_CLOCKTICKS",
+        "UMask": "0x1",
+        "Unit": "sbo"
+    },
     {
         "BriefDescription": "UNC_SCA_RBT_INSERT.DATA_FWD",
         "Counter": "0,1,2,3",
-        "EventCode": "0x5B",
-        "EventName": "UNC_SCA_RBT_INSERT.DATA_FWD",
+        "EventCode": "0x5B",
+        "EventName": "UNC_SCA_RBT_INSERT.DATA_FWD",
+        "PerPkg": "1",
+        "UMask": "0x1",
+        "Unit": "SCA"
+    },
+    {
+        "BriefDescription": "UNC_SCA_RBT_OCCUPANCY.DATA_FWD",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x58",
+        "EventName": "UNC_SCA_RBT_OCCUPANCY.DATA_FWD",
+        "PerPkg": "1",
+        "UMask": "0x1",
+        "Unit": "SCA"
+    },
+    {
+        "BriefDescription": "Counts once per cache line access from HIOP w=
ith the opcode FsRdCur",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_FSRDCUR",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_FSRDCUR",
+        "UMask": "0x23e0304",
+        "Unit": "SCA"
+    },
+    {
+        "BriefDescription": "Counts once per cache line access from HIOP w=
hich hits the cache with the opcode FsRdCur",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_HIT_FSRDCUR",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_HIT_FSRDCUR",
+        "UMask": "0x23e0104",
+        "Unit": "SCA"
+    },
+    {
+        "BriefDescription": "Counts once per cache line access from HIOP w=
hich hits the cache with the opcode ItoMWr_Opt",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_HIT_ITOMWR_OPT",
         "PerPkg": "1",
-        "UMask": "0x1",
+        "PublicDescription": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_HIT_ITOMWR_OPT"=
,
+        "UMask": "0x3360104",
         "Unit": "SCA"
     },
     {
-        "BriefDescription": "UNC_SCA_RBT_OCCUPANCY.DATA_FWD",
+        "BriefDescription": "Counts once per cache line access from HIOP w=
hich hits the cache with the opcode MemPushWr",
         "Counter": "0,1,2,3",
-        "EventCode": "0x58",
-        "EventName": "UNC_SCA_RBT_OCCUPANCY.DATA_FWD",
+        "EventCode": "0x35",
+        "EventName": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_HIT_MEMPUSHWR",
+        "Experimental": "1",
         "PerPkg": "1",
-        "UMask": "0x1",
+        "PublicDescription": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_HIT_MEMPUSHWR",
+        "UMask": "0x32e0104",
         "Unit": "SCA"
     },
     {
-        "BriefDescription": "Counts once per cache line access from HIOP w=
ith the opcode FsRdCur",
+        "BriefDescription": "Counts once per cache line access from HIOP w=
hich hits the cache with the opcode SpecItoM",
         "Counter": "0,1,2,3",
         "EventCode": "0x35",
-        "EventName": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_FSRDCUR",
+        "EventName": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_HIT_SPECITOM",
         "PerPkg": "1",
-        "PublicDescription": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_FSRDCUR",
-        "UMask": "0x23e0304",
+        "PublicDescription": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_HIT_SPECITOM",
+        "UMask": "0x31e0104",
+        "Unit": "SCA"
+    },
+    {
+        "BriefDescription": "Counts once per cache line access from HIOP w=
hich hits the cache with the opcode WCiL",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_HIT_WCIL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_HIT_WCIL",
+        "UMask": "0x2260104",
+        "Unit": "SCA"
+    },
+    {
+        "BriefDescription": "Counts once per cache line access from HIOP w=
hich hits the cache with the opcode WCiLF",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_HIT_WCILF",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_HIT_WCILF",
+        "UMask": "0x21e0104",
         "Unit": "SCA"
     },
     {
@@ -87,6 +870,17 @@
         "UMask": "0x31e0204",
         "Unit": "SCA"
     },
+    {
+        "BriefDescription": "Counts once per cache line access from HIOP w=
hich misses the cache with the opcode WCiL",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_MISS_WCIL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_MISS_WCIL",
+        "UMask": "0x2260204",
+        "Unit": "SCA"
+    },
     {
         "BriefDescription": "Counts once per cache line access from HIOP w=
hich misses the cache with the opcode WCiLF",
         "Counter": "0,1,2,3",
@@ -107,6 +901,27 @@
         "UMask": "0x31e0304",
         "Unit": "SCA"
     },
+    {
+        "BriefDescription": "Counts once per cache line access from HIOP w=
ith the opcode WbMtoI",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_WBMTOI",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_WBMTOI",
+        "UMask": "0x3060304",
+        "Unit": "SCA"
+    },
+    {
+        "BriefDescription": "Counts once per cache line access from HIOP w=
ith the opcode WCiL",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_WCIL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SCA_TOR_INSERTS.PRQ_HIOP_WCIL",
+        "UMask": "0x2260304",
+        "Unit": "SCA"
+    },
     {
         "BriefDescription": "Counts once per cache line access from HIOP w=
ith the opcode WCiLF",
         "Counter": "0,1,2,3",
@@ -117,6 +932,125 @@
         "UMask": "0x21e0304",
         "Unit": "SCA"
     },
+    {
+        "BriefDescription": "Clockticks of the SNCU Unit, runs at SBCLK (4=
00Mhz default)",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x01",
+        "EventName": "UNC_SNCU_CLOCKTICKS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SNCU_CLOCKTICKS",
+        "Unit": "SNCU"
+    },
+    {
+        "BriefDescription": "Message received by SNCU: doorbells",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x02",
+        "EventName": "UNC_SNCU_MSG_RCV.DOORBELL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SNCU_MSG_RCV.DOORBELL",
+        "UMask": "0x8",
+        "Unit": "SNCU"
+    },
+    {
+        "BriefDescription": "Message received by SNCU",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x02",
+        "EventName": "UNC_SNCU_MSG_RCV.INTPRIOUPD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SNCU_MSG_RCV.INTPRIOUPD",
+        "UMask": "0x10",
+        "Unit": "SNCU"
+    },
+    {
+        "BriefDescription": "Message received by SNCU: external interrupts=
",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x02",
+        "EventName": "UNC_SNCU_MSG_RCV.INT_EXTERNAL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SNCU_MSG_RCV.INT_EXTERNAL",
+        "UMask": "0x2",
+        "Unit": "SNCU"
+    },
+    {
+        "BriefDescription": "Message received by SNCU: internal interrupts=
",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x02",
+        "EventName": "UNC_SNCU_MSG_RCV.INT_INTERNAL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SNCU_MSG_RCV.INT_INTERNAL",
+        "UMask": "0x4",
+        "Unit": "SNCU"
+    },
+    {
+        "BriefDescription": "Message received by SNCU: non-coherent partia=
l reads",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x02",
+        "EventName": "UNC_SNCU_MSG_RCV.NC_RD_PTL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SNCU_MSG_RCV.NC_RD_PTL",
+        "UMask": "0x20",
+        "Unit": "SNCU"
+    },
+    {
+        "BriefDescription": "Message received by SNCU: non-coherent partia=
l writes",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x02",
+        "EventName": "UNC_SNCU_MSG_RCV.NC_WR_PTL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SNCU_MSG_RCV.NC_WR_PTL",
+        "UMask": "0x40",
+        "Unit": "SNCU"
+    },
+    {
+        "BriefDescription": "Message received by SNCU: VCR reads",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x02",
+        "EventName": "UNC_SNCU_MSG_RCV.VCR_RD",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SNCU_MSG_RCV.VCR_RD",
+        "UMask": "0x80",
+        "Unit": "SNCU"
+    },
+    {
+        "BriefDescription": "Message received by SNCU: VCR writes",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x02",
+        "EventName": "UNC_SNCU_MSG_RCV.VCR_WR",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SNCU_MSG_RCV.VCR_WR",
+        "UMask": "0x100",
+        "Unit": "SNCU"
+    },
+    {
+        "BriefDescription": "Message received by SNCU: VLW",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x02",
+        "EventName": "UNC_SNCU_MSG_RCV.VLW",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_SNCU_MSG_RCV.VLW",
+        "UMask": "0x1",
+        "Unit": "SNCU"
+    },
+    {
+        "BriefDescription": "Counts once per rising edge of the UBR clock"=
,
+        "Counter": "0,1,2,3",
+        "EventCode": "0x01",
+        "EventName": "UNC_UBR_CLOCKTICKS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_UBR_CLOCKTICKS",
+        "Unit": "UBR"
+    },
     {
         "BriefDescription": "Agent to fabric requests",
         "Counter": "0,1,2,3",
@@ -206,6 +1140,225 @@
         "PublicDescription": "UNC_ULA_CLOCKTICKS",
         "Unit": "ULA"
     },
+    {
+        "BriefDescription": "Number of transitions into resource utilizati=
on level 0",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x37",
+        "EventName": "UNC_ULA_DISTRESS_CYCLES_ASSERTED.LEVEL_0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0xffc",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "Number of transitions into resource utilizati=
on level 1",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x37",
+        "EventName": "UNC_ULA_DISTRESS_CYCLES_ASSERTED.LEVEL_1",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0xffd",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "Number of transitions into resource utilizati=
on level 2",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x37",
+        "EventName": "UNC_ULA_DISTRESS_CYCLES_ASSERTED.LEVEL_2",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0xffe",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "Number of transitions into resource utilizati=
on level 3",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x37",
+        "EventName": "UNC_ULA_DISTRESS_CYCLES_ASSERTED.LEVEL_3",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0xfff",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_A2F_TXN_COUNT.DATA_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x06",
+        "EventName": "UNC_ULA_UFI_A2F_TXN_COUNT.DATA_CH",
+        "PerPkg": "1",
+        "UMask": "0x31007ffd",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_A2F_TXN_COUNT.REQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x06",
+        "EventName": "UNC_ULA_UFI_A2F_TXN_COUNT.REQ",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x3200000d",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_A2F_TXN_COUNT.REQ_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x06",
+        "EventName": "UNC_ULA_UFI_A2F_TXN_COUNT.REQ_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x32007ffd",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_A2F_TXN_COUNT.RSP_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x06",
+        "EventName": "UNC_ULA_UFI_A2F_TXN_COUNT.RSP_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x34007ffd",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_A2F_TXN_COUNT.RSP_DATA_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x06",
+        "EventName": "UNC_ULA_UFI_A2F_TXN_COUNT.RSP_DATA_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x31000045",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_A2F_TXN_COUNT.SNP_DATA_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x06",
+        "EventName": "UNC_ULA_UFI_A2F_TXN_COUNT.SNP_DATA_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x31000015",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_A2F_TXN_COUNT.SNP_REQ_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x06",
+        "EventName": "UNC_ULA_UFI_A2F_TXN_COUNT.SNP_REQ_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x32000015",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_A2F_TXN_COUNT.WB_DATA_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x06",
+        "EventName": "UNC_ULA_UFI_A2F_TXN_COUNT.WB_DATA_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x31000025",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_A2F_TXN_COUNT.WB_REQ_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x06",
+        "EventName": "UNC_ULA_UFI_A2F_TXN_COUNT.WB_REQ_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x32000025",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.DATA_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x0C",
+        "EventName": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.DATA_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x31007ffd",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.REQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x0C",
+        "EventName": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.REQ",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x3200000d",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.REQ_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x0C",
+        "EventName": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.REQ_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x32007ffd",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.RSP_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x0C",
+        "EventName": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.RSP_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x34007ffd",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.RSP_DATA_CH"=
,
+        "Counter": "0,1,2,3",
+        "EventCode": "0x0C",
+        "EventName": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.RSP_DATA_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x31000045",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.SNP_DATA_CH"=
,
+        "Counter": "0,1,2,3",
+        "EventCode": "0x0C",
+        "EventName": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.SNP_DATA_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x31000015",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.SNP_REQ_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x0C",
+        "EventName": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.SNP_REQ_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x32000015",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.WB_DATA_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x0C",
+        "EventName": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.WB_DATA_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x31000025",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.WB_REQ_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x0C",
+        "EventName": "UNC_ULA_UFI_F2A_BUFFER_OCCUPANCY.WB_REQ_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x32000025",
+        "Unit": "ULA"
+    },
     {
         "BriefDescription": "UNC_ULA_UFI_F2A_TXN_COUNT.DATA_CH",
         "Counter": "0,1,2,3",
@@ -214,5 +1367,85 @@
         "PerPkg": "1",
         "UMask": "0x31007ffd",
         "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_TXN_COUNT.REQ",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x09",
+        "EventName": "UNC_ULA_UFI_F2A_TXN_COUNT.REQ",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x3200000d",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_TXN_COUNT.REQ_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x09",
+        "EventName": "UNC_ULA_UFI_F2A_TXN_COUNT.REQ_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x32007ffd",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_TXN_COUNT.RSP_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x09",
+        "EventName": "UNC_ULA_UFI_F2A_TXN_COUNT.RSP_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x34007ffd",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_TXN_COUNT.RSP_DATA_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x09",
+        "EventName": "UNC_ULA_UFI_F2A_TXN_COUNT.RSP_DATA_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x31000045",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_TXN_COUNT.SNP_DATA_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x09",
+        "EventName": "UNC_ULA_UFI_F2A_TXN_COUNT.SNP_DATA_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x31000015",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_TXN_COUNT.SNP_REQ_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x09",
+        "EventName": "UNC_ULA_UFI_F2A_TXN_COUNT.SNP_REQ_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x32000015",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_TXN_COUNT.WB_DATA_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x09",
+        "EventName": "UNC_ULA_UFI_F2A_TXN_COUNT.WB_DATA_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x31000025",
+        "Unit": "ULA"
+    },
+    {
+        "BriefDescription": "UNC_ULA_UFI_F2A_TXN_COUNT.WB_REQ_CH",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x09",
+        "EventName": "UNC_ULA_UFI_F2A_TXN_COUNT.WB_REQ_CH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x32000025",
+        "Unit": "ULA"
     }
 ]
diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-io.json b/=
tools/perf/pmu-events/arch/x86/diamondrapids/uncore-io.json
index 3f79e9b60073..337b3442a868 100644
--- a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-io.json
+++ b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-io.json
@@ -1,4 +1,178 @@
 [
+    {
+        "BriefDescription": "PRC Ownership requests",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2C",
+        "EventName": "UNC_CPC_PRC_OWNERSHIP_REQ_INSERTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CPC_PRC_OWNERSHIP_REQ_INSERTS",
+        "Unit": "CPC"
+    },
+    {
+        "BriefDescription": "Cycles when PRC is stalled",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2B",
+        "EventName": "UNC_CPC_PRC_STALL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CPC_PRC_STALL",
+        "Unit": "CPC"
+    },
+    {
+        "BriefDescription": "Sent RspIHitFSE response",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x22",
+        "EventName": "UNC_CPC_SNOOP.HITFSE",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CPC_SNOOP.HITFSE",
+        "UMask": "0x8",
+        "Unit": "CPC"
+    },
+    {
+        "BriefDescription": "Sent RspIFwdMO response",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x22",
+        "EventName": "UNC_CPC_SNOOP.HITMO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CPC_SNOOP.HITMO",
+        "UMask": "0x4",
+        "Unit": "CPC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_DAT_OCC.CPL_ALL_PARTS",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x55",
+        "EventName": "UNC_ITC_DAT_OCC.CPL_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x4ff000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_DAT_OCC.NON_POSTED_ALL_PARTS",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x55",
+        "EventName": "UNC_ITC_DAT_OCC.NON_POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x2ff000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_DAT_OCC.POSTED_ALL_PARTS",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x55",
+        "EventName": "UNC_ITC_DAT_OCC.POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x1ff000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_DAT_OCC.POSTED_PART0",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x55",
+        "EventName": "UNC_ITC_DAT_OCC.POSTED_PART0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x101000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_DAT_OCC.POSTED_PART1",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x55",
+        "EventName": "UNC_ITC_DAT_OCC.POSTED_PART1",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x102000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_DAT_OCC.POSTED_PART2",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x55",
+        "EventName": "UNC_ITC_DAT_OCC.POSTED_PART2",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x104000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_DAT_OCC.POSTED_PART3",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x55",
+        "EventName": "UNC_ITC_DAT_OCC.POSTED_PART3",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x108000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_DAT_OCC.POSTED_PART4",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x55",
+        "EventName": "UNC_ITC_DAT_OCC.POSTED_PART4",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x110000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_DAT_OCC.POSTED_PART5",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x55",
+        "EventName": "UNC_ITC_DAT_OCC.POSTED_PART5",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x120000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_DAT_OCC.POSTED_PART6",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x55",
+        "EventName": "UNC_ITC_DAT_OCC.POSTED_PART6",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x140000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_DAT_OCC.POSTED_PART7",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x55",
+        "EventName": "UNC_ITC_DAT_OCC.POSTED_PART7",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x180000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "HIOP received data for an atomic request targ=
eting system memory",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x3B",
+        "EventName": "UNC_ITC_INB_DATA_MEM.ATOMIC_ANY_FC_PART0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_ITC_INB_DATA_MEM.ATOMIC_ANY_FC_PART0",
+        "UMask": "0x701002",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "HIOP received data for a completion targeting=
 system memory",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x3B",
+        "EventName": "UNC_ITC_INB_DATA_MEM.CPL_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_ITC_INB_DATA_MEM.CPL_ALL_PARTS",
+        "UMask": "0x4ff003",
+        "Unit": "ITC"
+    },
     {
         "BriefDescription": "Inbound Traffic Controller (ITC) received dat=
a for a write request targeting system memory.  Increments once per 4 bytes=
 of data.",
         "Counter": "0,1,2,3",
@@ -96,6 +270,27 @@
         "UMask": "0x180001",
         "Unit": "ITC"
     },
+    {
+        "BriefDescription": "HIOP received data for a non-posted request t=
argeting system memory",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x3B",
+        "EventName": "UNC_ITC_INB_DATA_MEM.NON_POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_ITC_INB_DATA_MEM.NON_POSTED_ALL_PARTS",
+        "UMask": "0x2ff003",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "HIOP received data for a posted request targe=
ting system memory.  Counts once per 4 bytes on PCIE-&gt;DRAM writes.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x3B",
+        "EventName": "UNC_ITC_INB_DATA_MEM.POSTED_ALL_PARTS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_ITC_INB_DATA_MEM.POSTED_ALL_PARTS",
+        "UMask": "0x1ff003",
+        "Unit": "ITC"
+    },
     {
         "BriefDescription": "Inbound Traffic Controller (ITC) received dat=
a for a P2P completion.  Counts on the HIOP stack containing the device sen=
ding the read completion.  Increments once per 4 bytes of data.",
         "Counter": "0,1,2,3",
@@ -293,6 +488,26 @@
         "UMask": "0x180001",
         "Unit": "ITC"
     },
+    {
+        "BriefDescription": "HIOP received an inbound header for a read re=
quest targeting system memory",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x38",
+        "EventName": "UNC_ITC_INB_HDR_MEM.MRD_NON_POSTED_ALL_PARTS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_ITC_INB_HDR_MEM.MRD_NON_POSTED_ALL_PARTS=
",
+        "UMask": "0x2ff002",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "HIOP received an inbound header for a write r=
equest targeting system memory",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x38",
+        "EventName": "UNC_ITC_INB_HDR_MEM.MWR_POSTED_ALL_PARTS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_ITC_INB_HDR_MEM.MWR_POSTED_ALL_PARTS",
+        "UMask": "0x1ff001",
+        "Unit": "ITC"
+    },
     {
         "BriefDescription": "UNC_ITC_SFI0_DAT_INSERTS.CPL_ALL_PARTS",
         "Counter": "0,1,2,3",
@@ -382,5 +597,95 @@
         "PerPkg": "1",
         "UMask": "0x480000",
         "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_SFI0_DAT_INSERTS.NON_POSTED_ALL_PARTS=
",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x11",
+        "EventName": "UNC_ITC_SFI0_DAT_INSERTS.NON_POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x2ff000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_SFI0_DAT_INSERTS.POSTED_ALL_PARTS",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x11",
+        "EventName": "UNC_ITC_SFI0_DAT_INSERTS.POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x1ff000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_SFI0_HDR_INSERTS.CPL_ALL_PARTS",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x10",
+        "EventName": "UNC_ITC_SFI0_HDR_INSERTS.CPL_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x4ff000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_SFI0_HDR_INSERTS.NON_POSTED_ALL_PARTS=
",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x10",
+        "EventName": "UNC_ITC_SFI0_HDR_INSERTS.NON_POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x2ff000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_SFI0_HDR_INSERTS.POSTED_ALL_PARTS",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x10",
+        "EventName": "UNC_ITC_SFI0_HDR_INSERTS.POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x1ff000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_SFI1_HDR_INSERTS.CPL_ALL_PARTS",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2C",
+        "EventName": "UNC_ITC_SFI1_HDR_INSERTS.CPL_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x4ff000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_SFI1_HDR_INSERTS.NON_POSTED_ALL_PARTS=
",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2C",
+        "EventName": "UNC_ITC_SFI1_HDR_INSERTS.NON_POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x2ff000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_SFI1_HDR_INSERTS.POSTED_ALL_PARTS",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2C",
+        "EventName": "UNC_ITC_SFI1_HDR_INSERTS.POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x1ff000",
+        "Unit": "ITC"
+    },
+    {
+        "BriefDescription": "UNC_ITC_SFI3_HDR_INSERTS.POSTED_ALL_PARTS",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x13",
+        "EventName": "UNC_ITC_SFI3_HDR_INSERTS.POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "UMask": "0x1ff000",
+        "Unit": "ITC"
     }
 ]
diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-memory.jso=
n b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-memory.json
index 5b5eafaa658d..0c99cb723974 100644
--- a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-memory.json
+++ b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-memory.json
@@ -8,6 +8,17 @@
         "PublicDescription": "UNC_HAMVF_CLOCKTICKS",
         "Unit": "HAMVF"
     },
+    {
+        "BriefDescription": "Lookups which hit the HAMVF's IO Snoop Filter=
",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1A",
+        "EventName": "UNC_HAMVF_HSF_OPERATIONS.IOCAHP_LOOKUP_HIT",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_HSF_OPERATIONS.IOCAHP_LOOKUP_HIT",
+        "UMask": "0x3ffff81f3e",
+        "Unit": "HAMVF"
+    },
     {
         "BriefDescription": "Updates to HAMVF's IO Snoop Filter",
         "Counter": "0,1,2,3",
@@ -48,6 +59,105 @@
         "UMask": "0x3ffff80075",
         "Unit": "HAMVF"
     },
+    {
+        "BriefDescription": "WbMtoI with Push Target bit set in the HSF:  =
Often occurs when WbMtoIPush is downgraded to WbMtoI.  Indicates a line whi=
ch could have been pushed to a CBB cache, but wasn't due to high system loa=
d.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1A",
+        "EventName": "UNC_HAMVF_HSF_OPERATIONS.WBMTOI_WITH_PUSH_TARGET_SET=
_HSF_HIT",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_HSF_OPERATIONS.WBMTOI_WITH_PUSH_TA=
RGET_SET_HSF_HIT",
+        "UMask": "0x1080000536",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF transaction did not make progress due t=
o a 2LM set match",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_HAMVF_PIPE_REJECT.2LM_SET_MATCH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_PIPE_REJECT.2LM_SET_MATCH",
+        "UMask": "0x1",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF transaction did not make progress due t=
o a CL Valid FIFO",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_HAMVF_PIPE_REJECT.CL_VALID_FIFO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_PIPE_REJECT.CL_VALID_FIFO",
+        "UMask": "0x40",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF transaction did not make progress due t=
o a lack of credits to memory",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_HAMVF_PIPE_REJECT.CMI_CRED",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_PIPE_REJECT.CMI_CRED",
+        "UMask": "0x80",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF transaction did not make progress due t=
o a full tracker db",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_HAMVF_PIPE_REJECT.DB_FULL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_PIPE_REJECT.DB_FULL",
+        "UMask": "0x10",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF transaction did not make progress due t=
o a full physical address match",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_HAMVF_PIPE_REJECT.FULL_PA_MATCH",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_PIPE_REJECT.FULL_PA_MATCH",
+        "UMask": "0x2",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF transaction did not make progress due t=
o a full tracker",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_HAMVF_PIPE_REJECT.TRKR_FULL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_PIPE_REJECT.TRKR_FULL",
+        "UMask": "0x8",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF transaction did not make progress due t=
o a victim FIFO",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_HAMVF_PIPE_REJECT.VIC_FIFO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_PIPE_REJECT.VIC_FIFO",
+        "UMask": "0x20",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF transaction did not make progress due t=
o a victim set match",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x35",
+        "EventName": "UNC_HAMVF_PIPE_REJECT.VIC_SET_MATCH_BLOCK",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_PIPE_REJECT.VIC_SET_MATCH_BLOCK",
+        "UMask": "0x4",
+        "Unit": "HAMVF"
+    },
     {
         "BriefDescription": "Snoops sent from HAMVF to a local IA agent du=
e to capacity",
         "Counter": "0,1,2,3",
@@ -88,6 +198,82 @@
         "UMask": "0x1a",
         "Unit": "HAMVF"
     },
+    {
+        "BriefDescription": "Snoops sent from HAMVF to a remote IA agent d=
ue to capacity",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_HAMVF_SNOOPS_SENT.REMOTE_IACA_CAPACITY",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_SNOOPS_SENT.REMOTE_IACA_CAPACITY",
+        "UMask": "0x25",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "Snoops sent from HAMVF to a remote IA agent d=
ue to another agent's snoop request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_HAMVF_SNOOPS_SENT.REMOTE_IACA_DEMAND",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_SNOOPS_SENT.REMOTE_IACA_DEMAND",
+        "UMask": "0x26",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "Snoops sent from HAMVF to a remote IO agent d=
ue to capacity",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_HAMVF_SNOOPS_SENT.REMOTE_IOCA_CAPACITY",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_SNOOPS_SENT.REMOTE_IOCA_CAPACITY",
+        "UMask": "0x29",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "Snoops sent from HAMVF to a remote IO agent d=
ue to another agent's snoop request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_HAMVF_SNOOPS_SENT.REMOTE_IOCA_DEMAND",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_SNOOPS_SENT.REMOTE_IOCA_DEMAND",
+        "UMask": "0x2a",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF received a response to a snoop that was=
 sent out due to snoop filter capacity",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x28",
+        "EventName": "UNC_HAMVF_SNOOP_RESP.CAPACITY",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_SNOOP_RESP.CAPACITY",
+        "UMask": "0x1fff01",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF received a response to a snoop that was=
 sent out due to another agent's snoop request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x28",
+        "EventName": "UNC_HAMVF_SNOOP_RESP.DEMAND",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_SNOOP_RESP.DEMAND",
+        "UMask": "0x1fff02",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "All tag hits.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1F",
+        "EventName": "UNC_HAMVF_TAG_HIT.ALL",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_TAG_HIT.ALL",
+        "UMask": "0xf",
+        "Unit": "HAMVF"
+    },
     {
         "BriefDescription": "Read operation which hits near memory",
         "Counter": "0,1,2,3",
@@ -118,6 +304,28 @@
         "UMask": "0x2",
         "Unit": "HAMVF"
     },
+    {
+        "BriefDescription": "Write operation which resulted in a tag hit w=
ith near memory matching far memory",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1F",
+        "EventName": "UNC_HAMVF_TAG_HIT.WRNI_CLEAN",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_TAG_HIT.WRNI_CLEAN",
+        "UMask": "0x4",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "Write operation which resulted in a tag hit w=
ith near memory different than far memory.  A swap would be required to rep=
lace this line in near memory.",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1F",
+        "EventName": "UNC_HAMVF_TAG_HIT.WRNI_DIRTY",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_TAG_HIT.WRNI_DIRTY",
+        "UMask": "0x8",
+        "Unit": "HAMVF"
+    },
     {
         "BriefDescription": "Read operation which hits far memory",
         "Counter": "0,1,2,3",
@@ -128,6 +336,59 @@
         "UMask": "0x3",
         "Unit": "HAMVF"
     },
+    {
+        "BriefDescription": "All inserts into HAMVF's TrackerDB",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x23",
+        "EventName": "UNC_HAMVF_TRACKERDB_INSERTS.ALL",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_TRACKERDB_INSERTS.ALL",
+        "UMask": "0xf0f",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF tracker inserts from a core to 1LM DDR"=
,
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_HAMVF_TRACKER_INSERTS.LOCAL_IACA_1LM_DDR",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_TRACKER_INSERTS.LOCAL_IACA_1LM_DDR=
",
+        "UMask": "0xffd01",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF tracker inserts from a core to Flat2LM"=
,
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_HAMVF_TRACKER_INSERTS.LOCAL_IACA_FLAT2LM",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_TRACKER_INSERTS.LOCAL_IACA_FLAT2LM=
",
+        "UMask": "0xffd04",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF tracker inserts from an IO device to 1L=
M DDR",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_HAMVF_TRACKER_INSERTS.LOCAL_IOCA_1LM_DDR",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_TRACKER_INSERTS.LOCAL_IOCA_1LM_DDR=
",
+        "UMask": "0xffe01",
+        "Unit": "HAMVF"
+    },
+    {
+        "BriefDescription": "HAMVF tracker inserts from an IO device to Fl=
at2LM",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x34",
+        "EventName": "UNC_HAMVF_TRACKER_INSERTS.LOCAL_IOCA_FLAT2LM",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_HAMVF_TRACKER_INSERTS.LOCAL_IOCA_FLAT2LM=
",
+        "UMask": "0xffe04",
+        "Unit": "HAMVF"
+    },
     {
         "BriefDescription": "All activation commands",
         "Counter": "0,1,2,3,4,5,6,7",
@@ -248,6 +509,92 @@
         "UMask": "0xc2",
         "Unit": "IMC"
     },
+    {
+        "BriefDescription": "No. of inserts into the RDB",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x28",
+        "EventName": "UNC_M_RDB_INSERTS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_M_RDB_INSERTS",
+        "UMask": "0xc0",
+        "Unit": "IMC"
+    },
+    {
+        "BriefDescription": "No. of inserts into the RDB",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x28",
+        "EventName": "UNC_M_RDB_INSERTS.PCH0",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_M_RDB_INSERTS.PCH0",
+        "UMask": "0x40",
+        "Unit": "IMC"
+    },
+    {
+        "BriefDescription": "No. of inserts into the RDB",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x28",
+        "EventName": "UNC_M_RDB_INSERTS.PCH1",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_M_RDB_INSERTS.PCH1",
+        "UMask": "0x80",
+        "Unit": "IMC"
+    },
+    {
+        "BriefDescription": "RDB occupancy count per PCH",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x2B",
+        "EventName": "UNC_M_RDB_OCCUPANCY",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_M_RDB_OCCUPANCY",
+        "UMask": "0xc0",
+        "Unit": "IMC"
+    },
+    {
+        "BriefDescription": "RDB occupancy count per PCH",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x2B",
+        "EventName": "UNC_M_RDB_OCCUPANCY.PCH0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_M_RDB_OCCUPANCY.PCH0",
+        "UMask": "0x40",
+        "Unit": "IMC"
+    },
+    {
+        "BriefDescription": "RDB occupancy count per PCH",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x2B",
+        "EventName": "UNC_M_RDB_OCCUPANCY.PCH1",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_M_RDB_OCCUPANCY.PCH1",
+        "UMask": "0x80",
+        "Unit": "IMC"
+    },
+    {
+        "BriefDescription": "SR_ENTER_SUCCESS_CYCLES: # of cycles channel =
is in self refresh. SR_ENTER_SUCCESS: Channel has successfully entered self=
 refresh without CAP errors. SR_ENTER_PSSRACTIVE: Power State Controller st=
arting to work on Self Refresh PCh request SR_EXIT_PSSRACTIVE: Power State =
Controller done exiting from a Self Refresh SR_ENTER_PSSRREQ: Power State C=
ontroller requesting Self Refresh FSM to enter Self Refresh SR_EXIT_PSSRREQ=
: Power State Controller requesting Self Refresh FSM to exit Self Refresh S=
R_LINKFATAL_CYCLES: # of cycles Power State Controller is in FATAL FSM stat=
e. Example: CAP during SREF_sx attempt.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x43",
+        "EventName": "UNC_M_SELF_REFRESH.SR_ENTER_SUCCESS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_M_SELF_REFRESH.SR_ENTER_SUCCESS",
+        "UMask": "0x2",
+        "Unit": "IMC"
+    },
+    {
+        "BriefDescription": "SR_ENTER_SUCCESS_CYCLES: # of cycles channel =
is in self refresh. SR_ENTER_SUCCESS: Channel has successfully entered self=
 refresh without CAP errors. SR_ENTER_PSSRACTIVE: Power State Controller st=
arting to work on Self Refresh PCh request SR_EXIT_PSSRACTIVE: Power State =
Controller done exiting from a Self Refresh SR_ENTER_PSSRREQ: Power State C=
ontroller requesting Self Refresh FSM to enter Self Refresh SR_EXIT_PSSRREQ=
: Power State Controller requesting Self Refresh FSM to exit Self Refresh S=
R_LINKFATAL_CYCLES: # of cycles Power State Controller is in FATAL FSM stat=
e. Example: CAP during SREF_sx attempt.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0x43",
+        "EventName": "UNC_M_SELF_REFRESH.SR_ENTER_SUCCESS_CYCLES",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_M_SELF_REFRESH.SR_ENTER_SUCCESS_CYCLES",
+        "UMask": "0x1",
+        "Unit": "IMC"
+    },
     {
         "BriefDescription": "Total Read Tracker Inserts",
         "Counter": "0,1,2,3,4,5,6,7",
@@ -258,6 +605,17 @@
         "UMask": "0xc0",
         "Unit": "IMC"
     },
+    {
+        "BriefDescription": "Counts types of RD x ADDDC pri/buddy in the s=
elected PCH. Setting a particular subgroup to all 0s treats it as dont care=
 and ignores that criteria.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0xDB",
+        "EventName": "UNC_M_TRKR_RD_ISSUE_TYPE.ALL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_M_TRKR_RD_ISSUE_TYPE.ALL",
+        "UMask": "0xc0",
+        "Unit": "IMC"
+    },
     {
         "BriefDescription": "Total Read Tracker Queue Occupancy",
         "Counter": "0,1,2,3,4,5,6,7",
@@ -278,6 +636,38 @@
         "UMask": "0xc0",
         "Unit": "IMC"
     },
+    {
+        "BriefDescription": "Counts all full line writes inserted into the=
 write tracker.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0xE8",
+        "EventName": "UNC_M_TRKR_WR_INSERT_TYPE.FULL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_M_TRKR_WR_INSERT_TYPE.FULL",
+        "UMask": "0xc1",
+        "Unit": "IMC"
+    },
+    {
+        "BriefDescription": "Counts all partial writes inserted into the w=
rite tracker.",
+        "Counter": "0,1,2,3,4,5,6,7",
+        "EventCode": "0xE8",
+        "EventName": "UNC_M_TRKR_WR_INSERT_TYPE.PARTIAL_UFILL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_M_TRKR_WR_INSERT_TYPE.PARTIAL_UFILL",
+        "UMask": "0xc2",
+        "Unit": "IMC"
+    },
+    {
+        "BriefDescription": "Outbound Traffic Controller Clockticks",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x01",
+        "EventName": "UNC_OTC_CLOCKTICKS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_CLOCKTICKS",
+        "Unit": "OTC"
+    },
     {
         "BriefDescription": "Counts once per 64 bytes of completion data s=
ent back to a PCIE device in response to a read targeting coherent memory."=
,
         "Counter": "0,1,2,3",
@@ -651,51 +1041,390 @@
         "Unit": "OTC"
     },
     {
-        "BriefDescription": "HIOP sent an outbound header for a posted wri=
te P2P packet",
+        "BriefDescription": "Count Enq Confined Queue Occupancy",
         "Counter": "0,1,2,3",
-        "EventCode": "0x2B",
-        "EventName": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART0",
+        "EventCode": "0x21",
+        "EventName": "UNC_OTC_ENQ_CONF_OCCUPANCY",
         "Experimental": "1",
         "PerPkg": "1",
-        "PublicDescription": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART0",
-        "UMask": "0x101001",
+        "PublicDescription": "UNC_OTC_ENQ_CONF_OCCUPANCY",
         "Unit": "OTC"
     },
     {
-        "BriefDescription": "HIOP sent an outbound header for a posted wri=
te P2P packet",
+        "BriefDescription": "All Txn including P2P and Msgs",
         "Counter": "0,1,2,3",
-        "EventCode": "0x2B",
-        "EventName": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART1",
+        "EventCode": "0x10",
+        "EventName": "UNC_OTC_ENQ_F2A.ALL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PublicDescription": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART1",
-        "UMask": "0x102001",
+        "PublicDescription": "UNC_OTC_ENQ_F2A.ALL",
+        "UMask": "0x80",
         "Unit": "OTC"
     },
     {
-        "BriefDescription": "HIOP sent an outbound header for a posted wri=
te P2P packet",
+        "BriefDescription": "Count Number of NcEnq transactions",
         "Counter": "0,1,2,3",
-        "EventCode": "0x2B",
-        "EventName": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART2",
+        "EventCode": "0x10",
+        "EventName": "UNC_OTC_ENQ_F2A.NC_ENQ",
         "Experimental": "1",
         "PerPkg": "1",
-        "PublicDescription": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART2",
-        "UMask": "0x104001",
+        "PublicDescription": "UNC_OTC_ENQ_F2A.NC_ENQ",
+        "UMask": "0x40",
         "Unit": "OTC"
     },
     {
-        "BriefDescription": "HIOP sent an outbound header for a posted wri=
te P2P packet",
+        "BriefDescription": "Count Number of NcRd transactions",
         "Counter": "0,1,2,3",
-        "EventCode": "0x2B",
-        "EventName": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART3",
+        "EventCode": "0x10",
+        "EventName": "UNC_OTC_ENQ_F2A.NC_RD",
         "Experimental": "1",
         "PerPkg": "1",
-        "PublicDescription": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART3",
-        "UMask": "0x108001",
+        "PublicDescription": "UNC_OTC_ENQ_F2A.NC_RD",
+        "UMask": "0x10",
         "Unit": "OTC"
     },
     {
-        "BriefDescription": "HIOP sent an outbound header for a posted wri=
te P2P packet",
+        "BriefDescription": "Count Number of NcRdPtl transactions",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x10",
+        "EventName": "UNC_OTC_ENQ_F2A.NC_RD_PTL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_ENQ_F2A.NC_RD_PTL",
+        "UMask": "0x20",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Number of NcWr transactions",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x10",
+        "EventName": "UNC_OTC_ENQ_F2A.NC_WR",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_ENQ_F2A.NC_WR",
+        "UMask": "0x1",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Number of NcWrPtl transactions",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x10",
+        "EventName": "UNC_OTC_ENQ_F2A.NC_WR_PTL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_ENQ_F2A.NC_WR_PTL",
+        "UMask": "0x2",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Number of WcWr transactions",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x10",
+        "EventName": "UNC_OTC_ENQ_F2A.WC_WR",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_ENQ_F2A.WC_WR",
+        "UMask": "0x4",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Number of WcWrPtl transactions",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x10",
+        "EventName": "UNC_OTC_ENQ_F2A.WC_WR_PTL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_ENQ_F2A.WC_WR_PTL",
+        "UMask": "0x8",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Enq Queue Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x20",
+        "EventName": "UNC_OTC_ENQ_F2A_OCCUPANCY",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_ENQ_F2A_OCCUPANCY",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "P2P Completions",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x09",
+        "EventName": "UNC_OTC_ENQ_F2A_P2P.P2P_CPL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_ENQ_F2A_P2P.P2P_CPL",
+        "UMask": "0x4",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Local P2P Reads",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x09",
+        "EventName": "UNC_OTC_ENQ_F2A_P2P.READS_LOCAL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_ENQ_F2A_P2P.READS_LOCAL",
+        "UMask": "0x2",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Local P2P Writes",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x09",
+        "EventName": "UNC_OTC_ENQ_F2A_P2P.WRITES_LOCAL",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_ENQ_F2A_P2P.WRITES_LOCAL",
+        "UMask": "0x1",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Post-Decode Queue Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x22",
+        "EventName": "UNC_OTC_ENQ_POST_DECODE_OCCUPANCY",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_ENQ_POST_DECODE_OCCUPANCY",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a posted write P2=
P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2E",
+        "EventName": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_ALL_PARTS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_ALL_PARTS",
+        "UMask": "0x1ff001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a posted write P2=
P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2E",
+        "EventName": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART0",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART0",
+        "UMask": "0x101001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a posted write P2=
P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2E",
+        "EventName": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART1",
+        "UMask": "0x102001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a posted write P2=
P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2E",
+        "EventName": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART2",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART2",
+        "UMask": "0x104001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a posted write P2=
P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2E",
+        "EventName": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART3",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART3",
+        "UMask": "0x108001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a posted write P2=
P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2E",
+        "EventName": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART4",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART4",
+        "UMask": "0x110001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a posted write P2=
P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2E",
+        "EventName": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART5",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART5",
+        "UMask": "0x120001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a posted write P2=
P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2E",
+        "EventName": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART6",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART6",
+        "UMask": "0x140001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a posted write P2=
P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2E",
+        "EventName": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART7",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_P2P.MWR_POSTED_PART7",
+        "UMask": "0x180001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a UXI-initiated (=
core-initiated) write request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x30",
+        "EventName": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_ALL_PART=
S",
+        "UMask": "0x1ff002",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a UXI-initiated (=
core-initiated) write request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x30",
+        "EventName": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART0",
+        "UMask": "0x101002",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a UXI-initiated (=
core-initiated) write request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x30",
+        "EventName": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART1",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART1",
+        "UMask": "0x102002",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a UXI-initiated (=
core-initiated) write request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x30",
+        "EventName": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART2",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART2",
+        "UMask": "0x104002",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a UXI-initiated (=
core-initiated) write request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x30",
+        "EventName": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART3",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART3",
+        "UMask": "0x108002",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a UXI-initiated (=
core-initiated) write request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x30",
+        "EventName": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART4",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART4",
+        "UMask": "0x110002",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a UXI-initiated (=
core-initiated) write request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x30",
+        "EventName": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART5",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART5",
+        "UMask": "0x120002",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a UXI-initiated (=
core-initiated) write request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x30",
+        "EventName": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART6",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART6",
+        "UMask": "0x140002",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent outbound data for a UXI-initiated (=
core-initiated) write request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x30",
+        "EventName": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART7",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_DATA_UXIREQ.MWR_POSTED_PART7",
+        "UMask": "0x180002",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent an outbound header for a posted wri=
te P2P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2B",
+        "EventName": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART0",
+        "UMask": "0x101001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent an outbound header for a posted wri=
te P2P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2B",
+        "EventName": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART1",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART1",
+        "UMask": "0x102001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent an outbound header for a posted wri=
te P2P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2B",
+        "EventName": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART2",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART2",
+        "UMask": "0x104001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent an outbound header for a posted wri=
te P2P packet",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2B",
+        "EventName": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART3",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART3",
+        "UMask": "0x108001",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "HIOP sent an outbound header for a posted wri=
te P2P packet",
         "Counter": "0,1,2,3",
         "EventCode": "0x2B",
         "EventName": "UNC_OTC_OUTB_HDR_P2P.MWR_POSTED_PART4",
@@ -738,6 +1467,17 @@
         "UMask": "0x180001",
         "Unit": "OTC"
     },
+    {
+        "BriefDescription": "HIOP sent the header for a non-posted UXI-ini=
tiated (core-initiated) MRD request",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x2A",
+        "EventName": "UNC_OTC_OUTB_HDR_UXIREQ.CPL_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTB_HDR_UXIREQ.CPL_ALL_PARTS",
+        "UMask": "0x4ff0ff",
+        "Unit": "OTC"
+    },
     {
         "BriefDescription": "HIOP sent the header for a non-posted UXI-ini=
tiated (core-initiated) MRD request",
         "Counter": "0,1,2,3",
@@ -935,5 +1675,420 @@
         "PublicDescription": "UNC_OTC_OUTB_HDR_UXIREQ.MWR_POSTED_PART7",
         "UMask": "0x180002",
         "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Outbound Completion Buffer Inserts for All Pa=
rts",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1C",
+        "EventName": "UNC_OTC_OUTPUT_BUFFER.CPL_ALL_PARTS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTPUT_BUFFER.CPL_ALL_PARTS",
+        "UMask": "0x4ff000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Outbound Non-Posted Buffer Inserts for All Pa=
rts",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1C",
+        "EventName": "UNC_OTC_OUTPUT_BUFFER.NON_POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTPUT_BUFFER.NON_POSTED_ALL_PARTS",
+        "UMask": "0x2ff000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Outbound Posted Buffer Inserts for All Parts"=
,
+        "Counter": "0,1,2,3",
+        "EventCode": "0x1C",
+        "EventName": "UNC_OTC_OUTPUT_BUFFER.POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTPUT_BUFFER.POSTED_ALL_PARTS",
+        "UMask": "0x1ff000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Out Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x28",
+        "EventName": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART0",
+        "UMask": "0x401000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Out Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x28",
+        "EventName": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART1",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART1",
+        "UMask": "0x402000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Out Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x28",
+        "EventName": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART2",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART2",
+        "UMask": "0x404000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Out Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x28",
+        "EventName": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART3",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART3",
+        "UMask": "0x408000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Out Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x28",
+        "EventName": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART4",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART4",
+        "UMask": "0x410000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Out Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x28",
+        "EventName": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART5",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART5",
+        "UMask": "0x420000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Out Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x28",
+        "EventName": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART6",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART6",
+        "UMask": "0x440000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count Out Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x28",
+        "EventName": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART7",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_OUTPUT_BUFFER_OCCUPANCY.CPL_PART7",
+        "UMask": "0x480000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Completion data for all parts",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x17",
+        "EventName": "UNC_OTC_P2P_DATA.CPL_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA.CPL_ALL_PARTS",
+        "UMask": "0x4ff000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Non-posted data for All Parts",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x17",
+        "EventName": "UNC_OTC_P2P_DATA.NON_POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA.NON_POSTED_ALL_PARTS",
+        "UMask": "0x2ff000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Posted data for All Parts",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x17",
+        "EventName": "UNC_OTC_P2P_DATA.POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA.POSTED_ALL_PARTS",
+        "UMask": "0x1ff000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART0",
+        "UMask": "0x401000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART1",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART1",
+        "UMask": "0x402000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART2",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART2",
+        "UMask": "0x404000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART3",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART3",
+        "UMask": "0x408000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART4",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART4",
+        "UMask": "0x410000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART5",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART5",
+        "UMask": "0x420000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART6",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART6",
+        "UMask": "0x440000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART7",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA_OCCUPANCY.CPL_PART7",
+        "UMask": "0x480000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_OTC_P2P_DATA_OCCUPANCY.NON_POSTED_PART0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA_OCCUPANCY.NON_POSTED_PART0"=
,
+        "UMask": "0x201000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x27",
+        "EventName": "UNC_OTC_P2P_DATA_OCCUPANCY.POSTED_PART0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_DATA_OCCUPANCY.POSTED_PART0",
+        "UMask": "0x101000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Completion headers for all parts",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x16",
+        "EventName": "UNC_OTC_P2P_HDR.CPL_ALL_PARTS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR.CPL_ALL_PARTS",
+        "UMask": "0x4ff000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Non-posted headers for All Parts",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x16",
+        "EventName": "UNC_OTC_P2P_HDR.NON_POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR.NON_POSTED_ALL_PARTS",
+        "UMask": "0x2ff000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Posted headers for All Parts",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x16",
+        "EventName": "UNC_OTC_P2P_HDR.POSTED_ALL_PARTS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR.POSTED_ALL_PARTS",
+        "UMask": "0x1ff000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Posted headers for Part0",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x16",
+        "EventName": "UNC_OTC_P2P_HDR.POSTED_PART0",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR.POSTED_PART0",
+        "UMask": "0x101000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x26",
+        "EventName": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART0",
+        "UMask": "0x401000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x26",
+        "EventName": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART1",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART1",
+        "UMask": "0x402000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x26",
+        "EventName": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART2",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART2",
+        "UMask": "0x404000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x26",
+        "EventName": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART3",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART3",
+        "UMask": "0x408000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x26",
+        "EventName": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART4",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART4",
+        "UMask": "0x410000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x26",
+        "EventName": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART5",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART5",
+        "UMask": "0x420000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x26",
+        "EventName": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART6",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART6",
+        "UMask": "0x440000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x26",
+        "EventName": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART7",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR_OCCUPANCY.CPL_PART7",
+        "UMask": "0x480000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x26",
+        "EventName": "UNC_OTC_P2P_HDR_OCCUPANCY.NON_POSTED_PART0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR_OCCUPANCY.NON_POSTED_PART0",
+        "UMask": "0x201000",
+        "Unit": "OTC"
+    },
+    {
+        "BriefDescription": "Count P2p Header Buffer Occupancy",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x26",
+        "EventName": "UNC_OTC_P2P_HDR_OCCUPANCY.POSTED_PART0",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_OTC_P2P_HDR_OCCUPANCY.POSTED_PART0",
+        "UMask": "0x101000",
+        "Unit": "OTC"
     }
 ]
diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-other.json=
 b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-other.json
new file mode 100644
index 000000000000..f6f4faf9997e
--- /dev/null
+++ b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-other.json
@@ -0,0 +1,89 @@
+[
+    {
+        "BriefDescription": "Clockticks of the CNCU Unit",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x01",
+        "EventName": "UNC_CNCU_CLOCKTICKS",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CNCU_CLOCKTICKS",
+        "Unit": "CNCU"
+    },
+    {
+        "BriefDescription": "CNCU Doorbell Messages Received",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x42",
+        "EventName": "UNC_CNCU_MSG_RECEIVED.DOORBELL",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CNCU_MSG_RECEIVED.DOORBELL",
+        "UMask": "0x8",
+        "Unit": "CNCU"
+    },
+    {
+        "BriefDescription": "CNCU INT Messages Received",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x42",
+        "EventName": "UNC_CNCU_MSG_RECEIVED.INT",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CNCU_MSG_RECEIVED.INT",
+        "UMask": "0x2",
+        "Unit": "CNCU"
+    },
+    {
+        "BriefDescription": "CNCU VLW Messages Received",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x42",
+        "EventName": "UNC_CNCU_MSG_RECEIVED.VLW",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CNCU_MSG_RECEIVED.VLW",
+        "UMask": "0x1",
+        "Unit": "CNCU"
+    },
+    {
+        "BriefDescription": "NCB MMIO Transactions",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x53",
+        "EventName": "UNC_CNCU_NCU_ALLOCATION.NCB_MMIO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CNCU_NCU_ALLOCATION.NCB_MMIO",
+        "UMask": "0x4",
+        "Unit": "CNCU"
+    },
+    {
+        "BriefDescription": "NCB Non-MMIO Transactions",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x53",
+        "EventName": "UNC_CNCU_NCU_ALLOCATION.NCB_NON_MMIO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CNCU_NCU_ALLOCATION.NCB_NON_MMIO",
+        "UMask": "0x1",
+        "Unit": "CNCU"
+    },
+    {
+        "BriefDescription": "NCS MMIO Transactions",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x53",
+        "EventName": "UNC_CNCU_NCU_ALLOCATION.NCS_MMIO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CNCU_NCU_ALLOCATION.NCS_MMIO",
+        "UMask": "0x8",
+        "Unit": "CNCU"
+    },
+    {
+        "BriefDescription": "NCS Non-MMIO Transactions",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x53",
+        "EventName": "UNC_CNCU_NCU_ALLOCATION.NCS_NON_MMIO",
+        "Experimental": "1",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_CNCU_NCU_ALLOCATION.NCS_NON_MMIO",
+        "UMask": "0x2",
+        "Unit": "CNCU"
+    }
+]
diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-power.json=
 b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-power.json
new file mode 100644
index 000000000000..0909de26860a
--- /dev/null
+++ b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-power.json
@@ -0,0 +1,11 @@
+[
+    {
+        "BriefDescription": "Counts PUnit fclk clocks",
+        "Counter": "0,1,2,3",
+        "EventCode": "0x01",
+        "EventName": "UNC_P_CLOCKTICKS",
+        "PerPkg": "1",
+        "PublicDescription": "UNC_P_CLOCKTICKS",
+        "Unit": "PCU"
+    }
+]
diff --git a/tools/perf/pmu-events/arch/x86/mapfile.csv b/tools/perf/pmu-ev=
ents/arch/x86/mapfile.csv
index 2c959c4da261..57f879fe23d1 100644
--- a/tools/perf/pmu-events/arch/x86/mapfile.csv
+++ b/tools/perf/pmu-events/arch/x86/mapfile.csv
@@ -8,7 +8,7 @@ GenuineIntel-6-56,v12,broadwellde,core
 GenuineIntel-6-4F,v23,broadwellx,core
 GenuineIntel-6-55-[56789ABCDEF],v1.25,cascadelakex,core
 GenuineIntel-6-DD,v1.05,clearwaterforest,core
-GenuineIntel-19-1,v1.00,diamondrapids,core
+GenuineIntel-19-1,v1.03,diamondrapids,core
 GenuineIntel-6-9[6C],v1.05,elkhartlake,core
 GenuineIntel-6-CF,v1.26,emeraldrapids,core
 GenuineIntel-6-5[CF],v13,goldmont,core
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

