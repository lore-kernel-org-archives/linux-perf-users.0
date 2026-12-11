Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990493;
	b=cjmsbEjzG1iFJ8/2qZrPyjjivE9FbFYaMbzF5h1EP36uFXXIpl2MJQixmuBXVgi0I9f3
	 Wc3XFhIfInSJ95FmtcDlqtRj+DuseigJ+MNjnxWDlVEDOyIn3breAOl29NbWeRzhJ19yM
	 v3ELtlb7aO7pWYFgE0J1Jb3Y7h8Qvg4SWJPGZL8IzbTLAq0++PsXS+oh7z3jc6IFrKClE
	 8IJqVXnX7f9nJQdKPpfSAlmFaTq3ytfmeNRNLZ37FhXADqDy1SNkxQ3nHC2Y3j6WCxMOX
	 2nzj/2uwqNgKmIEN41cn3AENJ+l1dZ3P+1XgkfnopJ/RVFWX+nSfCv6dLXtEbKW0SGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QsTvQVbjLG9r1pQ4flViZN7wa5vSOYkXfbgLlN26vYw=;
	b=vmWlhWJ3F510DaqfObB9ox1gbwDB1FXtYLrMZSHeOxkT1EFuiUlf/Wf8rqzDDtmIVxgg
	 KboL5ZLS8RqKww1Ak4iqGoRPL/aUyF2RjroIYkowVNEIr7+3q0LmnIGXQSnwDo4OeOjdV
	 9wT3vh1+tx3wyIqGRhe4lB1bcqOS2loGgPJhec1yy/AZzaiuDIm8QSvB84zgijh/RJtrC
	 +sd3OaFTDNOQWDHJcB529Z8R8bgCtzMkzXQI6NVlDoQ2a1YxOKlPxhNAp51mgTgq3joS2
	 eJOmQXc0zFY8JTTxdb+IDF4G+Pc/EvDZ1bSS304I1tGiMG3EkswRgHN4EBKld0BIXTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLLxsNJ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24296606A31A;
	Fri, 11 Dec 2026 12:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLLxsNJ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5C8A1F0092B;
	Fri, 11 Dec 2026 12:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990493;
	bh=QsTvQVbjLG9r1pQ4flViZN7wa5vSOYkXfbgLlN26vYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eLLxsNJ4V5IjrRQe3TRDtEDV6jWmsdyWOPB7dFjHYsO61i2OVdSAmiVrAvzFkeAaT
	 Sw2hErOt6/J/bjbxSftJBf74lU4sOUfSEOrBDK5CbqCKj5C4NbJLLF7aCMlSdJADWq
	 TJQV4eFabuziUVeg/XabgE1I5wv69WGM8f6r1YxQlxbWSETDudPq8P0f+2azXjM363
	 dtT6kMNN/pzzie6JSyICzCGHRG/3f8oqSSnKJG7NQNiPXAZ9fHypXE4uTHF16iEEYC
	 puqlD1bmWXB4xN3R8ImK6ZuvY1L5jmBaL1Oh04kDE4fFgPHYk7WN67+r+rHqckCSdo
	 JIVnECgp374Kw==
Message-ID: <sashiko-outbox-263325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 08/10] RISC-V: perf: Add Qemu virt machine events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-counter_delegation-v10-8-f1cf3eba83ab@meta.com>
References: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
 <20261211-counter_delegation-v10-8-f1cf3eba83ab@meta.com>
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
Date: Fri, 11 Dec 2026 12:01:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: riscv: get_deleg_fixed_hw_idx() honors config2 on
  legacy events
- [Medium] perf: riscv: rvpmu_deleg_ctr_get_idx() breaks legacy
  userspace reads
--

commit cdf7787c19a39666d24731782baf4701048c9355
Author: Atish Patra <atish.patra@linux.dev>

RISC-V: perf: Add Qemu virt machine events

This commit adds QEMU virt vendor IDs and registers its legacy hardware
and cache perf events in pmu_vendor_events_table for counter delegation.

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index c88b53d09acc5..546f0912412af 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c

[ ... ]

