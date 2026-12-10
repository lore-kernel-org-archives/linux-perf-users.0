Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918149;
	b=rVD8Mic3QswPCHiIcQi8FvhJEtCIzxfYX6Nkefy5t0afNvTbimaPIpB8FllG5FAovLPg
	 RemGkTyIhsfoBk2WREktJ/sf52J7JQ5zLxvigA3RBI7VV/1SvUjgj4u3B5MS7qM8i9tFy
	 psRGov/s38F78AG86F6/oXJQ6nQNLvlO2Wqk3VHXbA80ipuRBetZZMZLRZ2b/2Mq/lkHL
	 9nzTtHok5uRXkCo22DZO/RW3avl+89+Dph/yxmYWAfYJYXb/EhtDNAKx7S05lcJ8UFMae
	 DYnJbTIxJNaFKRJ53vIoH1xQ68kMvPPDwvVM1uz0a1fAXdxWew1t9zu66hs6uMVyBwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918149;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JORGdpbR/+0edmYst4mK209oHHdGImVRrq+tTINYiQI=;
	b=AezoZM1F4HRj1k0cBvLoLndWzWy39dOZdb5HW9MuqnExa6y7hBqhxO8BHB3fKZirl1/2
	 2VUGGpUDlR/KdotvORz17f9neZ81LsVOMDiCz65Yl6BYbg9dc38yNKg54jLh2Kvn2dp7W
	 7XZwE677VZ+7GI7ERvAOHsyzBzEeW75p7YE2egd0IUgeVUigWkQg83LkdMbv+uPMwCta0
	 XWAa0gr+KpOYSxitfc87SwXLNBDwgb8pU+dfKS7ewjQMMkbR95w9vY0WIs+sO/gf+dI6h
	 fbGFB16N+ibJUTG3/qXRDZ3SqdjyD9pZW/IkQi0cJo9kq7Pg6/B/wsHpaLGl5HFalbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVU1g6Vk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFCA606A327
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVU1g6Vk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42C971F00A11;
	Thu, 10 Dec 2026 15:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918148;
	bh=JORGdpbR/+0edmYst4mK209oHHdGImVRrq+tTINYiQI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GVU1g6Vkmx6/mBCERinZncemvCzarAXNmn6RJ5/Cx1oO4GouC/X3V0zkQ/Imdlp0P
	 A+/AoFiN3Ddw1q0gqDiPMJH+0V0QImYQf257wasABZb0pEEnTclQ8HvkUkPKo8XNOM
	 UYKiz5MyM8dIIR8wWusZv2HJieWQlwSFEnQbzcYienaKPVRKoq6gtXTE9aP4cXWHJd
	 sDr9D0rid0aXTwFLVrJDX5V0Vf20vB6yCSYHiNtSIowf7vXLEyPQm94hqklHQEDCF/
	 2jZc30VZPbyfLZ3mrzyUAnTVCV8MPOeI8B/pcHx7nW0wQSSxXqMC9ZebJuM5BHm9Xh
	 SH+eElFaCrQAg==
Message-ID: <sashiko-outbox-261524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/13] perf vendor events arm64: Add C1-Ultra events and
 metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-perf-c1-events-v1-12-cd73d5864fa1@linaro.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
 <20261210-james-perf-c1-events-v1-12-cd73d5864fa1@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:55:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf: wrong denominator in c1-ultra
  l2_prefetcher_accuracy_l1hwprf_exclusive
- [Medium] perf: missing hits in c1-ultra
  l2_prefetcher_coverage_l1hwprf_exclusive
- [Medium] perf: wrong denominator in c1-ultra load_average_latency
  metric
- [Medium] perf: missing WFx subtraction in c1-ultra Topdown_Frontend
  metrics
--

commit a5dd7b73d7ed0cd25b4602acad270e362de1b9d7
Author: James Clark <james.clark@linaro.org>

perf vendor events arm64: Add C1-Ultra events and metrics

