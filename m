Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918050;
	b=olWx2rX9DWMHD6bR0MFVqq7Xf2ICL0kWVjp8QnfffCbB8dB6+Ip08xqG+dNMxn9gI154
	 dJrFdNVEPPIWt2SRevQEJTNNhoheXz5kPgWJKNzEaa5SgGNahcEp1qYfxP1bYHn/QODbU
	 Dec4yf2PCOIgGp1DO7tExYIUrGZpM3YXo/1cUZTseSvHMtnYmuQtVc+Gi/jsCNxw326sq
	 xizmjyJEcTLmIbJupgQ2X3aQepqBiGhiFFjC8LNfQv3z/qrOJSz9SP4EyuUro/Eps0Y+9
	 CyBhKoOqb5I6EsEvB9a5KPFFSWfdS4IkzBTqg5zbRLCjv9UGCV+zNXiWMXfzf6jjXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918050;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e0z7VpVdcXs01nHKw6CchBTsr+N/d09i2Wof+2+/Aus=;
	b=hA2CUMBRRh7ZGQsUbysfANRNb2g7wYqaBpQIIcJtqw6BPMojC5/tIvm6Peg3BYtMhP2k
	 7DLmjP4gOly/pTWr1Q5YVOziWtmjhC2dIuurcjWWzPJjoTxtG1EM9NohxfLoUvSkIwa+N
	 gi5zn5fDYPBft82F3sq8E6vMADfq4La4iieXOi4zLXkNxIDss3gtAgoDeC/s5SFBBKe7T
	 OX0l93ZAJO3vCIpleqB3HjLEbdCef41boyMitSiaqMOo1+GJ3PGTpkBRX/ei1A3jX7M3c
	 mZSTuvaLVWOkLfFQ58ovAFPL8H9prMX3Ga6taHzcnhVrWX/CBVtdQecBxd2p2qtgxog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h15UeLg4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C621606A325
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h15UeLg4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8061F0092B;
	Thu, 10 Dec 2026 15:54:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918049;
	bh=e0z7VpVdcXs01nHKw6CchBTsr+N/d09i2Wof+2+/Aus=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h15UeLg4vZyt1hn/yiNAVJrWHilRRX26IP508fbMv80M7uTR7mkcxVNJnTQIxlL4Z
	 GN74Ev7XFit3NY9hHYA8YsIWUKcTJ6isT56apQ/SIjzr5t8NN4vE1llMrSyaQyN0Ji
	 g1VQDXwwuy/8+QR851oHqYbC8s1BiqXQXb2yUYpFhvv9tYshnfj94HLLJogcc4kjgu
	 pHy4gbz8mLK3GsGq0Ix10F0rmKYaZREUgIEUkw3xOUM1l90gHS9GwOnuBEv30luyVF
	 ttUcZnaBNsR55CYPvGiz8F1CUZH7CJOMzaZ1RMi/k484XnmgztCqPcXz+3U86mM+8a
	 beCcfiAX2JlwQ==
Message-ID: <sashiko-outbox-261516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/13] perf vendor events arm64: Add C1-Premium events
 and metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-perf-c1-events-v1-11-cd73d5864fa1@linaro.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
 <20261210-james-perf-c1-events-v1-11-cd73d5864fa1@linaro.org>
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
Date: Thu, 10 Dec 2026 15:54:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf: double-counted L2D_CACHE_REFILL_HWPRF in C1-Premium L2
  accuracy metric
- [Medium] perf: missing prefetched hits in C1-Premium L2 coverage
  metric denominator
- [Medium] perf: missing IMP_WFX_CLOCK_CYCLES subtraction in C1-Premium
  frontend metrics
- [Medium] perf: load_average_latency divides by MEM_ACCESS instead of
  MEM_ACCESS_RD
--

commit 68080b8e74af3a491d607ccd61080115d6b8dbbe
Author: James Clark <james.clark@linaro.org>

perf vendor events arm64: Add C1-Premium events and metrics

This commit adds Arm C1-Premium PMU event and metric JSON definitions,
updates common-and-microarch.json with three standard events, and
registers the C1-Premium MIDR in mapfile.csv.

> diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-premium/metrics.json=
 b/tools/perf/pmu-events/arch/arm64/arm/c1-premium/metrics.json
> new file mode 100644
> index 0000000000000..b4306dc656363
> --- /dev/null
> +++ b/tools/perf/pmu-events/arch/arm64/arm/c1-premium/metrics.json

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
Should these three frontend metrics subtract IMP_WFX_CLOCK_CYCLES from
their denominators?

Sibling metrics frontend_core_flush_bound and
frontend_core_flush_machine_clear_bound subtract IMP_WFX_CLOCK_CYCLES
from STALL_FRONTEND_CPUBOUND and STALL_FRONTEND_FLUSH, while the other
three divide by the unadjusted counters.

When IMP_WFX_CLOCK_CYCLES is non-zero, those three sub-metrics use
inflated denominators, under-report their stall shares, and keep
sibling Topdown_Frontend breakdowns from summing to 100%.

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
Is the trailing L2D_CACHE_REFILL_HWPRF in the denominator a typo for
L2D_CACHE_HIT_RW_FHWPRF?

L2D_CACHE_REFILL_HWPRF is added twice in the denominator while
L2D_CACHE_HIT_RW_FHWPRF is omitted, which systematically under-reports
L2 prefetcher accuracy by up to 2x on C1-Premium.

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
Is the denominator of l2_prefetcher_coverage_l1hwprf_exclusive missing
L2D_CACHE_HIT_RW_FHWPRF + L2D_LFB_HIT_RW_FHWPRF?

L2D_CACHE_HIT_RW_FHWPRF counts internal L2 hits disjoint from
L2D_CACHE_REFILL_RD and L2D_CACHE_REFILL_WR.  Omitting the prefetched
hit terms lets coverage exceed 1.0 above 50% coverage and divide by
zero at 100% coverage.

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
Should load_average_latency divide by MEM_ACCESS_RD instead of
MEM_ACCESS?

MEM_ACCESS_RD_PERCYC counts only outstanding reads, whereas MEM_ACCESS
is the sum of MEM_ACCESS_RD and MEM_ACCESS_WR.  Dividing by MEM_ACCESS
dilutes the reported load latency whenever stores occur.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-perf=
-c1-events-v1-0-cd73d5864fa1@linaro.org?part=3D11
