Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774060;
	b=LPXTjFqZ/B+p4jqTi4t9pCQnztPTVkGgZ96TAtcS1zAS0jVXC9UbzjbqhKjNJS5nuNBr
	 Wz+W0vhSeIGUOVZpssIXqzYLYq2rVqEsBRrMuy3agxTh4pZqAPZc3l1RFXBUthQxPx40t
	 abwyuEWMLeF4VvUGDTAjPQXgwm0YYzPdr6DOErhrCYE34lfBJ9PokYrm9ErRH6MUfIOju
	 gmSUDFT+ptKlDCEMEOdeiyLedJauuf26wSpppoRYsqnQYqizzqAcNunSRDylrYjZmxESc
	 xtQLO61zfj+c5AlL016nx1Pb+H86KwADotOZ9g+SmfUiWwPIAnxmowj3EnRi5uyBWvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tZXaItzLRXSsksuyPFJxwyeNIiYIPdAVdOewENaW1lE=;
	b=GSSsrSzbi3nptA6QS7HfDf5KQUO44lJuEiJhQa1Twt4KY4fZMkszmvWVwOJdqZJmy/LU
	 rw7M3lroVqAoS8i3WZGgfImajghE+nr7vRnYhSVdxIsTMDrl7s1Hq/1/OpIQq1HyasdN7
	 SAbuCtibmaOdhuVvD+4kMqjy8sG5riq2KYqfzJCH/9fuN0RBjwmXhGBWWdlzWCGrTearx
	 svaqsxoPxRb62Gs1GwUTv9mjzvDnYq2kWTAyd2szKbX/mgXlVsDuV02k7QnMT80wE3I9X
	 8S9DwWUr/MIaUstsD8UWkplFXzTHpx0sj2EGFQ/VdQLRCqcAZNxwbMDfmCWoZKj/onA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuLZsx6k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C525B606A32F
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 13:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuLZsx6k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AFD71F000D9;
	Sun, 20 Dec 2026 13:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797774060;
	bh=tZXaItzLRXSsksuyPFJxwyeNIiYIPdAVdOewENaW1lE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IuLZsx6kAI3k3JqFXuhb6O/ZHp3qv9xXy+BUWdwx43GEDJZ763zxuGDQje0MGEuMT
	 huv9lLha0VGV3GCkw0sgezCMQH0tQ7Sph4ojaoNNcfGDxKN7+04B2UrW21+1rKp6Un
	 846dPwMxer7YE/uoXCzit2UnnwtE7Aq/HOIJfN9Hje6t0M3YSEmM0nJ24clLOtTKKL
	 GxsXuNLA7T0C68uDG/3Y7J4AaDWocfuWNJViNdWbw8gRSTDkAg0/XrodmPqqPqjsne
	 V0jAxUqFChTKcfkY3AkUhTb/aUxKxr/iOmq/SES4iJm+cFEypMt0gVcFm3P9IA3kwt
	 6ncdR51oRJhww==
Message-ID: <sashiko-outbox-280381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] perf/arm_cspmu: nvidia: Preserve inherited BDF
 filters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261220132224.3766560-1-jiangtianfeng@linux.alibaba.com>
References: <20261220042915.1408220-1-jiangtianfeng@linux.alibaba.com>
 <20261220132224.3766560-1-jiangtianfeng@linux.alibaba.com>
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
Date: Sun, 20 Dec 2026 13:40:59 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] perf/arm_cspmu: Signed-off-by trailer placed below --- cut-line
- [Medium] perf/arm_cspmu: pcie_v2_pmu_event_init() caches filter before
  validate_group()
- [Medium] perf/arm_cspmu: pcie_v2 cycle-counter checks ignore
  supports_cycle_counter()
- [Low] perf: underspecified API contract for struct
  pmu::validate_group()
- [Low] perf/arm_cspmu: commit message contradicts filter caching order
--

commit d076dcf9d2b35fe08a2b8db4bac3944d3055349a
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

> perf/arm_cspmu: nvidia: Preserve inherited BDF filters
>
> pcie_v2_pmu_event_filter() resolves an empty sibling filter through its
> group leader. When the leader is closed, perf promotes surviving siblings
> to singleton events. A later reschedule can therefore fall back to the
> default root-port filter, although the sibling was previously programmed
> with the inherited BDF.
>
> Resolve and cache the effective filter in event->hw.config1 when event
> initialization succeeds, after group validation and before hardware
> assignment. Zero means uninitialized; every resolved filter is nonzero,
> including the default root-port mask. Keep validation and filter callbacks
> read-only, with no dynamic state allocation.

