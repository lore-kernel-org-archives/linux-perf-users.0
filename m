Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199723;
	b=cXJ1SH88iw0ewA2J727y0LnbkHC7uX+vQp6mbqMtq5LM5CTIdur3jHHp68MyhvHem/sN
	 FG5KzjyhfS9iTTTyWQ94YMBEaFZPKKXv4yuzEYuzQqZnC/esuq/6LH1OBybYx0cwL/QVE
	 6Kmdz+hV5oLcOkee7hDNPbANi67/yYqgaj59a0nU3Prgop2ag9bmm7qiXde+BjVr902ZW
	 iFyO9hrQEYuWQ/ScS3K5XExt949vNAYoqwBn79V98pU+f0xAtaXgm8hezshteyxW91Hoa
	 fzNbI9U3eIHWHdiPAz9rG9w7zzsJ/JnI1EWlfNkXhB9XOpXdL+D5WiWURq3t2um44EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=d4pVNsWEznFimw0K87OHuLvCnZEldwyHyxCxzynWMRs=;
	b=v2lf4+r4NUgdHhGAZ0ZshxW18CWUg345fthR4fg51CSLA5X47thkQ+gfWitjJa3F+mSI
	 LfZxCkuUEa5BD0zLKaEd8DxFHPmnU93tf9xdLRQfhnmglEzUqm08K5ZuAd6lboS7PaYam
	 csWQopBi/9DbN4vq3cm+8m2g7XUwwkrkukj/iLoZpvFArWqBh8UoxMpjxUe/saKQuEmi+
	 i4+PbCjOm/K0k3WnJH7AlzBBA6K0f6RhTg3BC3ol9HBcKwoNTvQNFeon7mPe0TtOm1HP6
	 UTByZ/VDYwM4WfLUIq5zlpoubNC9rhF7axXIVNESIQ26Q6FpwnCfs75V9FMLNVDrKRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="V2n2j/g4";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8198606A331
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8198606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V2n2j/g4
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so12504593eec.0
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796199722; x=1796804522; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d4pVNsWEznFimw0K87OHuLvCnZEldwyHyxCxzynWMRs=;
        b=V2n2j/g4Hmkzv9nuM0ODOfxrnuM3ziKOOpzenLEjJ3X/fKvaqD1483oZxOCD2adZjK
         udsD0XURady+cCpoRkHHeIPshFJyYXEkG/wQKUTRHWEm91XibJ7ktBCo+ZfYkNxIf/RE
         orMakl6IngsJdagOJpR+YwTUI9eQY8J1aH5B6LeDReV4+qLVzh2EpJv42RiUjl/wnVek
         rmJnQZkOGZnfrtAr7dhpNk+yks32s2kNgva6ePJUkzoG3IAtsfy3pOqkvzw/r1/Waz02
         jfbYAtAMFbr8s0xhBsWIDMTZ8l7M9l83JUgz/Ehx0dt6Kq9HOGBeZqHQ0SeTZc/YKsu5
         dO3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199722; x=1796804522;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d4pVNsWEznFimw0K87OHuLvCnZEldwyHyxCxzynWMRs=;
        b=aVrOQBOQ0BAxul0q9mnerU3wjlt+qmmkxZtmxnTIgx5/2SPPsiftl7Zg/0s3aFLkn1
         mTHjGDsRWKr3r4ZRYFgXisU8hifSgTHbh3/wE95vTwt82oC59pXRAyLitiy0/uVbdRO3
         igMyQC3YPHal+dmsj195AYZKpM89PqOU87qHOcxKcZufkXKOMc7FT8FFCQEJ9/zyVtiD
         bmV9u5LaQgkD++KDeWTTktk+VyW1LrsVBfcIemPKVynEiYKU6las0W1UqAfnVZpQg/eb
         lirYVBq0gf/D5MOyfUtSMeMNQAVf2ATSTqhwjfa4nBk8FuoSJ1oEIx/uWFMQPO6Ib6Vb
         0oAQ==
