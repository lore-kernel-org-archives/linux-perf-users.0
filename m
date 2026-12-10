Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917138;
	b=5gqB2vGbQ1cr6QILd8uxShCotjYcrLbLoC68UKAKKwmHJN7UDXHTPYs+P8LGVoa3b+CO
	 a8aFjKq5sfw7TkQAwKamsLHatmmSnyPIzO2hAcmT8q2oeZe+6JnxxRgtdiKCnkxVO/YJC
	 +MZJjWq38ViCRxUc0Jfpetdh2BOQx2G1fPNPYM3dAe47t2fgQUM13q5xTNYG5WzLubUIh
	 vuL/70MRTr8D8ZrXNhTC2A+rOK9ZAo06MSJdI5SdXwHmpIdvlG7iH1nUK20AhWkw7/jvx
	 fxxs7gqM1p9GvBsNpSm54TFOHhUrXYelr6RL+UjaZktf2nXMyWfRfSgx8SBeUpAET+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=BOH96t1GBE3S5G4uIGgb6h2J25GYVKpGfLg/ENHIlOg=;
	b=1Y+YWKOwnfeTC0VZiV/UB8bGaOB9Xo6IWEkyGRE2ghe+FzFkOaISE7FooGivrk26tPF/
	 v/lHxRquYlP2jUQKbOgLmPPwa2h9miUCCDEIQpOkSiTjGnz3pQR44bGi9h1cxDbkrXxtp
	 13fH81EVyk6HS6rbMIhnYM9GdV+wz8e7YgggppMT3IsC3n5ICPwzAC5OFs2ZKf33oux4g
	 fyywI5pYu8frUPMLaF2ZKMxIDrR/W0kGYlK7I1an37kIi0ALoBrJdu1TYntz3vjernFRZ
	 8yr0vTcFioowT63qpsChpaiVI+tUOHF5KYBHrB9zUjxAkXEx+ZYlpDZOefdInz/P10A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EQGxDLSq;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F2A60A261A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F2A60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EQGxDLSq
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so20285905e9.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796917136; x=1797521936; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BOH96t1GBE3S5G4uIGgb6h2J25GYVKpGfLg/ENHIlOg=;
        b=EQGxDLSq78o3b35R2+afPiSHFUJaxZvJhoxW/wOITlKS3pmf/oY1qhaNXgduObIFed
         kNb03uaAHco7xmj1q6S/oCfqo7as235lPrLGlH/8t4PYv6wOekkcYPHsXxEJjT/wrW6n
         YB5xOpXGmsijCVBcnSlhBH2TUD3htPy2dCGQNVPuSvG7KcivPFfnVrYZCzUqgjcg4Hs+
         P1JRjVoL27uSeB4pfOUydjxiG3BaMLOFwMD6XiengD572l1kYCMfRkNKsDXUsJq8mZdx
         urwsTk9ejaN53Zk7tp8wqftsMyybrp2xWU0ymQm5AQQKHqMYeBo6Nj8MXZwy71NJ0sr0
         jjWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917136; x=1797521936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BOH96t1GBE3S5G4uIGgb6h2J25GYVKpGfLg/ENHIlOg=;
        b=IR9iCumBgZqyE5HG07reczMrT6IU1PZ4uU3OREMN5jPcslZq4NDb0yJGYWjEkC6dqP
         waMBFX0dzTnhfDe7Kefxv3u6F4WLhpn196NhJ2oOl/qSZSeQ2bJnagPvYlunXtJcf7PI
         /aaSs29KBbd89BO5ohnXJYpSx5Iz9Gssa/nz0SSqS80qP3nllobPdt55gldw42WhrIdb
         8J2qKRqy3AtQT6fzF5rcwnCsYwP/w8WxBPXnyRrftNmnhPdM98nXKQb2LmUtz+FG8BHk
         hac74XNFxYVQNmPcBK/5kjh6J3NYOIReMXKNvYFRMaLx9uYRyJKpgICSNbgUcailgDES
         fTKQ==
