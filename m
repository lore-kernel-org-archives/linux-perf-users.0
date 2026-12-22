Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932993;
	b=xwNWI2cIGVyF0z9BbLt96jAnXBgFumrXFrBn1cCvBgZv7qJuL0GjXCcnL+xjeWFP/Kya
	 Hu2Vt/OzRvFFIu8ThVdqwQRmY3vUONkGD4FZCj9mAOp56aw19MKcNoZ0K5O47/k5aPjIb
	 4jaKySmfQC0N2qsM5yYSATo881HZJo1qR/A1PgIoMigvDolsaJB7X6RbL6mRAyPBz16PO
	 T1S1g1djmRCeiYkyg3CrBJ3onER08mGgoqi9vtgEUezNjoKpAN0LlChpb1k8hGWIGJLb6
	 mlyU2aIFJTolc5KIWD0YpTuxuIPH9rIKJK1UyHkeptG5hG0/L63wT9N5iRyxm/N0GHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932993;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CkmosCCBlsDDyI+WednAo8StbIKh0UE/40eBIB5k8Sc=;
	b=PClaJYOCnhtjH64d4gipJ4+d/cdXR6HMsN3g5DEtAFN2GATf0IDs9UPHTFPEFyItJAj4
	 SiDD/Jti0iP2Aj5ptmTZWd0nlMPuTXT+ID9K6TLNTIll6GpBeQSImuBskc7ojXTJsexq4
	 km/qinrchC5JqV90r0P15lvnwmMGZyIjGvDF3WXT9gccBuuexOEghCI+MGP+TK6NG5y+3
	 g8uUKtwufzWr4pO/C153CfoGocfibOp2Ajnq/66ZSi/e0PCD23r7Mm6asQyyohisyj8Fz
	 zCXWE75NfIclhJUKuIiIEJR0z0F9eChPcW38Va9quaECDFFERcZXFhuXGZie7BwjLCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QopVcv0n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA76E606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 09:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QopVcv0n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DD4C1F000DA;
	Tue, 22 Dec 2026 09:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932993;
	bh=CkmosCCBlsDDyI+WednAo8StbIKh0UE/40eBIB5k8Sc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QopVcv0n8/G4iqmcOqbMiwrtZX31pUp5VQ8EldidvyhVGPsaHY2CHmTQmsstlxLFc
	 U0WkAZcj6ww+LwIACR8aQg0vNKDQvAq+ahKpK0OqJwG6ZjAa5OBN1LLfWd6DlTE1on
	 IvWS49kqq+0Tu/A0yRMrmzqHmnSkAizJrjS55N24t+r2VlEAFdnKUo/WWpFmA7wFkl
	 mUX/Et0TOtNcYlO3Sp2cc71CvAL2gHQWOXhdg8cIHB79Nq9Ve69s8YO/9k6z86QLH6
	 Fkvq2y2j3Caen3CjXX7ZZ356EUUmHQsf8RSQ1GTgs9Hr757ZvX9sBz7uJXR4jJSecy
	 +jWFtdoyCsl9g==
Message-ID: <sashiko-outbox-284096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] drivers/perf: riscv: Fix legacy user access with
 counter delegation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-2-180055bed085@meta.com>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
 <20261222-riscv-pmu-cdeleg-fixes-v1-2-180055bed085@meta.com>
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
Date: Tue, 22 Dec 2026 09:49:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf/riscv: legacy counter pinning drops privilege filters
  without Smcntrpmf
- [Medium] perf: riscv: rvpmu_deleg_ctr_get_idx() pins KVM guest events
  in legacy mode
--

commit 3d6f3623a7d4c1d3050c7eac014f30071b0a1844
Author: Atish Patra <atish.patra@linux.dev>

drivers/perf: riscv: Fix legacy user access with counter delegation