X-Forwarded-Encrypted: i=1; AL+hErHn2u9+XrLv6uZ6WUMV+PSyn6Nw9ueHhiPUux+1rxZmTqgBwj6TQBT8tjDBDnIKRBJb90aXCXK8sS1AU1VPUFfq@vger.kernel.org
X-Gm-Message-State: APuU4Z+8U0PS/ILwH5lrl7S24BT4rJrlOFzXHCmHrPAFllcbyK1OOTz5
	5d5fSGy+UdOliMiVKEs6VBtUr4Bg08DOaSeGHO8j4Bfeq/Eefb8ZIRHpI3XWtwWPidTS9aFwOO+
	v+MAxPQ7/zQ==
X-Received: from dybvc22.prod.google.com ([2002:a05:7301:5156:b0:386:6850:930a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6083:b0:386:a01f:a36b
 with SMTP id 5a478bee46e88-386a01fa8d8mr49969255eec.35.1796199721520; Wed, 02
 Dec 2026 00:22:01 -0800 (PST)
Date: Wed,  2 Dec 2026 00:21:02 -0800
In-Reply-To: <cover.1796199085.git.irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796199085.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <d8d2e8a4d5ffdbcbd9db1a317fed7afb4ef53a1a.1796199085.git.irogers@google.com>
Subject: [PATCH 11/36] perf vendor events intel: Update clearwaterforest
 events and metrics
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Sandipan Das <sandipan.das@amd.com>
Content-Type: text/plain; charset="UTF-8"

Re-generate clearwaterforest events and metrics with create_perf_json.py:

- Fix uncore MDF unit name to "MDF_SBO" matching gnr_uncore_mdf_sbo.
- Drop bogus Available PDIST counters text from non-precise events.
- Drop zero-valued PortMask/FCMask fields from uncore events.
- Fix counter count initialization in counter.json.
- Add C6_Module_Residency metric (cstate_module) per intel/cstate.c.
- Use aggr_nr() in uncore frequency/occupancy metric expressions.

Fixes: 1a5c515eae7c ("perf vendor events intel: Update clearwaterforest events and metrics from 1.00 to 1.02")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../arch/x86/clearwaterforest/cache.json      |  2 --
 .../arch/x86/clearwaterforest/counter.json    | 14 +++++-----
 .../x86/clearwaterforest/cwf-metrics.json     | 15 ++++++++---
 .../arch/x86/clearwaterforest/memory.json     |  5 ----
 .../x86/clearwaterforest/uncore-cache.json    |  4 ---
 .../arch/x86/clearwaterforest/uncore-cxl.json |  1 -
 .../clearwaterforest/uncore-interconnect.json |  2 +-
 .../arch/x86/clearwaterforest/uncore-io.json  | 26 -------------------
 8 files changed, 19 insertions(+), 50 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/clearwaterforest/cache.json b/tools/perf/pmu-events/arch/x86/clearwaterforest/cache.json
index 480874ccbd09..c7c43b108022 100644
--- a/tools/perf/pmu-events/arch/x86/clearwaterforest/cache.json
+++ b/tools/perf/pmu-events/arch/x86/clearwaterforest/cache.json
@@ -614,7 +614,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10001",
-        "PublicDescription": "Counts demand data reads that have any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -625,7 +624,6 @@
         "EventName": "OCR.DEMAND_RFO.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10002",
-        "PublicDescription": "Counts demand read for ownership (RFO) requests and software prefetches for exclusive ownership (PREFETCHW) that have any type of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
diff --git a/tools/perf/pmu-events/arch/x86/clearwaterforest/counter.json b/tools/perf/pmu-events/arch/x86/clearwaterforest/counter.json
index 03c2e5f77204..70d2e5ecd5cd 100644
--- a/tools/perf/pmu-events/arch/x86/clearwaterforest/counter.json
+++ b/tools/perf/pmu-events/arch/x86/clearwaterforest/counter.json
@@ -22,7 +22,7 @@
     {
         "Unit": "B2HOT",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 4
+        "CountersNumGeneric": "4"
     },
     {
         "Unit": "IIO",
@@ -42,12 +42,12 @@
     {
         "Unit": "B2UPI",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 4
+        "CountersNumGeneric": "4"
     },
     {
         "Unit": "B2CXL",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 4
+        "CountersNumGeneric": "4"
     },
     {
         "Unit": "UBOX",
@@ -65,18 +65,18 @@
         "CountersNumGeneric": "4"
     },
     {
-        "Unit": "MDF",
+        "Unit": "MDF_SBO",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 4
+        "CountersNumGeneric": "4"
     },
     {
         "Unit": "CXLCM",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 8
+        "CountersNumGeneric": "8"
     },
     {
         "Unit": "CXLDP",
         "CountersNumFixed": "0",
-        "CountersNumGeneric": 4
+        "CountersNumGeneric": "4"
     }
 ]
\ No newline at end of file
diff --git a/tools/perf/pmu-events/arch/x86/clearwaterforest/cwf-metrics.json b/tools/perf/pmu-events/arch/x86/clearwaterforest/cwf-metrics.json
index bff8841096cd..9ff4562d6ce1 100644
--- a/tools/perf/pmu-events/arch/x86/clearwaterforest/cwf-metrics.json
+++ b/tools/perf/pmu-events/arch/x86/clearwaterforest/cwf-metrics.json
@@ -20,6 +20,13 @@
         "MetricName": "C6_Core_Residency",
         "ScaleUnit": "100%"
     },
+    {
+        "BriefDescription": "C6 residency percent per module",
+        "MetricExpr": "cstate_module@c6\\-residency@ / msr@tsc@",
+        "MetricGroup": "Power",
+        "MetricName": "C6_Module_Residency",
+        "ScaleUnit": "100%"
+    },
     {
         "BriefDescription": "C6 residency percent per package",
         "MetricExpr": "cstate_pkg@c6\\-residency@ / msr@tsc@",
@@ -35,12 +42,12 @@
     },
     {
         "BriefDescription": "The average number of cores that are in cstate C0 as observed by the power control unit (PCU)",
-        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C0 / pcu_0@UNC_P_CLOCKTICKS@ * #num_packages",
+        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C0 / pcu_0@UNC_P_CLOCKTICKS@ * aggr_nr(pcu_0@UNC_P_CLOCKTICKS@)",
         "MetricName": "cpu_cstate_c0"
     },
     {
         "BriefDescription": "The average number of cores are in cstate C6 as observed by the power control unit (PCU)",
-        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C6 / pcu_0@UNC_P_CLOCKTICKS@ * #num_packages",
+        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C6 / pcu_0@UNC_P_CLOCKTICKS@ * aggr_nr(pcu_0@UNC_P_CLOCKTICKS@)",
         "MetricName": "cpu_cstate_c6"
     },
     {
@@ -210,7 +217,7 @@
     },
     {
         "BriefDescription": "Average latency of a last level cache (LLC) demand data read miss (read memory access) in nano seconds",
-        "MetricExpr": "1e9 * (UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_OPT / UNC_CHA_TOR_INSERTS.IA_MISS_DRD_OPT) / (UNC_CHA_CLOCKTICKS / (source_count(UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_OPT) * #num_packages)) * duration_time",
+        "MetricExpr": "1e9 * (UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_OPT / UNC_CHA_TOR_INSERTS.IA_MISS_DRD_OPT) / (UNC_CHA_CLOCKTICKS / aggr_nr(UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_OPT)) * duration_time",
         "MetricName": "llc_demand_data_read_miss_latency",
         "ScaleUnit": "1ns"
     },
@@ -297,7 +304,7 @@
     },
     {
         "BriefDescription": "Uncore operating frequency in GHz",
-        "MetricExpr": "UNC_CHA_CLOCKTICKS / (source_count(UNC_CHA_CLOCKTICKS) * #num_packages) / 1e9 / duration_time",
+        "MetricExpr": "UNC_CHA_CLOCKTICKS / aggr_nr(UNC_CHA_CLOCKTICKS) / 1e9 / duration_time",
         "MetricName": "uncore_frequency",
         "ScaleUnit": "1GHz"
     },
