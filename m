Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987922;
	b=Nne+j2Sdxjuw2fv7UlVQnMkh3IrJu8ObID+G1k3ntohSDWjrGefEhjbT0Hp6Pugqz5/U
	 /If1WsB2pfQ1Ib5W6pijz0UNwhEsP0GfxgRw0CclfT5sBJimrDhxPC9U3tx/B3NIjKifY
	 JBYH88IJqdluUOSQsB7ka+NuodUGSfFbVx/6+4Xfy/lagc4EEPCp+3rZ7zERowSHxCygJ
	 HBoBYI3OpNujC0IvmzhPWCF4gWLFdDNR7mB7mLTczU5yYti3TgkefDup6sltNOAdYxA73
	 K3grD3NR756ntXNPWn/P3mx6PvDy1Bju72a/o/byABkq9x9atI/sFWZfoP9TEFkgK/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HTv9OxIoyUrQQCSEOYK6qgbn+K2rP+kcW1PdSjJcitI=;
	b=N2fuUx8aPxvJPnSyABgPaEWzyIOzhQwnGi56nOjif3UVej3xS2T+9MMNPZ/EaIYV/d5g
	 9Wl4rR77mhcY3EezEkx/XzJWu4mBD+b2PM3SDT6XXm6D9E6aoNUdVtgQOMYdC+FHDjZO6
	 4l6khcRkuAXKwWEeKeG54SF95OCjhr5qZ533id/lUzcn/pn8Zrr6rkTHoyelGxjONkceQ
	 4QwbquqQdsObac2HudoH7RDDMVvfdh62db9tYR+m7WmIjoZM0boLSj3EvGp2hX2+6PWbV
	 wkc8mKR4fBk/EsJe9uorMI/4wQX1mwnG6Rj/MuI86oJU0WKRCFAz4GXOxVY1v6WBmug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouAkMf1x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA78606A31A;
	Fri, 11 Dec 2026 11:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouAkMf1x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D38C1F0092B;
	Fri, 11 Dec 2026 11:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987921;
	bh=HTv9OxIoyUrQQCSEOYK6qgbn+K2rP+kcW1PdSjJcitI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ouAkMf1xepkQxFtxAJ15l9ifiZhGhcFPJ5QeDqDRvqXLV8+4l+pNCH57EFzVEu5gu
	 fR/p1aRoYpZt7PufTOEAG95Kn4AvvUccIv3lc2W3Bj1u2MN9rA57sUn6wUmp1dg9/4
	 tg8ccp9wjwZ555OdV/5jIqOQqn1P7nEr40l0msQ4YmYxuHsuSL/xDuFvtRgr+EioX4
	 19R35kbnb1dONaWLijm884c77AuGC4UtQrT71RuGJwygBpMT3tEikG/kvusdjDOsL9
	 PSioQ5/TlFV3kW6QGEXN6A7wgIuxy3HM54Td2R19Sj1vecqMm7DUk2Qu/oGE4KDfc8
	 zd40B6Fql0qBQ==
Message-ID: <sashiko-outbox-263247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 05/10] RISC-V: perf: Skip PMU SBI extension when not
 implemented
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-counter_delegation-v10-5-f1cf3eba83ab@meta.com>
References: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
 <20261211-counter_delegation-v10-5-f1cf3eba83ab@meta.com>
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
Date: Fri, 11 Dec 2026 11:18:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] perf: riscv: unprivileged exclude_kernel bypass in
  get_deleg_priv_filter_bits()
- [Medium] perf/riscv: rvpmu_sbi_event_map() accepts firmware events
  without SBI PMU
- [Medium] perf/riscv: rvpmu_check_std_events() races with delegated
  counters in hybrid
- [Medium] perf/riscv: unvalidated SBI event maps mislead KVM when SBI
  PMU is absent
--

commit cd216aef2912c4681effb57d0241440d6cfc052b
Author: Charlie Jenkins <thecharlesjenkins@gmail.com>