[Severity: Low]
Does this paragraph contradict the patch?  Group validation was moved out of
arm_cspmu_event_init() into struct pmu::validate_group, so
pcie_v2_pmu_event_init() now caches event->hw.config1 during
perf_event_alloc() before group validation runs rather than after it.

> Only inherit through a leader on the same PMU. For a software leader, use
> the event's own filter without reading the leader's hw state. When checki=
ng
> resident events, read each event's initialized filter rather than its gro=
up
> leader, since that leader may be a software event.
>
> Pass the caller's hw_events to implementation validation. Group creation
> uses a fake assignment context whose events pointer is NULL, so vendor
> validation never reads live assignments in that context. The real add path
> continues to use the live context under its existing lock. This avoids NU=
LL
> dereferences and use-after-free when events are added, removed and releas=
ed
> concurrently.
>
> For software-led groups, compare BDF filters against the first validated
> same-PMU event recorded in a fake-only anchor. This rejects conflicts whi=
le
> the leader's context mutex is held without repeatedly walking the sibling
> list. Revalidate hardware groups during installation under that same mutex
> so concurrent opens cannot both pass before either sibling is attached.
> Pure software events skip the additional hardware validation.
>
> During live validation, find the first occupied non-cycle event across the
> full logical counter width and compare against it once. All active events
> must share the same global filter, so checking every occupied counter is
> unnecessary. Ampere validation likewise uses the caller's assignment
> context. TGT skips only its fake resource lookup; real add still validates
> live filter slots.
>
> Make struct pmu::validate_group return an errno and retain the installati=
on
> check, while removing the duplicate early group validation. Rate-limit
> user-reachable BDF and counter-reservation errors so invalid
> perf_event_open calls cannot flood the kernel log.
>
> Fixing every non-cycle event's filter during initialization preserves the
> same value across stop/reset, restart, leader detachment and partial group
> scheduling rollback, including survivors that have not yet been programme=
d.
> Cycle events and filter2 are unchanged.
>
> Qoder, an AI coding assistant, helped analyze the perf group lifetime,
> develop the reproducers and state model, and prepare this candidate.
>
> Validation: W=3D1 object, complete ARM64 Image and standard modules builds
> passed. A real perf-core mock-PMU reproducer rejected conflicting install=
s,
> preserved legal software-led groups and completed 100000 concurrent
> open/close iterations without error. Direct production-function KUnit
> passed 17/17 cases and the deterministic state model passed 34/34 cases.
> A 2000-open invalid-input test produced only 10 target log messages,
> confirming rate limiting. KCSAN and target hardware validation were not
> run. The chosen event-initialization semantics have not yet received
> maintainer consensus.
>
> Link: https://lore.kernel.org/linux-perf-users/20261220042915.1408220-1-j=
iangtianfeng@linux.alibaba.com/
> Fixes: bf585ba14726 ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE PMU")
>
> ---
> Changes since v3:
> - Rate-limit user-reachable BDF and counter-reservation errors.
> - Replace nested software-led sibling walks with a fake-only anchor event.
> - Stop live validation after the first non-cycle event across the full
>   logical counter width, preserving coverage of high counter indices.
> - Return an errno from validate_group and remove early duplicate validati=
on
>   while retaining the installation-time concurrency check.
>
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---

[Severity: High]
The Signed-off-by trailer is placed below the first "---" cut-line, so git =
am
strips it when applying the patch.  Move it above the "---" line alongside
Link: and Fixes:.

[ ... ]

