Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733427;
	b=eWFjqEqveihlDudTgt6Q/JDg6knyxdhg0RVxNfAgV2ndCaa72J/FgzhZd2+bU1N4Vrwr
	 u+NsNQUrHjT3TkJyE4E+304eJnazayJi7EPqAfuHnYWgcuQ3ydLk/T8TstowyPXc3Lizr
	 7k6uP6LNipeG4PX/pgnGpKNWkTNHMqgSDfI+r03J+xnD8djZC7g/loXiMFcB3f7BAiRoz
	 foA2EjrsqaUYmzStkrX/QEjtu/88ay0gG9En7iiedrYz3bC1B2OZF8y/Xq9lIbmYzuHWF
	 CoAwqIgmpyZFM8ddCz7obYqeHZoOyptkywwwWPCLiS/0ZpIRJ6Qm7mmfsljxocOFoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733427;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mSWH3oFiU6W/oq/LXmCMkaYD71wTS/ceiLPazJ8ro48=;
	b=txAt6oInRGHqCuSXWIqf+UMkJriyLyYI7ZP93UZ9zJMTaIUVWe9RVB3Dbd5iwjRtADvj
	 xGkw1MQ7XeDlfWmlTyvnNp5uLobIoTNOtcHuPLvkhwB163/dHWjovbJu0NF64ijX9wrko
	 bDXa9p1i9YUmYQdYRNsWq7jjElrVQOKLA0pHEykjTEvxGExpw23Qtr19DQ7qTz9yDywDj
	 H86HJbedkNuGGhqd3yyuNUwnvX1goB1msJESDoJ7TvpExv7D0+LJeO5VK3rh9qRWMO5L6
	 JIQPRv85xlthqtZ1TXocPlye/1URaoDJ/9bijxv01JXO+339K4gCmXXQXnYoDvH2ehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtmF+0Kh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA66606A32F
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 02:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtmF+0Kh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A240C1F000D9;
	Sun, 20 Dec 2026 02:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733427;
	bh=mSWH3oFiU6W/oq/LXmCMkaYD71wTS/ceiLPazJ8ro48=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YtmF+0KhKm4DFh3+CRaL6EOsoVoVH+L4nTrJNyMbRUJ9Zubut3iKLUEKAoFqvnPFp
	 MfOT0qEDkiX5H1j9rKZK3YtEvXLm+v70gZY++TQFS3OOSl6lVmJxsRkrSS9mKQGvTT
	 J83ZyeFIv6JwZ+geoV4GIlPETnvPx6RhgBBIT4F/Ye/cz9sxk/H9u4dyWuVVe3Vb+e
	 iZKyIt4hT4j3VJRAX0GUItapUeErNmJtJ9cHE5FsGRZOxj+2jR4fggmPgICAapY9A7
	 BXIwNfpn1ifh/FVKKzGRK1DfCRYVh0zBx9UTYsXFoh7FKacPBw7/mQfTXI0mK97Gys
	 gEmiaWqJIVsNw==
Message-ID: <sashiko-outbox-280033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/arm_cspmu: nvidia: Preserve inherited BDF
 filters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261220020603.2992731-1-jiangtianfeng@linux.alibaba.com>
References: <20261219163615.1462693-1-jiangtianfeng@linux.alibaba.com>
 <20261220020603.2992731-1-jiangtianfeng@linux.alibaba.com>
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
Date: Sun, 20 Dec 2026 02:23:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] perf/arm_cspmu: unlocked hw_events read in
  pcie_v2_pmu_validate_event()
- [Medium] perf/arm_cspmu: conflicting sibling BDFs bypass software-led
  group check
--

commit 64f9c17220cce70731e153c0a97a08afeab36519
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

perf/arm_cspmu: nvidia: Preserve inherited BDF filters

This commit caches each non-cycle Tegra410 PCIe v2 PMU event's resolved
BDF filter in event->hw.config1 during event initialization so surviving
siblings retain it after their group leader is closed.  It also adds
handling for software group leaders and reads resident events' own cached
filters during validation.

Link: https://lore.kernel.org/all/20261216101117.3227408-1-jiangtianfeng@li=
nux.alibaba.com/

> diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_csp=
mu/nvidia_cspmu.c
> index 1e9e52cbec097..0f5c7722f3723 100644
> --- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
> +++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c

[ ... ]

