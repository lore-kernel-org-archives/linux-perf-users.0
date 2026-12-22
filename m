Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932804;
	b=kcKPlCcnvYq3qyYRhcfXDAaYaHspq1OdXCrUFbwUARCSdOUH+D2Ek26wgJ5MLlFcq+Ju
	 yLmyO3voxOir1z+Q8sNi+BqUbMsyPYqkm/FHbq3RwdMbpvnQYIL67nWuNYi91Vi+WKPZc
	 8TathzyU2zcD3eWbGkjnjRdf6moY88ZljUIL0YTQ4wBtYquuiHRRrPtYlKOVFWBeyGnhD
	 vXmacFBVPcwhGP7LSIfmqhIcFXlp2mmZ6bSsMWh1BYkwYOcTQFCcPd2bwJ+knEpleaFu5
	 BLY6w+UNRODSqfMh+Qm1UZ5cCotUVidenPguLf0bTsZRX7ZXrEn+WKomvSiN39Yq/hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9RkABjZmBoZ2CSGzNT35lyVNDOfJU9cHAToMLdhX9hc=;
	b=UEy9uKCEIQx9HAk2wyZuSQIz1CcgbgpRoJHJo4UIKVwGuETwtV59ZdYBhbWPGAaIjmfV
	 m8TEWqSh7OaehCbDl6t9KJ4uG1Oygx26L12cImkmEfuIUB+upaBRUXyfIYNI2FWUg69CJ
	 J3xuI87AIX/nNu8SPpWPIcXm765bKqKGeg2V7wbHxyF4XQMznLhDZndt64EulZsLyf8OY
	 nPsQ1Rd4d5/jTuMRW/heiCXlHingm38DEpGuAne2bkpdYpoNhND7s9/rgbkH3xwfA+M/7
	 2+hQREvMQ0f50sX4Qa6fYzL89ac/1tyrv2md2Ap1tAQwa4507gPuPKzAEhr5Q4DRY9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKyReXA9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203DE606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 09:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKyReXA9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970161F000D9;
	Tue, 22 Dec 2026 09:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932803;
	bh=9RkABjZmBoZ2CSGzNT35lyVNDOfJU9cHAToMLdhX9hc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fKyReXA9BVBtNODNAGdd9NFmJYMJFSN7Wlp5dGwuOmsywJgpfO1GZg9MOHIaN+u9c
	 +Oe+1NcI488LYE6z/qR9mmnFl3qLpdY73ZlnWOu4i1nJIvetFMmL/BLY5vNub+WsCL
	 44Yw1rbOpDFShDcL2QJBfpdxS8gIIOkFOx0XpNWTFK+JM23RzkAkAvx6K+BjrbUHAD
	 IoeAdaSpFrvc976XpPCG3YeoGFy4WMgkWeHIY+g4HxPzVsTB2/cIiOOa7PhbPKXpZh
	 RMQlVpgrGUNS/uo62XlgtV6fjqetxfE8c56OiZnr1Kk9ziJ1OwwUauPQSsz8JYW+ZI
	 g2BxeUYN0Y/7g==
Message-ID: <sashiko-outbox-284094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] drivers/perf: riscv: Reprogram delegated counters
 after suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-5-180055bed085@meta.com>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
 <20261222-riscv-pmu-cdeleg-fixes-v1-5-180055bed085@meta.com>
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
Date: Tue, 22 Dec 2026 09:46:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf: riscv: rvpmu_deleg_ctr_get_idx() drops priv filters in
  legacy mode
--

commit e180ac06cbd06b104eb7af96202111e7b20f19eb
Author: Atish Patra <atish.patra@linux.dev>

drivers/perf: riscv: Reprogram delegated counters after suspend

This commit inhibits all delegated counters on CPU_PM_EXIT and
CPU_PM_ENTER_FAILED and reprograms each active delegated event's
hpmevent selector and privilege filters before restarting it.

Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index e97877b5c585d..7bde7190e8565 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
[ ... ]
> @@ -2049,6 +2057,9 @@ static int riscv_pm_pmu_notify(struct notifier_bloc=
k *b, unsigned long cmd,
>  			/*
>  			 * Restore and enable the counter.
>  			 */
> +			if (rvpmu_is_deleg_event(event))
> +				write_deleg_hpmevent(idx, event->hw.config,
> +						     get_deleg_priv_filter_bits(event));
>  			riscv_pmu_start(event, PERF_EF_RELOAD);
>  			break;
>  		default:

[Severity: Medium]
Can write_deleg_hpmevent() silently drop privilege filters for legacy
events on hardware without Smcntrpmf?

In commit "drivers/perf: riscv: Fix legacy user access with counter
delegation", rvpmu_deleg_ctr_get_idx() pins non-sampling legacy
PERF_TYPE_HARDWARE cycles and instructions onto fixed counters 0 and 2
and jumps directly to found, bypassing the Smcntrpmf check:

drivers/perf/riscv_pmu_sbi.c:rvpmu_deleg_ctr_get_idx() {
    ...
		if ((event->hw.flags & PERF_EVENT_FLAG_LEGACY) &&
		    event->attr.type =3D=3D PERF_TYPE_HARDWARE) {
			if (event->attr.config =3D=3D PERF_COUNT_HW_CPU_CYCLES)
				idx =3D 0; /* CY counter */
			else if (event->attr.config =3D=3D PERF_COUNT_HW_INSTRUCTIONS)
				idx =3D 2; /* IR counter */
			if (idx >=3D 0) {
				if (!(avail & BIT(idx)))
					return -ENOENT;
				goto found;
			}
		}

		if (!priv_filter || riscv_isa_extension_available(NULL, SMCNTRPMF)) {
    ...
}

Because write_deleg_hpmevent() returns early for fixed counters when
Smcntrpmf is absent, opening a non-sampling cycles or instructions event
with exclude_kernel under kernel.perf_user_access =3D 2 silently drops the
filter at allocation and on resume, counting across all privilege modes.

Should the legacy fast path also require
(!priv_filter || riscv_isa_extension_available(NULL, SMCNTRPMF))?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-riscv-pmu-=
cdeleg-fixes-v1-0-180055bed085@meta.com?part=3D5
