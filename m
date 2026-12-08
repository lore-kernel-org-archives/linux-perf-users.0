Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772303;
	b=Q1GNPOl1dvmimDaid+al7Ar9cnGFcsJzASNLY9fqIX4QFRD7RwIk9Nv96JyspsFVbjZY
	 oXzFHyLpmaYz7By1cW2kKFehqYP/EhlB7ujfFLeKilishMVtcPjmtxGzp1RvXOE+cWu5G
	 n3UNvG17BS4qfFJgNMlrY2UXyWMfWF6JQCn38cGoscB+YbM/PtYDh1i7NybgLNxaW1OHo
	 SBg+Mst+5idFjxbZsGcWzFlWZzP5YnC/DuxusRCgjJ1TBvdvgF6RdTl+tu2h/r+3B0o8r
	 W3/WMp3H5Wf+cY1hqhdN3qq1qgfog+OTH95wQDZL/zNovlfpznZI6oJTWflhmouC+Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/b2N+NiFuP/o4kstGBBkRVQ/MIByA9OQBNoonujujjA=;
	b=OAyaCUEQqkWFIztkatSbOITJLx/UcAUHq8TulnrpxpUIEF41OHaoAhPHmccNM0YxVyIm
	 GlgI+bvAVcH99y4ILO6MsKN7QbMIWpdFpHQt0ZSMRmjJFGQfQReQi5hkymM4v+m7pEHS2
	 8Cj7gyEEdFDlTvfI2Zm8qArJzI0cPGrx5zVodcioyrdzVNN+WRItJroy90dj+F4oL5GS2
	 JXa9h2I4AaY73SMXMCruuHmXt65R5zz6e4QThu0rwYa3zxI9elXQZ0nMvKcXzJKF6XLxW
	 tg2yfangWwsvcaDVKykfMNCO3tr2NhD94WP7f9ka16lJcKfMoUqzGDPzz4mydDDdZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bop/ejCG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83ED606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 23:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bop/ejCG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30CAD1F0092B;
	Tue,  8 Dec 2026 23:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796772303;
	bh=/b2N+NiFuP/o4kstGBBkRVQ/MIByA9OQBNoonujujjA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bop/ejCGbWPDUhKFYlzl0/nzvr4puB+AeR8Husaip8c8yPLIw4pFU9TpGPLsO5qaU
	 fdB8mxxORXxpW25NzDEfgh0F42kMtGTYb2M9Da/CUy3ZUgJXB7aJfWnS/8UpUeD4Tw
	 E6pybkq9YGwZYqUQlxpUqky/r+mq+p7HUfMGkFrG4wKiRCsbhSAN1iXJGMURcpy5jA
	 bJqL7KKaGEilhV0xj0X2/ftzc5RGexaetzH0yKMhTTDlBSsCgqshQfjs3Z7PwQbvz3
	 ZLiEqPeeT9E23s569F7ujS+yAgbBVI9HhCHsOxGIv6CDCqtCYebZlguK4Gglhek+2t
	 Ma/jaSfIZTzTw==
Message-ID: <sashiko-outbox-257658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] perf/core: Add PERF_PMU_SCOPE_DEVICE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haris Okanovic" <harisokn@amazon.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208230615.2475762-2-harisokn@amazon.com>
References: <20261208230615.2475762-1-harisokn@amazon.com>
 <20261208230615.2475762-2-harisokn@amazon.com>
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
Date: Tue, 08 Dec 2026 23:25:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf/core: perf_pmu_unplace() leaves active events stranded
  on online CPU
- [Medium] perf/core: perf_pmu_register() fails when all allowed device
  CPUs are offline
- [Low] perf/core: global perf_device_scope_cursor defeats spreading
  across nodes
--

commit 09ecdf966e979cbc68fca0f8178cb391048a35c4
Author: Haris Okanovic <harisokn@amazon.com>

perf/core: Add PERF_PMU_SCOPE_DEVICE

This commit adds PERF_PMU_SCOPE_DEVICE for single-CPU device PMUs whose
active CPU is chosen from a driver-filtered set and migrated across CPU
hotplug events.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 365fe0e38ae45..872833dde6374 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -12874,12 +12884,99 @@ static inline struct cpumask *perf_scope_cpumas=
k(unsigned int scope)

