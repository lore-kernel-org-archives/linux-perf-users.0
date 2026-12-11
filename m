Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989015;
	b=y0ZD+bGEoxx9e8H8NwrbyCpCTe593BfuUA8+cHMb4fZqmSAiyqEV481rsyG322oozfwa
	 30eV2GeL0JYDgW9UDiH2CbkoIcQdkDDYKQipUsamnmyLcGia6U/7Ky1mKN8dULYsIG9bG
	 hYmKLTCcg30QgYf4X/AXMgvcN09Jfrrl3GzRfPylzoIEjRBvFH8SHW3cOSQvL/CG7YgEJ
	 eteV5stzdpbUkZ7oJUQbSpJe6UK9ZI/6QDnaQwWDM0ThFT1sYnkTQwh6jcdOW+6PsywDW
	 +9GSe0p+iBfqhH3PT+oTSSuaJpnd+Ctfs455wkVSOvGwW/RAgRoLg23qNF4mgKCjYfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QEzE9AHxoFgSC9opN/shLlc3MQt2t8dtcGdJ88M7TfM=;
	b=a1b6LoBVTpym2ysoTx8cq93QVqNCb43J8UJSsIfPECOcE4RsrYToPwDWQvRh6ocRm/em
	 YLFAysRlETY5o9CPE89ec19NKSmWFDWSL6AoV51conxbrFWsBsQnrqVVIwXxQAKsI8+Yr
	 V4OjtY9KQAkUhRLpsaXz+e40hmaDVbVVcqfPA6n0lNY5sbZtAQO0K1kB/dK8GN/cGwD3t
	 fNX3uNkCgSyjd09SFn4R+wBPen4Swwciq0yZ8UEEHXszSqJveMtGxFZrMAhKCXL5xidsM
	 P/AJ0Fz29elUWFHq7/btS92xRAagyDWrsm8ia9Q/HOfYIqlN7b+GDdXKMh9jmWQjr9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mn3noi2t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A8F606A31A;
	Fri, 11 Dec 2026 11:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mn3noi2t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EC381F0093B;
	Fri, 11 Dec 2026 11:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989015;
	bh=QEzE9AHxoFgSC9opN/shLlc3MQt2t8dtcGdJ88M7TfM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mn3noi2t8IV0kq4C5RWTyVS+3INjIurzHAY5OwKT4y57Dl+PGvUQO0+S3PHotCraR
	 qQMPByX6KjYGmmzIWPtvj60UOCZZLxDhZR6UGsN1putg1Wxqmcfwbv4gsnJpAo0X7w
	 cqtlRJg63NPCREn4j5k0Y7s/MNPnBMMZxxTwYkDgf9SfslcbUxh1RQCUpyxtE+PJCV
	 CEJknbpg1UeqnyRXyyCZYRpVm+E35JM9F3FidLgSUCJ1GrPnOs5MhWlzxhpvVpMn+g
	 lbLPsaBRZfYHfH6v8QlLFRqGOvX1/v2XE91PnWP3kkGaed2orXjHonC+fqnSFW368h
	 kj9KWv7eQEPoQ==
Message-ID: <sashiko-outbox-263282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 06/10] RISC-V: perf: Use config2/vendor table for
 event to counter mapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-counter_delegation-v10-6-f1cf3eba83ab@meta.com>
References: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
 <20261211-counter_delegation-v10-6-f1cf3eba83ab@meta.com>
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
Date: Fri, 11 Dec 2026 11:36:54 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] perf/riscv: get_deleg_fixed_hw_idx() ignores vendor table and
  event type
- [High] perf/riscv: unvalidated config1 bypasses exclude_kernel in
  counter delegation
- [Medium] perf/riscv: broken KVM guest_events path in
  get_deleg_fixed_hw_idx()
- [Medium] perf/riscv: missing PERF_EVENT_FLAG_LEGACY handling causes
  rdpmc SIGILL
- [Medium] perf/riscv: write_deleg_hpmevent() gates RV32 fixed counter
  cfg on SSCOFPMF
- [Low] perf/riscv: get_deleg_fixed_hw_idx() accepts TIME bit and
  combined masks
- [Low] perf/riscv: write_deleg_hpmevent() writes WPRI bits of
  scyclecfg/sinstretcfg
--

commit bca593b3410ce6312c265d6e8f000a5944024208
Author: Atish Patra <atish.patra@linux.dev>