diff --git a/tools/perf/pmu-events/arch/x86/clearwaterforest/memory.json b/tools/perf/pmu-events/arch/x86/clearwaterforest/memory.json
index 477c06a561bb..57a2b2546f56 100644
--- a/tools/perf/pmu-events/arch/x86/clearwaterforest/memory.json
+++ b/tools/perf/pmu-events/arch/x86/clearwaterforest/memory.json
@@ -98,7 +98,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x7BC000001",
-        "PublicDescription": "Counts demand data reads that were supplied by DRAM. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -109,7 +108,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x33FBFC00001",
-        "PublicDescription": "Counts demand data reads that were not supplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -120,7 +118,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x784000001",
-        "PublicDescription": "Counts demand data reads that were supplied by DRAM attached to this socket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -131,7 +128,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.REMOTE_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x730000001",
-        "PublicDescription": "Counts demand data reads that were supplied by DRAM attached to another socket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -142,7 +138,6 @@
         "EventName": "OCR.DEMAND_RFO.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x33FBFC00002",
-        "PublicDescription": "Counts demand read for ownership (RFO) requests and software prefetches for exclusive ownership (PREFETCHW) that were not supplied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     }
diff --git a/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-cache.json b/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-cache.json
index e065236e9525..6c4cf6fc78c8 100644
--- a/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-cache.json
+++ b/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-cache.json
@@ -5,7 +5,6 @@
         "EventCode": "0x01",
         "EventName": "UNC_CHACMS_CLOCKTICKS",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "CHACMS"
     },
     {
@@ -14,7 +13,6 @@
         "EventCode": "0x35",
         "EventName": "UNC_CHACMS_DISTRESS_ASSERTED",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "CHACMS"
     },
     {
@@ -24,7 +22,6 @@
         "EventName": "UNC_CHACMS_RING_SRC_THRTL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "CHACMS"
     },
     {
@@ -82,7 +79,6 @@
         "EventCode": "0x59",
         "EventName": "UNC_CHA_DISTRESS_ASSERTED.DPT_ANY",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x3",
         "Unit": "CHA"
     },
