Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199747;
	b=r//nqCRSFfKn6vJONiNyZZxeeWTrICmQeUgpYQtSCyPf/QyMNcy94aMoos82lm5WyDHf
	 y8Skp/cRx2gUOhSvaEZo7ej5K0/oMGa7Fclwfl9zOwNM+Apa9lpqIkB85Zi5Gl2O8Jktc
	 w2ZvgN5aKnrzieTMArfL2PruJ5f7KOCugVR47EhO5aqs4/I8gNXf8v33Apr2MklzU9LCP
	 CrzDhxLy3xbJ2Z6LvPHPJ9uviQzgH5YDE2OBQrpNlQqnVvzzeT4FEvjv/zJgXTQOMUxcn
	 BaaFYDUkKObB8z1ccKKib0HJ37yvGliUbaB7i31Ldtb0fJIeCgFWfUPL+J0hxF0cWyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ikoZYHTbeSCKMoWMKkq8UOLfC3Phm67r0CX4euPhTFU=;
	b=0iTjogjSLHm34Nj8BeKw0LPvshYpE/l706j7EkwWhZiQjyBOEcIPjtdykzOTjPtFygG5
	 T42LQIer+i9PdzdWu3XZYYKH3qkkuFy1ujT+HozGU5YIhzatxhCUD9uPf+FdYmM/beLNk
	 BrRciIDYlauoX7yh43meQVOLQqpH3hYFutToeZXNeOKVhzeUYgn16P1o3LTI6UyQ/w2sQ
	 GE6vG+IIpEepNgDvlIAybtq+7QnmNCKGfuZM1f0H8VQ+AhZQg7P5hJLfFaJWvnpNNoLhN
	 SQjHTs0iw0KCXmEuCweKO6aSC2ZfWauE8q3n+FT3Gsy8Aob1DRaR09ro+BQNzYsMa8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I1OwYyKI;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9252F606A68B
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9252F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I1OwYyKI
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so18881835eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796199746; x=1796804546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ikoZYHTbeSCKMoWMKkq8UOLfC3Phm67r0CX4euPhTFU=;
        b=I1OwYyKI7IkiH8lCau/9Mq/R/InLN7d1fc6mVCtya1ydvjyybbVBZOI1zt6O+zGJr3
         4H9cq2EuNJwaFJ1JlYO1oUnFz2Ev+7TGwMjzSBuTM4HSMjUnTxbLopt1fLCJ04aa18Hu
         DoXGQ6faE9tqwAnlIKQhKBGnux2A0zr8BOEJNdf79+oJ+xsedmu6R0QfR9W4HOMP9XiJ
         ZJ67sh3g2JPrU58bbwW5oeXOEcBwdk81pfeHYwtonAecFPTT+suWF9KC12N+p097oEsd
         AqbmK+XKepsrYsl7rG1+DKFrMX+CCUiIAcg9prsJGbjbj8sxlvyvEPzBghsrTKSLhyB1
         A+Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199746; x=1796804546;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ikoZYHTbeSCKMoWMKkq8UOLfC3Phm67r0CX4euPhTFU=;
        b=QXYKr/R7SxsHoZcYszJRtnrj1SRpSnYI3OEh6QQxGP+TAz+BsnlmamzruIpRJrsAK6
         KmlwtFrYziAfYqyhoi9ecBSgux+D3G/GnX39+Qq7MzmQTgQIyn4mTjaxfIiBYqAEV6Ek
         pi+HeOp/Fb6hL583wpzjgzNKNHcFgfb6f7X1+akNI6HnjoTmnPTu/sU1bthP0IbdIn4L
         ZhQM84rvYUrE62dRyXiwNZ+mroU1UAaC96A5BqiObmqt6JFUBWpglkJNvs93S8I5JbDR
         kdjSjf4Fl8UCA7g10ZLO2WHb4hORGrggU5iuYyKZcfA3u+hm6opYzJn6MpjSTkovGZUd
         HZdA==
X-Forwarded-Encrypted: i=1; AL+hErF4o+6QR2QGI+SsJVLsF0HDBtQ9a6Q+Krz1oO5Jb224tFkTEl1XuHttB1qYA1fI8Wt3fUGC6Lu2tCTRuQVTet/u@vger.kernel.org
X-Gm-Message-State: APuU4Z9wh4ZA9S0IqvL1no+Qr5wWB+AO7B6Y8R6yc6zVlXCoC76XDF8y
	qz30l6niqxjpJ5DCjQlAAgrAQCDBfwQ5w2VdHKO+Yr8BOl2ZfzCRkNdBJ2t5449QP94AEajrjjN
	tdTLUeEw7RA==
