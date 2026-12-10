Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918117;
	b=Kk1J2kt5bmytB9Lvur5FYl3zW5F/0+5mH4RcB09XgF7oFVWvGsubBGw3h9K8QdBq1a7E
	 XuOGVZ4QGfzeNF71jX+FRCMbSkYhHzxw/KUZidYAzBpWo5Bf8V6hxQYGQhGa9K5bIrj2R
	 lcuO/e8jm0d/1yCUAOxqGfuHl6+T5G8R9w3imiXe9IpnExbdDE8vwujf5p+Ixr6tPMUsU
	 kdcpW0B5ur+S5wTebvQF8Kc2xMbfGqjGHyxujmHyOFFh3d71cGNthF/CsIae9xBS77QCp
	 7iRiL/Nn0dH5M4BM0a+Y5RHdpjkTLYEP8zemvFiUHMHU+qZgnNZ1QG8h4INTQto+/lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918117;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=udWFaLIrczFeW9MtQwROtjKimAqrNZ3ukeurMD8gpsw=;
	b=no3Ouz1zZvBvtvw5e6QVi2pReHdIxHzo5d41PSVCK1Ee7T6mj0my2zEFX0JAmJ4bhpmb
	 x58G7Tj7Q4eXTy6pUG+laJ5iEbPAEunAmAAj+XwMajj8ronWqUNJrskfF0IO4TXrkp5vr
	 hmCkdk7ctAc6ieTDo9E/737NVacsDuIFoSBW3JP0hwgkPug67QXu9RXMij+kVzbH0InWd
	 kgZ940A3M5sIj6XaWzCOy3wpKk5g7Qe45hIuWUC8vTHGmwU6b23z8b55CzHqfqzF5OoaE
	 Y3Zx4YICl8goN/wbHf9rEFIlFIPBRMM0TJ4bVL9qMtsIEquI0UyhUj+soU2M2vm6MBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LD2w7pwA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AB3606A338
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LD2w7pwA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0B0C1F00A06;
	Thu, 10 Dec 2026 15:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918116;
	bh=udWFaLIrczFeW9MtQwROtjKimAqrNZ3ukeurMD8gpsw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LD2w7pwAghp1ZJS9HXGkMWRHusApKtq7R257JCeEiI4XvbKz4S1pUtuFmItuTLKG7
	 QF6S3sYYSp9T8fVqT+yLmCb+NtaBT/cb1wiypkNlSONiGA3n+BYn9dpDNYBiUs0a3p
	 i8h5Et8rbZSVNCPPq+Ye8jGJR8i/aj4ABJYkZPWjTmul8fymGpXCvuwcoEEld1hX7f
	 cb1t7+tJ4duPzzNcu1+lYP8UfPeBfcjE236tDPd1SAaxss+S3d1R274iHKek/cfxHG
	 hxN+XFTEfyl6SkN8nj1AWp1SrpOHaPA72rrEW01sh5EeuL2RbB/sB80tdDoYkojcvT
	 QF9sxJQuj9z+Q==
Message-ID: <sashiko-outbox-261522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/13] perf vendor events arm64: Add C1-Nano events and
 metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-perf-c1-events-v1-9-cd73d5864fa1@linaro.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
 <20261210-james-perf-c1-events-v1-9-cd73d5864fa1@linaro.org>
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
Date: Thu, 10 Dec 2026 15:55:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf vendor events arm64: load_average_latency uses
  MEM_ACCESS on C1-Nano
- [Low] perf vendor events arm64: unimplemented L2I_CACHE_PRFM exported
  on C1-Nano
--

commit ef28a550c91a04d45f7fc228c243fbe5e7fae202
Author: James Clark <james.clark@linaro.org>

perf vendor events arm64: Add C1-Nano events and metrics

This commit adds generated perf JSON event and metric definitions for the
Arm C1-Nano core, registers its MIDR in mapfile.csv, and adds the required
architectural events to common-and-microarch.json.

> diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l2_cache.json b=
/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l2_cache.json
> new file mode 100644
> index 0000000000000..92fce562b38a5
> --- /dev/null
> +++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/l2_cache.json
> @@ -0,0 +1,282 @@

[ ... ]

> +    {
> +        "ArchStdEvent": "L2I_CACHE_PRFM",
> +        "PublicDescription": "NOT_IMPLEMENTED"
> +    },

[Severity: Low]
Should L2I_CACHE_PRFM be omitted from c1-nano/l2_cache.json?

jevents.py emits every JSON entry with a non-empty name regardless of its
PublicDescription, so perf list on C1-Nano will advertise l2i_cache_prfm
(event 0x814b) with description "NOT_IMPLEMENTED" and allow selecting it in
perf stat or record.  No metric in c1-nano/metrics.json references it.

[ ... ]

> diff --git a/tools/perf/pmu-events/arch/arm64/arm/c1-nano/metrics.json b/=
tools/perf/pmu-events/arch/arm64/arm/c1-nano/metrics.json
> new file mode 100644
> index 0000000000000..b6e402dcfa35e
> --- /dev/null
> +++ b/tools/perf/pmu-events/arch/arm64/arm/c1-nano/metrics.json
> @@ -0,0 +1,821 @@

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

MEM_ACCESS_RD_PERCYC counts only outstanding load accesses per cycle, while
MEM_ACCESS counts both loads and stores.  Dividing by MEM_ACCESS will
under-report average load latency on any workload with stores; MEM_ACCESS_RD
is enabled in c1-nano/memory.json and counts only loads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-perf=
-c1-events-v1-0-cd73d5864fa1@linaro.org?part=3D9