RISC-V: perf: Skip PMU SBI extension when not implemented

This commit gates sbi_v2_available and sbi_v3_available on
sbi_probe_extension(SBI_EXT_PMU), skips boot-time standard event checks
and firmware counter reads when SBI PMU is unavailable, and returns
-ENOENT from rvpmu_sbi_ctr_get_idx() in that case.

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index 4e34eac26c673..49091e60edc57 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -521,27 +521,32 @@ static void rvpmu_sbi_check_event(struct sbi_pmu_ev=
ent_data *edata)
>  	}
>  }
> =20
> -static void rvpmu_sbi_check_std_events(struct work_struct *work)
> +static void rvpmu_check_std_events(struct work_struct *work)
>  {
>  	int ret;
> =20
> -	if (sbi_v3_available) {
> -		ret =3D pmu_sbi_check_event_info();
> -		if (ret)
> -			pr_err("pmu_sbi_check_event_info failed with error %d\n", ret);
> -		return;
> -	}
> +	if (riscv_pmu_sbi_available()) {
> +		if (sbi_v3_available) {
> +			ret =3D pmu_sbi_check_event_info();
> +			if (ret)
> +				pr_err("pmu_sbi_check_event_info failed with error %d\n", ret);
> +			return;
> +		}
> =20
> -	for (int i =3D 0; i < ARRAY_SIZE(pmu_hw_event_sbi_map); i++)
> -		rvpmu_sbi_check_event(&pmu_hw_event_sbi_map[i]);
> +		for (int i =3D 0; i < ARRAY_SIZE(pmu_hw_event_sbi_map); i++)
> +			rvpmu_sbi_check_event(&pmu_hw_event_sbi_map[i]);
> =20
> -	for (int i =3D 0; i < ARRAY_SIZE(pmu_cache_event_sbi_map); i++)
> -		for (int j =3D 0; j < ARRAY_SIZE(pmu_cache_event_sbi_map[i]); j++)
> -			for (int k =3D 0; k < ARRAY_SIZE(pmu_cache_event_sbi_map[i][j]); k++)
> -				rvpmu_sbi_check_event(&pmu_cache_event_sbi_map[i][j][k]);
> +		for (int i =3D 0; i < ARRAY_SIZE(pmu_cache_event_sbi_map); i++)
> +			for (int j =3D 0; j < ARRAY_SIZE(pmu_cache_event_sbi_map[i]); j++)
> +				for (int k =3D 0; k < ARRAY_SIZE(pmu_cache_event_sbi_map[i][j]); k++)
> +					rvpmu_sbi_check_event(&pmu_cache_event_sbi_map[i][j][k]);

[Severity: Medium]
Can rvpmu_check_std_events() race with delegated hardware counters on hybrid
systems that implement both counter delegation and pre-v3.0 SBI PMU?

On a hybrid system, rvpmu_deleg_find_ctrs() populates cmask[0] with delegat=
ed
S-mode hardware counter bits, and rvpmu_device_probe() calls
perf_pmu_register() before scheduling check_std_events_work.  Because
rvpmu_cdeleg_event_map() does not flush check_std_events_work, userspace can
start a delegated counter while rvpmu_sbi_check_event() is issuing
SBI_EXT_PMU_COUNTER_CFG_MATCH and SBI_EXT_PMU_COUNTER_STOP on cmask[0]:

kworker                           CPU1
rvpmu_check_std_events()          perf_event_open()
  rvpmu_sbi_check_event()           rvpmu_cdeleg_event_map()
                                    ... -> starts delegated counter N
    pmu_sbi_ctr_cfg_match(...)
    sbi_ecall(..., COUNTER_STOP,
              N, 0x1, RESET)      <-- resets active delegated counter

Because S-mode delegation bypasses SBI counter allocation, M-mode has no
record that counter N is active and can reprogram, stop, or reset it.  Shou=
ld
this guard also require !riscv_pmu_cdeleg_available()?

> +	} else {
> +		DO_ONCE_LITE_IF(1, pr_info,
> +				"Boot time config matching not required for smcdeleg\n");
> +	}
>  }