> diff --git a/drivers/perf/arm_cspmu/arm_cspmu.c b/drivers/perf/arm_cspmu/=
arm_cspmu.c
> index d0b29213f4511..578110f52ddec 100644
> --- a/drivers/perf/arm_cspmu/arm_cspmu.c
> +++ b/drivers/perf/arm_cspmu/arm_cspmu.c
> @@ -727,8 +732,12 @@ static int arm_cspmu_event_init(struct perf_event *e=
vent)
>  	if (event->cpu >=3D nr_cpu_ids)
>  		return -EINVAL;
> =20
> -	if (!arm_cspmu_validate_group(event))
> -		return -EINVAL;
> +	if (cspmu->impl.ops.event_init) {
> +		int ret =3D cspmu->impl.ops.event_init(event);
> +
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can caching event->hw.config1 here race with a concurrent leader close befo=
re
pmu->validate_group() runs?

Suppose a pcie_v2 non-cycle leader L with BDF filter B has a cycle-counter
sibling S (with attr.config1 =3D=3D 0 and hw.config1 =3D=3D 0).  Opening a =
non-cycle
event E with attr.config1 =3D=3D 0 and group_fd pointing to S can interleav=
e with
closing L across the ctx->mutex unlock/relock gap between perf_try_init_eve=
nt()
and perf_event_open():

CPU0                                CPU1
perf_event_open(group_fd=3DS)
  perf_try_init_event(E)
    lock(ctx->mutex)
    pcie_v2_pmu_event_init(E)
      E->hw.config1 =3D B  (from L)
    unlock(ctx->mutex)
                                    close(L)
                                      lock(ctx->mutex)
                                      perf_group_detach(L)
                                        S->group_leader =3D S  (BDF 0)
                                      unlock(ctx->mutex)
  lock(ctx->mutex)
  pmu->validate_group(E)
    E (BDF B) !=3D S (BDF 0)  <-- spurious -EINVAL

Because E already cached dead leader L's BDF while S now resolves to the
default filter, pcie_v2_pmu_validate_event() rejects E with -EINVAL.
Resolving and caching event->hw.config1 under ctx->mutex at install time
instead of in event_init() would avoid caching across the lock gap.

[ ... ]

> diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_csp=
mu/nvidia_cspmu.c
> index af256f6627310..6bab4c4632b2c 100644
> --- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
> +++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
> @@ -457,7 +462,39 @@ static u32 pcie_v2_pmu_event_filter(const struct per=
f_event *event)
>  	return ctx->filter_default_val;
>  }
> =20
> +static_assert(NV_PCIE_V2_FILTER_DEFAULT !=3D 0);
> +
> +static int pcie_v2_pmu_event_init(struct perf_event *event)
> +{
> +	if (event->attr.config =3D=3D ARM_CSPMU_EVT_CYCLES_DEFAULT)
> +		return 0;
> +
> +	WRITE_ONCE(event->hw.config1, pcie_v2_pmu_event_filter(event));
> +	return 0;
> +}

[Severity: Medium]
Does this skip filter caching and validation for events assigned to a regul=
ar
counter when !supports_cycle_counter(cspmu)?

arm_cspmu_get_event_idx() only dispatches ARM_CSPMU_EVT_CYCLES_DEFAULT to t=
he
dedicated cycle counter when supports_cycle_counter(cspmu) is true.  When it
is false, the event gets a regular counter, yet pcie_v2_pmu_event_init()
leaves event->hw.config1 as 0 and pcie_v2_pmu_validate_event() returns 0 ea=
rly
on is_cycle_counter_event(new_ev).

That bypasses RP/BDF mutual-exclusion and BDF conflict checks, lets
arm_cspmu_get_event_idx() record the unvalidated event as anchor_event duri=
ng
fake validation, and lets arm_cspmu_start() program its unvalidated filter
into PMEVFILTR.  Checking supports_cycle_counter(cspmu) alongside
is_cycle_counter_event() would keep both paths aligned with
arm_cspmu_get_event_idx().

[ ... ]

> diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
> index aa8ce4f29bc8b..39c43b1ca75ca 100644
> --- a/include/linux/perf_event.h
> +++ b/include/linux/perf_event.h
> @@ -384,6 +384,9 @@ struct pmu {
>  	 */
>  	int (*event_init)		(struct perf_event *event);
> =20
> +	/* Optional group validation under ctx::mutex at install time. */
> +	int (*validate_group)(struct perf_event *event);

[Severity: Low]
Should the comment for struct pmu::validate_group document its actual locki=
ng
and lifecycle contract?

At the call site in perf_event_open(), event->ctx and event->pmu_ctx are st=
ill
NULL, and the held lock is event->group_leader->ctx->mutex.  Saying only
"under ctx::mutex" risks future implementations dereferencing event->ctx (f=
or
example via lockdep_assert_event_ctx(event) or for_each_sibling_event()).

It would also help to note that validate_group() is only called from
perf_event_open() for non-software events with a group_leader (not singleto=
ns,
software siblings, inherit_event(), or perf_event_create_kernel_counter()),
and that it returns 0 or a negative errno with put_event() handling teardow=
n.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220132224.3766=
560-1-jiangtianfeng@linux.alibaba.com?part=3D1
