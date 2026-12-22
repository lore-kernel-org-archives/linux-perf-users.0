Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932644;
	b=FNQBydZOnOsaRVVbIARhM8sKTV1snjc9igM0MmIHad+EKSSE2ob1l39h2SknW9Q9khMj
	 Ru7dXBTct27AUP6ltZmEgwb+3hHWtoSmBAFFSzBFW+rd7SDssvxoiHMi6h1B61QmyPq78
	 H+W6wWMqm3ay36o+wF+y6giof3LQxdaN9/mndZaFv7HqEKveNLXJlJbYUACmZyeei1Ml2
	 kbyiMJxvzdlT6z/EHBu11WFEiCpaWHGge3jR8XVrbyytmpHee2NP+W8a4BggMZ5nQeIIU
	 SsLdhqLdqaa+oKLEgJ6VBBEUKROaROwK11OXQE+LxNh8gHWJong9YAY1E74EZTzpMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FmBNx3ZKk9pfsE2/NJIMP0UL29CuWdEIegoq/SopQeM=;
	b=3hZbHPe2jV6ZiNR3IMYgJn6mr1TooFoy0XPXidT/w5cCvQ2rQemIA53BujBRXzZOYDqL
	 A0TER0pqWTNEcJlU4XSg7begXKACyO2yH70vd9gUIgH70JUnnrC3m9AUdff6zpTAwTK6c
	 NcvML0XSBEikDt5/FD8vd3ECjJYXPY7ozgiNLjbHj06rHWkXRSctMT4wOKZza7haKwp6l
	 TV1N7MCPH9P6fa4ynjWA1c6yenisul0qNtE0fNo/XvxprtaXM+f/mIlq5+y/AsYTjF/dc
	 EfwVAfEfKUW57Ql5/8Zp4esc+4EIzAe0jidmpW53kF8h3DzmyLh0FMaTi/MPi6f3yGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5zCdnSW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A408C606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 09:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5zCdnSW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317461F000D9;
	Tue, 22 Dec 2026 09:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932644;
	bh=FmBNx3ZKk9pfsE2/NJIMP0UL29CuWdEIegoq/SopQeM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j5zCdnSWE3/aj4eivwcy89fifFXAE+08lQ+UQBONvYbFRXGQWWlLivyMGTvbSNECR
	 Qz/dCpJ8/w18Vygeg6ivKFnDn6Il45DZt8T6k0I2au248oNG/40cDBJ+fNGqn4bL/S
	 AL5V+8XuxkV7JPJOpASMJnv1wzNYLS7Bu8w+MYH53u3K6CBg317t7INqa6hz2FWdul
	 TiW8lRvBzmEKwM5tHgXT752+6PraKWfuL0ptSeG3nRhNYDod8Z9rPNUKDEiqR6c8tN
	 OBrYnmCIdwMU7upZoVQn/CygPWiEUmzQjO/1YpjQqclUNOvXeg3LoNG9pq1K8w1c9F
	 Tjjqk7gW4Y4fg==
Message-ID: <sashiko-outbox-284088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] drivers/perf: riscv: Handle missing or pre-v3.0 SBI
 PMU with delegation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-6-180055bed085@meta.com>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
 <20261222-riscv-pmu-cdeleg-fixes-v1-6-180055bed085@meta.com>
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
Date: Tue, 22 Dec 2026 09:44:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/riscv: firmware event checks ignore empty firmware_cmask
--

commit 98ff441794a94b43f483d6fdaa87e5b1dd838ba9
Author: Atish Patra <atish.patra@linux.dev>

drivers/perf: riscv: Handle missing or pre-v3.0 SBI PMU with delegation

This commit updates the RISC-V PMU driver to handle counter delegation when
the SBI PMU extension is absent or pre-v3.0.  It rejects firmware events and
hides format/firmware without SBI PMU, skips boot-time standard event checks
under delegation, and routes non-firmware riscv_pmu_get_event_info() queries
through rvpmu_cdeleg_event_map().

Link: https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index 7bde7190e8565..ef07538381693 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -132,9 +132,20 @@ static struct attribute *riscv_cdeleg_pmu_formats_at=
tr[] =3D {
>  	NULL,
>  };
> =20
> +/* Firmware events go through the SBI PMU, which delegation doesn't need=
 */
> +static umode_t rvpmu_cdeleg_format_is_visible(struct kobject *kobj,
> +					      struct attribute *attr, int unused)
> +{
> +	if (attr =3D=3D &format_attr_firmware.attr && !riscv_pmu_sbi_available_=
boot())
> +		return 0;
> +
> +	return attr->mode;
> +}
> +
>  static struct attribute_group riscv_cdeleg_pmu_format_group =3D {
>  	.name =3D "format",
>  	.attrs =3D riscv_cdeleg_pmu_formats_attr,
> +	.is_visible =3D rvpmu_cdeleg_format_is_visible,
>  };

[ ... ]

> @@ -1891,9 +1919,13 @@ static int rvpmu_find_ctrs(void)
>  static int rvpmu_event_map(struct perf_event *event, u64 *econfig)
>  {
>  	if (rvpmu_is_deleg_event(event))
> -		return rvpmu_cdeleg_event_map(event, econfig);
> -	else
> -		return rvpmu_sbi_event_map(event, econfig);
> +		return rvpmu_cdeleg_event_map(event->attr.type, event->attr.config,
> +					      event->attr.config2, econfig);
> +	/* Only firmware events get here with delegation, and they need SBI */
> +	if (!riscv_pmu_sbi_available())
> +		return -ENOENT;
> +
> +	return rvpmu_sbi_event_map(event, econfig);
>  }

[Severity: Medium]
Should rvpmu_cdeleg_format_is_visible() and rvpmu_event_map() check whether
firmware_cmask is non-empty rather than only checking
riscv_pmu_sbi_available?

rvpmu_devinit() enables riscv_pmu_sbi_available as soon as SBI PMU v0.3+
probes, before counter discovery.  Under delegation, rvpmu_find_ctrs() still
succeeds with delegated hardware counters if rvpmu_sbi_find_num_ctrs() fail=
s,
leaving firmware_cmask empty while riscv_pmu_sbi_available stays enabled.

When that happens, format/firmware remains visible in sysfs and
perf_event_open() accepts firmware events that fail only at scheduling time
in rvpmu_sbi_ctr_get_idx() with -EOPNOTSUPP.

Gating on !bitmap_empty(firmware_cmask, RISCV_MAX_COUNTERS), or disabling
riscv_pmu_sbi_available when no firmware counters are usable under
delegation, would handle this consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-riscv-pmu-=
cdeleg-fixes-v1-0-180055bed085@meta.com?part=3D6