X-Received: from dybmd42.prod.google.com ([2002:a05:7301:182a:b0:387:c02:a1bb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6881:b0:386:9ffb:33b4
 with SMTP id 5a478bee46e88-3869ffb51abmr35924376eec.33.1796199745087; Wed, 02
 Dec 2026 00:22:25 -0800 (PST)
Date: Wed,  2 Dec 2026 00:21:14 -0800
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
Message-ID: <10cf3355afbf3e6ac996e41e31afadedee2175e8.1796199085.git.irogers@google.com>
Subject: [PATCH 23/36] perf vendor events intel: Update jaketown events and
 TMA metrics to 5.32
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

The updated TMA 5.32 metrics (TMA_Metrics-full.csv v5.3-full / 5.320-full)
were published in:

  https://github.com/intel/perfmon/commit/3f0091830d5ec3c1cac94f8c576594a3e=
fb5375f
  https://github.com/intel/perfmon/commit/e4e1b41d06c3bf197bd8e60484b43e02f=
bc20b67

Re-generate jaketown events and metrics with create_perf_json.py:

- Emit ExtSel on QPI events matching uncore_snbep.c event_ext.
- Filter TMA Related metrics and Sample-with references to available
  events/metrics.
- Prune unused metric groups from metricgroups.json.

Fixes: 376d8b581b76 ("perf vendor events: Update Intel jaketown")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../arch/x86/jaketown/jkt-metrics.json        | 38 ++++++++-------
 .../arch/x86/jaketown/metricgroups.json       | 37 +-------------
 .../x86/jaketown/uncore-interconnect.json     | 48 +++++++++++++++++++
 3 files changed, 71 insertions(+), 52 deletions(-)

diff --git a/tools/perf/pmu-events/arch/x86/jaketown/jkt-metrics.json b/too=
ls/perf/pmu-events/arch/x86/jaketown/jkt-metrics.json
index 79000eb55dd8..aeaad80b9300 100644
--- a/tools/perf/pmu-events/arch/x86/jaketown/jkt-metrics.json
+++ b/tools/perf/pmu-events/arch/x86/jaketown/jkt-metrics.json
@@ -97,7 +97,7 @@
         "MetricName": "tma_branch_mispredicts",
         "MetricThreshold": "tma_branch_mispredicts > 0.1 & tma_bad_specula=
tion > 0.15",
         "MetricgroupNoGroup": "TopdownL2",
-        "PublicDescription": "This metric represents fraction of slots the=
 CPU has wasted due to Branch Misprediction.  These slots are either wasted=
 by uops fetched from an incorrectly speculated program path; or stalls whe=
n the out-of-order part of the machine needs to recover its state from a sp=
eculative path. Sample with: BR_MISP_RETIRED.ALL_BRANCHES. Related metrics:=
 tma_info_bad_spec_branch_misprediction_cost, tma_mispredicts_resteers",
+        "PublicDescription": "This metric represents fraction of slots the=
 CPU has wasted due to Branch Misprediction.  These slots are either wasted=
 by uops fetched from an incorrectly speculated program path; or stalls whe=
n the out-of-order part of the machine needs to recover its state from a sp=
eculative path. Sample with: BR_MISP_RETIRED.ALL_BRANCHES_PS",
         "ScaleUnit": "100%"
     },
     {
@@ -126,7 +126,7 @@
         "MetricGroup": "BvCB;TopdownL3;tma_L3_group;tma_core_bound_group",
         "MetricName": "tma_divider",
         "MetricThreshold": "tma_divider > 0.2 & (tma_core_bound > 0.1 & tm=
a_backend_bound > 0.2)",
-        "PublicDescription": "This metric represents fraction of cycles wh=
ere the Divider unit was active. Divide and square root instructions are pe=
rformed by the Divider unit and can take considerably longer latency than i=
nteger or Floating Point addition; subtraction; or multiplication. Sample w=
ith: ARITH.DIVIDER_ACTIVE",
+        "PublicDescription": "This metric represents fraction of cycles wh=
ere the Divider unit was active. Divide and square root instructions are pe=
rformed by the Divider unit and can take considerably longer latency than i=
nteger or Floating Point addition; subtraction; or multiplication. Sample w=
ith: ARITH.FPU_DIV_ACTIVE",
         "ScaleUnit": "100%"
     },
     {
@@ -144,7 +144,7 @@
         "MetricGroup": "BvMT;MemoryTLB;TopdownL4;tma_L4_group;tma_issueTLB=
;tma_l1_bound_group",
         "MetricName": "tma_dtlb_load",
         "MetricThreshold": "tma_dtlb_load > 0.1",
-        "PublicDescription": "This metric roughly estimates the fraction o=
f cycles where the Data TLB (DTLB) was missed by load accesses. TLBs (Trans=
lation Look-aside Buffers) are processor caches for recently used entries o=
ut of the Page Tables that are used to map virtual- to physical-addresses b=
y the operating system. This metric approximates the potential delay of dem=
and loads missing the first-level data TLB (assuming worst case scenario wi=
th back to back misses to different pages). This includes hitting in the se=
cond-level TLB (STLB) as well as performing a hardware page walk on an STLB=
 miss. Sample with: MEM_UOPS_RETIRED.STLB_MISS_LOADS_PS. Related metrics: t=
ma_dtlb_store",
+        "PublicDescription": "This metric roughly estimates the fraction o=
f cycles where the Data TLB (DTLB) was missed by load accesses. TLBs (Trans=
lation Look-aside Buffers) are processor caches for recently used entries o=
ut of the Page Tables that are used to map virtual- to physical-addresses b=
y the operating system. This metric approximates the potential delay of dem=
and loads missing the first-level data TLB (assuming worst case scenario wi=
th back to back misses to different pages). This includes hitting in the se=
cond-level TLB (STLB) as well as performing a hardware page walk on an STLB=
 miss. Sample with: MEM_UOPS_RETIRED.STLB_MISS_LOADS_PS",
         "ScaleUnit": "100%"
     },
     {
@@ -173,7 +173,7 @@
         "MetricGroup": "HPC;TopdownL3;tma_L3_group;tma_light_operations_gr=
oup",
         "MetricName": "tma_fp_arith",
         "MetricThreshold": "tma_fp_arith > 0.2 & tma_light_operations > 0.=
6",
-        "PublicDescription": "This metric represents overall arithmetic fl=
oating-point (FP) operations fraction the CPU has executed (retired). Note =
this metric's value may exceed its parent due to use of \"Uops\" CountDomai=
n and FMA double-counting.",
+        "PublicDescription": "This metric represents overall arithmetic fl=
oating-point (FP) operations fraction the CPU has executed (retired). Note =
this metric's value may exceed its parent due to use of \"Uops\" CountDomai=
n and FMA double-counting prior to NVL.",
         "ScaleUnit": "100%"
     },
     {
@@ -182,7 +182,7 @@
         "MetricGroup": "Compute;Flops;TopdownL4;tma_L4_group;tma_fp_arith_=
group;tma_issue2P",
         "MetricName": "tma_fp_scalar",
         "MetricThreshold": "tma_fp_scalar > 0.1 & (tma_fp_arith > 0.2 & tm=
a_light_operations > 0.6)",
-        "PublicDescription": "This metric approximates arithmetic floating=
-point (FP) scalar uops fraction the CPU has retired. May overcount due to =
FMA double counting. Related metrics: tma_fp_vector, tma_fp_vector_128b, tm=
a_fp_vector_256b, tma_fp_vector_512b, tma_port_6, tma_ports_utilized_2",
+        "PublicDescription": "This metric approximates arithmetic floating=
-point (FP) scalar uops fraction the CPU has retired. May overcount due to =
FMA double counting prior to NVL. Related metrics: tma_fp_vector, tma_fp_ve=
ctor_128b, tma_fp_vector_256b",
         "ScaleUnit": "100%"
     },
     {
@@ -191,7 +191,7 @@
         "MetricGroup": "Compute;Flops;TopdownL4;tma_L4_group;tma_fp_arith_=
group;tma_issue2P",
         "MetricName": "tma_fp_vector",
         "MetricThreshold": "tma_fp_vector > 0.1 & (tma_fp_arith > 0.2 & tm=
a_light_operations > 0.6)",
-        "PublicDescription": "This metric approximates arithmetic floating=
-point (FP) vector uops fraction the CPU has retired aggregated across all =
vector widths. May overcount due to FMA double counting. Related metrics: t=
ma_fp_scalar, tma_fp_vector_128b, tma_fp_vector_256b, tma_fp_vector_512b, t=
ma_port_6, tma_ports_utilized_2",
+        "PublicDescription": "This metric approximates arithmetic floating=
-point (FP) vector uops fraction the CPU has retired aggregated across all =
vector widths. May overcount due to FMA double counting prior to NVL. Relat=
ed metrics: tma_fp_scalar, tma_fp_vector_128b, tma_fp_vector_256b",
         "ScaleUnit": "100%"
     },
     {
@@ -200,7 +200,7 @@
         "MetricGroup": "Compute;Flops;TopdownL5;tma_L5_group;tma_fp_vector=
_group;tma_issue2P",
         "MetricName": "tma_fp_vector_128b",
         "MetricThreshold": "tma_fp_vector_128b > 0.1 & (tma_fp_vector > 0.=
1 & (tma_fp_arith > 0.2 & tma_light_operations > 0.6))",
-        "PublicDescription": "This metric approximates arithmetic FP vecto=
r uops fraction the CPU has retired for 128-bit wide vectors. May overcount=
 due to FMA double counting prior to LNL. Related metrics: tma_fp_scalar, t=