[Severity: Medium]
Does skipping validation here leave pmu_hw_event_sbi_map and
pmu_cache_event_sbi_map with stale positive event_idx values that mislead K=
VM
guests?

On a counter-delegation-only host with Sscofpmf and no SBI PMU, KVM's
kvm_riscv_vcpu_pmu_event_info() calls riscv_pmu_get_event_info() to answer
SBI_EXT_PMU_EVENT_GET_INFO queries and marks any event with a positive retu=
rn
value as supported.  Because riscv_pmu_get_event_info() reads those unpruned
SBI maps without checking riscv_pmu_sbi_available() or the vendor delegation
tables, KVM advertises all standard hardware, cache, and firmware events as
supported even when the host cannot monitor them.

With sbi_v3_available also false without SBI PMU, riscv_pmu_get_event_info()
rejects 56-bit raw v2 events even though counter delegation supports them.

[ ... ]

> @@ -740,6 +745,9 @@ static int rvpmu_sbi_ctr_get_idx(struct perf_event *e=
vent)
> =20
>  	cflags =3D rvpmu_sbi_get_filter_flags(event);

[Severity: High]
Can unprivileged userspace bypass exclude_kernel on the counter-delegation
path via attr.config1?

In get_deleg_priv_filter_bits() (introduced in commit "RISC-V: perf:
Implement supervisor counter delegation support"),
RISCV_PMU_CONFIG1_GUEST_EVENTS is read from user-controlled attr.config1
without checking that the event is an in-kernel KVM event:

drivers/perf/riscv_pmu_sbi.c:get_deleg_priv_filter_bits() {
	if (event->attr.config1 & RISCV_PMU_CONFIG1_GUEST_EVENTS)
		guest_events =3D true;
	if (event->attr.exclude_kernel)
		priv_filter_bits |=3D guest_events ? HPMEVENT_VSINH : HPMEVENT_SINH;
	if (guest_events && event->attr.exclude_hv)
		priv_filter_bits |=3D HPMEVENT_SINH;
}

SYSCALL_DEFINE5(perf_event_open) only checks perf_allow_kernel() when
!attr.exclude_kernel.  An unprivileged user under default
kernel.perf_event_paranoid =3D 2 can pass exclude_kernel =3D 1, exclude_hv =
=3D 0,
exclude_host =3D 0, and config1 =3D RISCV_PMU_CONFIG1_GUEST_EVENTS, which m=
aps
exclude_kernel to HPMEVENT_VSINH and leaves HPMEVENT_SINH clear, allowing
host S-mode (kernel) hardware events to be counted without CAP_PERFMON or
PERF_SECURITY_KERNEL approval.

> =20
> +	if (!riscv_pmu_sbi_available())
> +		return -ENOENT;

[Severity: Medium]
Should !riscv_pmu_sbi_available() also be checked in rvpmu_sbi_event_map() =
so
unsupported firmware events fail at perf_event_open() time?

On a counter-delegation-only system without SBI PMU, a PERF_TYPE_RAW event
with bit 63 set routes through rvpmu_event_map() -> rvpmu_sbi_event_map() ->
riscv_pmu_get_event_info(), which returns a positive firmware event ID so
perf_event_open() succeeds.  Failing only here in rvpmu_sbi_ctr_get_idx()
causes event_sched_in() to treat -ENOENT as -EAGAIN and leave the event in
PERF_EVENT_STATE_INACTIVE, so merge_sched_in() sets msd->can_add_hw =3D 0
(blocking subsequent flexible hardware events in that pass) and continuously
arms the per-CPU multiplexing hrtimer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-counter_de=
legation-v10-0-f1cf3eba83ab@meta.com?part=3D5
