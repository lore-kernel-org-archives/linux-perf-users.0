Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918189;
	b=TX5dlzeld/sMURcfvzyMz3kVEzZ04/VabdWRVk4hiHkgaogGBg7OMjqSiX95kPLnX6Rj
	 yPWHlmQudxpUEUsId9dqm2KliRMy/9lX+4oXkucwk8iHlcZLOb+Xvl840iZ5cHiKDXHf4
	 QIIc1Me/cDiBHgiMvbJz+VUN1iIWKjw4VxYeiEc0ikhpNo0Nd1uw8a4LzOJuGV3PmPgqs
	 7USKTKdyWi3UHQJh8u+OmKhyE5d+YRreStuAO7aE3FgT7ozd3ZloRXoS77Zd2VV6PTlP6
	 uoI+j3IyvdMH4ONO80Z/3JzayFrK9LTIMZRld2FEF10hMiNeFZG7IgbZWyfNEB6BpIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m8c71KquLXSL5sjrOGEQNaxbD7MHcPAlSq7IO8q1YgQ=;
	b=06YZX+jTeAErk5/SY7pW0XumapLjpTh487eqSoMGz3rMFsNJ1dLmJ/+EhLqlpwe4CPcn
	 ZIOO5l4APoaSD8f/M/gDPWnzrqwDg+umJaZgAazwNB4OOlV3fIfS64w0IPxwHoyfZImNY
	 yJmKyY3igrK/+OpqsTRicnDU3MP2SCCcz+Xh/U2EembZG3t/ScVryqpoT3AP2cS1wZwf0
	 TXWvHHFv5RrvNEoJ3BuOza5gV7KnxVF2bRZSK9i2GP4L/xNTUBePjTrUvJXQfsUm9v4ps
	 G1v1Wf6HLzg35helGagRfQ05x/O3oQs0Lvk1n7y9gSig1nHR8AWdn2t2d1bweU56TAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mf0H30r9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72D6606A68B
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mf0H30r9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DBF41F0092B;
	Thu, 10 Dec 2026 15:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918189;
	bh=m8c71KquLXSL5sjrOGEQNaxbD7MHcPAlSq7IO8q1YgQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mf0H30r9D8OSq6gliEpPwDEV216Z7jtUqE6zM6SvBCu6sI6rKBbLMFXNdxamFxg7D
	 TF41Z453rLtfK+DaLOVN0dK66jHvB10ljQCEG3tuYJ8eMo6nFUgs74cwfa07gjA9Ce
	 YFLorCBUyUCeItX8Cbv/xKK7KzDsWVnFYeNXzDOHHOizxt863nLkxjWOwhqROQXc42
	 tMplnhC5nGnd1MDBR7P/Cj53HQZQL9kpxOf2nx6bsZLuqRbm8IuPj0C1AQ5uG8wOE4
	 MZftbGnwSYoVXuMz3e5JPh/Nbrwan9V+RW0IXgPAcgGLc21HRHxXtEO1Zi9mo0mRib
	 g9J5zkOlUHnIQ==
Message-ID: <sashiko-outbox-261525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/13] perf vendor events arm64: Add C1-Pro events and
 metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-perf-c1-events-v1-10-cd73d5864fa1@linaro.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
 <20261210-james-perf-c1-events-v1-10-cd73d5864fa1@linaro.org>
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
Date: Thu, 10 Dec 2026 15:56:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf vendor events arm64: load_average_latency divides by
  MEM_ACCESS
- [Low] perf vendor events arm64: c1-pro backend metrics omit
  IMP_WFX_CLOCK_CYCLES
--

commit af1a59eb8d0fc98edfc3fd37dfc9921685b9c85a
Author: James Clark <james.clark@linaro.org>

perf vendor events arm64: Add C1-Pro events and metrics

This commit adds PMU event and metric JSON definitions for the Arm C1-Pro
CPU, updates mapfile.csv, and adds L3D_CACHE_HIT and LL_CACHE_HIT to
common-and-microarch.json.

[ ... ]

> diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-pro/metrics.json b/t=
ools/perf/pmu-events/arch/arm64/arm/c1-pro/metrics.json
> new file mode 100644
> index 0000000000000..1af5bde2b6eb0
> --- /dev/null
> +++ b/tools/perf/pmu-events/arch/arm64/arm/c1-pro/metrics.json
> @@ -0,0 +1,998 @@

[ ... ]

> +    {
> +        "MetricName": "backend_busy_bound",
> +        "MetricExpr": "STALL_BACKEND_BUSY / STALL_BACKEND * 100",
> +        "BriefDescription": "This metric is the percentage of total cycl=
es stalled in the backend due to issue queues being full to accept operatio=
ns for execution.",
> +        "MetricGroup": "Topdown_Backend",
> +        "ScaleUnit": "1percent of cycles"
> +    },

[ ... ]

> +    {
> +        "MetricName": "backend_core_cme_bound",
> +        "MetricExpr": "STALL_BACKEND_BUSY_CME / STALL_BACKEND_CPUBOUND *=
 100",
> +        "BriefDescription": "This metric is the percentage of total cycl=
es stalled in the backend due to the resource constraints to dispatch to th=
e SME2 unit.",
> +        "MetricGroup": "Topdown_Backend",
> +        "ScaleUnit": "1percent of cycles"
> +    },

[Severity: Low]
Should backend_busy_bound and backend_core_cme_bound subtract
IMP_WFX_CLOCK_CYCLES from their denominators?

Sibling metrics using STALL_BACKEND or STALL_BACKEND_CPUBOUND (such as
backend_core_bound and backend_core_rename_bound) all subtract
IMP_WFX_CLOCK_CYCLES.  Omitting it inflates the denominators during WFx
snoop handling and deflates both Topdown_Backend percentages.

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
Does load_average_latency underreport latency by dividing by MEM_ACCESS
instead of MEM_ACCESS_RD?

MEM_ACCESS_RD_PERCYC counts only outstanding reads per cycle, whereas
MEM_ACCESS counts both reads and writes (MEM_ACCESS_RD + MEM_ACCESS_WR).
Including stores in the denominator dilutes and underreports average load
latency whenever store operations occur.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-perf=
-c1-events-v1-0-cd73d5864fa1@linaro.org?part=3D10