ma_fp_vector, tma_fp_vector_256b, tma_fp_vector_512b, tma_port_6, tma_ports=
_utilized_2",
+        "PublicDescription": "This metric approximates arithmetic FP vecto=
r uops fraction the CPU has retired for 128-bit wide vectors. May overcount=
 due to FMA double counting prior to NVL. Related metrics: tma_fp_scalar, t=
ma_fp_vector, tma_fp_vector_256b",
         "ScaleUnit": "100%"
     },
     {
@@ -209,7 +209,7 @@
         "MetricGroup": "Compute;Flops;TopdownL5;tma_L5_group;tma_fp_vector=
_group;tma_issue2P",
         "MetricName": "tma_fp_vector_256b",
         "MetricThreshold": "tma_fp_vector_256b > 0.1 & (tma_fp_vector > 0.=
1 & (tma_fp_arith > 0.2 & tma_light_operations > 0.6))",
-        "PublicDescription": "This metric approximates arithmetic FP vecto=
r uops fraction the CPU has retired for 256-bit wide vectors. May overcount=
 due to FMA double counting prior to LNL. Related metrics: tma_fp_scalar, t=
ma_fp_vector, tma_fp_vector_128b, tma_fp_vector_512b, tma_port_6, tma_ports=
_utilized_2",
+        "PublicDescription": "This metric approximates arithmetic FP vecto=
r uops fraction the CPU has retired for 256-bit wide vectors. May overcount=
 due to FMA double counting prior to NVL. Related metrics: tma_fp_scalar, t=
ma_fp_vector, tma_fp_vector_128b",
         "ScaleUnit": "100%"
     },
     {
@@ -306,7 +306,7 @@
         "MetricExpr": "64 * (UNC_M_CAS_COUNT.RD + UNC_M_CAS_COUNT.WR) / 1e=
9 / tma_info_system_time",
         "MetricGroup": "HPC;MemOffcore;MemoryBW;SoC;tma_issueBW",
         "MetricName": "tma_info_system_dram_bw_use",
-        "PublicDescription": "Average external Memory Bandwidth Use for re=
ads and writes [GB / sec]. Related metrics: tma_mem_bandwidth, tma_uc_bound=
"
+        "PublicDescription": "Average external Memory Bandwidth Use for re=
ads and writes [GB / sec]. Related metrics: tma_mem_bandwidth"
     },
     {
         "BriefDescription": "Giga Floating Point Operations Per Second",
@@ -382,6 +382,12 @@
         "MetricGroup": "Power",
         "MetricName": "tma_info_system_turbo_utilization"
     },
+    {
+        "BriefDescription": "Measured Average Uncore Frequency for the SoC=
 [GHz] - CBB frequency",
+        "MetricExpr": "tma_info_system_socket_clks / 1e9 / tma_info_system=
_time",
+        "MetricGroup": "SoC",
+        "MetricName": "tma_info_system_uncore_frequency"
+    },
     {
         "BriefDescription": "Per-Logical Processor actual clocks when the =
Logical Processor is active.",
         "MetricExpr": "CPU_CLK_UNHALTED.THREAD",
@@ -436,7 +442,7 @@
         "MetricGroup": "CacheHits;MemoryBound;TmaL3mem;TopdownL3;tma_L3_gr=
oup;tma_memory_bound_group",
         "MetricName": "tma_l3_bound",
         "MetricThreshold": "tma_l3_bound > 0.05 & (tma_memory_bound > 0.2 =
& tma_backend_bound > 0.2)",
-        "PublicDescription": "This metric estimates how often the CPU was =
stalled due to loads accesses to L3 cache or contended with a sibling Core.=
  Avoiding cache misses (i.e. L2 misses/L3 hits) can improve the latency an=
d increase performance. Sample with: MEM_LOAD_RETIRED.L3_HIT_PS",
+        "PublicDescription": "This metric estimates how often the CPU was =
stalled due to loads accesses to L3 cache or contended with a sibling Core.=
  Avoiding cache misses (i.e. L2 misses/L3 hits) can improve the latency an=
d increase performance. Sample with: MEM_LOAD_UOPS_RETIRED.LLC_HIT_PS",
         "ScaleUnit": "100%"
     },
     {
@@ -445,7 +451,7 @@
         "MetricGroup": "MemoryBound;Offcore;TmaL3mem;TopdownL3;tma_L3_grou=
p;tma_memory_bound_group",
         "MetricName": "tma_l3_miss_bound",
         "MetricThreshold": "tma_l3_miss_bound > 0.1 & (tma_memory_bound > =
0.2 & tma_backend_bound > 0.2)",
-        "PublicDescription": "This metric estimates how often the CPU was =
stalled on accesses to external memory (DRAM) by loads. Better caching can =
improve the latency and increase performance. Sample with: MEM_LOAD_RETIRED=
.L3_MISS",
+        "PublicDescription": "This metric estimates how often the CPU was =
stalled on accesses to external memory (DRAM) by loads. Better caching can =
improve the latency and increase performance. Sample with: MEM_LOAD_UOPS_RE=
TIRED.LLC_MISS_PS",
         "ScaleUnit": "100%"
     },
     {
@@ -475,7 +481,7 @@
         "MetricName": "tma_machine_clears",
         "MetricThreshold": "tma_machine_clears > 0.1 & tma_bad_speculation=
 > 0.15",
         "MetricgroupNoGroup": "TopdownL2",
-        "PublicDescription": "This metric represents fraction of slots the=
 CPU has wasted due to Machine Clears.  These slots are either wasted by uo=
ps fetched prior to the clear; or stalls the out-of-order portion of the ma=
chine needs to recover its state after the clear. For example; this can hap=
pen due to memory ordering Nukes (e.g. Memory Disambiguation) or Self-Modif=
ying-Code (SMC) nukes. Sample with: MACHINE_CLEARS.COUNT. Related metrics: =
tma_clears_resteers, tma_l1_bound, tma_microcode_sequencer, tma_ms_switches=
, tma_remote_cache",
+        "PublicDescription": "This metric represents fraction of slots the=
 CPU has wasted due to Machine Clears.  These slots are either wasted by uo=
ps fetched prior to the clear; or stalls the out-of-order portion of the ma=
chine needs to recover its state after the clear. For example; this can hap=
pen due to memory ordering Nukes (e.g. Memory Disambiguation) or Self-Modif=
ying-Code (SMC) nukes. Sample with: MACHINE_CLEARS.COUNT. Related metrics: =
tma_microcode_sequencer, tma_ms_switches",
         "ScaleUnit": "100%"
     },
     {
@@ -484,7 +490,7 @@
         "MetricGroup": "BvMB;MemoryBW;Offcore;TopdownL4;tma_L4_group;tma_i=
ssueBW;tma_l3_miss_bound_group",
         "MetricName": "tma_mem_bandwidth",
         "MetricThreshold": "tma_mem_bandwidth > 0.2 & (tma_l3_miss_bound >=
 0.1 & (tma_memory_bound > 0.2 & tma_backend_bound > 0.2))",
