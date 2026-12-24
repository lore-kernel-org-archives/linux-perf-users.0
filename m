Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105402;
	b=Pccw7PTbPkH6DATvfOPGOu9bn3TlesZvw3vGFsuFGNbuZoGHwF1OF4LDoxO7iUOsN2pQ
	 vSRlclhf84gZq379yGfPlUS3KKhzZQ2J2xRqol/F1HXdwvP+09PkfyOyHIXWJrnlE5lZB
	 L/3tn96jQl6NUeGKvKkHBHUuQkIFioHks7RgX6jRY4RrQkW+ScrVclGkxkLLfxI5GsU5W
	 mivGx85R5euRHNyaMVhs0Gy0x5DOXui9Qeuq0NlGaze2WYcAGaAp4GeQnJ+7LX1aFWypL
	 gxBqEYu+eBatywZb8aJp0EhcRyt/CfQq8EmRgHt33G0ZPwJd9Us70zmvXJtKe09zosQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RlWT/qB+uYaG/LP7Mrv5fQlG41QdE1sSiIlX/zs0WpM=;
	b=Ntwdc5Cm9FD3Jx9DtA3MToyU39/ztNhQ448GuLA3tCkX7hsSXpjEN9Yt57Z/UxpQ+PFy
	 u4iLYGvANXWfb1qSaYcStlyP9wrqwWXDlVfanSO1xv0EpN2cwSrjpfk8QBPSV9TPJLLyd
	 Fax1r03LGrRPl0Hljv3ANeXRbt4YRp42dpH3m9ZQprKz80Q3zJSCZ/DcuUeh4jYYfCJF0
	 5CRb3U7CikNJsB5DSeAJTJ3QV7v8mPi8by/rg8vTzwm7w7L3j8uwwi1PNPQeo5SGKLOgI
	 mJWQANjzvyuuimEYc6JIqPKsR5x07tuBexmvO48vwzetDAqafJQdEZZUh4kcd+2SJLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSHwhtcB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0ED2606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 09:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSHwhtcB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C851F000D9;
	Thu, 24 Dec 2026 09:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105402;
	bh=RlWT/qB+uYaG/LP7Mrv5fQlG41QdE1sSiIlX/zs0WpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QSHwhtcBRV7E2X3XXzWlNpqp+S8ufbQJjf0MTqcrVGrciru61cqEMMWASF1mfQRfX
	 j4TcfFHsLb0AbH7+t+fdD1la/lntdPk/xW+4L9hxk9/T8wQimvqB8DAyBntBwTfwrc
	 mC5HbCFECFhPneu/sPu1v+f/9jK7m3uZbFeEJFb8PJdPcUTgors7ujnYEzTvrqKND1
	 fdo2G0p3jj1AZ1hdTTF6bGAUALDgQqdR2ViQ3pNhgktDc9yBD4G2ajLldv7thNwPDZ
	 huiM9ZbyLFMZIvR3yor5dmYKzkP8V98xhK33OYlxMWOD17bNC2P2gS1EGArnH4kT1N
	 leC3Oi0BmNcDg==
Message-ID: <sashiko-outbox-287153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/1] arm64: errata: Add Cortex-A720AE 4679312
 workaround
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ping Li" <leeonion.muyu@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <7c37993a4a46c087c86c2c041f8c078d1d6e583d.1798094271.git.leeonion.muyu@gmail.com>
References: <20261223021822.934843-1-leeonion.muyu@gmail.com>
 <cover.1798094270.git.leeonion.muyu@gmail.com>
 <7c37993a4a46c087c86c2c041f8c078d1d6e583d.1798094271.git.leeonion.muyu@gmail.com>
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
Date: Thu, 24 Dec 2026 09:43:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: arm_spe: arm_spe_pmu_start() silently weakens or
  disables event filters
- [Medium] perf: arm_spe: arm_spe_pmu_start() calls this_cpu_has_cap()
  on context switch
--

commit 1046e5dfb776a7cddc06cf273b8010f57a0b4eba
Author: Ping Li <leeonion.muyu@gmail.com>

arm64: errata: Add Cortex-A720AE 4679312 workaround

This commit adds a workaround for Cortex-A720AE erratum 4679312, where
PMSEVFR_EL1 and PMSNEVFR_EL1 bits [15:13] are writable instead of RAZ/WI.
It introduces a weak-local CPU capability, excludes those bits during SPE
probe and CPU startup, and masks them out when programming the filter
registers in arm_spe_pmu_start().

> diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
> index 707778c67dab5..f698f6c208754 100644
> --- a/drivers/perf/arm_spe_pmu.c
> +++ b/drivers/perf/arm_spe_pmu.c

[ ... ]

> @@ -893,13 +896,27 @@ static void arm_spe_pmu_start(struct perf_event *ev=
ent, int flags)
>  	perf_event_itrace_started(event);
> =20
>  	reg =3D arm_spe_event_to_pmsfcr(event);
> -	write_sysreg_s(reg, SYS_PMSFCR_EL1);
> =20
> -	reg =3D arm_spe_event_to_pmsevfr(event);
> -	write_sysreg_s(reg, SYS_PMSEVFR_EL1);
> +	/* Perf comes online before the dynamic SPE hotplug callback. */
> +	pmsevfr_res0 =3D READ_ONCE(spe_pmu->pmsevfr_res0);
> +	if (IS_ENABLED(CONFIG_ARM64_ERRATUM_4679312) &&
> +	    (pmsevfr_res0 & SPE_PMU_PMSEVFR_RESERVED) !=3D
> +	    SPE_PMU_PMSEVFR_RESERVED &&
> +	    this_cpu_has_cap(ARM64_WORKAROUND_4679312))
> +		pmsevfr_res0 |=3D SPE_PMU_PMSEVFR_RESERVED;

[Severity: Medium]
Can this call this_cpu_has_cap() on every context switch on unaffected
CPUs?

PMSEVFR_EL1 bits [15:13] are implementation-defined event bits.  On any
unaffected CPU implementing at least one of them, __arm_spe_pmu_dev_probe()
leaves that bit clear in spe_pmu->pmsevfr_res0 permanently, so this guard
stays true even when no Cortex-A720AE is present.

During per-task SPE profiling, event_sched_in() -> arm_spe_pmu_start()
runs on every context switch, paying an out-of-line this_cpu_has_cap()
call and MIDR_EL1/REVIDR_EL1 reads even when the event does not request
bits [15:13].

Gating the check on the event's filter bits or caching per-CPU errata
state (as coresight-trbe.c does) would avoid this hot-path overhead.

> +	pmsevfr =3D arm_spe_event_to_pmsevfr(event) & ~pmsevfr_res0;
> +
> +	/* Empty filter registers require their enables to be clear. */
> +	if (!pmsevfr)
> +		reg &=3D ~PMSFCR_EL1_FE;
> +	if (!(arm_spe_event_to_pmsnevfr(event) & ~pmsevfr_res0))
> +		reg &=3D ~PMSFCR_EL1_FnE;
> +	write_sysreg_s(reg, SYS_PMSFCR_EL1);
> +	write_sysreg_s(pmsevfr, SYS_PMSEVFR_EL1);
> =20
>  	if (spe_pmu->features & SPE_PMU_FEAT_INV_FILT_EVT) {
>  		reg =3D arm_spe_event_to_pmsnevfr(event);
> +		reg &=3D ~pmsevfr_res0;
>  		write_sysreg_s(reg, SYS_PMSNEVFR_EL1);
>  	}

[Severity: Medium]
Does masking pmsevfr and clearing PMSFCR_EL1_FE silently disable or relax
the user's event filter?

If the PMU is initially probed on an unaffected CPU that implements any
bit in [15:13], arm_spe_pmu_event_init() accepts an event requesting
event_filter =3D BIT(13).  Once an affected Cortex-A720AE comes online,
arm_spe_pmu_cpu_startup() sets SPE_PMU_PMSEVFR_RESERVED in pmsevfr_res0.

arm_spe_pmu_start() then masks pmsevfr to zero and clears PMSFCR_EL1_FE,
silently turning the filtered event into unfiltered capture (and likewise
relaxing multi-bit filters or clearing PMSFCR_EL1_FnE).  Because
pmsevfr_res0 is shared PMU-wide, events on unaffected CPUs are affected.

Checking whether the requested filter intersects pmsevfr_res0 and refusing
to schedule the event via the existing PERF_HES_STOPPED / -EINVAL path in
arm_spe_pmu_add() would avoid silently altering profiling semantics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798094270.gi=
t.leeonion.muyu@gmail.com?part=3D1
