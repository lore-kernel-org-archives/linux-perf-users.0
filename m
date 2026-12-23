Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031419;
	b=1rAOQf586TmE+gb54b3yKY48yb7dJU8moeO4d49obPKdJGbdTYBFfvZmfUaU2pV8AEWe
	 Q5NatCS2iSEELF+4PvTxcp9GZXLiwopmfke5oZ6jCZ9KnKH52SimrXbDKgf7iIgOZitSR
	 pZ2Rv3lnq3hPSu28qtKcKSEU0bTHPHjrqCi6+qslsIWl+X2Iv0FrlMms3u7l9oCWw6k2s
	 rQucNF8Ca7xsAfD8y7+9JRiw+hOciK3iFeE1NeXQA9+DNHCX1G81eZjAbQ6lD4E8sDNiD
	 IzR6RraOPxs6vUw4AhOB0UzyyKYdEDISThQb/ciOhInFwlg0CMgXaF0BZDIwgfBbr0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hvlu4IdPwholkJRHy8QW30beV1eGNJQIGO4fnb4DNNs=;
	b=SmNNAtaIn3ODpdAV8iqyI7p2nklc20Suqo6hb21+tIp1ve7cn1HS+V6+b7uMgjwH9arz
	 Mwhk3bRItXX1V0lB4jhfRbmYlMrhOmkmgwBAEis7oesz4bkaaw2OV1wR8QcteB+TqIJuT
	 ac83aXoNpIB1NHFm0N5bzNtxqnSXZeW5A6uo6cfBouCjADGbL+GGWeDuS14D5DbkQyyPb
	 Vth1HZvW8pcKs16zNepUBxS4XgAH5qjl0pDm6zCxlDaqHO0rRh6PqkkNn2c+MpD7l0irK
	 IB+qCqu9LX9a+v/eSrPR3POEQBVIi2LM7N7eRNJeMvjx8+C85BCuKkxBQL7sTS5JrGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpWWEQWT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2BC606A31A
	for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 13:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpWWEQWT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95F511F000DA;
	Wed, 23 Dec 2026 13:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031419;
	bh=Hvlu4IdPwholkJRHy8QW30beV1eGNJQIGO4fnb4DNNs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YpWWEQWT9sTp0hxeSTazqVYokWeDLzkWYP0vMUNr3LlUwYN7qnYOCGjhJaoWndr/L
	 PO/+MRckOxsa20ttqZjn9hVtgWV/PQ4JiR8J9IdPnztfHpTQ9xEkRCCzPHeDwxfRUV
	 qwNVYEfBUixOxPQGErgWTN092pq/v2XCAD2CJVPp1cAvmM5NKDjvPmxBj5S0ORHSAs
	 cZaGCXAxJ2GjDs8MwlPpZXmZZg8A125b6NXHOcw6IGCv+10YyW9nKjncGGttZjeYrw
	 rt7/sYpQHS99HtPi6EkWQHCtCRYmSiBWrbwxtxXUVSXA5pJ7WPdNcmPslBLEA9lhVM
	 KzjE9sJO12Xkw==
Message-ID: <sashiko-outbox-286216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] arm64: errata: Add Cortex-A720AE 4679312
 workaround
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ping Li" <leeonion.muyu@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <342d7c7b32982c714a2f75507451c29a8626351a.1798027350.git.leeonion.muyu@gmail.com>
References: <20261223021822.934843-1-leeonion.muyu@gmail.com>
 <cover.1798027350.git.leeonion.muyu@gmail.com>
 <342d7c7b32982c714a2f75507451c29a8626351a.1798027350.git.leeonion.muyu@gmail.com>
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
Date: Wed, 23 Dec 2026 13:10:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: arm_spe: unconditional this_cpu_has_cap() in
  arm_spe_pmu_start()
- [Low] perf: arm_spe: arm_spe_pmu_start() sets FE/FnE before masking
  filter regs
--

