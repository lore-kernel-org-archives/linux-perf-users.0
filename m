Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850325;
	b=UMNRQZOrvMycwpPGOJU05OcPt80FLOa/+UyWz4clM2dieyB6OtEBv+0NrLJUsGg8A0CB
	 gwzy1T2c4gKvmw2nRWIdWYXFAi6EZplxxQkxbZHlu0CISyTcbsra46RLPTzaBIKfZty32
	 a3gblD0Q5+m3NzGstYoZe0V1XxMS6IqfbFwZhhtgI8qptlIvhRPNmU4Ho3PD9uj4t40/Q
	 EhXRKJE0pyFscjXBD3QijxzFotNjrkfecEp7WMK8PzUY9bCGSbvmK4/wJ8EUj/VpdcIWf
	 PaUn5yruFfUkXxqr4+clVCNnGIoOMWrEhohXeACGka9/niuYU3DiZaaEPLBH1jBpNIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YUy8UhnUvfb4PctucnKn6pnBdpSdghaCmdD2tgkeRpw=;
	b=E94lnDu+Dolm7U+rdlb7EJ8ELyB6+QnRAaxN5K5dEPjjbY5Un7DrpbDwKvck4hxSmy8w
	 IBsmPzKkNMceka4ls1JF4JyFIKqUuwex7gSJNpJxxYDY0P9/KQJkSSIr7rRf/jdGBPp7Q
	 LXlDNnE+EzGX4EUs/5HC2MIZmEoUChqBj6Ity6EF8U8SsIcEvyvXlMaU9vlvCy+pDyjcK
	 vGF1zL8nEV8HCk3V3whlx5/xB5UZnCdPtW3X/lhGj1aI26HIJmGOcllMkYA4+577a+Ss4
	 slfVV2qCVLNnDxhCEzPV2Z9t95SeTNI6XWeZVz6jrySkpzai7toTDIaCRIDRNhaNerw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdlYpLDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB27606A334
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 21:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdlYpLDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29BA1F0092B;
	Wed,  9 Dec 2026 21:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850325;
	bh=YUy8UhnUvfb4PctucnKn6pnBdpSdghaCmdD2tgkeRpw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MdlYpLDMsXE7m/w3JWB0s44z65N1f82U8VewwVzkhSLqWtUxfBetYnOP4PmHu9yNK
	 dUez8yU22VNDfqFUC0BVMMd9XRJvsm2naDuIkasDF/i0NFI2nd1hmuYhfAoM1Ahv1a
	 rc44WO4P5oxobjK0PqE/pI6Y7KZoaUS/FysFiM+IyIm18F31o8bXlEMRGf2N95xLm8
	 h+WcF6bilVxM2H5foPBTPE0VV4cHbW/gg8OWM4sX3oNbZCunt7loJDJeP3CNbWnTCL
	 U2LC/fQCWfaH6YCPunO/PiWGFpoW/o7GSXZlRTekuX2niontGieFhm7Lc0/Ms2+tWD
	 YwriQZkvV5HlA==
Message-ID: <sashiko-outbox-259687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] perf/core: Add PERF_PMU_SCOPE_DEVICE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haris Okanovic" <harisokn@amazon.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209204223.2830795-2-harisokn@amazon.com>
References: <20261209204223.2830795-1-harisokn@amazon.com>
 <20261209204223.2830795-2-harisokn@amazon.com>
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
Date: Wed, 09 Dec 2026 21:05:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf/core: spurious WARN_ON() in perf_pmu_register() on
  offline device CPUs
- [Low] perf/core: global perf_device_scope_cursor defeats spreading
  across nodes
- [Low] perf: filter_allowed_cpus() doc contradicts perf_pmu_unplace()
  online guard
--

commit e7a9a53be3aaff57c114b2fd1850a923f0190f93
Author: Haris Okanovic <harisokn@amazon.com>

perf/core: Add PERF_PMU_SCOPE_DEVICE

This commit adds PERF_PMU_SCOPE_DEVICE along with optional
filter_allowed_cpus() and migrate_cpu() callbacks so device-scoped PMUs
can be assigned to and migrated across a driver-constrained set of online
CPUs.

> diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
> index b52348eca6ef1..46cf11176c306 100644
> --- a/include/linux/perf_event.h
> +++ b/include/linux/perf_event.h

[ ... ]

> @@ -589,6 +599,29 @@ struct pmu {
>  	 * Check period value for PERF_EVENT_IOC_PERIOD ioctl.
>  	 */
>  	int (*check_period)		(struct perf_event *event, u64 value); /* optional=
 */
> +
> +	/*
> +	 * Narrow @allowed_cpus (a set of candidate CPUs) down to the ones this
> +	 * PMU can be counted on. Called when CPU assignment needs to be
> +	 * reconsidered. Returning an error, or an empty @allowed_cpus, leaves
> +	 * the PMU without a CPU until the next hotplug event.

[Severity: Low]
Is this comment accurate when a PMU is already placed on an online CPU?

On CPU online, perf_event_init_cpu() -> perf_pmu_rebind() calls
perf_pmu_unplace() if filter_allowed_cpus() fails or empties allowed_cpus,
but perf_pmu_unplace() returns early while pmu->cpu is still in
perf_online_mask so active events are not stranded.

Returning an error or empty allowed_cpus therefore only leaves the PMU
without a CPU during initial placement or when pmu->cpu goes offline;
otherwise the PMU stays on its current CPU.

[ ... ]

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 365fe0e38ae45..cd39c8e48f64e 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -12874,12 +12884,99 @@ static inline struct cpumask *perf_scope_cpumas=
k(unsigned int scope)
>  	return NULL;
>  }
> =20
> +/*
> + * Move a PERF_PMU_SCOPE_DEVICE PMU to one of @requested_cpus.
> + *
> + * Uses the pre-allocated perf_device_scope_mask global to avoid
> + * allocation during hotplug; protected by pmus_lock.
> + */
> +static int perf_pmu_set_cpu(struct pmu *pmu,
> +			    const struct cpumask *requested_cpus)
> +{

[ ... ]

> +	new_cpu =3D cpumask_next_wrap(perf_device_scope_cursor, allowed_cpus);
> +	if ((unsigned int)new_cpu >=3D nr_cpu_ids)
> +		return -ENODEV;
> +
> +	perf_device_scope_cursor =3D new_cpu;

[Severity: Low]
Can a single global perf_device_scope_cursor defeat spreading when PMUs
use disjoint allowed_cpus subsets?

With two nodes (say CPUs 0..63 and 64..127) registering PMUs in
interleaved order, a node 0 PMU sets the cursor to 0, a node 1 PMU picks
64 and sets it to 64, and the next node 0 PMU wraps
cpumask_next_wrap(64, 0..63) back to 0.

Every PMU on each node then piles onto its lowest CPU, concentrating
overflow IRQs, multiplexing hrtimers, and sequential synchronize_rcu()
migrations when that CPU goes offline.

[ ... ]

> @@ -13069,6 +13172,16 @@ int perf_pmu_register(struct pmu *_pmu, const ch=
ar *name, int type)
>  		__perf_mux_hrtimer_init(cpc, cpu);
>  	}
> =20
> +	/*
> +	 * Pick the initial CPU to count on. Failure is not fatal: the PMU
> +	 * registers without a CPU and the next hotplug event places it.
> +	 */
> +	if (pmu->scope =3D=3D PERF_PMU_SCOPE_DEVICE) {
> +		int ret =3D perf_pmu_set_cpu(pmu, perf_online_mask);
> +
> +		WARN_ON(ret);
> +	}

[Severity: Medium]
Should this WARN_ON(ret) be dropped?

If a PERF_PMU_SCOPE_DEVICE PMU registers while all of its allowed CPUs are
offline (for example with maxcpus=3D), perf_pmu_set_cpu() returns -ENODEV.
That contradicts the non-fatal behavior documented above and in
filter_allowed_cpus(), and panics systems running with panic_on_warn=3D1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209204223.2830=
795-1-harisokn@amazon.com?part=3D1