diff --git a/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-cxl.json b/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-cxl.json
index 383a5ba5a697..82e84c63f7d2 100644
--- a/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-cxl.json
+++ b/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-cxl.json
@@ -5,7 +5,6 @@
         "EventCode": "0x01",
         "EventName": "UNC_B2CXL_CLOCKTICKS",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "B2CXL"
     },
     {
diff --git a/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-interconnect.json b/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-interconnect.json
index 7fa6def25379..576fc999b500 100644
--- a/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-interconnect.json
+++ b/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-interconnect.json
@@ -919,7 +919,7 @@
         "EventCode": "0x01",
         "EventName": "UNC_MDF_CLOCKTICKS",
         "PerPkg": "1",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of UPI LL clock cycles while the event is enabled",
diff --git a/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-io.json b/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-io.json
index 77f9c4cee952..15a082955241 100644
--- a/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-io.json
+++ b/tools/perf/pmu-events/arch/x86/clearwaterforest/uncore-io.json
@@ -5,7 +5,6 @@
         "EventCode": "0x01",
         "EventName": "UNC_IIO_CLOCKTICKS",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "IIO"
     },
     {
@@ -863,7 +862,6 @@
         "EventName": "UNC_IIO_IOMMU0.1G_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10",
         "Unit": "IIO"
     },
@@ -874,7 +872,6 @@
         "EventName": "UNC_IIO_IOMMU0.2M_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x8",
         "Unit": "IIO"
     },
@@ -885,7 +882,6 @@
         "EventName": "UNC_IIO_IOMMU0.4K_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x4",
         "Unit": "IIO"
     },
