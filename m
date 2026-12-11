Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985320;
	b=SQLh7NLt5ilcERnXk5PoeuBPbht+qqX4Z6HHGdOzv3tnhGeVeQZb2cUZtHY+CLRdbNe/
	 7XouVWVQ8eYGkXDD4KsfTzKRANqdZoIISEoNPIN3pHuxAiyeYNqm6N6jldUeDnoWpt2j0
	 tusjOPBHb7U6Pw0wW6mLT0JTX5DeLDt0Y1osRCYDYoP2tjnOexfW23bab+pvsbj2UFZBV
	 yptxW8P9GacbGgsw7+NoyxH+4OgLz9Pt7v3RNynCrw+hPPRHC4CJmUE1ea00Yt+IZcxec
	 boxDu7bF/1Gj17ZChiCT/AfGVs2fhyGBYBdVQGd6S8UVj+RskTM3seivMrRYdLbUMZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HktJVVS3OK0askcManlV7iLXafe24YVbvUX9Z0ixkd8=;
	b=N3Q15AY1ZcJMe2/7BICSTS6bZiHHoMrPrSWozq0bCi5IJwDfIjCGV1u+ck1nT7ZdDIZz
	 /QAiPdmbx5aU33IHiaGvQbGC3umICm0cHfL3ocLU8D+PTdo5xUDwANHf2ryyCceO+YcAd
	 Z29bN8ih37bDrTw9Mi5d1gIhZFEnCQjoIdtp8ZjrvF9tIfEP29SN8Kj+C3ZVQDUPrUCGW
	 Q++m79C9ogozgWQSpfuCdZchgtVlXvP+JxG41kcwbTXb71io3tQ+k6J7EbMdkdKazPGpj
	 zpKQ9ouBXmDO2YMWT/0aUjHRinkhK54YAfRUv10dU2+7mEEPwZ8+rH/mZjxw3+f8Hpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vnos0qxr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA30606A31A;
	Fri, 11 Dec 2026 10:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vnos0qxr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3A11F0093B;
	Fri, 11 Dec 2026 10:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985319;
	bh=HktJVVS3OK0askcManlV7iLXafe24YVbvUX9Z0ixkd8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vnos0qxrUMPWbk9mwxw8HchqXzHu6Zay4eV7nc1lPp4QDYbDoyzLhe5WXsyjPryUD
	 5TR0cCHtoPPNBcOcxCLRqtbg2syFDyhsh8QI+vbThMZLPnqFextrvjauL0pltiOPD6
	 EOYnt1Pg4uIla4Gct5qsCc3mgnt7RcBS0kXJxNpyTa/bYODT2bv8hszUi9O5Bh3nq9
	 2UWADuD3kkbyTHueuRkvoDTwujnt8yaNpu4zGHwr4dQm0QjhL6Zfz6XVpTksJAXB69
	 QiXGOx7hVBBMh9eM/Yasno132p7fvnHAywYNElook0rUkv4ALQQ1Hw6HamihyR+tCR
	 3JHiyySNUZTKQ==
Message-ID: <sashiko-outbox-263110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 02/10] RISC-V: perf: Modify the counter discovery
 mechanism
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-counter_delegation-v10-2-f1cf3eba83ab@meta.com>
References: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
 <20261211-counter_delegation-v10-2-f1cf3eba83ab@meta.com>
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
Date: Fri, 11 Dec 2026 10:35:19 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf: riscv: rvpmu_device_probe() accepts zero counters and
  drops errno
- [Medium] perf: riscv: rvpmu_devinit() enables counter delegation while
  stubbed
- [Medium] perf: riscv: check_std_events_work probes SBI HW events in
  hybrid mode
- [Medium] perf/riscv: rvpmu_sbi_get_ctrinfo() drops SBI FW counters
  overlapping cmask
- [Low] perf: riscv: unreachable RISCV_MAX_COUNTERS clamp in
  rvpmu_device_probe()
--

commit e751008bc1582995feefe055e528b13678ad96c7
Author: Atish Patra <atish.patra@linux.dev>

RISC-V: perf: Modify the counter discovery mechanism

This commit adds static keys for SBI PMU and counter delegation availabilit=
y,
tracks SBI firmware counters in a separate bitmap, and updates counter
discovery and probe logging for hybrid counter delegation and SBI PMU
configurations.

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index 0509d31b5b744..468ea1961c6a4 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c

[ ... ]

