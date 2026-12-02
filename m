Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199765;
	b=kWIF6ii1E3NyjP7/Wfdob6WXRfEA2Xm8LtwCftOCCv/uY9Axmuh6Qn1T9xFwr6/K+OPt
	 xsM/ijkS5OT/d2Zbfp7O60m4bUlUypgxTqc/nM4+RNfN4fz5SULG2/+RVl9MipvaEa4ye
	 xstzqN7WBgC4Sy/ytz4WwB8n4B6k6i7rwIZvyVHz9+E5SK0VRsA1mDjoRCU+0sOb0wSZt
	 Qb0uNKWm68m5uxBYtjtPWo8AtceVXi86oh/m/anb17PyZlEFYiN15QmOn7wnHNQe+ogIy
	 op/69bR1JUpTx3DrlOwsMk3A7SSFf1mQAQqlA/djEnoMgS6IUq/bcr/k0Bt9rp62JDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fdDxpxa1EJOWl3RpOCJS8Dw36Fo+PISC1/5seSOX93Q=;
	b=YE5v5o7LqbQD1a3fFn3sAW+OatnhHFovJoyqxpef77D+impNMxgipbCX1vkBCmoqKb7H
	 GlU71IdeUpM0jteRqIwegGF7Zm+fwEW9Q2BIClfNlVy3w1BoWItDQrE5enRL0L9MAXHym
	 qEGelArUzXlMVu16HnUMs1ca3WTtuQaL8WPFV9LZDU3JI8+nUwhwNvAvAWjGrJyOxsFHj
	 90F4XY7Dz3oi6M1Z+5T4Mwf8izYR1U50BjXFsABegIvi4k3HRn32iMkss0ix5LPL0smGZ
	 s5pQFMDL7FkWEnrwGqQTl7Znea2tkgJ0YoJ+451524W/yAWG/Q7FCKBSk8av9VhQ0fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S8ugCnA5;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987BC606A338
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987BC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S8ugCnA5
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so13983031eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796199764; x=1796804564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fdDxpxa1EJOWl3RpOCJS8Dw36Fo+PISC1/5seSOX93Q=;
        b=S8ugCnA5iQd2Sb5FqUAbRZKEhOGq2MB8gCwwQQCANp9AtUC0AjTw/Cf+8oWgRW1zK4
         3wVfAdeR80Cla7SC5dpvUrSFD72DLtFB1sazPv1vd5qKefTVc9kipXkmgTXOiC0tL1MB
         5LBcSkV1r1DseIzcH9Ya+0/fgsNGs6FIFcU3XFoiDLmWZa2QHJmm6EUkEkD3WDHJFFxj
         cfrAxSHvJgrf9fOPbCdkRgwF1R0dV4GEL/RKauhU+cRDcXKGN1TniQKGzMLPUVIjP1l4
         cC6TzODmHrCcFRFWPqkx6G7LicoTEhym40Mz44SyunD6rNXsjaIeRrAH35lsf/tJJcmq
         XyAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199764; x=1796804564;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fdDxpxa1EJOWl3RpOCJS8Dw36Fo+PISC1/5seSOX93Q=;
        b=aER5YeCpjCpi/PtekyGYSgaI61omf5C10ErN74LDrCfqabmPI+fzJRNlv9NNitKsyQ
         rQkZttcBOMiKue2CrL8H9kq6ZSoylQqIqOS20XlJx6ScOMq8EbAfOjgo+f7RkbrxtMOe
         FgWgVW4+dXp6/+QClhbDx5amkM0/hfuEmfj6MQmc7E+QJJYYCUgPcySStpjZPlb+SY77
         y0CWELZzW7ck7F/7Rd6jAQ+GUldRLUeBon2oJ48TyTXAqNTV+C0HT/3f78+8+MnSleav
         BLPjw24+dGO0D4MfcxKFvgM3OaaZL80LSubvapEn67EjJe4ZL+bT6NY5VUQTRh4DxRwj
         pOFA==
X-Forwarded-Encrypted: i=1; AL+hErG6zOaxurkI02wD7Ej0x2vMQVBIip5y98bOdfe7sPf5rXvSucx/jcS6QKDLogxxosyZw6Sht//yr7pGnFWyfsNG@vger.kernel.org
X-Gm-Message-State: APuU4Z+8yugc2AOjZrcNBAV56aucLffxG2X3AXwDEBhsQ0zZ+bsE7XTJ
	bpcs5ycR8jDFhR7teSkIzKqIN+2RLKHTN0RDPtpkzL2bwD2JvN4Hhd5DVlQ6XUdKX7VM36vwVHy
	zNNa0aZ/FIQ==