> @@ -488,7 +489,45 @@ struct riscv_vendor_pmu_events {
>  	  .hw_event_map =3D _hw_event_map, .cache_event_map =3D _cache_event_ma=
p, \
>  	  .attrs_events =3D _attrs },
> =20
> +/* QEMU virt PMU events */
> +static const struct riscv_pmu_event qemu_virt_hw_event_map[PERF_COUNT_HW=
_MAX] =3D {
> +	PERF_MAP_ALL_UNSUPPORTED,
> +	[PERF_COUNT_HW_CPU_CYCLES]		=3D {0x01, 0xFFFFFFF8},
> +	[PERF_COUNT_HW_INSTRUCTIONS]		=3D {0x02, 0xFFFFFFF8}
> +};

[Severity: Medium]
Does mapping cycles and instructions to programmable counters only
(0xFFFFFFF8) break userspace counter reads under kernel.perf_user_access =
=3D 2
(SYSCTL_LEGACY)?

In legacy mode CSR_SCOUNTEREN is set to 0x7 (counters 0..2 only).
rvpmu_event_mapped() sets PERF_EVENT_FLAG_USER_READ_CNT for cycles and
instructions without updating CSR_SCOUNTEREN, and rvpmu_ctr_start() skips
rvpmu_set_scounteren() when PERF_EVENT_FLAG_USER_ACCESS is not set.

Unlike rvpmu_sbi_ctr_get_idx(), rvpmu_deleg_ctr_get_idx() has no
PERF_EVENT_FLAG_LEGACY handling to force fixed counter 0 or 2.  With
attr.config2 =3D=3D 0, get_deleg_fixed_hw_idx() returns -EINVAL and
get_deleg_next_hpm_hw_idx() allocates a programmable counter (idx >=3D 3).

arch_perf_update_userpage() then advertises cap_user_rdpmc =3D 1 with
index >=3D 4 (hpmcounter3+), causing userspace to trap with SIGILL when
reading the counter.  Should rvpmu_deleg_ctr_get_idx() handle
PERF_EVENT_FLAG_LEGACY like rvpmu_sbi_ctr_get_idx()?

> +
> +static const struct riscv_pmu_event qemu_virt_cache_event_map[PERF_COUNT=
_HW_CACHE_MAX]
> +						[PERF_COUNT_HW_CACHE_OP_MAX]
> +						[PERF_COUNT_HW_CACHE_RESULT_MAX] =3D {
> +	PERF_CACHE_MAP_ALL_UNSUPPORTED,
> +	[C(DTLB)][C(OP_READ)][C(RESULT_MISS)]	=3D {0x10019, 0xFFFFFFF8},
> +	[C(DTLB)][C(OP_WRITE)][C(RESULT_MISS)]	=3D {0x1001B, 0xFFFFFFF8},
> +
> +	[C(ITLB)][C(OP_READ)][C(RESULT_MISS)]	=3D {0x10021, 0xFFFFFFF8},
> +};

[Severity: Medium]
Can userspace bypass the 0xFFFFFFF8 counterid_mask here by passing a
non-zero attr.config2 on a PERF_TYPE_HW_CACHE or PERF_TYPE_HARDWARE event?

Now that pmu_vendor_events_table is populated, rvpmu_cdeleg_event_map()
accepts legacy events without checking attr.config2 (only PERF_TYPE_RAW
does).  For non-sampling events, get_deleg_fixed_hw_idx() then picks
fixed counter 0 or 2 from attr.config2, ignoring attr.type and the mask.

Passing config2 =3D 0x1 (RISCV_PMU_CYCLE_FIXED_CTR_MASK) on dTLB-load-misses
assigns fixed counter 0 instead of a programmable counter, silently
counting cycles (and writing 0x10019 into mcyclecfg when Smcntrpmf is
present).

Conversely, get_deleg_fixed_hw_idx() never consults the vendor table's
counterid_mask for PERF_TYPE_HARDWARE events, so vendor tables cannot
select fixed counters that way.  Should rvpmu_cdeleg_event_map() reject
non-zero config2 for legacy events?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-counter_de=
legation-v10-0-f1cf3eba83ab@meta.com?part=3D8