[ ... ]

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
have disjoint allowed_cpus masks?

With interleaved registration across node 0 (CPUs 0..63) and node 1
(CPUs 64..127), placing on node 0 leaves the cursor at 0, node 1 picks
64, and the next node 0 PMU wraps back to 0.  That piles each node's
PMUs onto its first CPU, concentrating IRQs and hotplug migrations there.

[ ... ]

> @@ -13069,6 +13172,14 @@ int perf_pmu_register(struct pmu *_pmu, const ch=
ar *name, int type)
>  		__perf_mux_hrtimer_init(cpc, cpu);
>  	}
> =20
> +	/* Pick the initial CPU to count on */
> +	if (pmu->scope =3D=3D PERF_PMU_SCOPE_DEVICE) {
> +		int ret =3D perf_pmu_set_cpu(pmu, perf_online_mask);
> +
> +		if (ret)
> +			return ret;
> +	}
> +
>  	if (pmu_bus_running && !pmu->dev) {

[Severity: Medium]
Should perf_pmu_register() abort when perf_pmu_set_cpu() fails here?

The filter_allowed_cpus() comment and commit message state that an error
or empty allowed_cpus leaves the PMU unplaced until the next hotplug
event, matching perf_pmu_rebind().

Returning ret here instead tears down the PMU via __free(pmu_unregister).
A device probed while its allowed CPUs are offline, such as when booting
with maxcpus=3D1, will fail to register and never be placed when those CPUs
come online.

[ ... ]

> @@ -15385,6 +15538,60 @@ static void perf_swevent_init_cpu(unsigned int c=
pu)
>  	mutex_unlock(&swhash->hlist_mutex);
>  }
> =20
> +/*
> + * Leave @pmu without a CPU, because none of the CPUs it is allowed to
> + * count on are presently online.
> + */
> +static void perf_pmu_unplace(struct pmu *pmu)
> +{
> +	lockdep_assert_held(&pmus_lock);
> +
> +	if ((unsigned int)pmu->cpu >=3D nr_cpu_ids)
> +		return;
> +
> +	WRITE_ONCE(pmu->migrate_seq, pmu->migrate_seq + 1);
> +	smp_wmb(); /* pairs with the smp_rmb() in perf_try_init_event() */
> +
> +	WRITE_ONCE(pmu->cpu, -1);
> +
> +	smp_wmb(); /* pairs with the smp_rmb() in perf_try_init_event() */
> +	WRITE_ONCE(pmu->migrate_seq, pmu->migrate_seq + 1);
> +}
> +
> +static void perf_pmu_rebind(struct pmu *pmu)
> +{
> +	lockdep_assert_held(&pmus_lock);
> +
> +	/*
> +	 * An empty mask legitimately happens for the last CPU in the
> +	 * perf_reboot() teardown, when there is nothing left to migrate to.
> +	 * Avoid a migration storm on shutdown by unplacing the PMU when
> +	 * perf_shutting_down is set.
> +	 */
> +	if (READ_ONCE(perf_shutting_down) || cpumask_empty(perf_online_mask)) {
> +		perf_pmu_unplace(pmu);
> +		return;
> +	}
> +
> +	/* A PMU may be constrained to CPUs that are all presently offline. */
> +	if (perf_pmu_set_cpu(pmu, perf_online_mask))
> +		perf_pmu_unplace(pmu);
> +}

[Severity: Medium]
Does perf_pmu_unplace() leave active events stranded on an online CPU?

perf_event_init_cpu() -> perf_pmu_rebind_all() -> perf_pmu_rebind() runs
for every PERF_PMU_SCOPE_DEVICE PMU, including ones active on another
online CPU.  If filter_allowed_cpus() fails or empties allowed_cpus,
perf_pmu_unplace() sets pmu->cpu to -1 without stopping its events.

Because the old CPU stays online, nothing tears down its context and the
events keep running there.  When a later hotplug event places the PMU on
a new CPU, perf_pmu_set_cpu() sees pmu->cpu =3D=3D -1 and skips
perf_pmu_migrate_context().

That calls pmu->migrate_cpu() while events are still active on the old
CPU, violating its documented contract and leaving events split across
two CPUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208230615.2475=
762-1-harisokn@amazon.com?part=3D1