This commit adds Arm C1-Ultra PMU event and metric JSON definitions and maps
its MIDR in the arm64 mapfile.csv.

> diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-ultra/metrics.json b=
/tools/perf/pmu-events/arch/arm64/arm/c1-ultra/metrics.json
> new file mode 100644
> index 0000000000000..b4306dc656363
> --- /dev/null
> +++ b/tools/perf/pmu-events/arch/arm64/arm/c1-ultra/metrics.json
> @@ -0,0 +1,1005 @@

[ ... ]

> +    {
> +        "MetricName": "frontend_core_flow_bound",
> +        "MetricExpr": "STALL_FRONTEND_FLOW / STALL_FRONTEND_CPUBOUND * 1=
00",
> +        "BriefDescription": "This metric is the percentage of total cycl=
es stalled in the frontend as the decode unit is awaiting input from the br=
anch prediction unit.",
> +        "MetricGroup": "Topdown_Frontend",
> +        "ScaleUnit": "1percent of cycles"
> +    },
> +    {
> +        "MetricName": "frontend_core_flush_bound",
> +        "MetricExpr": "(STALL_FRONTEND_FLUSH - IMP_WFX_CLOCK_CYCLES) / (=
STALL_FRONTEND_CPUBOUND - IMP_WFX_CLOCK_CYCLES) * 100",
> +        "BriefDescription": "This metric is the percentage of total cycl=
es stalled in the frontend as the processor is recovering from a pipeline f=
lush caused by bad speculation or other machine resteers.",
> +        "MetricGroup": "Topdown_Frontend",
> +        "ScaleUnit": "1percent of cycles"
> +    },
> +    {
> +        "MetricName": "frontend_core_flush_machine_clear_bound",
> +        "MetricExpr": "(IMP_STALL_FRONTEND_FLUSH_CLEAR - IMP_WFX_CLOCK_C=
YCLES) / (STALL_FRONTEND_FLUSH - IMP_WFX_CLOCK_CYCLES) * 100",
> +        "BriefDescription": "This metric is the percentage of total cycl=
es stalled in the frontend as the processor is recovering from a pipeline f=
lush caused by machine resteers other than bad speculation.",
> +        "MetricGroup": "Topdown_Frontend",
> +        "ScaleUnit": "1percent of cycles"
> +    },
> +    {
> +        "MetricName": "frontend_core_flush_resteer_bound",
> +        "MetricExpr": "IMP_STALL_FRONTEND_FLUSH_RESTEER / STALL_FRONTEND=
_FLUSH * 100",
> +        "BriefDescription": "This metric is the percentage of total cycl=
es stalled in the frontend as the processor is recovering from a pipeline f=
lush caused by bad speculation.",
> +        "MetricGroup": "Topdown_Frontend",
> +        "ScaleUnit": "1percent of cycles"
> +    },
> +    {
> +        "MetricName": "frontend_core_spec_throttle_bound",
> +        "MetricExpr": "IMP_STALL_FRONTEND_SPEC_THROT / STALL_FRONTEND_CP=
UBOUND * 100",
> +        "BriefDescription": "This metric is the percentage of total cycl=
es stalled in the frontend as the processor is stalling due to power thrott=
ling linked to low confidence branches",
> +        "MetricGroup": "Topdown_Frontend",
> +        "ScaleUnit": "1percent of cycles"
> +    },

[Severity: Medium]
Should frontend_core_flow_bound, frontend_core_spec_throttle_bound, and
frontend_core_flush_resteer_bound subtract IMP_WFX_CLOCK_CYCLES from their
denominators?

Their sibling metrics subtract IMP_WFX_CLOCK_CYCLES from
STALL_FRONTEND_CPUBOUND and STALL_FRONTEND_FLUSH, showing both counters
include WFx snoop-handling cycles.  When WFx wake-ups occur, these three
metrics under-report and Topdown_Frontend breakdowns do not sum to 100%.

[ ... ]