-        "PublicDescription": "This metric estimates fraction of cycles whe=
re the core's performance was likely hurt due to approaching bandwidth limi=
ts of external memory - DRAM ([SPR-HBM] and/or HBM).  The underlying heuris=
tic assumes that a similar off-core traffic is generated by all IA cores. T=
his metric does not aggregate non-data-read requests by this logical proces=
sor; requests from other IA Logical Processors/Physical Cores/sockets; or o=
ther non-IA devices like GPU; hence the maximum external memory bandwidth l=
imits may or may not be approached when this metric is flagged (see Uncore =
counters for that). Related metrics: tma_info_system_dram_bw_use, tma_uc_bo=
und",
+        "PublicDescription": "This metric estimates fraction of cycles whe=
re the core's performance was likely hurt due to approaching bandwidth limi=
ts of external memory - DRAM ([SPR-HBM] and/or HBM).  The underlying heuris=
tic assumes that a similar off-core traffic is generated by all IA cores. T=
his metric does not aggregate non-data-read requests by this logical proces=
sor; requests from other IA Logical Processors/Physical Cores/sockets; or o=
ther non-IA devices like GPU; hence the maximum external memory bandwidth l=
imits may or may not be approached when this metric is flagged (see Uncore =
counters for that). Related metrics: tma_info_system_dram_bw_use",
         "ScaleUnit": "100%"
     },
     {
@@ -493,7 +499,7 @@
         "MetricGroup": "BvML;MemoryLat;Offcore;TopdownL4;tma_L4_group;tma_=
issueLat;tma_l3_miss_bound_group",
         "MetricName": "tma_mem_latency",
         "MetricThreshold": "tma_mem_latency > 0.1 & (tma_l3_miss_bound > 0=
.1 & (tma_memory_bound > 0.2 & tma_backend_bound > 0.2))",
-        "PublicDescription": "This metric estimates fraction of cycles whe=
re the performance was likely hurt due to latency from external memory - DR=
AM ([SPR-HBM] and/or HBM).  This metric does not aggregate requests from ot=
her Logical Processors/Physical Cores/sockets (see Uncore counters for that=
). Related metrics: ",
+        "PublicDescription": "This metric estimates fraction of cycles whe=
re the performance was likely hurt due to latency from external memory - DR=
AM ([SPR-HBM] and/or HBM).  This metric does not aggregate requests from ot=
her Logical Processors/Physical Cores/sockets (see Uncore counters for that=
).",
         "ScaleUnit": "100%"
     },
     {
@@ -513,7 +519,7 @@
         "MetricGroup": "MicroSeq;TopdownL3;tma_L3_group;tma_heavy_operatio=
ns_group;tma_issueMC;tma_issueMS",
         "MetricName": "tma_microcode_sequencer",
         "MetricThreshold": "tma_microcode_sequencer > 0.05 & tma_heavy_ope=
rations > 0.1",
-        "PublicDescription": "This metric represents fraction of slots the=
 CPU was retiring uops fetched by the Microcode Sequencer (MS) unit.  The M=
S is used for CISC instructions not supported by the default decoders (like=
 repeat move strings; or CPUID); or by microcode assists used to address so=
me operation modes (like in Floating Point assists). These cases can often =
be avoided. Sample with: IDQ.MS_UOPS. Related metrics: tma_clears_resteers,=
 tma_l1_bound, tma_machine_clears, tma_ms_switches",
+        "PublicDescription": "This metric represents fraction of slots the=
 CPU was retiring uops fetched by the Microcode Sequencer (MS) unit.  The M=
S is used for CISC instructions not supported by the default decoders (like=
 repeat move strings; or CPUID); or by microcode assists used to address so=
me operation modes (like in Floating Point assists). These cases can often =
be avoided. Sample with: IDQ.MS_UOPS. Related metrics: tma_machine_clears, =
tma_ms_switches",
         "ScaleUnit": "100%"
     },
     {
@@ -522,7 +528,7 @@
         "MetricGroup": "FetchLat;MicroSeq;TopdownL3;tma_L3_group;tma_fetch=
_latency_group;tma_issueMC;tma_issueMS;tma_issueMV;tma_issueSO",
         "MetricName": "tma_ms_switches",
         "MetricThreshold": "tma_ms_switches > 0.05 & (tma_fetch_latency > =
0.1 & tma_frontend_bound > 0.15)",
-        "PublicDescription": "This metric estimates the fraction of cycles=
 when the CPU was stalled due to switches of uop delivery to the Microcode =
Sequencer (MS). Commonly used instructions are optimized for delivery by th=
e DSB (decoded i-cache) or MITE (legacy instruction decode) pipelines. Cert=
ain operations cannot be handled natively by the execution pipeline; and mu=
st be performed by microcode (small programs injected into the execution st=
ream). Switching to the MS too often can negatively impact performance. The=
 MS is designated to deliver long uop flows required by CISC instructions l=
ike CPUID; or uncommon conditions like Floating Point Assists when dealing =
with Denormals. Sample with: IDQ.MS_SWITCHES. Related metrics: tma_clears_r=
esteers, tma_info_inst_mix_vectormixpki, tma_l1_bound, tma_machine_clears, =
tma_microcode_sequencer, tma_mixing_vectors, tma_serializing_operation",
+        "PublicDescription": "This metric estimates the fraction of cycles=
 when the CPU was stalled due to switches of uop delivery to the Microcode =
Sequencer (MS). Commonly used instructions are optimized for delivery by th=
e DSB (decoded i-cache) or MITE (legacy instruction decode) pipelines. Cert=
ain operations cannot be handled natively by the execution pipeline; and mu=
st be performed by microcode (small programs injected into the execution st=
ream). Switching to the MS too often can negatively impact performance. The=
 MS is designated to deliver long uop flows required by CISC instructions l=
