Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819728;
	b=Kaaba+R7aHjT4i8YqZp9NC5CMG1GtmdezCnyFS6xD3gl662rhQY3GXEmUGsZJ3vmMqkV
	 Id5hdPOwXX/QaOdhDN7hUJivdP+n5jxCMcgsnp5VWR27hH7+eu9IlTK186x0gKrRLwrMy
	 rjPez4KA4wnZwLP0VHocpQxlrFsGqrDKpTlBMcIo+kZ8V4strUY5h9gNnRcvy2jytW2xi
	 qUYdQefD/ByHoT20YbV4j5IQCzG98NvDsuo/abeIApKF5iCWjMo7u+Q27TrZ+/sqyGVpU
	 TVuaFsKGsgXScJjpt4vOk9jeH2u7E7GxqeO/bxzFnlhQWlLtutQbLcUlajn9Uli7udQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aStx0SDOq5N27Wit2PMXEcrfTOJc2m+uoVcPk/XlyMM=;
	b=D1sxGkFWAxDN7YUPHsv9O2taxS4s0kSWQ/vn2qp/QCBpnl0KNRpR5IzjAkISpqil/6C9
	 3C5TbVACZQ1q1CoLGPrMEb2GFj+/quTXf4xmTiHZrMxFXkGZHe97LP/XczHaAuF0znfBe
	 HPSmwhd57dom5aRODuT554dcJVm2Lr6iLOQAjpPFutJRc9vxFHA4aruU7SAdvRMOLReUF
	 v3ktfI7baAbS2TyfMN+f8d2+QajKwu3LQRudTMi2td0kgFdefWFlwkeToFJ5xX4t/YVEq
	 PZjoegJiiC6jl7tCP1dS2kQuYM1LaqdxX7z7eHSvoPnXuHiLSDLjFJWoP0gkG/nYhwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfaCAOQG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55F8606A31F
	for <linux-perf-users@vger.kernel.org>; Fri,  1 Jan 2027 16:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfaCAOQG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF301F000CA;
	Fri,  1 Jan 2027 16:08:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798819728;
	bh=aStx0SDOq5N27Wit2PMXEcrfTOJc2m+uoVcPk/XlyMM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bfaCAOQG462svDY/OZ/TGZq0rCigX/6d9HBDR2lhYMtSt11NFezZS6a4IoSOj1bHn
	 jxbO+68A9Mpmk0DDAu5CGa25auOwcA53+Kw4Fo34IHkjSditLzs8S3oJ//UGaVL1pW
	 TQAnZEGTYR5JWS+cxBvb/LWZ7FHsCQY9db8cIYuPPKKpPwSnDESJthm27Iz+FND7sm
	 dx3Zd+KJ6WSV7jbSN2iLTQPk67odmAoP+lqH8p5EFK7ljO49lQmYNHzdCe477bbLqD
	 buceGNsxpn+AQJ1CR0IHITs6i9dHFKfcSYUyVStByWgpYKHvp3MZhXiJ67PWSFv78W
	 VTicuVT0eAj/Q==
Message-ID: <sashiko-outbox-294846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: use SMP acquire/release ordering for cgroup
 time and is_active
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Wang" <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <179881814719.715276.3868636369212545825@otcaix.iscas.ac.cn>
References: <179881814719.715276.3868636369212545825@otcaix.iscas.ac.cn>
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
Date: Fri, 01 Jan 2027 16:08:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] perf/core: hot-path SMP fence regression on context/cgroup
  switch and NMI
- [Medium] perf/core: SMP barriers fail to make remote
  calc_timer_values() safe
- [Medium] perf/core: missing WRITE_ONCE and release barriers on
  EVENT_TIME clears
- [Low] perf/core: unnecessary smp_wmb() in ctx_sched_out() on no-op and
  partial paths
--

commit d4ba80279a17ce9fb995292f91f0656a85bf084e
Author: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

perf/core: use SMP acquire/release ordering for cgroup time and is_active

This commit replaces the compiler-only __store_release() and
__load_acquire() helpers with smp_store_release() and smp_load_acquire(),
and upgrades the barrier() calls before ctx->is_active updates in
ctx_sched_out() and ctx_sched_in() to smp_wmb() with WRITE_ONCE().

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index d9fad65f4c40b..eede2ff0809bb 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -795,21 +795,12 @@ perf_event_set_state(struct perf_event *event, enum=
 perf_event_state state)
>  }
> =20
>  /*
> - * UP store-release, load-acquire
> + * Cross-CPU store-release, load-acquire for remote perf_event_update_us=
erpage().
>   */
> -
> -#define __store_release(ptr, val)					\
> -do {									\
> -	barrier();							\
> -	WRITE_ONCE(*(ptr), (val));					\
> -} while (0)
> -
> -#define __load_acquire(ptr)						\
> -({									\
> -	__unqual_scalar_typeof(*(ptr)) ___p =3D READ_ONCE(*(ptr));	\
> -	barrier();							\
> -	___p;								\
> -})
> +/* Pairs with __load_acquire() on the same field. */
> +#define __store_release(ptr, val)	smp_store_release((ptr), (val))
> +/* Pairs with __store_release() on the same field. */
> +#define __load_acquire(ptr)		smp_load_acquire((ptr))

[Severity: Medium]
Can one-sided smp_store_release() and smp_load_acquire() actually make
remote perf_event_update_userpage() -> calc_timer_values() safe against a
concurrently running owning CPU?

calc_timer_values() reads *now =3D perf_clock() on the remote CPU before
perf_event_time_now() or perf_cgroup_event_time_now() executes
smp_load_acquire():

CPU0 (owning)                     CPU1 (remote)
[inactive, time=3D100, tstamp=3D100]
                                  calc_timer_values()
                                    *now =3D perf_clock()  /* 1000 */