commit 20198e6a35a0f2a464f4c09c3fb5c8cd7677759b
Author: Ping Li <leeonion.muyu@gmail.com>

arm64: errata: Add Cortex-A720AE 4679312 workaround

This commit adds an erratum workaround for Cortex-A720AE r0p0/r0p1 cores
where PMSEVFR_EL1[15:13] and PMSNEVFR_EL1[15:13] are writable instead of
RAZ/WI.  It folds those bits into the SPE PMU's probed RES0 mask and masks
them off before writing either event filter register.

> diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
> index 707778c67dab5..0f91f5191bedc 100644
> --- a/drivers/perf/arm_spe_pmu.c
> +++ b/drivers/perf/arm_spe_pmu.c

[ ... ]

> @@ -895,11 +898,18 @@ static void arm_spe_pmu_start(struct perf_event *ev=
ent, int flags)
>  	reg =3D arm_spe_event_to_pmsfcr(event);
>  	write_sysreg_s(reg, SYS_PMSFCR_EL1);
> =20
> +	/* Perf comes online before the dynamic SPE hotplug callback. */
> +	pmsevfr_res0 =3D READ_ONCE(spe_pmu->pmsevfr_res0);
> +	if (IS_ENABLED(CONFIG_ARM64_ERRATUM_4679312) &&
> +	    this_cpu_has_cap(ARM64_WORKAROUND_4679312))
> +		pmsevfr_res0 |=3D SPE_PMU_PMSEVFR_RESERVED;

[Severity: Medium]
Can this skip the this_cpu_has_cap() call when pmsevfr_res0 already has
SPE_PMU_PMSEVFR_RESERVED set?

arm_spe_pmu_start() runs via arm_spe_pmu_add() on every context switch into
an SPE-profiled task with interrupts disabled.  Unlike
cpus_have_final_cap(), this_cpu_has_cap() is an out-of-line call through
cpucap_ptrs[] to is_affected_midr_range(), reading MIDR_EL1 and REVIDR_EL1.

In the steady state, SPE_PMU_PMSEVFR_RESERVED is already set in
spe_pmu->pmsevfr_res0 on both compliant and affected CPUs, making the OR a
no-op.  Checking (pmsevfr_res0 & SPE_PMU_PMSEVFR_RESERVED) !=3D
SPE_PMU_PMSEVFR_RESERVED first would avoid this overhead on the hot path.

>  	reg =3D arm_spe_event_to_pmsevfr(event);
> +	reg &=3D ~pmsevfr_res0;
>  	write_sysreg_s(reg, SYS_PMSEVFR_EL1);
> =20
>  	if (spe_pmu->features & SPE_PMU_FEAT_INV_FILT_EVT) {
>  		reg =3D arm_spe_event_to_pmsnevfr(event);
> +		reg &=3D ~pmsevfr_res0;
>  		write_sysreg_s(reg, SYS_PMSNEVFR_EL1);
>  	}

[Severity: Low]
Does the ARM SPE architecture treat programming PMSFCR_EL1.FE=3D1 with
PMSEVFR_EL1=3D0 (or PMSFCR_EL1.FnE=3D1 with PMSNEVFR_EL1=3D0) as discarding=
 all
samples or constrained unpredictable behavior?  This rests on an
architecture detail that this review could not confirm.

If so, an event created before a late-onlined Cortex-A720AE updates
spe_pmu->pmsevfr_res0 using only bits [15:13] will have SYS_PMSEVFR_EL1 or
SYS_PMSNEVFR_EL1 masked to zero here, while SYS_PMSFCR_EL1 keeps FE or FnE
set from the unmasked attr in arm_spe_event_to_pmsfcr().

Computing pmsevfr_res0 and the masked filter values before programming
SYS_PMSFCR_EL1, and clearing FE or FnE when the corresponding masked filter
register is zero, would keep SYS_PMSFCR_EL1 consistent with the hardware
filter registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798027350.gi=
t.leeonion.muyu@gmail.com?part=3D1
