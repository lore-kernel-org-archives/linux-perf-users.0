Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023406;
	b=UzuiDjhME5Yie1NbNswRi+6J3HldvfGaAOufL39nQyclGolxrgQttAG/RvrE65IDRoir
	 8cnQtIVLQnzhiKrKaELkYBp56bk/tc0WxMKrEhUVnmbclODt5TGTRmiEfmZQngbWLruIL
	 QZIHv7tVeripgyOpMdsQLXr2gu7DR6qi7qzhFwleG5J8GM7ohGaDZO0oLYsu0IHK5dO8W
	 SWwE2ACorPMVN6WMgRCmRVgOm2M5My7hw+nCAL2gUdb6bn69qXNKSPIiufz9n2dZR43KL
	 P0PNuc215vee2cxgFKcXPYyZA8ynrstHfBBguRJXufC4ETUOa2Ed7hFp1E2CpQkZbzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gAelhZAjL2/g9FHt8NDtfXkHaJHNMae1amQJrL+CToI=;
	b=N+jnGk3IUbk8EGafCrc38cdsNTL+72ZkWGQ/3hO+B2c51GIB4UO8l3pTaYb8L0PWje5I
	 SPKTXfRKOy26ZLdtmSJW2EQs5bRCb54rdUB61Yo8b984jA8WU0GEcC2k4ou5ipSLmfXEI
	 S+C8VX7T86kfKijiy04j7pfHyn7a2STqo4AItcQ10MPoTCzCHgZ6k7f4St83BEoLpf9Lv
	 I6pU8OKalUHolBqN/QHQimtE+9BjlYaL/oAcQtSSU35cwQ3TKA9COvDX92V37kG52zcVl
	 ZXvr3hsOS+4Ry3JiYYeTRIzDhRDJn5p8Ot5oPANbds/0tbNPKnpLPVnGw6rqYG9JjKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHQEi7RM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3886A606A31A
	for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 10:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHQEi7RM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E53B51F000D9;
	Wed, 23 Dec 2026 10:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023406;
	bh=gAelhZAjL2/g9FHt8NDtfXkHaJHNMae1amQJrL+CToI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aHQEi7RMiWWKvFOrDXwc32RDzcohk9pAJnrtjL9BRUeXyOihPwYS8AFR1ejeIO7kF
	 PZX84nupQ8antM6AummPoC2kMjtgnNjUZIYArAeLBXlNggHU8InlZ9UzXIv7jwxc6T
	 R7+0zyg+EWHxKm37MMmvPc1cPlIg4eiLhhy0XGeQDQQzaMqBMLsinYq2Gzxv9uf+su
	 ex6oW8Rs3heTy2uct/vUoSoEMhmay5LDcfMZC1PyNxvc5do042NE8Aqazsw/022gOu
	 bMYu+Jk7kPaeijY6PASqqjyqBepTSg6lI4bFeNGkMyJ4HRIiw46tj17wJY2fa/TwEt
	 s32xhfep6lcbQ==
Message-ID: <sashiko-outbox-285943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/arm_pmuv3: fix branch stack leaks on probe failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261223104725.18-1-shxzhaosr@163.com>
References: <20261223104725.18-1-shxzhaosr@163.com>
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
Date: Wed, 23 Dec 2026 10:56:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf/arm_pmu: invalid per_cpu_ptr() for non-possible CPUs in
  armpmu_free()
- [Low] perf/arm_pmu: duplicate branch_stack cleanup loop and dead NULL
  store
--

commit fc3eda0fe948e99b52851be2bc8dbbd1d2a431c6
Author: Shirong Zhao <shxzhaosr@163.com>

perf/arm_pmuv3: fix branch stack leaks on probe failure

This commit frees already-allocated per-CPU branch_stack buffers when
branch_records_alloc() fails partway through, and frees them in
armpmu_free() before releasing hw_events on later probe failures.

> diff --git a/drivers/perf/arm_pmu.c b/drivers/perf/arm_pmu.c
> index 1150695653892..a8d563fca751a 100644
> --- a/drivers/perf/arm_pmu.c
> +++ b/drivers/perf/arm_pmu.c
> @@ -916,6 +916,22 @@ struct arm_pmu *armpmu_alloc(void)
> =20
>  void armpmu_free(struct arm_pmu *pmu)
>  {
> +	int cpu;
> +
> +	/*
> +	 * PMUv3 branch stack buffers are allocated per CPU separately from
> +	 * hw_events; release them before freeing the per-CPU area.  This also
> +	 * covers a successful branch_records_alloc() followed by a later probe
> +	 * failure.
> +	 */
> +	for_each_cpu(cpu, &pmu->supported_cpus) {
> +		struct pmu_hw_events *events_cpu;
> +
> +		events_cpu =3D per_cpu_ptr(pmu->hw_events, cpu);
> +		kfree(events_cpu->branch_stack);
> +		events_cpu->branch_stack =3D NULL;
> +	}
> +
>  	free_percpu(pmu->hw_events);
>  	kfree(pmu);
>  }

[Severity: Medium]
Can iterating over pmu->supported_cpus pass an invalid per-CPU pointer to
kfree() for a CPU outside cpu_possible_mask?

arm_pmu_device_probe() populates pmu->supported_cpus with cpumask_setall()
before calling probe_current_pmu(), which sets all bits below nr_cpu_ids.
Under CONFIG_FORCE_NR_CPUS=3Dy with fewer CPUs than NR_CPUS, non-possible
CPUs have __per_cpu_offset[cpu] left at 0.

If probing then fails, armpmu_free() resolves per_cpu_ptr(pmu->hw_events,
cpu) at offset 0, passes an arbitrary value from events_cpu->branch_stack
to kfree(), and writes NULL there, causing an oops or memory corruption.
branch_records_free() repeats the same iteration over supported_cpus.

Iterating with for_each_possible_cpu() in armpmu_free(), matching
armpmu_alloc(), and intersecting with cpu_possible_mask in the
branch_records helpers would avoid dereferencing non-possible slots.

> diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
> index 6dff978deca3b..e21f3ce50b166 100644
> --- a/drivers/perf/arm_pmuv3.c
> +++ b/drivers/perf/arm_pmuv3.c
> @@ -1397,6 +1397,24 @@ static void __armv8pmu_probe_pmu(void *info)
>  	brbe_probe(cpu_pmu);
>  }
> =20
> +/*
> + * Free branch stacks allocated so far after a partial allocation failur=
e.
> + * The loop follows the same supported_cpus mask as the allocator; NULL
> + * pointers from CPUs not reached yet are safe to pass to kfree().
> + */
> +static void branch_records_free(struct arm_pmu *armpmu)
> +{
> +	int cpu;
> +
> +	for_each_cpu(cpu, &armpmu->supported_cpus) {
> +		struct pmu_hw_events *events_cpu;
> +
> +		events_cpu =3D per_cpu_ptr(armpmu->hw_events, cpu);
> +		kfree(events_cpu->branch_stack);
> +		events_cpu->branch_stack =3D NULL;
> +	}
> +}

[Severity: Low]
Can this loop share a single helper with armpmu_free() instead of
duplicating it across both files?

Both files include include/linux/perf/arm_pmu.h, so a shared helper would
avoid the two copies drifting out of sync.

Also, setting events_cpu->branch_stack =3D NULL in armpmu_free() right
before free_percpu(pmu->hw_events) and kfree(pmu) is a dead store and
does not make armpmu_free() idempotent as the commit message states, since
a second call would still double free pmu->hw_events and pmu.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223104725.18-1=
-shxzhaosr@163.com?part=3D1