RISC-V: perf: Use config2/vendor table for event to counter mapping

This commit exposes counterid_mask via config2 for counter-delegated
RISC-V PMUs and updates get_deleg_fixed_hw_idx() and
get_deleg_next_hpm_hw_idx() to select fixed or programmable hardware
counters using config2 and the vendor event tables.

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index 49091e60edc57..5f97451d2fb3c 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c

[ ... ]

> @@ -1570,24 +1572,88 @@ static int rvpmu_deleg_find_ctrs(void)

[ ... ]

>  static int get_deleg_fixed_hw_idx(struct cpu_hw_events *cpuc, struct per=
f_event *event)
>  {
> -	return -EINVAL;
> +	bool guest_events =3D event->attr.config1 & RISCV_PMU_CONFIG1_GUEST_EVE=
NTS;
> +	int idx;
> +
> +	/* event_base is 0 on the delegation path; match via the original perf =
attrs. */
> +	if (guest_events) {
> +		if (event->attr.type !=3D PERF_TYPE_HARDWARE)
> +			return -EINVAL;
> +		if (event->attr.config =3D=3D PERF_COUNT_HW_CPU_CYCLES)
> +			idx =3D 0; /* CY counter */
> +		else if (event->attr.config =3D=3D PERF_COUNT_HW_INSTRUCTIONS)
> +			idx =3D 2; /* IR counter */
> +		else
> +			return -EINVAL;

[Severity: High]
Can unprivileged userspace set event->attr.config1 bit 0
(RISCV_PMU_CONFIG1_GUEST_EVENTS) to bypass exclude_kernel?

Neither rvpmu_cdeleg_event_map() nor rvpmu_event_init() restricts
RISCV_PMU_CONFIG1_GUEST_EVENTS to kernel-created KVM events.  When an
unprivileged user opens a perf event with exclude_kernel =3D 1 (passing
perf_allow_kernel() under default sysctl_perf_event_paranoid =3D 2),
exclude_host =3D 0, exclude_hv =3D 0, and config1 =3D 1,
get_deleg_priv_filter_bits() maps exclude_kernel to HPMEVENT_VSINH
instead of HPMEVENT_SINH, leaving host S-mode kernel counting enabled on
programmable counters and, via this path with SMCNTRPMF, on fixed
counters as well.

[Severity: Medium]
Can KVM ever reach this guest_events branch?

kvm_pmu_create_perf_event() always sets a non-zero attr->sample_period
from kvm_pmu_get_sample_period(), so is_sampling_event(event) is true
and rvpmu_deleg_ctr_get_idx() skips get_deleg_fixed_hw_idx() for every
KVM guest counter.  Meanwhile, unprivileged userspace can set
attr.config1 =3D RISCV_PMU_CONFIG1_GUEST_EVENTS on a non-sampling
PERF_TYPE_HARDWARE cycles or instructions event to enter this branch and
force fixed counter 0 or 2, bypassing vendor counterid_mask
restrictions.

> +	} else if (event->attr.config2 & ~GENMASK_ULL(MAX_FIXED_HW_CTR_ID, 0)) {
> +		return -EINVAL;
> +	} else if (event->attr.config2 & RISCV_PMU_CYCLE_FIXED_CTR_MASK) {
> +		idx =3D 0; /* CY counter */
> +	} else if (event->attr.config2 & RISCV_PMU_INSTRUCTION_FIXED_CTR_MASK) {
> +		idx =3D 2; /* IR counter */
> +	} else {
> +		return -EINVAL;
> +	}

[Severity: High]
Should the non-guest path here dispatch on event->attr.type and check
the vendor event table instead of unconditionally reading
event->attr.config2?

When a vendor table maps a PERF_TYPE_HARDWARE event exclusively to fixed
counter 0 or 2 (with attr.config2 =3D=3D 0), get_deleg_fixed_hw_idx()
returns -EINVAL; get_deleg_next_hpm_hw_idx() then strips bits 0..2 with
~0x7 before masking with current_pmu_hw_event_map[config].counterid_mask,
yielding 0 and failing with -ENOENT.

Conversely, because rvpmu_cdeleg_event_map() only validates attr.config2
for PERF_TYPE_RAW, userspace passing config2 =3D 0x1 or 0x4 on any
non-sampling PERF_TYPE_HARDWARE or PERF_TYPE_HW_CACHE event bypasses the
vendor table and silently binds it to fixed counter 0 or 2.

[Severity: Low]
Does checking ~GENMASK_ULL(MAX_FIXED_HW_CTR_ID, 0) and testing bits with
& accept invalid fixed-counter masks?

Because MAX_FIXED_HW_CTR_ID is 2, masks containing bit 1 (the read-only
TIME CSR) or both CY and IR (such as 0x3, 0x5, 0x6, or 0x7) pass the
check and silently pick counter 0 or 2 instead of matching exact single
fixed-counter masks (RISCV_PMU_CYCLE_FIXED_CTR_MASK or
RISCV_PMU_INSTRUCTION_FIXED_CTR_MASK).

[ ... ]

> @@ -1627,10 +1693,6 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_eve=
nt *event)
>  	u64 priv_filter;
>  	int idx;
> =20
> -	/*
> -	 * TODO: We should not rely on SBI Perf encoding to check if the event
> -	 * is a fixed one or not.
> -	 */
>  	if (!is_sampling_event(event)) {
>  		idx =3D get_deleg_fixed_hw_idx(cpuc, event);
>  		if (idx =3D=3D 0 || idx =3D=3D 2) {

[Severity: Medium]
Does rvpmu_deleg_ctr_get_idx() need to force fixed counters 0 and 2 for
PERF_EVENT_FLAG_LEGACY cycles and instructions events, as
rvpmu_sbi_ctr_get_idx() does?

Under kernel.perf_user_access=3D2 (SYSCTL_LEGACY), CSR_SCOUNTEREN is 0x7
and rvpmu_event_mapped() advertises cap_user_rdpmc =3D 1 for
PERF_EVENT_FLAG_LEGACY cycles and instructions events without enabling
programmable counter bits in CSR_SCOUNTEREN.  If a programmable counter
idx >=3D 3 is assigned here, userspace CSR reads trap with SIGILL.

[ ... ]

> @@ -1654,10 +1716,13 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_ev=
ent *event)
>  		goto out_err;
>  found_idx:
>  	priv_filter =3D get_deleg_priv_filter_bits(event);
> +	if (test_and_set_bit(idx, cpuc->used_hw_ctrs))
> +		goto out_err;
>  	write_deleg_hpmevent(idx, hwc->config, priv_filter);
> +	return idx;

[Severity: Medium]
On CONFIG_32BIT systems with SMCNTRPMF but without SSCOFPMF, will
write_deleg_hpmevent() ever write or clear scyclecfgh and sinstretcfgh?

Now that get_deleg_fixed_hw_idx() can return 0 or 2,
rvpmu_deleg_ctr_get_idx() and clear_deleg_hpmevent() call
write_deleg_hpmevent() for fixed counters whenever SMCNTRPMF is present,
but the upper 32-bit CSR write (where all Smcntrpmf inhibit bits reside
on RV32) is gated on SSCOFPMF:

drivers/perf/riscv_pmu_sbi.c:write_deleg_hpmevent() {
    ...
#if defined(CONFIG_32BIT)
	csr_indirect_write(CSR_SIREG2, SISELECT_SSCCFG_BASE, counter_idx,
			   hpmevent_value & 0xFFFFFFFF);
	if (riscv_isa_extension_available(NULL, SSCOFPMF))
		csr_indirect_write(CSR_SIREG5, SISELECT_SSCCFG_BASE, counter_idx,
				   hpmevent_value >> BITS_PER_LONG);
#else
    ...
}

Without SSCOFPMF, stale inhibit bits left in scyclecfgh/sinstretcfgh by
firmware or reset are never cleared, and exclude_* filters on
non-SSCOFPMF vendor IRQ paths are silently dropped.

[Severity: Low]
Does write_deleg_hpmevent() write non-zero values into reserved WPRI
bits of scyclecfg and sinstretcfg for fixed counters 0 and 2?

write_deleg_hpmevent() unconditionally computes
(event_value & ~HPMEVENT_MASK) | filter_bits | HPMEVENT_OF, setting
event selector bits from hwc->config and bit 63 (HPMEVENT_OF) on
scyclecfg/sinstretcfg, where Smcntrpmf only defines privilege inhibit
bits 62:58 and reserves bits 57:0 and 63 as WPRI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-counter_de=
legation-v10-0-f1cf3eba83ab@meta.com?part=3D6