ike CPUID; or uncommon conditions like Floating Point Assists when dealing =
with Denormals. Sample with: IDQ.MS_SWITCHES. Related metrics: tma_machine_=
clears, tma_microcode_sequencer",
         "ScaleUnit": "100%"
     },
     {
diff --git a/tools/perf/pmu-events/arch/x86/jaketown/metricgroups.json b/to=
ols/perf/pmu-events/arch/x86/jaketown/metricgroups.json
index e527c8c5c443..ae7f16ba1431 100644
--- a/tools/perf/pmu-events/arch/x86/jaketown/metricgroups.json
+++ b/tools/perf/pmu-events/arch/x86/jaketown/metricgroups.json
@@ -1,6 +1,5 @@
 {
     "Backend": "Grouping from Top-down Microarchitecture Analysis Metrics =
spreadsheet",
-    "Bad": "Grouping from Top-down Microarchitecture Analysis Metrics spre=
adsheet",
     "BadSpec": "Grouping from Top-down Microarchitecture Analysis Metrics =
spreadsheet",
     "BigFootprint": "Grouping from Top-down Microarchitecture Analysis Met=
rics spreadsheet",
     "BrMispredicts": "Grouping from Top-down Microarchitecture Analysis Me=
trics spreadsheet",
@@ -17,7 +16,6 @@
     "BvOB": "Grouping from Top-down Microarchitecture Analysis Metrics spr=
eadsheet",
     "BvUW": "Grouping from Top-down Microarchitecture Analysis Metrics spr=
eadsheet",
     "CacheHits": "Grouping from Top-down Microarchitecture Analysis Metric=
s spreadsheet",
-    "CacheMisses": "Grouping from Top-down Microarchitecture Analysis Metr=
ics spreadsheet",
     "Compute": "Grouping from Top-down Microarchitecture Analysis Metrics =
spreadsheet",
     "Cor": "Grouping from Top-down Microarchitecture Analysis Metrics spre=
adsheet",
     "DSB": "Grouping from Top-down Microarchitecture Analysis Metrics spre=
adsheet",
@@ -26,17 +24,9 @@
     "FetchBW": "Grouping from Top-down Microarchitecture Analysis Metrics =
spreadsheet",
     "FetchLat": "Grouping from Top-down Microarchitecture Analysis Metrics=
 spreadsheet",
     "Flops": "Grouping from Top-down Microarchitecture Analysis Metrics sp=
readsheet",
-    "FpScalar": "Grouping from Top-down Microarchitecture Analysis Metrics=
 spreadsheet",
-    "FpVector": "Grouping from Top-down Microarchitecture Analysis Metrics=
 spreadsheet",
     "Frontend": "Grouping from Top-down Microarchitecture Analysis Metrics=
 spreadsheet",
     "HPC": "Grouping from Top-down Microarchitecture Analysis Metrics spre=
adsheet",
-    "IcMiss": "Grouping from Top-down Microarchitecture Analysis Metrics s=
preadsheet",
-    "InsType": "Grouping from Top-down Microarchitecture Analysis Metrics =
spreadsheet",
-    "L2Evicts": "Grouping from Top-down Microarchitecture Analysis Metrics=
 spreadsheet",
-    "LSD": "Grouping from Top-down Microarchitecture Analysis Metrics spre=
adsheet",
-    "LockCont": "Grouping from Top-down Microarchitecture Analysis Metrics=
 spreadsheet",
     "MachineClears": "Grouping from Top-down Microarchitecture Analysis Me=
trics spreadsheet",
-    "Machine_Clears": "Grouping from Top-down Microarchitecture Analysis M=
etrics spreadsheet",
     "Mem": "Grouping from Top-down Microarchitecture Analysis Metrics spre=
adsheet",
     "MemOffcore": "Grouping from Top-down Microarchitecture Analysis Metri=
cs spreadsheet",
     "MemoryBW": "Grouping from Top-down Microarchitecture Analysis Metrics=
 spreadsheet",
@@ -50,12 +40,9 @@
     "Pipeline": "Grouping from Top-down Microarchitecture Analysis Metrics=
 spreadsheet",
     "PortsUtil": "Grouping from Top-down Microarchitecture Analysis Metric=
s spreadsheet",
     "Power": "Grouping from Top-down Microarchitecture Analysis Metrics sp=
readsheet",
-    "Prefetches": "Grouping from Top-down Microarchitecture Analysis Metri=
cs spreadsheet",
     "Ret": "Grouping from Top-down Microarchitecture Analysis Metrics spre=
adsheet",
     "Retire": "Grouping from Top-down Microarchitecture Analysis Metrics s=
preadsheet",
     "SMT": "Grouping from Top-down Microarchitecture Analysis Metrics spre=
adsheet",
-    "Server": "Grouping from Top-down Microarchitecture Analysis Metrics s=
preadsheet",
-    "Snoop": "Grouping from Top-down Microarchitecture Analysis Metrics sp=
readsheet",
     "SoC": "Grouping from Top-down Microarchitecture Analysis Metrics spre=
adsheet",
     "Summary": "Grouping from Top-down Microarchitecture Analysis Metrics =
spreadsheet",
     "TmaL1": "Grouping from Top-down Microarchitecture Analysis Metrics sp=
readsheet",
@@ -66,55 +53,33 @@
     "TopdownL3": "Metrics for top-down breakdown at level 3",
     "TopdownL4": "Metrics for top-down breakdown at level 4",
     "TopdownL5": "Metrics for top-down breakdown at level 5",
-    "TopdownL6": "Metrics for top-down breakdown at level 6",
     "tma_L1_group": "Metrics for top-down breakdown at level 1",
     "tma_L2_group": "Metrics for top-down breakdown at level 2",
     "tma_L3_group": "Metrics for top-down breakdown at level 3",
     "tma_L4_group": "Metrics for top-down breakdown at level 4",
     "tma_L5_group": "Metrics for top-down breakdown at level 5",
-    "tma_L6_group": "Metrics for top-down breakdown at level 6",
-    "tma_alu_op_utilization_group": "Metrics contributing to tma_alu_op_ut=
ilization category",
     "tma_backend_bound_group": "Metrics contributing to tma_backend_bound =
category",
     "tma_bad_speculation_group": "Metrics contributing to tma_bad_speculat=
ion category",
-    "tma_branch_resteers_group": "Metrics contributing to tma_branch_reste=
ers category",
     "tma_core_bound_group": "Metrics contributing to tma_core_bound catego=
ry",
-    "tma_divider_group": "Metrics contributing to tma_divider category",
-    "tma_dtlb_load_group": "Metrics contributing to tma_dtlb_load category=
",
-    "tma_dtlb_store_group": "Metrics contributing to tma_dtlb_store catego=
ry",
-    "tma_fetch_bandwidth_group": "Metrics contributing to tma_fetch_bandwi=
dth category",
     "tma_fetch_latency_group": "Metrics contributing to tma_fetch_latency =
category",
     "tma_fp_arith_group": "Metrics contributing to tma_fp_arith category",
     "tma_fp_vector_group": "Metrics contributing to tma_fp_vector category=
",
     "tma_frontend_bound_group": "Metrics contributing to tma_frontend_boun=
d category",
     "tma_heavy_operations_group": "Metrics contributing to tma_heavy_opera=
tions category",
-    "tma_icache_misses_group": "Metrics contributing to tma_icache_misses =
category",
     "tma_issue2P": "Metrics related by the issue $issue2P",
     "tma_issueBM": "Metrics related by the issue $issueBM",
     "tma_issueBW": "Metrics related by the issue $issueBW",
     "tma_issueFB": "Metrics related by the issue $issueFB",
-    "tma_issueL1": "Metrics related by the issue $issueL1",
     "tma_issueLat": "Metrics related by the issue $issueLat",
     "tma_issueMC": "Metrics related by the issue $issueMC",
     "tma_issueMS": "Metrics related by the issue $issueMS",
     "tma_issueMV": "Metrics related by the issue $issueMV",
-    "tma_issueRFO": "Metrics related by the issue $issueRFO",
-    "tma_issueSL": "Metrics related by the issue $issueSL",
     "tma_issueSO": "Metrics related by the issue $issueSO",
-    "tma_issueSmSt": "Metrics related by the issue $issueSmSt",
     "tma_issueSyncxn": "Metrics related by the issue $issueSyncxn",
     "tma_issueTLB": "Metrics related by the issue $issueTLB",
-    "tma_itlb_misses_group": "Metrics contributing to tma_itlb_misses cate=
gory",
     "tma_l1_bound_group": "Metrics contributing to tma_l1_bound category",
     "tma_l3_miss_bound_group": "Metrics contributing to tma_l3_miss_bound =
category",
     "tma_light_operations_group": "Metrics contributing to tma_light_opera=
tions category",
-    "tma_machine_clears_group": "Metrics contributing to tma_machine_clear=
s category",
-    "tma_mem_latency_group": "Metrics contributing to tma_mem_latency cate=
gory",
     "tma_memory_bound_group": "Metrics contributing to tma_memory_bound ca=
tegory",
-    "tma_microcode_sequencer_group": "Metrics contributing to tma_microcod=
e_sequencer category",
-    "tma_ports_utilization_group": "Metrics contributing to tma_ports_util=
ization category",
-    "tma_ports_utilized_0_group": "Metrics contributing to tma_ports_utili=
zed_0 category",
-    "tma_retiring_group": "Metrics contributing to tma_retiring category",
-    "tma_serializing_operation_group": "Metrics contributing to tma_serial=
izing_operation category",
-    "tma_store_bound_group": "Metrics contributing to tma_store_bound cate=
gory",
-    "tma_store_op_utilization_group": "Metrics contributing to tma_store_o=
p_utilization category"
+    "tma_retiring_group": "Metrics contributing to tma_retiring category"
 }
diff --git a/tools/perf/pmu-events/arch/x86/jaketown/uncore-interconnect.js=
on b/tools/perf/pmu-events/arch/x86/jaketown/uncore-interconnect.json
index 36b1946f06f2..83c40f92148b 100644
--- a/tools/perf/pmu-events/arch/x86/jaketown/uncore-interconnect.json
+++ b/tools/perf/pmu-events/arch/x86/jaketown/uncore-interconnect.json
@@ -345,6 +345,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x38",
         "EventName": "UNC_Q_CTO_COUNT",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of CTO (cluster trigger ou=
ts) events that were asserted across the two slots.  If both slots trigger =
in a given cycle, the event will increment by 2.  You can use edge detect t=
o count the number of cases when both events triggered.",
         "Unit": "QPI"
@@ -450,6 +451,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1e",
         "EventName": "UNC_Q_RxL_CREDITS_CONSUMED_VN0.DRS",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of times that an RxQ VN0 c=
redit was consumed (i.e. message uses a VN0 credit for the Rx Buffer).  Thi=
s includes packets that went through the RxQ and those that were bypasssed.=
",
         "UMask": "0x1",
@@ -460,6 +462,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1e",
         "EventName": "UNC_Q_RxL_CREDITS_CONSUMED_VN0.HOM",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of times that an RxQ VN0 c=
redit was consumed (i.e. message uses a VN0 credit for the Rx Buffer).  Thi=
s includes packets that went through the RxQ and those that were bypasssed.=
",
         "UMask": "0x8",
@@ -470,6 +473,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1e",
         "EventName": "UNC_Q_RxL_CREDITS_CONSUMED_VN0.NCB",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of times that an RxQ VN0 c=
redit was consumed (i.e. message uses a VN0 credit for the Rx Buffer).  Thi=
s includes packets that went through the RxQ and those that were bypasssed.=
",
         "UMask": "0x2",
@@ -480,6 +484,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1e",
         "EventName": "UNC_Q_RxL_CREDITS_CONSUMED_VN0.NCS",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of times that an RxQ VN0 c=
redit was consumed (i.e. message uses a VN0 credit for the Rx Buffer).  Thi=
s includes packets that went through the RxQ and those that were bypasssed.=
",
         "UMask": "0x4",
@@ -490,6 +495,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1e",
         "EventName": "UNC_Q_RxL_CREDITS_CONSUMED_VN0.NDR",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of times that an RxQ VN0 c=
redit was consumed (i.e. message uses a VN0 credit for the Rx Buffer).  Thi=
s includes packets that went through the RxQ and those that were bypasssed.=
",
         "UMask": "0x20",
@@ -500,6 +506,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1e",
         "EventName": "UNC_Q_RxL_CREDITS_CONSUMED_VN0.SNP",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of times that an RxQ VN0 c=
redit was consumed (i.e. message uses a VN0 credit for the Rx Buffer).  Thi=
s includes packets that went through the RxQ and those that were bypasssed.=
",
         "UMask": "0x10",
@@ -510,6 +517,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1d",
         "EventName": "UNC_Q_RxL_CREDITS_CONSUMED_VNA",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of times that an RxQ VNA c=
redit was consumed (i.e. message uses a VNA credit for the Rx Buffer).  Thi=
s includes packets that went through the RxQ and those that were bypasssed.=
",
         "Unit": "QPI"
@@ -558,6 +566,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x2",
         "EventName": "UNC_Q_RxL_FLITS_G1.DRS",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for SNP, HOM, and DRS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0x18",
@@ -568,6 +577,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x2",
         "EventName": "UNC_Q_RxL_FLITS_G1.DRS_DATA",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for SNP, HOM, and DRS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0x8",
@@ -578,6 +588,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x2",
         "EventName": "UNC_Q_RxL_FLITS_G1.DRS_NONDATA",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for SNP, HOM, and DRS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0x10",
@@ -588,6 +599,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x2",
         "EventName": "UNC_Q_RxL_FLITS_G1.HOM",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for SNP, HOM, and DRS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0x6",
@@ -598,6 +610,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x2",
         "EventName": "UNC_Q_RxL_FLITS_G1.HOM_NONREQ",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for SNP, HOM, and DRS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0x4",
@@ -608,6 +621,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x2",
         "EventName": "UNC_Q_RxL_FLITS_G1.HOM_REQ",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for SNP, HOM, and DRS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0x2",
@@ -618,6 +632,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x2",
         "EventName": "UNC_Q_RxL_FLITS_G1.SNP",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for SNP, HOM, and DRS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0x1",
@@ -628,6 +643,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x3",
         "EventName": "UNC_Q_RxL_FLITS_G2.NCB",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for NDR, NCB, and NCS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0xc",
@@ -638,6 +654,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x3",
         "EventName": "UNC_Q_RxL_FLITS_G2.NCB_DATA",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for NDR, NCB, and NCS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0x4",
@@ -648,6 +665,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x3",
         "EventName": "UNC_Q_RxL_FLITS_G2.NCB_NONDATA",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for NDR, NCB, and NCS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0x8",
@@ -658,6 +676,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x3",
         "EventName": "UNC_Q_RxL_FLITS_G2.NCS",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for NDR, NCB, and NCS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0x10",
@@ -668,6 +687,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x3",
         "EventName": "UNC_Q_RxL_FLITS_G2.NDR_AD",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for NDR, NCB, and NCS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0x1",
@@ -678,6 +698,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x3",
         "EventName": "UNC_Q_RxL_FLITS_G2.NDR_AK",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits received from the=
 QPI Link.  This is one of three 'groups' that allow us to track flits.  It=
 includes filters for NDR, NCB, and NCS message classes.  Each 'flit' is ma=
de up of 80 bits of information (in addition to some ECC data).  In full-wi=
dth (L0) mode, flits are made up of four 'fits', each of which contains 20 =
bits of data (along with some additional ECC data).   In half-width (L0p) m=
ode, the fits are only 10 bits, and therefore it takes twice as many fits t=
o transmit a flit.  When one talks about QPI 'speed' (for example, 8.0 GT/s=
), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system will=
 transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calculate t=
he bandwidth of the link by taking: flits*80b/time.  Note that this is not =
the same as 'data' bandwidth.  For example, when we are transferring a 64B =
cacheline across QPI, we will break it into 9 flits -- 1 with header inform=
ation and 8 with 64 bits of actual 'data' and an additional 16 bits of othe=
r information.  To calculate 'data' bandwidth, one should therefore do: dat=
a flits * 8B / time.",
         "UMask": "0x2",
@@ -697,6 +718,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x9",
         "EventName": "UNC_Q_RxL_INSERTS_DRS",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Number of allocations into the QPI Rx Flit B=
uffer.  Generally, when data is transmitted across QPI, it will bypass the =
RxQ and pass directly to the ring interface.  If things back up getting tra=
nsmitted onto the ring, however, it may need to allocate into this buffer, =
thus increasing the latency.  This event can be used in conjunction with th=
e Flit Buffer Occupancy event in order to calculate the average flit buffer=
 lifetime.  This monitors only DRS flits.",
         "Unit": "QPI"
@@ -706,6 +728,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0xc",
         "EventName": "UNC_Q_RxL_INSERTS_HOM",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Number of allocations into the QPI Rx Flit B=
uffer.  Generally, when data is transmitted across QPI, it will bypass the =
RxQ and pass directly to the ring interface.  If things back up getting tra=
nsmitted onto the ring, however, it may need to allocate into this buffer, =
thus increasing the latency.  This event can be used in conjunction with th=
e Flit Buffer Occupancy event in order to calculate the average flit buffer=
 lifetime.  This monitors only HOM flits.",
         "Unit": "QPI"
@@ -715,6 +738,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0xa",
         "EventName": "UNC_Q_RxL_INSERTS_NCB",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Number of allocations into the QPI Rx Flit B=
uffer.  Generally, when data is transmitted across QPI, it will bypass the =
RxQ and pass directly to the ring interface.  If things back up getting tra=
nsmitted onto the ring, however, it may need to allocate into this buffer, =
thus increasing the latency.  This event can be used in conjunction with th=
e Flit Buffer Occupancy event in order to calculate the average flit buffer=
 lifetime.  This monitors only NCB flits.",
         "Unit": "QPI"
@@ -724,6 +748,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0xb",
         "EventName": "UNC_Q_RxL_INSERTS_NCS",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Number of allocations into the QPI Rx Flit B=
uffer.  Generally, when data is transmitted across QPI, it will bypass the =
RxQ and pass directly to the ring interface.  If things back up getting tra=
nsmitted onto the ring, however, it may need to allocate into this buffer, =
thus increasing the latency.  This event can be used in conjunction with th=
e Flit Buffer Occupancy event in order to calculate the average flit buffer=
 lifetime.  This monitors only NCS flits.",
         "Unit": "QPI"
@@ -733,6 +758,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0xe",
         "EventName": "UNC_Q_RxL_INSERTS_NDR",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Number of allocations into the QPI Rx Flit B=
uffer.  Generally, when data is transmitted across QPI, it will bypass the =
RxQ and pass directly to the ring interface.  If things back up getting tra=
nsmitted onto the ring, however, it may need to allocate into this buffer, =
thus increasing the latency.  This event can be used in conjunction with th=
e Flit Buffer Occupancy event in order to calculate the average flit buffer=
 lifetime.  This monitors only NDR flits.",
         "Unit": "QPI"
@@ -742,6 +768,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0xd",
         "EventName": "UNC_Q_RxL_INSERTS_SNP",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Number of allocations into the QPI Rx Flit B=
uffer.  Generally, when data is transmitted across QPI, it will bypass the =
RxQ and pass directly to the ring interface.  If things back up getting tra=
nsmitted onto the ring, however, it may need to allocate into this buffer, =
thus increasing the latency.  This event can be used in conjunction with th=
e Flit Buffer Occupancy event in order to calculate the average flit buffer=
 lifetime.  This monitors only SNP flits.",
         "Unit": "QPI"
@@ -760,6 +787,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x15",
         "EventName": "UNC_Q_RxL_OCCUPANCY_DRS",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Accumulates the number of elements in the QP=
I RxQ in each cycle.  Generally, when data is transmitted across QPI, it wi=
ll bypass the RxQ and pass directly to the ring interface.  If things back =
up getting transmitted onto the ring, however, it may need to allocate into=
 this buffer, thus increasing the latency.  This event can be used in conju=
nction with the Flit Buffer Not Empty event to calculate average occupancy,=
 or with the Flit Buffer Allocations event to track average lifetime.  This=
 monitors DRS flits only.",
         "Unit": "QPI"
@@ -769,6 +797,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x18",
         "EventName": "UNC_Q_RxL_OCCUPANCY_HOM",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Accumulates the number of elements in the QP=
I RxQ in each cycle.  Generally, when data is transmitted across QPI, it wi=
ll bypass the RxQ and pass directly to the ring interface.  If things back =
up getting transmitted onto the ring, however, it may need to allocate into=
 this buffer, thus increasing the latency.  This event can be used in conju=
nction with the Flit Buffer Not Empty event to calculate average occupancy,=
 or with the Flit Buffer Allocations event to track average lifetime.  This=
 monitors HOM flits only.",
         "Unit": "QPI"
@@ -778,6 +807,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x16",
         "EventName": "UNC_Q_RxL_OCCUPANCY_NCB",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Accumulates the number of elements in the QP=
I RxQ in each cycle.  Generally, when data is transmitted across QPI, it wi=
ll bypass the RxQ and pass directly to the ring interface.  If things back =
up getting transmitted onto the ring, however, it may need to allocate into=
 this buffer, thus increasing the latency.  This event can be used in conju=
nction with the Flit Buffer Not Empty event to calculate average occupancy,=
 or with the Flit Buffer Allocations event to track average lifetime.  This=
 monitors NCB flits only.",
         "Unit": "QPI"
@@ -787,6 +817,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x17",
         "EventName": "UNC_Q_RxL_OCCUPANCY_NCS",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Accumulates the number of elements in the QP=
I RxQ in each cycle.  Generally, when data is transmitted across QPI, it wi=
ll bypass the RxQ and pass directly to the ring interface.  If things back =
up getting transmitted onto the ring, however, it may need to allocate into=
 this buffer, thus increasing the latency.  This event can be used in conju=
nction with the Flit Buffer Not Empty event to calculate average occupancy,=
 or with the Flit Buffer Allocations event to track average lifetime.  This=
 monitors NCS flits only.",
         "Unit": "QPI"
@@ -796,6 +827,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1a",
         "EventName": "UNC_Q_RxL_OCCUPANCY_NDR",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Accumulates the number of elements in the QP=
I RxQ in each cycle.  Generally, when data is transmitted across QPI, it wi=
ll bypass the RxQ and pass directly to the ring interface.  If things back =
up getting transmitted onto the ring, however, it may need to allocate into=
 this buffer, thus increasing the latency.  This event can be used in conju=
nction with the Flit Buffer Not Empty event to calculate average occupancy,=
 or with the Flit Buffer Allocations event to track average lifetime.  This=
 monitors NDR flits only.",
         "Unit": "QPI"
@@ -805,6 +837,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x19",
         "EventName": "UNC_Q_RxL_OCCUPANCY_SNP",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Accumulates the number of elements in the QP=
I RxQ in each cycle.  Generally, when data is transmitted across QPI, it wi=
ll bypass the RxQ and pass directly to the ring interface.  If things back =
up getting transmitted onto the ring, however, it may need to allocate into=
 this buffer, thus increasing the latency.  This event can be used in conju=
nction with the Flit Buffer Not Empty event to calculate average occupancy,=
 or with the Flit Buffer Allocations event to track average lifetime.  This=
 monitors SNP flits only.",
         "Unit": "QPI"
@@ -976,6 +1009,7 @@
         "BriefDescription": "Flits Transferred - Group 1; DRS Flits (both =
Header and Data)",
         "Counter": "0,1,2,3",
         "EventName": "UNC_Q_TxL_FLITS_G1.DRS",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for SNP, HOM, and DRS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0x18",
