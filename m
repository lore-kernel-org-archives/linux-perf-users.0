Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933004;
	b=cYDFTHC4CxYepXSIW6LyaDSvDmNwu9JSjeEsU29MIe9wHydN81878BOmFzkG4V6jQNSa
	 vh14Ii+pFocuvs7SiRlYsg7aWfzHk42hjBI8MhWbEX74fap6nlkjQVzWSlY1f5cI7MZp1
	 eSFDkQxnn7X9+VIznHmumUlOWkrplai3XBAyVxwHnvcVH7HS3FrFLxjl3fUBjbQtH3Lxy
	 s1pjaJa3eG3IVzxINuK/eeCegKXHHcZfMFFS9NRtE2NsBbcxjTvrdBoIM95dySV6Mxlwr
	 09+FhYPWIqTHiJNU/AFEyDbyzebEKfgiAIxenEDBv0E+L6g4DNMyh/0Lin+EjTtPBCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zTRoan1DkY7wEnyM2g/WxhGNpe3Xo7HeQrmm9yyTwSw=;
	b=SsR7MAN/R5YqXSaFRj8NnGx/7vq61s4CNngkZNl0gXhDvyCQMg4n8h+sfpS8keaTl2ib
	 vf/b9omWqo+Jmne59qm6ZUrq6I36K9ZuX7UyqHfH0QToabzna2GvwM9ckdNJVVksocsWx
	 6lqxUpa36mi5PMkgLEO5sIozB9jw/7aBVXSZyrBoCo1gm/JcmtPM6AhKb82e2fOCIZocw
	 uzLXTQyeWIdWmQo2U99YqShCmmPxXnzvPyX7HysgEB8StXyz+Z0clYofbi8fbTYVHAXhz
	 fJlca2f3PjMW6X1SzvWKIVyrbfZP+f+Xf17iU+B4MacuvlNnvudxccWH6SNX1RXSDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wg3H9LwU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CAA606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 09:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wg3H9LwU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097D11F000D9;
	Tue, 22 Dec 2026 09:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933004;
	bh=zTRoan1DkY7wEnyM2g/WxhGNpe3Xo7HeQrmm9yyTwSw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wg3H9LwUMKC+HNoiLwbREphPZdgZkAliDciBaG6i3zHNYtQsa6afueoNcYam9qtJb
	 UdlGs6wRe+RRBwYYBVuC8egdVmOdjwfPfSCuTJPPaoT3FeSHuDBdn38Hl+cNY66qQz
	 2wKVvhkeOa3nVhJ9h3e75OyH0akeARXt/5PzfeaMBd6qOUwcoIyDCG99JFYkXLbsOy
	 iEYthxR7IqkwCaXKAusECwq7zDiE4RMfITwPuDwlcMsJM9mm/uBiNQbMqO6fPBqaGi
	 TEilxCW6YKLrmOulLWhdF3wrNw/Q05BAgNtjDEPLq7yD1AieKEi6HmgxGkmQUQR1y6
	 vDN42V18/+tCw==
Message-ID: <sashiko-outbox-284097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] drivers/perf: riscv: Unify counter mask lookup and
 fixed-counter selection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-7-180055bed085@meta.com>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
 <20261222-riscv-pmu-cdeleg-fixes-v1-7-180055bed085@meta.com>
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
Date: Tue, 22 Dec 2026 09:50:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/riscv: legacy fast path in rvpmu_deleg_ctr_get_idx()
  drops priv_filter
--

commit 1b6198e08d43a669935c39f585e84672e1ef8ed7
Author: Atish Patra <atish.patra@linux.dev>

drivers/perf: riscv: Unify counter mask lookup and fixed-counter selection

This commit replaces get_deleg_fixed_hw_idx() and
get_deleg_next_hpm_hw_idx() with a single get_deleg_counterid_mask()
helper and unified counter selection logic in rvpmu_deleg_ctr_get_idx().

Link: https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index ef07538381693..102064800a0f6 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c

[ ... ]

> @@ -1792,37 +1729,42 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_ev=
ent *event)
>  	struct cpu_hw_events *cpuc =3D this_cpu_ptr(rvpmu->hw_events);
>  	u64 priv_filter =3D get_deleg_priv_filter_bits(event);
>  	u32 avail =3D cmask[0] & ~cpuc->used_hw_ctrs[0];
> +	u32 ctr_mask =3D get_deleg_counterid_mask(event);
>  	int idx =3D -1;
> =20
> -	if (!is_sampling_event(event)) {
> -		/*
> -		 * In legacy mode, user space may read CY, TM and IR only
> -		 * (scounteren is 0x7), so counting cycles and instructions
> -		 * must use the fixed counters for rdpmc to work.
> -		 */
> -		if ((event->hw.flags & PERF_EVENT_FLAG_LEGACY) &&
> -		    event->attr.type =3D=3D PERF_TYPE_HARDWARE) {
> -			if (event->attr.config =3D=3D PERF_COUNT_HW_CPU_CYCLES)
> -				idx =3D 0; /* CY counter */
> -			else if (event->attr.config =3D=3D PERF_COUNT_HW_INSTRUCTIONS)
> -				idx =3D 2; /* IR counter */
> -			if (idx >=3D 0) {
> -				if (!(avail & BIT(idx)))
> -					return -ENOENT;
> -				goto found;
> -			}
> -		}
> -
> -		if (!priv_filter || riscv_isa_extension_available(NULL, SMCNTRPMF)) {
> -			idx =3D get_deleg_fixed_hw_idx(cpuc, event);
> -			if (idx =3D=3D 0 || idx =3D=3D 2)
> -				goto found;
> +	/*
> +	 * In legacy mode, user space may read CY, TM and IR only
> +	 * (scounteren is 0x7), so counting cycles and instructions
> +	 * must use the fixed counters for rdpmc to work.
> +	 */
> +	if (!is_sampling_event(event) &&
> +	    (event->hw.flags & PERF_EVENT_FLAG_LEGACY) &&
> +	    event->attr.type =3D=3D PERF_TYPE_HARDWARE) {
> +		if (event->attr.config =3D=3D PERF_COUNT_HW_CPU_CYCLES)
> +			idx =3D 0; /* CY counter */
> +		else if (event->attr.config =3D=3D PERF_COUNT_HW_INSTRUCTIONS)
> +			idx =3D 2; /* IR counter */
> +		if (idx >=3D 0) {
> +			if (!(avail & BIT(idx)))
> +				return -ENOENT;
> +			goto found;
>  		}
>  	}

[Severity: Medium]
Can this legacy path silently drop priv_filter when Smcntrpmf is absent?

On delegation hardware with Sscofpmf but without Smcntrpmf, opening a
non-sampling cycles or instructions event with exclude_* flags (such as
cycles:u) while kernel.perf_user_access is 2 jumps straight to found:
without checking for Smcntrpmf.  write_deleg_hpmevent() then returns early
without programming cyclecfg or instretcfg, so CY/IR counts all privilege
modes instead of failing or using a programmable counter.

Because rvpmu_event_init() latches PERF_EVENT_FLAG_LEGACY for the event's
lifetime, that event keeps returning unfiltered counts even after
kernel.perf_user_access is switched back to 0 or 1.  Gating this path on
!priv_filter || riscv_isa_extension_available(NULL, SMCNTRPMF) would
avoid bypassing the filter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-riscv-pmu-=
cdeleg-fixes-v1-0-180055bed085@meta.com?part=3D7
