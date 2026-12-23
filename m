Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993198;
	b=YQcPog5nD8fCnSntHNhePuwd26/qf9b5DV10xYbV2ivYvCnJyhtiC6PRBcUGWUZq7bnm
	 sGQOTcbuCXWipco4AiqB+3eNl+E5lNQY6kT0mqF6uHdHOsEjm127hVa1xUiIQd1zk4vdu
	 cXHU9xwdAVNx8IplTA1lk3piwNsN9aDBvIF/MD1/QKyrvH18JSdnIC62BVpNStPEcwYcx
	 PgSWldX6bbau52aNu1enBOPkP6QNxnmwS72EldPpHzAYQUh4u8cvxtMx/oFMaeKKlBmCF
	 sdLTl97KLHM9a6ivtBYQpv/mQTWQKGIzndvKplWtw+Cat4pXWhHhDpt/7MmBOS/vOUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993198;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yjnc4Q+PCV6CeiXslkPp6G19jxWZur4gMqKkupzE16s=;
	b=m7N64KFYebJK1HdIR+xy4+ZtrwcNiQ2lp7Z/jFJv8RQgagtN8cevxCTkM3F2iq9UfV8z
	 L6Xr/mzqc35w/2TD0rJJnonUMNKq9bQIvwwv6GnMaaqAHcCHYd8ucO4f6FVZpsDRFv7sV
	 ZkFZyr5WuD1MLlVXfwSMLMFgMMjKntZqmVKMwiaKFjMdJ/yIg8784BZ+b9A9PWksckWtf
	 EV6PsbNsTuS/Pspdwuf3Zpp57+eA0YFo2GA8DrwnOFiSWyvIvMClBLZUBvNE2ct1ZiXwE
	 sRW4pL5w/NvCz2gWM03XyiYdRuEvjYE4+cYrmrWiYfknSgiCo6K/6/MYBxYvgqvgRDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xuqgfd5P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFB5606A31A
	for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 02:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xuqgfd5P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16BE1F000D9;
	Wed, 23 Dec 2026 02:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797993197;
	bh=yjnc4Q+PCV6CeiXslkPp6G19jxWZur4gMqKkupzE16s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xuqgfd5PNzUiH4/1JIBCCX71pGw5qtbd5zovMJd8v+OV/w3C/uFasUumLqvcWpUV+
	 Mm0rEMW9OAzIWtSZeOsNMifJoW/CMEaJrtgm8FnV9m3+gk5rBdyt/acz71BAnBcyEH
	 WObFcH9Dekz8hsSu3rRpVYGo1hZoVR9c/B2ZhC57oz7eWBZR7flsmcztuFyxHXqXeO
	 jO/9lIm39VVamlooaAdEOuGeSbAons2Ahusu+UhA5gXuhuKX4BdQKEY7WkU0+17Gyh
	 3ufL7rRp5UA9KSJWSVxZ3ECElBDWgFt1qiXbc4GOs7Joix0hZxXjpRmS0xiB4CltEg
	 mg9Q1m2+ftw/w==
Message-ID: <sashiko-outbox-285272@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: errata: Add Cortex-A720AE 4679312 workaround
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ping Li" <leeonion.muyu@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261223021822.934843-1-leeonion.muyu@gmail.com>
References: <20261223021822.934843-1-leeonion.muyu@gmail.com>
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
Date: Wed, 23 Dec 2026 02:33:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: errata: ARM64_WORKAROUND_4679312 blocks late CPU
  hotplug
--

commit dd62a84670bc9bbb64595c3e24d72e8390414f7c
Author: Ping Li <leeonion.muyu@gmail.com>

arm64: errata: Add Cortex-A720AE 4679312 workaround

This commit adds a workaround for ARM Cortex-A720AE erratum 4679312, where
PMSEVFR_EL1[15:13] and PMSNEVFR_EL1[15:13] are writable instead of RAZ/WI.
It registers a local CPU erratum capability and masks those bits during SPE
PMU probing and event filter writes.

> diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errat=
a.c
> index 0ded97d7cbecd..a6ec68bd678b0 100644
> --- a/arch/arm64/kernel/cpu_errata.c
> +++ b/arch/arm64/kernel/cpu_errata.c
> @@ -1071,6 +1071,14 @@ const struct arm64_cpu_capabilities arm64_errata[]=
 =3D {
>  		MIDR_FIXED(MIDR_CPU_VAR_REV(1, 2), BIT(0)),
>  	},
>  #endif
> +#ifdef CONFIG_ARM64_ERRATUM_4679312
> +	{
> +		.desc =3D "ARM erratum 4679312",
> +		.capability =3D ARM64_WORKAROUND_4679312,
> +		/* Cortex-A720AE r0p0 - r0p1 */
> +		ERRATA_MIDR_RANGE(MIDR_CORTEX_A720AE, 0, 0, 0, 1),
> +	},
> +#endif
>  #ifdef CONFIG_ARM64_WORKAROUND_SPECULATIVE_UNPRIV_LOAD
>  	{
>  		.desc =3D "ARM errata 2966298, 3117295",

[Severity: Medium]
Does ERRATA_MIDR_RANGE() block late CPU hotplug of affected Cortex-A720AE
cores on heterogeneous systems?

ERRATA_MIDR_RANGE() sets .type =3D ARM64_CPUCAP_LOCAL_CPU_ERRATUM, omitting
ARM64_CPUCAP_PERMITTED_FOR_LATE_CPU.  If early boot CPUs are unaffected
(for example with maxcpus=3D1 on another core), late-onlining an affected
Cortex-A720AE core fails verify_local_cpu_caps() and calls cpu_die_early().

Since arm_spe_pmu only checks ARM64_WORKAROUND_4679312 locally with
this_cpu_has_cap(), using .type =3D ARM64_CPUCAP_WEAK_LOCAL_CPU_FEATURE with
CAP_MIDR_RANGE() (like the TRBE and AMU driver-local workarounds) would
allow late CPUs to come online.

Also, config ARM64_ERRATUM_4679312 defaults to y without depending on
ARM_SPE_PMU, so this capability is enabled even when the SPE driver is not
built.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223021822.9348=
43-1-leeonion.muyu@gmail.com?part=3D1