@@ -985,6 +1019,7 @@
         "BriefDescription": "Flits Transferred - Group 1; DRS Data Flits",
         "Counter": "0,1,2,3",
         "EventName": "UNC_Q_TxL_FLITS_G1.DRS_DATA",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for SNP, HOM, and DRS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0x8",
@@ -994,6 +1029,7 @@
         "BriefDescription": "Flits Transferred - Group 1; DRS Header Flits=
",
         "Counter": "0,1,2,3",
         "EventName": "UNC_Q_TxL_FLITS_G1.DRS_NONDATA",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for SNP, HOM, and DRS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0x10",
@@ -1003,6 +1039,7 @@
         "BriefDescription": "Flits Transferred - Group 1; HOM Flits",
         "Counter": "0,1,2,3",
         "EventName": "UNC_Q_TxL_FLITS_G1.HOM",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for SNP, HOM, and DRS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0x6",
@@ -1012,6 +1049,7 @@
         "BriefDescription": "Flits Transferred - Group 1; HOM Non-Request =
Flits",
         "Counter": "0,1,2,3",
         "EventName": "UNC_Q_TxL_FLITS_G1.HOM_NONREQ",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for SNP, HOM, and DRS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0x4",
@@ -1021,6 +1059,7 @@
         "BriefDescription": "Flits Transferred - Group 1; HOM Request Flit=