> +    {
> +        "MetricName": "l2_prefetcher_accuracy_l1hwprf_exclusive",
> +        "MetricExpr": "(L2D_CACHE_HIT_RW_FHWPRF + L2D_LFB_HIT_RW_FHWPRF)=
 / (L2D_CACHE_REFILL_HWPRF - IMP_L2_CACHE_PREFETCH_USEFUL - IMP_L2_CACHE_PR=
EFETCH_LATE + L2D_LFB_HIT_RW_FHWPRF + L2D_CACHE_REFILL_HWPRF)",
> +        "BriefDescription": "This metric measures L2D cache prefetcher a=
ccuracy excluding L1 hardware prefetch requests",
> +        "MetricGroup": "Prefetcher_Effectiveness",
> +        "ScaleUnit": "1useful prefetches per total prefetches"
> +    },

[Severity: Medium]
Should the last term in this denominator be L2D_CACHE_HIT_RW_FHWPRF instead
of L2D_CACHE_REFILL_HWPRF?

Subtracting L2 prefetches consumed only by L1 hardware prefetchers from
L2D_CACHE_REFILL_HWPRF leaves L2D_CACHE_REFILL_HWPRF -
IMP_L2_CACHE_PREFETCH_USEFUL - IMP_L2_CACHE_PREFETCH_LATE +
L2D_CACHE_HIT_RW_FHWPRF + L2D_LFB_HIT_RW_FHWPRF.

Adding L2D_CACHE_REFILL_HWPRF a second time double-counts total prefetches
and omits L2D_CACHE_HIT_RW_FHWPRF, severely understating L2 prefetcher
accuracy (for example, reporting 0.333 instead of 0.50 when half of
prefetches are demand hits with no L1 hardware prefetch hits).

[ ... ]

> +    {
> +        "MetricName": "l2_prefetcher_coverage_l1hwprf_exclusive",
> +        "MetricExpr": "(L2D_CACHE_HIT_RW_FHWPRF + L2D_LFB_HIT_RW_FHWPRF)=
 / (L2D_CACHE_REFILL_RD + L2D_CACHE_REFILL_WR)",
> +        "BriefDescription": "This metric measures L2D cache prefetcher c=
overage excluding L1 hardware prefetch requests",
> +        "MetricGroup": "Prefetcher_Effectiveness",
> +        "ScaleUnit": "1useful prefetches per demand misses"
> +    },

[Severity: Medium]
Does l2_prefetcher_coverage_l1hwprf_exclusive miss L2D_CACHE_HIT_RW_FHWPRF +
L2D_LFB_HIT_RW_FHWPRF in the denominator?

L2D_CACHE_HIT_RW_FHWPRF counts internal L2 hits without a refill, and late
prefetches are counted in L2D_CACHE_REFILL_HWPRF rather than demand refills.
Dividing only by remaining demand refills yields values above 1.0 whenever
coverage exceeds 50% and divides by zero at 100% coverage.

Adding L2D_CACHE_HIT_RW_FHWPRF + L2D_LFB_HIT_RW_FHWPRF to the denominator
matches l2_prefetcher_coverage_l1hwprf_inclusive and c1-nano/metrics.json.

[ ... ]

> +    {
> +        "MetricName": "load_average_latency",
> +        "MetricExpr": "MEM_ACCESS_RD_PERCYC / MEM_ACCESS",
> +        "BriefDescription": "This metric measures the average latency of=
 load operations in CPU cycles",
> +        "MetricGroup": "Average_Latency",
> +        "ScaleUnit": "1cycles"
> +    },

[Severity: Medium]
Should load_average_latency divide by MEM_ACCESS_RD instead of MEM_ACCESS?

Per memory.json, MEM_ACCESS_RD_PERCYC counts only outstanding loads per
cycle, whereas MEM_ACCESS is the sum of MEM_ACCESS_RD and MEM_ACCESS_WR.
Dividing by MEM_ACCESS under-reports average load latency in proportion to
store activity (for example, halving it when loads and stores are equal).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-perf=
-c1-events-v1-0-cd73d5864fa1@linaro.org?part=3D12
