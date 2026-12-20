Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742212;
	b=HxZnSwmYCXrw/mbJza0iwyRyXJUPCR4zk2REIpK6C2HUID+yhlxAJdq/n2/kmzGr1WdF
	 J0JK3mQ3Q1imohwAlnU3otazk+ezpTrKAuRl3XSz9YrXSC7/5OKu7tuyLyUIXL9oh6kg5
	 CXHCUCVJ8rHg/RuWnlMNm/jjYAufQuitISVyHDH3N2jfSWyvx66yQhtg7gv+6Du0nKpXn
	 nz0AyJYo5pia3OzVyOZwCl60NXvS/d4J2HPzu2tJtRCiK9JZFnJunEopCHriyezd4mR04
	 J41nvzuxPXwqniORGByAeFLmDHmbt0zYL/bj7DFhTJNCrWiTbgrewH/yTh+xnGN5gHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742212;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r/ugKy/ek6LhAmA7r5AaSW+CAIDCl5DWnpKlw9NQWOQ=;
	b=oA1j5GMrxjhJ42F/h0itfNeDvqPDup4MHNIEGpgOy2T98uDjkaZgurMnkHpGokD9ehvN
	 7gLM0cHiERXcaHUspK0jRsX7UgZVmrS0ua6YolKKmBHtsX1yaz72LayItnwpLYiQBdz4z
	 dp//p9OMz96Ty3ifw0pSDpSaUtPCfXn4qqSsFqFzFYVWmxNhyASGLYeVSZOR36HSZocCf
	 YtnyDcBdFPPcgKSbAGvA7J2lqzPxO1qU6Bi3kF24Fz2oKt5FKK8yAAQ8En5PrNc66wFPK
	 bVY/1qrc4ZVD0RPMxyqRs+RDrfTwA/uFrHXYmYT20QS/YHzqAjPAcSJgW/m5e2FkH4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgpO7vmB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63866606A31A
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 04:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgpO7vmB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B95581F000D9;
	Sun, 20 Dec 2026 04:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797742211;
	bh=r/ugKy/ek6LhAmA7r5AaSW+CAIDCl5DWnpKlw9NQWOQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hgpO7vmBJjJn8Ite5lw7mApXN0mqerIa162iK+MFIlsfXVyrWMRnqEcwBH2qjp4Qh
	 +6BykYXTTF49/uUsqccEm60b7nB2pypM8zbdO4h1LCMHljXNyCRWkT+vkb97H3XkML
	 o3JRMrTnNXgjXTClQeLpKPXqKxPV6tIkOhvDrqERtWyBcpHsbtkn7ENjWkzHgYCb6Q
	 VJ5HWfGG9oW7pHjlka66IHBPg98nhMDbQgXXnG4bBgrC0A7lFd1rFq2ZqPKF1qQg4v
	 mG0DOrN6eWdDStyTfpYziht9H1ZQ1E4pQ+BqTcSJMZJQ0CnW/rSlaLL7ytihoefPsE
	 FP2jAh+BPyXDQ==
Message-ID: <sashiko-outbox-280106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] perf/arm_cspmu: nvidia: Preserve inherited BDF
 filters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261220042915.1408220-1-jiangtianfeng@linux.alibaba.com>
References: <20261220020603.2992731-1-jiangtianfeng@linux.alibaba.com>
 <20261220042915.1408220-1-jiangtianfeng@linux.alibaba.com>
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
Date: Sun, 20 Dec 2026 04:50:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf/arm_cspmu: unratelimited dev_err() reachable from
  perf_event_open()
- [Medium] perf/arm_cspmu: quadratic sibling walk in
  pcie_v2_pmu_validate_sw_group()
- [Low] perf/arm_cspmu: missing early exit in occupied counter
  validation loops
- [Low] perf: inconsistent struct pmu validate_group API and duplicate
  validation
--

commit b714128061aaa828df32c1505533cc3b2953945d
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

perf/arm_cspmu: nvidia: Preserve inherited BDF filters