s",
         "Counter": "0,1,2,3",
         "EventName": "UNC_Q_TxL_FLITS_G1.HOM_REQ",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for SNP, HOM, and DRS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0x2",
@@ -1030,6 +1069,7 @@
         "BriefDescription": "Flits Transferred - Group 1; SNP Flits",
         "Counter": "0,1,2,3",
         "EventName": "UNC_Q_TxL_FLITS_G1.SNP",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for SNP, HOM, and DRS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0x1",
@@ -1040,6 +1080,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1",
         "EventName": "UNC_Q_TxL_FLITS_G2.NCB",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for NDR, NCB, and NCS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0xc",
@@ -1050,6 +1091,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1",
         "EventName": "UNC_Q_TxL_FLITS_G2.NCB_DATA",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for NDR, NCB, and NCS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0x4",
@@ -1060,6 +1102,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1",
         "EventName": "UNC_Q_TxL_FLITS_G2.NCB_NONDATA",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for NDR, NCB, and NCS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0x8",
@@ -1070,6 +1113,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1",
         "EventName": "UNC_Q_TxL_FLITS_G2.NCS",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for NDR, NCB, and NCS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0x10",
@@ -1080,6 +1124,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1",
         "EventName": "UNC_Q_TxL_FLITS_G2.NDR_AD",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for NDR, NCB, and NCS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0x1",
