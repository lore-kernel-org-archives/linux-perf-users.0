Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932633;
	b=c4CGoLSexV1wW4lbZ45ZQ2Zy1KnWxGSC345VUp+mBCtvMN4V/9TA1xjtCcXky6QW9rhN
	 lN4RGGtPNwUY8ZGcjgr39qSVxlurVrzn0apFAcNUi4vYsoV79smYKm/4ALifpmxlJuXY/
	 wJEhZPkkC/doSUIv6xOB5ZHcYltKzQ8tZcf367qjykGK3SLrjCD44sHC09SpN+Lljw6bp
	 c09kPPKkWsT7DzLaIvmc1RMU31SqSJipFGypegPxkpWjFc19CStPCwVNcWyMez2f/wrT2
	 ZqbI+W6Z8VT09QPcHEf4M6UJx83CLreV6mxid6WAGTrhvsP3YcfuU0w/6Bw5Q7+/bMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x6bj53eLOmSgVNXP4IP95Crja2a0WyfA3LnCfKFIjOE=;
	b=u7PvvaCXWEFZI1aPmE8/9zSykXMsgD26mIFTzBI0gkALfZT+EJhTpaSBVQnReb404Vq1
	 PdD6tNFiB/yZhAUGHQuJnHn9rYX1NPH645/QkNSjG4ff0/uc56DuylKIbln4FF1eS5MW1
	 xf1yjacmf8kKR7hn476MbwbgtcAEq3g3YHZfnt4V3jDbAl3tNgJ2UJzYDkItEzl8n9L3S
	 VZgP1UC1G5tPH7giKGlopNak6pR9w32XJ+Bmxq1xBvupOZac/HV6pJFKhvioJTuWmlT35
	 w34XQOhGAbuKwDH6LsCsdu8n+Jz05DkN25velEa6dnl3Ot9ZacbfMtN4dyCaGOkOuoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xkbekm9a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F8E606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 09:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xkbekm9a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B90D1F000D9;
	Tue, 22 Dec 2026 09:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932633;
	bh=x6bj53eLOmSgVNXP4IP95Crja2a0WyfA3LnCfKFIjOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xkbekm9alQ2XoxAhc8JNuYOajaHhF6cZsLd0PRNpp3tzJkpCWB8XJWyQ8QlF8PU2z
	 lMuaDFBs4jS5sxIyzOXzZeGHJ8VVqderaHiqh9LjxkjjD0/Q/gX2q8DXxsFa8jzmVk
	 kIfmPpkDqSaUhjoC2W4aCPjmic2yJyz4uxZ20DfU5UH36OJI7beHNRjiZBofVTzzW8
	 ufPqpaU5aBfUtcQEi84XhRMIjFFr6VAbTUYGOcPoa8IGt6eLTU6UuxeEqUClM0kcfI
	 eCywm3FiWoAKdhyv2g/1kcrFcNo6UKaSuyANQYPZIZ6T5v2fQ8byGX6RKBIKnYf6eR
	 nHmcwS+Qocomg==
Message-ID: <sashiko-outbox-284085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] drivers/perf: riscv: Reject raw event codes wider
 than hpmevent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-3-180055bed085@meta.com>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
 <20261222-riscv-pmu-cdeleg-fixes-v1-3-180055bed085@meta.com>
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
Date: Tue, 22 Dec 2026 09:43:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drivers/perf: riscv: sysfs format/event mismatches RV32
  non-Sscofpmf mask
--

commit d92e2e5349f0a6eccf6ee48ecd91a474af1a27c2
Author: Atish Patra <atish.patra@linux.dev>

drivers/perf: riscv: Reject raw event codes wider than hpmevent

This commit rejects raw perf event codes with bits outside the supported
hpmevent width under counter delegation, returning -EINVAL instead of
silently masking them off.

Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index ff332a6394410..4bc8329954f31 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c

[ ... ]

> @@ -985,7 +986,13 @@ static int rvpmu_cdeleg_event_map(struct perf_event =
*event, u64 *econfig)
>  		 */
>  		if (event->attr.config2 & ~GENMASK_ULL(31, 0))
>  			return -EINVAL;
> -		*econfig =3D config & RISCV_PMU_DELEG_RAW_EVENT_MASK;
> +		raw_mask =3D RISCV_PMU_DELEG_RAW_EVENT_MASK;
> +		/* RV32 has no hpmeventh without Sscofpmf */
> +		if (IS_ENABLED(CONFIG_32BIT) && !riscv_isa_extension_available(NULL, S=
SCOFPMF))
> +			raw_mask =3D GENMASK_ULL(31, 0);
> +		if (config & ~raw_mask)
> +			return -EINVAL;
> +		*econfig =3D config;

[Severity: Low]
Should /sys/bus/event_source/devices/cpu/format/event also report
config:0-31 on RV32 without Sscofpmf?

rvpmu_devinit() enables counter delegation without requiring Sscofpmf,
and riscv_cdeleg_pmu_formats_attr[] binds format/event to the static
RVPMU_CDELEG_PMU_FORMAT_ATTR ("config:0-55") string printed verbatim by
rvpmu_format_show().  Userspace tools reading format/event on RV32
without Sscofpmf will see 56 valid event bits even though
perf_event_open() now rejects bits 32-55 with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-riscv-pmu-=
cdeleg-fixes-v1-0-180055bed085@meta.com?part=3D3