@@ -896,7 +892,6 @@
         "EventName": "UNC_IIO_IOMMU0.ALL_LOOKUPS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x2",
         "Unit": "IIO"
     },
@@ -907,7 +902,6 @@
         "EventName": "UNC_IIO_IOMMU0.CTXT_CACHE_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x80",
         "Unit": "IIO"
     },
@@ -918,7 +912,6 @@
         "EventName": "UNC_IIO_IOMMU0.CTXT_CACHE_LOOKUPS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x40",
         "Unit": "IIO"
     },
@@ -929,7 +922,6 @@
         "EventName": "UNC_IIO_IOMMU0.FIRST_LOOKUPS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x1",
         "Unit": "IIO"
     },
@@ -940,7 +932,6 @@
         "EventName": "UNC_IIO_IOMMU0.MISSES",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20",
         "Unit": "IIO"
     },
@@ -951,7 +942,6 @@
         "EventName": "UNC_IIO_IOMMU1.NUM_MEM_ACCESSES",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0xc0",
         "Unit": "IIO"
     },
@@ -962,7 +952,6 @@
         "EventName": "UNC_IIO_IOMMU1.NUM_MEM_ACCESSES_HIGH",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x80",
         "Unit": "IIO"
     },
@@ -973,7 +962,6 @@
         "EventName": "UNC_IIO_IOMMU1.NUM_MEM_ACCESSES_LOW",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x40",
         "Unit": "IIO"
     },
@@ -984,7 +972,6 @@
         "EventName": "UNC_IIO_IOMMU1.SLPWC_1G_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x4",
         "Unit": "IIO"
     },
@@ -995,7 +982,6 @@
         "EventName": "UNC_IIO_IOMMU1.SLPWC_256T_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10",
         "Unit": "IIO"
     },
@@ -1006,7 +992,6 @@
         "EventName": "UNC_IIO_IOMMU1.SLPWC_2M_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x2",
         "Unit": "IIO"
     },
@@ -1017,7 +1002,6 @@
         "EventName": "UNC_IIO_IOMMU1.SLPWC_512G_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x8",
         "Unit": "IIO"
     },
@@ -1028,7 +1012,6 @@
         "EventName": "UNC_IIO_IOMMU1.SLPWC_CACHE_FILLS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20",
         "Unit": "IIO"
     },
@@ -1039,7 +1022,6 @@
         "EventName": "UNC_IIO_IOMMU1.SLPWC_CACHE_LOOKUPS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x1",
         "Unit": "IIO"
     },
@@ -1050,7 +1032,6 @@
         "EventName": "UNC_IIO_IOMMU3.CYC_PWT_FULL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x2",
         "Unit": "IIO"
     },
@@ -1061,7 +1042,6 @@
         "EventName": "UNC_IIO_IOMMU3.INT_CACHE_HITS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x80",
         "Unit": "IIO"
     },
@@ -1072,7 +1052,6 @@
         "EventName": "UNC_IIO_IOMMU3.INT_CACHE_LOOKUPS",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x40",
         "Unit": "IIO"
     },
@@ -1083,7 +1062,6 @@
         "EventName": "UNC_IIO_IOMMU3.NUM_INVAL_CTXT_CACHE",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x8",
         "Unit": "IIO"
     },
@@ -1094,7 +1072,6 @@
         "EventName": "UNC_IIO_IOMMU3.NUM_INVAL_INT_CACHE",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x20",
         "Unit": "IIO"
     },
@@ -1105,7 +1082,6 @@
         "EventName": "UNC_IIO_IOMMU3.NUM_INVAL_IOTLB",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x4",
         "Unit": "IIO"
     },
@@ -1116,7 +1092,6 @@
         "EventName": "UNC_IIO_IOMMU3.NUM_INVAL_PASID_CACHE",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x10",
         "Unit": "IIO"
     },
@@ -1331,7 +1306,6 @@
         "EventName": "UNC_IIO_PWT_OCCUPANCY",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "IIO"
     },
     {
-- 
2.56.1.915.g69d5ec7298-goog