@@ -1090,6 +1135,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1",
         "EventName": "UNC_Q_TxL_FLITS_G2.NDR_AK",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Counts the number of flits transmitted acros=
s the QPI Link.  This is one of three 'groups' that allow us to track flits=
.  It includes filters for NDR, NCB, and NCS message classes.  Each 'flit' =
is made up of 80 bits of information (in addition to some ECC data).  In fu=
ll-width (L0) mode, flits are made up of four 'fits', each of which contain=
s 20 bits of data (along with some additional ECC data).   In half-width (L=
0p) mode, the fits are only 10 bits, and therefore it takes twice as many f=
its to transmit a flit.  When one talks about QPI 'speed' (for example, 8.0=
 GT/s), the 'transfers' here refer to 'fits'.  Therefore, in L0, the system=
 will transfer 1 'flit' at the rate of 1/4th the QPI speed.  One can calcul=
ate the bandwidth of the link by taking: flits*80b/time.  Note that this is=
 not the same as 'data' bandwidth.  For example, when we are transferring a=
 64B cacheline across QPI, we will break it into 9 flits -- 1 with header i=
nformation and 8 with 64 bits of actual 'data' and an additional 16 bits of=
 other information.  To calculate 'data' bandwidth, one should therefore do=
: data flits * 8B / time.",
         "UMask": "0x2",
@@ -1118,6 +1164,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1c",
         "EventName": "UNC_Q_VNA_CREDIT_RETURNS",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Number of VNA credits returned.",
         "Unit": "QPI"
@@ -1127,6 +1174,7 @@
         "Counter": "0,1,2,3",
         "EventCode": "0x1b",
         "EventName": "UNC_Q_VNA_CREDIT_RETURN_OCCUPANCY",
+        "ExtSel": "1",
         "PerPkg": "1",
         "PublicDescription": "Number of VNA credits in the Rx side that ar=
e waitng to be returned back across the link.",
         "Unit": "QPI"
--=20
2.56.1.915.g69d5ec7298-goog