This patch caches resolved PCIe v2 BDF filters in event->hw.config1 at
event initialization time, passes the caller's hw_events context to
implementation validation so group creation avoids reading live counter
assignments, and adds a struct pmu::validate_group hook to revalidate
groups under ctx->mutex at install time.

Link: https://lore.kernel.org/linux-perf-users/20261220020603.2992731-1-jia=
ngtianfeng@linux.alibaba.com/

> diff --git a/drivers/perf/arm_cspmu/ampere_cspmu.c b/drivers/perf/arm_csp=
mu/ampere_cspmu.c
> index 23abeccc3150f..455950f5e00da 100644
> --- a/drivers/perf/arm_cspmu/ampere_cspmu.c
> +++ b/drivers/perf/arm_cspmu/ampere_cspmu.c

[ ... ]

> @@ -177,17 +178,22 @@ static int ampere_cspmu_validate_event(struct arm_c=
spmu *cspmu,
>  	if (ret)
>  		return ret;
> =20
> -	/* We compare the global filter settings to the existing events */
> -	idx =3D find_first_bit(cspmu->hw_events.used_ctrs,
> -			     cspmu->cycle_counter_logical_idx);
> -
> -	/* This is the first event, thus any configuration is fine */
> -	if (idx =3D=3D cspmu->cycle_counter_logical_idx)
> +	/* Only the locked add path has live event assignments. */
> +	if (!hw_events->events)
>  		return 0;
> =20
> -	curr =3D cspmu->hw_events.events[idx];
> +	/* We compare the global filter settings to the existing events */
> +	for_each_set_bit(idx, hw_events->used_ctrs, cspmu->num_logical_ctrs) {
> +		if (idx =3D=3D cspmu->cycle_counter_logical_idx)
> +			continue;
> =20
> -	return ampere_cspmu_validate_configs(curr, new);
> +		curr =3D hw_events->events[idx];
> +		ret =3D ampere_cspmu_validate_configs(curr, new);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
>  }

[Severity: Low]
Can this loop return immediately after checking the first occupied non-cycle
counter instead of scanning all remaining active counters?

Because all active non-cycle events must share the same PMU-wide filter
settings, checking the first one is sufficient.  The same applies to the
for_each_set_bit() loop in pcie_v2_pmu_validate_event().  In
arm_cspmu_add(), which runs with IRQs disabled, scanning every occupied
counter turns per-add validation from O(1) to O(K) and group schedule-in
into O(K^2) across up to ARM_CSPMU_MAX_HW_CNTRS (256) counters.

[ ... ]

> diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_csp=
mu/nvidia_cspmu.c
> index af256f6627310..0d949184818a6 100644
> --- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
> +++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c

[ ... ]

> +static int pcie_v2_pmu_validate_sw_group(struct arm_cspmu *cspmu,
> +					 struct perf_event *event,
> +					 u32 new_bdf)
> +{
> +	struct perf_event *sibling;
> +
> +	/* Group initialization holds the software leader's ctx->mutex. */
> +	for_each_sibling_event(sibling, event->group_leader) {
> +		u32 filter;
> +
> +		if (sibling->pmu !=3D event->pmu ||
> +		    cspmu->impl.ops.is_cycle_counter_event(sibling))
> +			continue;
> +
> +		filter =3D pcie_v2_pmu_event_filter(sibling);
> +		if (new_bdf !=3D pcie_v2_pmu_bdf_val_en(filter)) {
> +			dev_err(cspmu->dev, "only one BDF value is supported\n");
> +			return -EINVAL;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>  static int pcie_v2_pmu_validate_event(struct arm_cspmu *cspmu,
> +				   struct arm_cspmu_hw_events *hw_events,
>  				   struct perf_event *new_ev)
>  {
>  	/*
> @@ -473,9 +514,15 @@ static int pcie_v2_pmu_validate_event(struct arm_csp=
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

[Severity: Medium]
Can an unprivileged user flood the kernel log through these unratelimited
dev_err() calls during perf_event_open()?

Under the default sysctl_perf_event_paranoid =3D 2, an unprivileged user can
open a per-task software leader with exclude_kernel set and loop
perf_event_open() on the pcie_v2 PMU with exclude_kernel and both RP and
BDF bits set in config1.  Because perf_try_init_event() runs
pmu->event_init() before PERF_PMU_CAP_NO_EXCLUDE and perf_allow_cpu() are
checked, the new software-leader branch lets every syscall reach the
unratelimited dev_err() for mutually exclusive RP and BDF filters.

pcie_v2_pmu_validate_sw_group() also emits an unratelimited dev_err() on
invalid userspace filter input, whereas arm_cspmu_event_init() uses
dev_dbg().  Using dev_dbg() or dev_err_ratelimited() in both paths avoids
syscall-rate log flooding.

> @@ -494,17 +541,27 @@ static int pcie_v2_pmu_validate_event(struct arm_cs=
pmu *cspmu,
>  		return -EINVAL;
>  	}
> =20
> +	if (!hw_events->events) {
> +		if (is_software_event(new_leader))
> +			return pcie_v2_pmu_validate_sw_group(cspmu, new_ev,
> +							     new_bdf);
> +		return 0;
> +	}

[Severity: Medium]
Does calling pcie_v2_pmu_validate_sw_group() here introduce a quadratic
sibling walk while holding ctx->mutex?

arm_cspmu_validate_group() already iterates for_each_sibling_event() and
calls pcie_v2_pmu_validate_event() with fake_hw_events for each existing
sibling plus the new event.  Each of those calls then walks the full
sibling_list again, and arm_cspmu_validate_group() now runs twice per
perf_event_open() (in arm_cspmu_event_init() and via pmu->validate_group).

When PERF_FORMAT_GROUP is unset, perf_event_validate_size() does not cap
nr_siblings beyond RLIMIT_NOFILE, so large software-led groups stall the
per-CPU ctx->mutex with O(H * (S + H)) traversals per open.  Tracking the
first validated BDF in fake_hw_events or checking the new event against
siblings once would keep validation linear.

[ ... ]

> diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
> index aa8ce4f29bc8b..577c141efe405 100644
> --- a/include/linux/perf_event.h
> +++ b/include/linux/perf_event.h
> @@ -384,6 +384,9 @@ struct pmu {
>  	 */
>  	int (*event_init)		(struct perf_event *event);
> =20
> +	/* Optional additional group validation under ctx::mutex at install tim=
e. */
> +	bool (*validate_group)(struct perf_event *event);
> +
>  	/*
>  	 * Notification that the event was mapped or unmapped.  Called
>  	 * in the context of the mapping task.
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 0b015a868df67..b59fffbe91766 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -14388,6 +14388,10 @@ SYSCALL_DEFINE5(perf_event_open,
>  			    group_leader->pmu_ctx->pmu !=3D pmu)
>  				goto err_locked;
>  		}
> +
> +		if (!is_software_event(event) && pmu->validate_group &&
> +		    !pmu->validate_group(event))
> +			goto err_locked;
>  	}
> =20
>  	/*

[Severity: Low]
Should struct pmu::validate_group return an int errno like the other
fallible struct pmu callbacks (event_init, add, commit_txn,
addr_filters_validate)?

Returning bool forces SYSCALL_DEFINE5(perf_event_open) to rely implicitly
on err =3D -EINVAL set earlier in the function and prevents PMUs from
returning distinct error codes.

The one-line comment in struct pmu also leaves out the caller invariants:
validate_group is only called from perf_event_open() for non-software
events with a group_leader (not singletons, software siblings, or
inherit_event()), event->ctx and event->pmu_ctx are still NULL so
implementations must inspect group_leader->ctx, and
group_leader->ctx->mutex is held.

In addition, arm_cspmu_event_init() still calls arm_cspmu_validate_group()
even though arm_cspmu_register_pmu() now hooks .validate_group, so every
arm_cspmu sibling open runs the same validation twice (and runs
pcie_v2_pmu_event_init() before the install-time revalidation).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220042915.1408=
220-1-jiangtianfeng@linux.alibaba.com?part=3D1