> @@ -898,33 +918,44 @@ static int rvpmu_sbi_find_num_ctrs(void)
>  		return sbi_err_map_linux_errno(ret.error);
>  }
> =20
> -static int rvpmu_sbi_get_ctrinfo(int nctr, unsigned long *mask)
> +static u32 rvpmu_deleg_find_ctrs(void)
> +{
> +	/* TODO */
> +	return 0;
> +}
> +
> +static int rvpmu_sbi_get_ctrinfo(u32 nsbi_ctr, u32 *num_fw_ctr, u32 *num=
_hw_ctr)
>  {
>  	struct sbiret ret;
> -	int i, num_hw_ctr =3D 0, num_fw_ctr =3D 0;
> +	int i;
>  	union sbi_pmu_ctr_info cinfo;
> =20
> -	pmu_ctr_list =3D kzalloc_objs(*pmu_ctr_list, nctr);
> -	if (!pmu_ctr_list)
> -		return -ENOMEM;
> -
> -	for (i =3D 0; i < nctr; i++) {
> +	for (i =3D 0; i < nsbi_ctr; i++) {
>  		ret =3D sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_GET_INFO, i);
>  		if (ret.error)
>  			/* The logical counter ids are not expected to be contiguous */
>  			continue;
> =20
> -		set_bit(i, mask);
> -
>  		cinfo.value =3D ret.value;
> -		if (cinfo.type =3D=3D SBI_PMU_CTR_TYPE_FW)
> -			num_fw_ctr++;
> -		else
> -			num_hw_ctr++;
> -		pmu_ctr_list[i].value =3D cinfo.value;
> -	}
> +		if (cinfo.type =3D=3D SBI_PMU_CTR_TYPE_FW) {
> +			/* FW counters use SBI logical ids; skip any that collide */
> +			if (bitmap_read(cmask, i, 1)) {
> +				pr_warn_once("SBI firmware counter %d overlaps a delegated hardware =
counter, ignoring it\n",
> +					     i);
> +				continue;
> +			}
> =20
> -	pr_info("%d firmware and %d hardware counters\n", num_fw_ctr, num_hw_ct=
r);
> +			/* Track firmware counters in a different mask */
> +			bitmap_set(firmware_cmask, i, 1);
> +			pmu_ctr_list[i].value =3D cinfo.value;
> +			*num_fw_ctr =3D *num_fw_ctr + 1;

[Severity: Medium]
Can this discard valid SBI firmware counters when counter delegation is
enabled?

The SBI PMU specification does not require firmware counter logical IDs to
avoid delegated hardware counter indices (0..31).  An SBI implementation
that delegates hardware counters and only exposes firmware counters via SBI
PMU (or compacts sparse hardware counters before firmware counters, as KVM
does in kvm_riscv_vcpu_pmu_init()) will assign firmware counter IDs that
collide with cmask bits.  Because pmu_ctr_list[], firmware_cmask, and
cpuc->events[] index firmware counters by raw SBI logical ID in the same
0..63 namespace as cmask, every colliding firmware counter is dropped.

Decoupling the driver's internal firmware counter index from the SBI logical
counter ID when issuing SBI calls would avoid losing these counters.

> +		} else if (cinfo.type =3D=3D SBI_PMU_CTR_TYPE_HW &&
> +			   !riscv_pmu_cdeleg_available_boot()) {
> +			*num_hw_ctr =3D *num_hw_ctr + 1;
> +			bitmap_set(cmask, i, 1);
> +			pmu_ctr_list[i].value =3D cinfo.value;
> +		}

[Severity: Medium]
When counter delegation is enabled alongside SBI PMU, does
check_std_events_work still probe SBI hardware events using cmask?

rvpmu_device_probe() unconditionally schedules check_std_events_work after
perf_pmu_register(), and even after commit "RISC-V: perf: Skip PMU SBI
extension when not implemented" guards rvpmu_check_std_events() with
riscv_pmu_sbi_available(), it still runs in hybrid mode.  On SBI v0.3-v2.0
firmware, rvpmu_sbi_check_event() passes cmask (which holds delegated S-mode
hardware counter indices rather than SBI logical IDs) to
SBI_EXT_PMU_COUNTER_CFG_MATCH and resets matched counters via
SBI_EXT_PMU_COUNTER_STOP.

This can asynchronously reprogram and reset active delegated hardware
counters, or overwrite pmu_hw_event_sbi_map and pmu_cache_event_sbi_map
entries with -ENOENT if SBI rejects those indices, breaking
riscv_pmu_get_event_info() for KVM guests.

[ ... ]

> @@ -1518,12 +1587,21 @@ static int rvpmu_device_probe(struct platform_dev=
ice *pdev)
>  	int num_counters;
>  	bool irq_requested =3D false;

[ ... ]

> -	num_counters =3D rvpmu_find_num_ctrs();
> +	num_counters =3D rvpmu_find_ctrs();
>  	if (num_counters < 0) {
>  		pr_err("SBI PMU extension doesn't provide any counters\n");
>  		goto out_free;
>  	}

[Severity: Medium]
Should this check reject num_counters <=3D 0 and propagate the error code f=
rom
rvpmu_find_ctrs()?

When zero counters are discovered (for example, when M-mode delegates zero
counters and SBI PMU provides no firmware counters), rvpmu_find_ctrs()
returns 0 and leaves pmu_ctr_list allocated, so rvpmu_device_probe()
registers an unusable cpu PMU along with its IRQs, hotplug notifiers, and
sysctl entries.  In SBI-only mode, rvpmu_find_ctrs() also returns
num_sbi_counters rather than num_fw_ctr + num_hw_ctr, so it reports a
positive count even if every SBI_EXT_PMU_COUNTER_GET_INFO call fails.

Additionally, when rvpmu_find_ctrs() returns a negative errno such as
-ENOMEM on kcalloc() failure, ret remains at -ENODEV and the actual error
code is lost.

[ ... ]

> @@ -1535,10 +1613,6 @@ static int rvpmu_device_probe(struct platform_devi=
ce *pdev)
>  		pr_info("SBI returned more than maximum number of counters. Limiting t=
he number of counters to %d\n", num_counters);
>  	}

[Severity: Low]
Is this RISCV_MAX_COUNTERS check unreachable dead code now that
rvpmu_find_ctrs() clamps num_sbi_counters to RISCV_MAX_COUNTERS?

num_counters is never read after this block either, so the limiting pr_info=
()
message is silently suppressed; moving the log message into rvpmu_find_ctrs=
()
and removing this check would clean it up.

[ ... ]

> @@ -1639,13 +1713,23 @@ static int __init rvpmu_devinit(void)
>  	int ret;
>  	struct platform_device *pdev;
> =20
> -	if (sbi_spec_version < sbi_mk_version(0, 3) ||
> -	    !sbi_probe_extension(SBI_EXT_PMU)) {
> -		return 0;
> -	}
> +	if (sbi_spec_version >=3D sbi_mk_version(0, 3) &&
> +	    sbi_probe_extension(SBI_EXT_PMU))
> +		static_branch_enable(&riscv_pmu_sbi_available);
> =20
>  	if (sbi_spec_version >=3D sbi_mk_version(2, 0))
>  		sbi_v2_available =3D true;
> +	/*
> +	 * We need all three extensions to be present to access the counters
> +	 * in S-mode via Supervisor Counter delegation.
> +	 */
> +	if (riscv_isa_extension_available(NULL, SSCCFG) &&
> +	    riscv_isa_extension_available(NULL, SMCDELEG) &&
> +	    riscv_isa_extension_available(NULL, SSCSRIND))
> +		static_branch_enable(&riscv_pmu_cdeleg_available);

[Severity: Medium]
Does enabling riscv_pmu_cdeleg_available here break git bisect on platforms
advertising SSCCFG, SMCDELEG, and SSCSRIND?

At this commit, rvpmu_deleg_find_ctrs() is still a stub returning 0 while
rvpmu_sbi_get_ctrinfo() skips all SBI hardware counters whenever
riscv_pmu_cdeleg_available_boot() is true, leaving cmask empty and
pmu_ctr_list hardware entries zeroed.  That breaks all hardware perf events,
causes riscv_pmu_get_hpm_info() to return -EINVAL (breaking KVM guest PMU
initialization in kvm_riscv_vcpu_pmu_init()), and disables the legacy PMU
fallback via riscv_pmu_legacy_skip_init().

Although later commits "RISC-V: perf: Implement supervisor counter delegati=
on
support" and "RISC-V: perf: Skip PMU SBI extension when not implemented"
implement the missing support, deferring static_branch_enable() until then
would keep intermediate commits working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-counter_de=
legation-v10-0-f1cf3eba83ab@meta.com?part=3D2