X-Received: from dyba9.prod.google.com ([2002:a05:693c:63c9:b0:386:a06c:3241])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:550e:b0:386:e952:3455
 with SMTP id 5a478bee46e88-386e952358cmr18031800eec.34.1796199763104; Wed, 02
 Dec 2026 00:22:43 -0800 (PST)
Date: Wed,  2 Dec 2026 00:21:23 -0800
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
Message-ID: <f203b9079596a944582d48e85f27a1cd77e95a5c.1796199085.git.irogers@google.com>
Subject: [PATCH 32/36] perf vendor events intel: Update sierraforest events
 and metrics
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
Content-Transfer-Encoding: quoted-printable

Re-generate sierraforest events and metrics with create_perf_json.py:

- Fix uncore MDF unit name to "MDF_SBO" matching gnr_uncore_mdf_sbo.
- Drop bogus Available PDIST counters text from non-precise events.
- Drop zero-valued PortMask/FCMask fields from uncore events.
- Align cstate metrics with intel/cstate.c and add C6_Module_Residency.
- Use aggr_nr() in uncore frequency/occupancy metric expressions.

Fixes: 9626368d429a ("perf vendor events intel: Update sierraforst events t=
o v1.01")
Fixes: 86f5536004a6 ("perf vendor events: Update Sierraforest events/metric=
s")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../arch/x86/sierraforest/cache.json          |  5 ---
 .../arch/x86/sierraforest/memory.json         |  4 --
 .../arch/x86/sierraforest/other.json          |  1 -
 .../arch/x86/sierraforest/srf-metrics.json    | 41 +++++--------------
 .../arch/x86/sierraforest/uncore-cache.json   |  4 --
 .../arch/x86/sierraforest/uncore-cxl.json     |  1 -
 .../x86/sierraforest/uncore-interconnect.json |  2 +-
 .../arch/x86/sierraforest/uncore-io.json      | 26 ------------
 8 files changed, 11 insertions(+), 73 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/sierraforest/cache.json b/tools=
/perf/pmu-events/arch/x86/sierraforest/cache.json
index 71acb49b2ab9..1fd727068a99 100644
--- a/tools/perf/pmu-events/arch/x86/sierraforest/cache.json
+++ b/tools/perf/pmu-events/arch/x86/sierraforest/cache.json
@@ -563,7 +563,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10001",
-        "PublicDescription": "Counts demand data reads that have any type =
of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -574,7 +573,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by the L3 cache where a snoop was sent, the snoop hit, and modified data wa=
s forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -585,7 +583,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_HIT.SNOOP_HIT_WITH_FWD",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x8003C0001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by the L3 cache where a snoop was sent, the snoop hit, and non-modified dat=
a was forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -596,7 +593,6 @@
         "EventName": "OCR.DEMAND_RFO.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that have any type =
of response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -607,7 +603,6 @@
         "EventName": "OCR.DEMAND_RFO.L3_HIT.SNOOP_HITM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10003C0002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that were supplied =
by the L3 cache where a snoop was sent, the snoop hit, and modified data wa=
s forwarded. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
diff --git a/tools/perf/pmu-events/arch/x86/sierraforest/memory.json b/tool=
s/perf/pmu-events/arch/x86/sierraforest/memory.json
index 01e07f90e76b..c0a6d76907e3 100644
--- a/tools/perf/pmu-events/arch/x86/sierraforest/memory.json
+++ b/tools/perf/pmu-events/arch/x86/sierraforest/memory.json
@@ -136,7 +136,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3FBFC00001",
-        "PublicDescription": "Counts demand data reads that were not suppl=
ied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -147,7 +146,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.LOCAL_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x184000001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by DRAM attached to this socket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -158,7 +156,6 @@
         "EventName": "OCR.DEMAND_DATA_RD.REMOTE_DRAM",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x730000001",
-        "PublicDescription": "Counts demand data reads that were supplied =
by DRAM attached to another socket. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     },
@@ -169,7 +166,6 @@
         "EventName": "OCR.DEMAND_RFO.L3_MISS",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x3FBFC00002",
-        "PublicDescription": "Counts demand reads for ownership (RFO) and =
software prefetches for exclusive ownership (PREFETCHW) that were not suppl=
ied by the L3 cache. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     }
diff --git a/tools/perf/pmu-events/arch/x86/sierraforest/other.json b/tools=
/perf/pmu-events/arch/x86/sierraforest/other.json
index ea34103a8292..daa16030d493 100644
--- a/tools/perf/pmu-events/arch/x86/sierraforest/other.json
+++ b/tools/perf/pmu-events/arch/x86/sierraforest/other.json
@@ -15,7 +15,6 @@
         "EventName": "OCR.STREAMING_WR.ANY_RESPONSE",
         "MSRIndex": "0x1a6,0x1a7",
         "MSRValue": "0x10800",