> @@ -473,9 +489,15 @@ static int pcie_v2_pmu_validate_event(struct arm_csp=
mu *cspmu,
>  		return 0;
> =20
>  	new_leader =3D new_ev->group_leader;
> -
>  	new_filter =3D pcie_v2_pmu_event_filter(new_ev);
> -	new_lead_filter =3D pcie_v2_pmu_event_filter(new_leader);
> +	if (new_leader->pmu =3D=3D new_ev->pmu) {
> +		new_lead_filter =3D pcie_v2_pmu_event_filter(new_leader);
> +	} else if (is_software_event(new_leader)) {
> +		/* Software leaders carry no PCIe filter; use the event's own value. */
> +		new_lead_filter =3D new_filter;
> +	} else {
> +		return -EINVAL;
> +	}
> =20
>  	new_bdf =3D pcie_v2_pmu_bdf_val_en(new_filter);
>  	new_lead_bdf =3D pcie_v2_pmu_bdf_val_en(new_lead_filter);

[Severity: Medium]
Can a software-led group with conflicting sibling BDF filters bypass
validation here?

When new_leader is a software event, setting new_lead_filter =3D new_filter
makes the later new_bdf !=3D new_lead_bdf check always false.  Neither
fake_hw_events nor new_leader->sibling_list is checked against new_ev.

A disabled software-led group with conflicting PCIe v2 sibling BDFs is
accepted by perf_event_open() when cspmu->hw_events is empty.  Once
enabled, event_sched_in() turns the second sibling's -EINVAL into -EAGAIN,
leaving the group unschedulable and spamming dmesg on every rotation tick.

> @@ -499,12 +521,13 @@ static int pcie_v2_pmu_validate_event(struct arm_cs=
pmu *cspmu,
>  			     cspmu->cycle_counter_logical_idx);
> =20
>  	if (idx !=3D cspmu->cycle_counter_logical_idx) {
> -		struct perf_event *leader =3D cspmu->hw_events.events[idx]->group_lead=
er;
> +		struct perf_event *existing_event =3D cspmu->hw_events.events[idx];
> =20
> -		const u32 lead_filter =3D pcie_v2_pmu_event_filter(leader);
> -		const u32 lead_bdf =3D pcie_v2_pmu_bdf_val_en(lead_filter);
> +		/* The existing event's group leader may be a software event. */
> +		const u32 existing_filter =3D pcie_v2_pmu_event_filter(existing_event);
> +		const u32 existing_bdf =3D pcie_v2_pmu_bdf_val_en(existing_filter);
> =20
> -		if (new_lead_bdf !=3D lead_bdf) {
> +		if (new_lead_bdf !=3D existing_bdf) {
>  			dev_err(cspmu->dev, "only one BDF value is supported\n");
>  			return -EINVAL;
>  		}

[Severity: Critical]
Is this unlocked read of cspmu->hw_events.events[idx] safe against
concurrent event removal and reclamation?

arm_cspmu_event_init() calls pcie_v2_pmu_validate_event() via
arm_cspmu_validate_group() -> arm_cspmu_get_event_idx() in preemptible
process context without active_cpu's ctx->lock, ctx->mutex, or
rcu_read_lock().

With the new is_software_event(new_leader) branch, an unprivileged local
user can open a per-task PERF_COUNT_SW_DUMMY and a PCIe v2 sibling with
exclude_kernel=3D1 to reach this lookup before PERF_PMU_CAP_NO_EXCLUDE and
perf_allow_cpu() are checked, holding only the task's ctx->mutex:

CPU0                                    CPU1
perf_event_open()
  perf_try_init_event()
    arm_cspmu_event_init()
      ...
      pcie_v2_pmu_validate_event()
        existing_event =3D events[idx]
        <preempted>
                                        perf_event_release_kernel()
                                          perf_remove_from_context()
                                            arm_cspmu_del()
                                          put_event() -> __free_event()
                                            call_rcu(..., free_event_rcu)
                                        <RCU grace period frees event>
        pcie_v2_pmu_event_filter(
          existing_event)  <-- use-after-free

There is also a NULL pointer dereference window here: arm_cspmu_add() sets
the bit in used_ctrs before storing hw_events->events[idx], and
arm_cspmu_del() clears events[idx] to NULL before clearing the bit in
used_ctrs.

Passing the caller's hw_events (fake_hw_events during group validation and
cspmu->hw_events under ctx->lock during arm_cspmu_add()) into
validate_event() would avoid touching live cspmu->hw_events during
event_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220020603.2992=
731-1-jiangtianfeng@linux.alibaba.com?part=3D1