ctx_sched_in() / cgroup switch
  offset =3D 100 - 1050 =3D -950
  smp_store_release(active, 1)
                                    perf_event_time_now(event, 1000)
                                      smp_load_acquire(active) /* 1 */
                                      ctx_time =3D 1000 + (-950) /* 50 */
                                    __perf_update_times()
                                      delta =3D 50 - 100  <-- u64 underflow

Because delta is unsigned, time_enabled and time_running written to
struct perf_event_mmap_page wrap by ~2^64 ns.  Even after
smp_load_acquire() observes an active context or cgroup, CPU0 can schedule
out and back in before READ_ONCE(times[T_TOTAL].offset) runs, causing the
same backward jump and underflow.

There are also three other cross-CPU races on this path.  perf_clock()
uses per-CPU local_clock(), so clock skew across CPUs can yield
ctx_time < event->tstamp while arch_perf_update_userpage() runs on the
wrong CPU.  __perf_update_times() reads event->state, event->tstamp, and
total_time_* without ctx->lock, and __perf_event_time_ctx() does plain
loads of times[].time concurrently with update_perf_time_ctx().
__perf_event_time_ctx_now() also calls is_guest_mediated_pmu_loaded(),
which checks guest_ctx_loaded on the remote caller's CPU rather than
event->cpu.

Instead of promoting these NMI barriers to SMP fences, serializing the two
cold remote callers (perf_mmap_rb() and _perf_event_reset()) onto the
owning CPU under ctx->lock, for example via event_function_call(), would
avoid these races.

[Severity: High]
Does replacing compiler barrier() with smp_store_release(),
smp_load_acquire(), and smp_wmb() introduce a hot-path performance
regression on weakly-ordered SMP architectures (ARM64, ARM32, RISC-V,
PowerPC)?

On every cross-cgroup context switch, perf_cgroup_switch() calls
ctx_sched_out() -> update_cgrp_time_from_cpuctx() and ctx_sched_in() ->
perf_cgroup_set_timestamp(), walking the cgroup ancestor chain and
executing __store_release(&info->active, ...) at every level.  That adds
2 * depth hardware release fences plus two smp_wmb() barriers to every
cross-cgroup switch.

Task context switches with perf events also pay smp_wmb() in
ctx_sched_out() and ctx_sched_in(), and every NMI perf_output_read(), BPF
perf_event_read_local(), and local perf_event_update_userpage() pays
smp_load_acquire() in perf_event_time_now() or
perf_cgroup_event_time_now().  Since all of these hot paths are strictly
CPU-local, serializing perf_mmap_rb() and _perf_event_reset() onto the
owning CPU would avoid the hot-path fence cost altogether.

[ ... ]

> @@ -3682,12 +3673,9 @@ ctx_sched_out(struct perf_event_context *ctx, stru=
ct pmu *pmu, enum event_type_t
>  	 */
>  	__ctx_time_update(cpuctx, ctx, ctx =3D=3D &cpuctx->ctx, event_type);
> =20
> -	/*
> -	 * CPU-release for the below ->is_active store,
> -	 * see __load_acquire() in perf_event_time_now()
> -	 */
> -	barrier();
> -	ctx->is_active &=3D ~active_type;
> +	/* Release for ->is_active store; pairs with perf_event_time_now(). */
> +	smp_wmb();
> +	WRITE_ONCE(ctx->is_active, ctx->is_active & ~active_type);
> =20
>  	if (!(ctx->is_active & EVENT_ALL)) {
>  		/*

[Severity: Medium]
Even under this SMP-barrier design, do the writes that actually clear
EVENT_TIME still miss WRITE_ONCE() and release barriers?

perf_event_time_now() tests EVENT_TIME via __load_acquire(&ctx->is_active).
In ctx_sched_out(), active_type strips EVENT_FLAGS, so normal callers
(EVENT_ALL, EVENT_PINNED, EVENT_FLEXIBLE, EVENT_CGROUP, EVENT_GUEST) do
not clear EVENT_TIME in the WRITE_ONCE() store; EVENT_TIME is cleared by
the plain ctx->is_active =3D 0 store right below (and frozen contexts use a
plain ctx->is_active &=3D EVENT_TIME_FROZEN).

In __perf_remove_from_context(), removing the last event from an active
context updates ctx->time via ctx_time_update() and then executes a plain
ctx->is_active =3D 0 with neither WRITE_ONCE() nor a release barrier, so a
remote perf_mmap_rb() can observe ctx->is_active =3D=3D 0 with stale
ctx->time.time.  ctx_time_freeze() and __perf_ctx_unlock() also mutate
ctx->is_active with plain accesses concurrently with remote
smp_load_acquire(&ctx->is_active).

Also, the new comment above __load_acquire() says it pairs with
__store_release() on the same field, but ctx->is_active never uses
__store_release().

[Severity: Low]
Does ctx_sched_out() execute smp_wmb() unconditionally even when
EVENT_TIME is not cleared or ctx->is_active does not change?

On KVM mediated vPMU guest entry, perf_load_guest_context() calls
ctx_sched_out() with EVENT_GUEST, where active_type is 0, executing up to
two smp_wmb() fences and no-op WRITE_ONCE() stores per VM entry.  Partial
sched-outs such as perf_event_context_sched_in() ->
ctx_sched_out(&cpuctx->ctx, NULL, EVENT_FLEXIBLE) and frozen contexts also
emit smp_wmb() while leaving EVENT_TIME set, unlike ctx_sched_in() which
guards smp_wmb() with !(is_active & EVENT_TIME).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179881814719.715276=
.3868636369212545825@otcaix.iscas.ac.cn?part=3D1