-        "PublicDescription": "Counts streaming stores that have any type o=
f response. Available PDIST counters: 0",
         "SampleAfterValue": "100003",
         "UMask": "0x1"
     }
diff --git a/tools/perf/pmu-events/arch/x86/sierraforest/srf-metrics.json b=
/tools/perf/pmu-events/arch/x86/sierraforest/srf-metrics.json
index a3d8c136334e..0e9f21d40da1 100644
--- a/tools/perf/pmu-events/arch/x86/sierraforest/srf-metrics.json
+++ b/tools/perf/pmu-events/arch/x86/sierraforest/srf-metrics.json
@@ -1,11 +1,4 @@
 [
-    {
-        "BriefDescription": "C10 residency percent per package",
-        "MetricExpr": "cstate_pkg@c10\\-residency@ / msr@tsc@",
-        "MetricGroup": "Power",
-        "MetricName": "C10_Pkg_Residency",
-        "ScaleUnit": "100%"
-    },
     {
         "BriefDescription": "C1 residency percent per core",
         "MetricExpr": "cstate_core@c1\\-residency@ / msr@tsc@",
@@ -20,13 +13,6 @@
         "MetricName": "C2_Pkg_Residency",
         "ScaleUnit": "100%"
     },
-    {
-        "BriefDescription": "C3 residency percent per package",
-        "MetricExpr": "cstate_pkg@c3\\-residency@ / msr@tsc@",
-        "MetricGroup": "Power",
-        "MetricName": "C3_Pkg_Residency",
-        "ScaleUnit": "100%"
-    },
     {
         "BriefDescription": "C6 residency percent per core",
         "MetricExpr": "cstate_core@c6\\-residency@ / msr@tsc@",
@@ -35,24 +21,17 @@
         "ScaleUnit": "100%"
     },
     {
-        "BriefDescription": "C6 residency percent per package",
-        "MetricExpr": "cstate_pkg@c6\\-residency@ / msr@tsc@",
-        "MetricGroup": "Power",
-        "MetricName": "C6_Pkg_Residency",
-        "ScaleUnit": "100%"
-    },
-    {
-        "BriefDescription": "C7 residency percent per core",
-        "MetricExpr": "cstate_core@c7\\-residency@ / msr@tsc@",
+        "BriefDescription": "C6 residency percent per module",
+        "MetricExpr": "cstate_module@c6\\-residency@ / msr@tsc@",
         "MetricGroup": "Power",
-        "MetricName": "C7_Core_Residency",
+        "MetricName": "C6_Module_Residency",
         "ScaleUnit": "100%"
     },
     {
-        "BriefDescription": "C8 residency percent per package",
-        "MetricExpr": "cstate_pkg@c8\\-residency@ / msr@tsc@",
+        "BriefDescription": "C6 residency percent per package",
+        "MetricExpr": "cstate_pkg@c6\\-residency@ / msr@tsc@",
         "MetricGroup": "Power",
-        "MetricName": "C8_Pkg_Residency",
+        "MetricName": "C6_Pkg_Residency",
         "ScaleUnit": "100%"
     },
     {
@@ -63,13 +42,13 @@
     },
     {
         "BriefDescription": "The average number of cores that are in cstat=
e C0 as observed by the power control unit (PCU)",
-        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C0 / pcu_0@UNC_P_=
CLOCKTICKS@ * #num_packages",
+        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C0 / pcu_0@UNC_P_=
CLOCKTICKS@ * aggr_nr(pcu_0@UNC_P_CLOCKTICKS@)",
         "MetricGroup": "cpu_cstate",
         "MetricName": "cpu_cstate_c0"
     },
     {
         "BriefDescription": "The average number of cores that are in cstat=
e C6 as observed by the power control unit (PCU)",
-        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C6 / pcu_0@UNC_P_=
CLOCKTICKS@ * #num_packages",
+        "MetricExpr": "UNC_P_POWER_STATE_OCCUPANCY_CORES_C6 / pcu_0@UNC_P_=
CLOCKTICKS@ * aggr_nr(pcu_0@UNC_P_CLOCKTICKS@)",
         "MetricGroup": "cpu_cstate",
         "MetricName": "cpu_cstate_c6"
     },
@@ -248,7 +227,7 @@
     },
     {
         "BriefDescription": "Average latency of a last level cache (LLC) d=
emand data read miss (read memory access) in nano seconds",
-        "MetricExpr": "1e9 * (UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_OPT / UNC_=
CHA_TOR_INSERTS.IA_MISS_DRD_OPT) / (UNC_CHA_CLOCKTICKS / (source_count(UNC_=
CHA_TOR_OCCUPANCY.IA_MISS_DRD_OPT) * #num_packages)) * duration_time",
+        "MetricExpr": "1e9 * (UNC_CHA_TOR_OCCUPANCY.IA_MISS_DRD_OPT / UNC_=
CHA_TOR_INSERTS.IA_MISS_DRD_OPT) / (UNC_CHA_CLOCKTICKS / aggr_nr(UNC_CHA_TO=
R_OCCUPANCY.IA_MISS_DRD_OPT)) * duration_time",
         "MetricName": "llc_demand_data_read_miss_latency",
         "ScaleUnit": "1ns"
     },