X-Gm-Message-State: APuU4Z9MDwzvUFLUMHjIslf0wlNXMTBs7M6VqDIuIdMYCkIFf6LNxO/r
	OfyTK9i6tX/xTM+Rn0mozJghqXxpgEToeeA/8uTH/8oClJHRrPLA8bPwwGSgApdwrHk=
X-Gm-Gg: AZFdTZeBKaxy4CxHky2oSTsBiXG3YJXSo2PU/3OKr261wZts/2gVB0HESNCusOyL4Nv
	Km4ZjMFBRkrTCvqMXHUsz6ohvXHjs9IxjSNAe5oIjrR8eeu4yMvdAyR5y+RPh+JXjoTg7AYMVMQ
	6j4+JerHPNaa0wK23NahHRNBMO2lcHVTycOc9quM2tJbc5dBbFrMhdBhtBnQyY+wrcXzCdX6gZU
	YJfT2LII8yKnPWiRu5zBeop3bFj9UlvNRyV80/ZMGezvIKFiMQOjWxfTEY2nyOfIlQ1y0GeL92z
	6P+8cCByERim701MaM3on7Z/IMIYoLHwzSxCa9mxV1DGDN3+sIeXwm1/iVtT2Ch7k7svViqS22R
	uMPJ99R84tpEqewdxBvlkyQj2pHFWo2VLn/j7V+le/K/HgY4ZhKJLHtNkWTlsbfCGsVm1UQP9ae
	o4lZqIxpErzmDs6SuZvImOdGNJsTk9z8uuuVINmNy/2mJnko2Tdlwn0qokJcXD4g7VOS9JIanzK
	OkxejhVxMLA3qnvJoA4XOmcydZGkfhcx7wSF9WcX1aH7YaL7q6b13RSIZqR3Igoa3iYdWnBw9KG
	jU4x1RVWjROa+fRkMGzy4Ndd6JSuPkZ3/Q==
X-Received: by 2002:a05:600c:3f19:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bc0ed18613mr116783895e9.12.1796917135749;
        Thu, 10 Dec 2026 07:38:55 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm14372511f8f.5.2026.12.10.07.38.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:38:55 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 15:38:36 +0000
Subject: [PATCH 07/13] perf vendor events arm64: Update N2/V2 events and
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
Message-Id: <20261210-james-perf-c1-events-v1-7-cd73d5864fa1@linaro.org>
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

Update using the latest data from the telemetry-solution repo [1] for
these changes:

  * Description clarifications
  * New metrics: barrier_percentage, fp16_percentage, fp32_percentage,
    fp64_percentage, fp_ops_per_cycle, nonsve_fp_ops_per_cycle,
    sve_fp_ops_per_cycle, sve_predicate_empty_percentage,
    sve_predicate_full_percentage, sve_predicate_partial_percentage and
    sve_predicate_percentage.

The following command was used to generate this commit:

$ telemetry-solution/tools/perf_json_generator/generate.py \
  tools/perf/ --telemetry-files \
  telemetry-solution/data/pmu/cpu/specifications/neoverse/neoverse_v2_r0p0_pmu.json:neoverse-n2-v2

[1]: https://gitlab.arm.com/telemetry-solution/telemetry-solution

Signed-off-by: James Clark <james.clark@linaro.org>
---
 .../arch/arm64/arm/neoverse-n2-v2/l1d_cache.json   |  2 +-
 .../arch/arm64/arm/neoverse-n2-v2/l2_cache.json    | 10 +--
 .../arch/arm64/arm/neoverse-n2-v2/ll_cache.json    |  4 +-
 .../arch/arm64/arm/neoverse-n2-v2/metrics.json     | 91 ++++++++++++++++++++--
 .../arch/arm64/arm/neoverse-n2-v2/stall.json       |  2 +-
 5 files changed, 93 insertions(+), 16 deletions(-)

diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/l1d_cache.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/l1d_cache.json
index 799d106d5173..bccb75172dde 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/l1d_cache.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/l1d_cache.json
@@ -1,7 +1,7 @@
 [
     {
         "ArchStdEvent": "L1D_CACHE_REFILL",
-        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed load or store operations that missed in the level 1 data cache. This event only counts one event per cache line."
+        "PublicDescription": "Counts level 1 data cache refills caused by speculatively executed load or store operations that missed in the level 1 data cache. This event only counts one event per cache line. This event does not count cache line allocations from preload instructions or from hardware cache prefetching. Since the caches are write-back only for this processor, there are no write-through cache accesses."
     },
     {
         "ArchStdEvent": "L1D_CACHE",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/l2_cache.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/l2_cache.json
index ed8291ab9737..24dfc05f762b 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/l2_cache.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/l2_cache.json
@@ -1,11 +1,11 @@
 [
     {
         "ArchStdEvent": "L2D_CACHE",
-        "PublicDescription": "Counts accesses to the level 2 cache due to data accesses. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the first level data cache or translation resolutions due to accesses. This event also counts write back of dirty data from level 1 data cache to the L2 cache."
+        "PublicDescription": "Counts accesses to the level 2 cache due to data accesses. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the first level data cache or translation resolutions due to accesses. This event also counts write back of dirty data from level 1 data cache to the L2 cache. This CPU includes instruction cache accesses in this counter as L2I equivalent event was not implemented."
     },
     {
         "ArchStdEvent": "L2D_CACHE_REFILL",
-        "PublicDescription": "Counts cache line refills into the level 2 cache. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts cache line refills into the level 2 cache. Level 2 cache is a unified cache for data and instruction accesses. Accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This CPU includes instruction cache refills in this counter as L2I equivalent event was not implemented."
     },
     {
         "ArchStdEvent": "L2D_CACHE_WB",
@@ -17,7 +17,7 @@
     },
     {
         "ArchStdEvent": "L2D_CACHE_RD",
-        "PublicDescription": "Counts level 2 data cache accesses due to memory read operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts level 2 data cache accesses due to memory read operations. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This CPU includes instruction cache accesses in this counter as L2I equivalent event was not implemented."
     },
     {
         "ArchStdEvent": "L2D_CACHE_WR",
@@ -25,11 +25,11 @@
     },
     {
         "ArchStdEvent": "L2D_CACHE_REFILL_RD",
-        "PublicDescription": "Counts refills for memory accesses due to memory read operation counted by L2D_CACHE_RD. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts refills for memory accesses due to memory read operation counted by L2D_CACHE_RD. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This CPU includes instruction cache refills in this counter as L2I equivalent event was not implemented."
     },
     {
         "ArchStdEvent": "L2D_CACHE_REFILL_WR",
-        "PublicDescription": "Counts refills for memory accesses due to memory write operation counted by L2D_CACHE_WR. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses."
+        "PublicDescription": "Counts refills for memory accesses due to memory write operation counted by L2D_CACHE_WR. Level 2 cache is a unified cache for data and instruction accesses, accesses are for misses in the level 1 data cache or translation resolutions due to accesses. This event does not count on this CPU."
     },
     {
         "ArchStdEvent": "L2D_CACHE_WB_VICTIM",
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/ll_cache.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/ll_cache.json
index fd5a2e0099b8..5dfa2679d8d6 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/ll_cache.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/ll_cache.json
@@ -1,10 +1,10 @@
 [
     {
         "ArchStdEvent": "LL_CACHE_RD",
-        "PublicDescription": "Counts read transactions that were returned from outside the core cluster. This event counts for external last level cache  when the system register CPUECTLR.EXTLLC bit is set, otherwise it counts for the L3 cache. This event counts read transactions returned from outside the core if those transactions are either hit in the system level cache or missed in the SLC and are returned from any other external sources."
+        "PublicDescription": "Counts read transactions that were returned from outside the core cluster. This event counts for external last level cache  when the system register CPUECTLR.EXTLLC bit is set. This event counts read transactions returned from outside the core if those transactions are either hit in the system level cache or missed in the SLC and are returned from any other external sources."
     },
     {
         "ArchStdEvent": "LL_CACHE_MISS_RD",
-        "PublicDescription": "Counts read transactions that were returned from outside the core cluster but missed in the system level cache. This event counts for external last level cache when the system register CPUECTLR.EXTLLC bit is set, otherwise it counts for L3 cache. This event counts read transactions returned from outside the core if those transactions are missed in the System level Cache. The data source of the transaction is indicated by a field in the CHI transaction returning to the CPU. This event does not count reads caused by cache maintenance operations."
+        "PublicDescription": "Counts read transactions that were returned from outside the core cluster but missed in the system level cache. This event counts for external last level cache when the system register CPUECTLR.EXTLLC bit is set. This event counts read transactions returned from outside the core if those transactions are missed in the System level Cache. The data source of the transaction is indicated by a field in the CHI transaction returning to the CPU. This event does not count reads caused by cache maintenance operations."
     }
 ]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/metrics.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/metrics.json
index 97d352f94323..83a1167cc360 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/metrics.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/metrics.json
@@ -14,6 +14,13 @@
         "ArchStdEvent": "bad_speculation",
         "MetricExpr": "(100 * (((1 - (OP_RETIRED / OP_SPEC)) * (1 - (((STALL_SLOT) if (strcmp_cpuid_str(0x410fd493) | strcmp_cpuid_str(0x410fd490) ^ 1) else (STALL_SLOT - CPU_CYCLES)) / (CPU_CYCLES * #slots)))) + ((BR_MIS_PRED * 4) / CPU_CYCLES)))"
     },
+    {
+        "MetricName": "barrier_percentage",
+        "MetricExpr": "(ISB_SPEC + DSB_SPEC + DMB_SPEC) / INST_SPEC * 100",
+        "BriefDescription": "This metric measures instruction and data barrier operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
     {
         "MetricName": "branch_misprediction_ratio",
         "MetricExpr": "BR_MIS_PRED_RETIRED / BR_RETIRED",
@@ -56,6 +63,34 @@
         "MetricGroup": "Miss_Ratio;DTLB_Effectiveness",
         "ScaleUnit": "100percent of TLB accesses"
     },
+    {
+        "MetricName": "fp16_percentage",
+        "MetricExpr": "FP_HP_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures half-precision floating point operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "FP_Precision_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "fp32_percentage",
+        "MetricExpr": "FP_SP_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures single-precision floating point operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "FP_Precision_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "fp64_percentage",
+        "MetricExpr": "FP_DP_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures double-precision floating point operations as a percentage of operations speculatively executed.",
+        "MetricGroup": "FP_Precision_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "fp_ops_per_cycle",
+        "MetricExpr": "(FP_SCALE_OPS_SPEC + FP_FIXED_OPS_SPEC) / CPU_CYCLES",
+        "BriefDescription": "This metric measures floating point operations per cycle in any precision performed by any instruction. Operations are counted by computation and by vector lanes, fused computations such as multiply-add count as twice per vector lane for example.",
+        "MetricGroup": "FP_Arithmetic_Intensity",
+        "ScaleUnit": "1operations per cycle"
+    },
     {
         "ArchStdEvent": "frontend_bound",
         "MetricExpr": "(100 * ((((STALL_SLOT_FRONTEND) if (strcmp_cpuid_str(0x410fd493) | strcmp_cpuid_str(0x410fd490) ^ 1) else (STALL_SLOT_FRONTEND - CPU_CYCLES)) / (CPU_CYCLES * #slots)) - (BR_MIS_PRED / CPU_CYCLES)))"
@@ -207,6 +242,13 @@
         "MetricGroup": "Operation_Mix",
         "ScaleUnit": "1percent of operations"
     },
+    {
+        "MetricName": "nonsve_fp_ops_per_cycle",
+        "MetricExpr": "FP_FIXED_OPS_SPEC / CPU_CYCLES",
+        "BriefDescription": "This metric measures floating point operations per cycle in any precision performed by an instruction that is not an SVE instruction. Operations are counted by computation and by vector lanes, fused computations such as multiply-add count as twice per vector lane for example.",
+        "MetricGroup": "FP_Arithmetic_Intensity",
+        "ScaleUnit": "1operations per cycle"
+    },
     {
         "ArchStdEvent": "retiring",
         "MetricExpr": "(100 * ((OP_RETIRED / OP_SPEC) * (1 - (((STALL_SLOT) if (strcmp_cpuid_str(0x410fd493) | strcmp_cpuid_str(0x410fd490) ^ 1) else (STALL_SLOT - CPU_CYCLES)) / (CPU_CYCLES * #slots)))))"
@@ -232,6 +274,48 @@
         "MetricGroup": "Operation_Mix",
         "ScaleUnit": "1percent of operations"
     },
+    {
+        "MetricName": "sve_all_percentage",
+        "MetricExpr": "SVE_INST_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures scalable vector operations, including loads and stores, as a percentage of operations speculatively executed.",
+        "MetricGroup": "Operation_Mix",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "sve_fp_ops_per_cycle",
+        "MetricExpr": "FP_SCALE_OPS_SPEC / CPU_CYCLES",
+        "BriefDescription": "This metric measures floating point operations per cycle in any precision performed by SVE instructions. Operations are counted by computation and by vector lanes, fused computations such as multiply-add count as twice per vector lane for example.",
+        "MetricGroup": "FP_Arithmetic_Intensity",
+        "ScaleUnit": "1operations per cycle"
+    },
+    {
+        "MetricName": "sve_predicate_empty_percentage",
+        "MetricExpr": "SVE_PRED_EMPTY_SPEC / SVE_PRED_SPEC * 100",
+        "BriefDescription": "This metric measures scalable vector operations with no active predicates as a percentage of sve predicated operations speculatively executed.",
+        "MetricGroup": "SVE_Effectiveness",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "sve_predicate_full_percentage",
+        "MetricExpr": "SVE_PRED_FULL_SPEC / SVE_PRED_SPEC * 100",
+        "BriefDescription": "This metric measures scalable vector operations with all active predicates as a percentage of sve predicated operations speculatively executed.",
+        "MetricGroup": "SVE_Effectiveness",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "sve_predicate_partial_percentage",
+        "MetricExpr": "SVE_PRED_PARTIAL_SPEC / SVE_PRED_SPEC * 100",
+        "BriefDescription": "This metric measures scalable vector operations with at least one active predicates as a percentage of sve predicated operations speculatively executed.",
+        "MetricGroup": "SVE_Effectiveness",
+        "ScaleUnit": "1percent of operations"
+    },
+    {
+        "MetricName": "sve_predicate_percentage",
+        "MetricExpr": "SVE_PRED_SPEC / INST_SPEC * 100",
+        "BriefDescription": "This metric measures scalable vector operations with predicates as a percentage of operations speculatively executed.",
+        "MetricGroup": "SVE_Effectiveness",
+        "ScaleUnit": "1percent of operations"
+    },
     {
         "MetricExpr": "L3D_CACHE_REFILL / INST_RETIRED * 1000",
         "BriefDescription": "The rate of L3 D-Cache misses per kilo instructions",
@@ -300,12 +384,5 @@
         "MetricGroup": "Operation_Mix",
         "MetricName": "branch_indirect_spec_rate",
         "ScaleUnit": "100%"
-    },
-    {
-        "MetricName": "sve_all_percentage",
-        "MetricExpr": "SVE_INST_SPEC / INST_SPEC * 100",
-        "BriefDescription": "This metric measures scalable vector operations, including loads and stores, as a percentage of operations speculatively executed.",
-        "MetricGroup": "Operation_Mix",
-        "ScaleUnit": "1percent of operations"
     }
 ]
diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/stall.json b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/stall.json
index 1fcba19dfb7d..370db0a5d09d 100644
--- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/stall.json
+++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n2-v2/stall.json
@@ -25,6 +25,6 @@
     },
     {
         "ArchStdEvent": "STALL_BACKEND_MEM",
-        "PublicDescription": "Counts cycles when the backend is stalled because there is a pending demand load request in progress in the last level core cache."
+        "PublicDescription": "Counts cycles when the backend is stalled because there is a demand data miss in the last level core cache."
     }
 ]

-- 
2.43.0