This commit pins non-sampling legacy PERF_TYPE_HARDWARE cycles and
instructions events to the fixed CY and IR counters under counter
delegation, and restricts legacy user counter access to non-sampling
hardware cycles and instructions events.

Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index a04420677e1f7..ff332a6394410 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -1740,40 +1740,46 @@ static void write_deleg_hpmevent(int counter_idx,=
 uint64_t event_value, uint64_t
> =20
>  static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
>  {
> -	struct hw_perf_event *hwc =3D &event->hw;
>  	struct riscv_pmu *rvpmu =3D to_riscv_pmu(event->pmu);
>  	struct cpu_hw_events *cpuc =3D this_cpu_ptr(rvpmu->hw_events);
> -	unsigned long hw_ctr_max_id;
> -	u64 priv_filter;
> -	int idx;
> +	u64 priv_filter =3D get_deleg_priv_filter_bits(event);
> +	u32 avail =3D cmask[0] & ~cpuc->used_hw_ctrs[0];
> +	int idx =3D -1;
> =20
>  	if (!is_sampling_event(event)) {
> -		idx =3D get_deleg_fixed_hw_idx(cpuc, event);
> -		if (idx =3D=3D 0 || idx =3D=3D 2) {
> -			/*
> -			 * Without smcntrpmf, the fixed counters can't honour exclude_*;
> -			 * use a programmable counter if any filtering was requested.
> -			 */
> -			if (riscv_isa_extension_available(NULL, SMCNTRPMF) ||
> -			    !get_deleg_priv_filter_bits(event))
> -				goto found_idx;
> +		/*
> +		 * In legacy mode, user space may read CY, TM and IR only
> +		 * (scounteren is 0x7), so counting cycles and instructions
> +		 * must use the fixed counters for rdpmc to work.
> +		 */
> +		if ((event->hw.flags & PERF_EVENT_FLAG_LEGACY) &&
> +		    event->attr.type =3D=3D PERF_TYPE_HARDWARE) {
> +			if (event->attr.config =3D=3D PERF_COUNT_HW_CPU_CYCLES)
> +				idx =3D 0; /* CY counter */
> +			else if (event->attr.config =3D=3D PERF_COUNT_HW_INSTRUCTIONS)
> +				idx =3D 2; /* IR counter */
> +			if (idx >=3D 0) {
> +				if (!(avail & BIT(idx)))
> +					return -ENOENT;
> +				goto found;
> +			}
> +		}
> +
> +		if (!priv_filter || riscv_isa_extension_available(NULL, SMCNTRPMF)) {
> +			idx =3D get_deleg_fixed_hw_idx(cpuc, event);
> +			if (idx =3D=3D 0 || idx =3D=3D 2)
> +				goto found;
>  		}
>  	}

[Severity: Medium]
Does jumping directly to found here drop privilege-mode filters when
Smcntrpmf is unavailable?

Counter delegation does not require Smcntrpmf, and without it
write_deleg_hpmevent() returns early for fixed counters CY and IR,
ignoring priv_filter.  Under kernel.perf_user_access=3D2, counting cycles
or instructions with exclude_kernel silently counts kernel mode as well.

If the legacy branch falls back to a programmable counter when
priv_filter is set without Smcntrpmf, rvpmu_event_mapped() and
rvpmu_event_unmapped() also need to withhold PERF_EVENT_FLAG_USER_READ_CNT
for those events so rdpmc does not trap with SIGILL under scounteren 0x7.

[Severity: Medium]
Can KVM guest events also enter this legacy pinning branch?

rvpmu_event_init() sets PERF_EVENT_FLAG_LEGACY on all events under
kernel.perf_user_access=3D2, including KVM guest events
(RISCV_PMU_CONFIG1_GUEST_EVENTS) that userspace never mmaps.

On hosts with hpm_width < 63, a guest can start a programmable virtual
counter at 1ULL << (hpm_width + 1) and reconfigure it for cycles or
instructions via SBI_PMU_CFG_FLAG_SKIP_MATCH, making
kvm_pmu_get_sample_period() return 0 and create a non-sampling event.

Such a guest event then fails with -ENOENT if CY or IR is busy instead
of falling back to a programmable counter, or without Smcntrpmf drops
exclude_host and exclude_hv and counts host and hypervisor execution.
Excluding RISCV_PMU_CONFIG1_GUEST_EVENTS here would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-riscv-pmu-=
cdeleg-fixes-v1-0-180055bed085@meta.com?part=3D2