@@ -884,7 +863,7 @@
     },
     {
         "BriefDescription": "Uncore operating frequency in GHz",
-        "MetricExpr": "UNC_CHA_CLOCKTICKS / (source_count(UNC_CHA_CLOCKTIC=
KS) * #num_packages) / 1e9 / duration_time",
+        "MetricExpr": "UNC_CHA_CLOCKTICKS / aggr_nr(UNC_CHA_CLOCKTICKS) / =
1e9 / duration_time",
         "MetricName": "uncore_frequency",
         "ScaleUnit": "1GHz"
     },
diff --git a/tools/perf/pmu-events/arch/x86/sierraforest/uncore-cache.json =
b/tools/perf/pmu-events/arch/x86/sierraforest/uncore-cache.json
index 0b95faa5e469..a427ce1b9de5 100644
--- a/tools/perf/pmu-events/arch/x86/sierraforest/uncore-cache.json
+++ b/tools/perf/pmu-events/arch/x86/sierraforest/uncore-cache.json
@@ -5,7 +5,6 @@
         "EventCode": "0x01",
         "EventName": "UNC_CHACMS_CLOCKTICKS",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "PublicDescription": "UNC_CHACMS_CLOCKTICKS",
         "Unit": "CHACMS"
     },
@@ -15,7 +14,6 @@
         "EventCode": "0x35",
         "EventName": "UNC_CHACMS_DISTRESS_ASSERTED",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "CHACMS"
     },
     {
@@ -25,7 +23,6 @@
         "EventName": "UNC_CHACMS_RING_SRC_THRTL",
         "Experimental": "1",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "CHACMS"
     },
     {
@@ -83,7 +80,6 @@
         "EventCode": "0x59",
         "EventName": "UNC_CHA_DISTRESS_ASSERTED.DPT_ANY",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "UMask": "0x3",
         "Unit": "CHA"
     },
diff --git a/tools/perf/pmu-events/arch/x86/sierraforest/uncore-cxl.json b/=
tools/perf/pmu-events/arch/x86/sierraforest/uncore-cxl.json
index 43e094c233cc..15764d155d04 100644
--- a/tools/perf/pmu-events/arch/x86/sierraforest/uncore-cxl.json
+++ b/tools/perf/pmu-events/arch/x86/sierraforest/uncore-cxl.json
@@ -5,7 +5,6 @@
         "EventCode": "0x01",
         "EventName": "UNC_B2CXL_CLOCKTICKS",
         "PerPkg": "1",
-        "PortMask": "0x000",
         "Unit": "B2CXL"
     },
     {
diff --git a/tools/perf/pmu-events/arch/x86/sierraforest/uncore-interconnec=
t.json b/tools/perf/pmu-events/arch/x86/sierraforest/uncore-interconnect.js=
on
index 7fa6def25379..576fc999b500 100644
--- a/tools/perf/pmu-events/arch/x86/sierraforest/uncore-interconnect.json
+++ b/tools/perf/pmu-events/arch/x86/sierraforest/uncore-interconnect.json
@@ -919,7 +919,7 @@
         "EventCode": "0x01",
         "EventName": "UNC_MDF_CLOCKTICKS",
         "PerPkg": "1",
-        "Unit": "MDF"
+        "Unit": "MDF_SBO"
     },
     {
         "BriefDescription": "Number of UPI LL clock cycles while the event=
 is enabled",
diff --git a/tools/perf/pmu-events/arch/x86/sierraforest/uncore-io.json b/t=
ools/perf/pmu-events/arch/x86/sierraforest/uncore-io.json
index 2ea2637df3fb..b39059a05ffa 100644
--- a/tools/perf/pmu-events/arch/x86/sierraforest/uncore-io.json
+++ b/tools/perf/pmu-events/arch/x86/sierraforest/uncore-io.json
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
--=20
2.56.1.915.g69d5ec7298-goog

