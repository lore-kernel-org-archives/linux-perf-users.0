Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574739;
	b=3kEbspyHgRIn6EcMeaLn8v1nNnNGe3GiAN77UgxT65Op1OHin2WtUlhdNZH/QIfZEg1S
	 E+OOJFO4SVx/nxUcmSbGb9+/IbB69Qka10lG5FtH5oHJaBh+f0SyfOaP3iVaWAMVToerg
	 YsOzqFtb2bHr63sB0Hoe2LUuvXwZRcHCSmzMChKdkSHhjht3aw4BZ3rOg1tpOviwUeu0b
	 /sYjJAPekhnn7Dd9umdk0URywotsXgrdlohM1ktuvFbHiwJzGhGIk7CxGENfRosGOo1cL
	 5pPJER2hzZE5mUR9NCx9loM0n1tupu7U2HY7+C5BZFKEWqdIWCFkw257aVKeawma+Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LhA4esLJNe/3bzz4hJS/GYCKNRiVnpFFhaD/GIGMERQ=;
	b=5SAWLjGRhvWfomYdVr/NH2hDQaT/eFqlIAvlu0HKpvUIXcY0U0cf+C/qSWuXeQTRsNd8
	 FI0F1g71XBVPGmb0KXqfkNf2dHALV0DfSZ729Le6GzXfRBy15sdafnJYmQ8OY0ZPXBLqs
	 lxvZ99t1U5n8KT4swpcdxQVq3Vu+Mufqx95Dromzy4moZZPLTjJc256eN7LsEbg7dJrfF
	 NTum9qyftGFvU0SCCqoY+JUCxQkqyTYO5iyYMPrlvPE2M5kBGvuj46VDQtTEpqNEarEUy
	 vr3T59768zID2iOvRvm4aqR+iRFTNzGO2lblylPi+a/2B8onyrZoprbYXqWUBmXNtAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8PX6L8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34610606A31D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 06:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8PX6L8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CA6E1F000D9;
	Fri, 18 Dec 2026 06:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797574738;
	bh=LhA4esLJNe/3bzz4hJS/GYCKNRiVnpFFhaD/GIGMERQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F8PX6L8Awr7w7fjZ7lIsW/+mFyAhQzj0N22T/eNEVcBlConF64Y8AhR9n9GE1JmPm
	 /5sg8SjoEjDiOUgkao3Hrewbj6uV71hZpK6iqnc9yJhGjpSfOUuL0SYk9vFPmheP5v
	 gt+1LDRDycjUl9gDHXhf6wRg98qRyCF7zQMsW5LtMyEYqkZcCthoZRbi28b0mAYRb4
	 2XUKezglBVR5zUTsIbU2wbnTyZx4UvvDsTds6dzawuLdHhVx2wHN2lq4YdLuRF8rSP
	 lxGqXxtGYRtGDZcq1uWqJHTIzqB9qXYsgffIpsHA73FGvw5YSQuMZG6yWha1pl22Rs
	 5tih67Nyn/aAA==
Message-ID: <sashiko-outbox-276819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/arm_cspmu: nvidia: Reserve TGT address filters
 at add
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218060817.419180-1-jiangtianfeng@linux.alibaba.com>
References: <20261218060817.419180-1-jiangtianfeng@linux.alibaba.com>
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
Date: Fri, 18 Dec 2026 06:18:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/arm_cspmu: reserve/release_ev_filter() run on dedicated
  cycle events
--

commit c43ae9c0c3de38316156116daca5a7d50a7f3c65
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

perf/arm_cspmu: nvidia: Reserve TGT address filters at add

This commit adds optional reserve_ev_filter and release_ev_filter
callbacks to arm_cspmu_impl_ops and uses them in the NVIDIA pcie_tgt
backend so address-filter slots are reserved in arm_cspmu_add() and held
until arm_cspmu_del() instead of being allocated on every start.

> diff --git a/drivers/perf/arm_cspmu/arm_cspmu.c b/drivers/perf/arm_cspmu/=
arm_cspmu.c
> index 9f298ea1a9745..cef2085f9cf6a 100644
> --- a/drivers/perf/arm_cspmu/arm_cspmu.c
> +++ b/drivers/perf/arm_cspmu/arm_cspmu.c

[ ... ]

> @@ -948,6 +948,14 @@ static int arm_cspmu_add(struct perf_event *event, i=
nt flags)
>  	if (idx < 0)
>  		return idx;
> =20
> +	if (cspmu->impl.ops.reserve_ev_filter) {
> +		ret =3D cspmu->impl.ops.reserve_ev_filter(cspmu, event);
> +		if (ret) {
> +			clear_bit(idx, hw_events->used_ctrs);
> +			return ret;
> +		}
> +	}
> +
>  	hw_events->events[idx] =3D event;
>  	hwc->idx =3D to_phys_idx(cspmu, idx);
>  	hwc->extra_reg.idx =3D idx;
> @@ -971,6 +979,9 @@ static void arm_cspmu_del(struct perf_event *event, i=
nt flags)
> =20
>  	arm_cspmu_stop(event, PERF_EF_UPDATE);
> =20
> +	if (cspmu->impl.ops.release_ev_filter)
> +		cspmu->impl.ops.release_ev_filter(cspmu, event);
> +
>  	hw_events->events[idx] =3D NULL;
> =20
>  	clear_bit(idx, hw_events->used_ctrs);

[Severity: Low]
Should reserve_ev_filter() and release_ev_filter() be skipped when
idx =3D=3D cspmu->cycle_counter_logical_idx?

arm_cspmu_start() only calls set_ev_filter() for regular counters and
dispatches dedicated cycle-counter events to set_cc_filter().  Calling
reserve_ev_filter() and release_ev_filter() unconditionally breaks that
symmetry, so backends assuming it could reserve filters for cycle events.

Without that check in the core, pcie_tgt_pmu_reserve_ev_filter() has to
inspect cspmu->pmcfgr & PMCFGR_CC and duplicate arm_cspmu_get_event_idx()
via a forward declaration.  Gating both callbacks on
idx !=3D cspmu->cycle_counter_logical_idx keeps the API consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218060817.4191=
80-1-jiangtianfeng@linux.alibaba.com?part=3D1
