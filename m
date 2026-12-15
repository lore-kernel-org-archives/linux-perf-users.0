Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318518;
	b=JEifeQ+MHevoCMc5oNHvujTaWlIzYEVFUUi1BYc1DcnO7KpibYyrOnmbGmSmJkzp1BuT
	 jPKC5GdgEY/Mm5iJq9hwscf7TiH6w+owcJjNrbfOqKGJZeUGGOd/4HlhMCzBnrEhKfSuv
	 0crfnAr/KS25EEK3VntXOs/E/GaW7l7DiAVhWQIiAvA6WO5ELKyC9eRpa2DdYKOMX+zZ7
	 uBpulDvlfr1bji+3YbSmIxXyo0NDeHd47o/8HJhCcz+ydl0PwlU5vajozHoBs7Wd6Ck8y
	 kQu4sXAN8InLi3/vV8ul/0CTEWykYSo6RLp9zGE3RnNcC3fgcGmaqEbx4SwfP1WvP8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318518;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G+xGRrSoWTj92fZTOzHCxDeMJpBYWXV5uKdSU5hXDl8=;
	b=jX23GI+2GGxksnVhof22WScgD5mJb1c0vzDHgabbb774JFSEj+TsN/qYMfAYDnaRwM9S
	 BiuaXDj+gNreA7OwsCJW9wx3d75nXb/vymQuaM9a5JEUld22odY3GdyuSzzG3FOgsEe+1
	 9YwcBCoB0YJZHDDd59rortvMked/avCmtLsz63l4OxDqVvduVhDR/wGJieNvodeZ4emsZ
	 fzghSMgz9v4deV+qfrfGOSxA/SKbJmvdoYXmTIIgl1tF9Nr4mVsmUxvYQivegBabp13fj
	 Up6yXSBbjxMx87cFlGMk/Q0LmqqWZaYerlDGmOG6YGNAC9qKBX2CZKbgvzOXBd12MUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1n37mYd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760C2606A33B
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 07:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1n37mYd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CB701F00936;
	Tue, 15 Dec 2026 07:08:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318518;
	bh=G+xGRrSoWTj92fZTOzHCxDeMJpBYWXV5uKdSU5hXDl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U1n37mYdnAcNqCGNfwJi/trwFGF0uzdOxWcxxwF0FJ9mQWqFAsqbr9OBFGwbPSjEY
	 fFmP2yL1ftXbOvSTciw/MTYHs4ZuBQw4GmdSVWp+iCl10dx4QePPDyCVIZYAc4D0MS
	 jux3CUcB054YMqt6QNkuqy+Aaki61U4YxenBSu6OiegmX+tZctC6ko56tNg30rlcS2
	 zqjtYaSz1Nj3A0lCxuhm4umZIbVdsWsNTrUh2OJp8O9v3FQ9rXG13snqwMYo9Uq5qV
	 SIT3HurCpeEXOX3n/+6A7tDQYl7CcISf2s2btfhpBCN88leUk49+qIy6P1yfPnAlb5
	 /zlz5Tjcd3irg==
Message-ID: <sashiko-outbox-270103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/4] perf/core: Throttle a group from an irq_work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oancea Catalin" <john3@mailbox.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215064712.2176-3-john3@mailbox.org>
References: <20261215064712.2176-1-john3@mailbox.org>
 <20261215064712.2176-3-john3@mailbox.org>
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
Date: Tue, 15 Dec 2026 07:08:37 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] perf/core: software event in mixed group bypasses irq_work
  group throttling
- [Medium] perf/core: redundant group walks and PMU cycles in
  __perf_pending_disable()
- [Medium] perf/core: spurious cross-CPU IPIs in
  __perf_pending_disable()
- [Medium] perf/core: perf_adjust_freq_unthr_events() restarts
  NMI-throttled event
- [Low] perf/core: unconditional context-switch writes dirty waitq
  cacheline
--

commit 7c742da169aeb74e941e999b35765c8584167526
Author: Oancea Catalin <john3@mailbox.org>

perf/core: Throttle a group from an irq_work

This commit defers group throttling for grouped hardware events to
pending_disable_irq under ctx->lock with the PMU disabled, while keeping
inline throttling for singletons, software events, and architectures without
an irq_work interrupt. It also tracks partial and pending group throttling
via hw.throttled modes and group_leader->group_throttled so unthrottling
reloads events stopped while running.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 48ca4d9b9c762..ffb52184a65c4 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -2528,6 +2528,9 @@ event_sched_out(struct perf_event *event, struct pe=
rf_event_context *ctx)
>  	event->pmu->del(event, 0);
>  	event->oncpu =3D -1;
> =20
> +	/* A throttle request is for this run of the event only. */
> +	WRITE_ONCE(event->pending_throttle, 0);
> +
>  	if (event->pending_disable) {
>  		event->pending_disable =3D 0;
>  		perf_cgroup_event_disable(event, ctx);

[Severity: Low]
Does this unconditional store, along with WRITE_ONCE(event->group_throttled=
, 0)
in event_sched_in(), dirty the waitq cacheline on every context switch?

In struct perf_event, pending_throttle and group_throttled share the same
64-byte cacheline as waitq, so writing zero even when already clear introdu=
ces
false sharing with perf_poll() on other CPUs. Guarding both stores with
if (unlikely(READ_ONCE(...))) matches the adjacent pending_disable and
hw.throttled checks and keeps the cacheline shared on the common unthrottled
path.

[ ... ]

> @@ -4536,7 +4598,8 @@ static void perf_adjust_freq_unthr_events(struct li=
st_head *event_list)
> =20
>  		/*
>  		 * restart the event
> -		 * reload only if value has changed
> +		 * reload only if value has changed, or if the event was
> +		 * throttled while it ran
>  		 * we have stopped the event so tell that
>  		 * to perf_adjust_period() to avoid stopping it
>  		 * twice.
> @@ -4544,7 +4607,7 @@ static void perf_adjust_freq_unthr_events(struct li=
st_head *event_list)
>  		if (delta > 0)
>  			perf_adjust_period(event, period, delta, false);
> =20
> -		event->pmu->start(event, delta > 0 ? PERF_EF_RELOAD : 0);
> +		event->pmu->start(event, delta > 0 || reload ? PERF_EF_RELOAD : 0);
>  	}
>  }

[Severity: Medium]
Can this restart a frequency-mode event that an in-flight NMI just throttle=
d?

perf_event_task_tick() increments perf_throttled_seq before
perf_adjust_freq_unthr_context() calls perf_pmu_disable(). A PMI latched
before disable_all() can still arrive before event->pmu->stop() clears
cpuc->active_mask:

perf_event_task_tick()
  __this_cpu_inc(perf_throttled_seq)
  perf_adjust_freq_unthr_context()
    perf_pmu_disable()
    perf_adjust_freq_unthr_events()
      perf_event_group_throttled(event)
      <NMI>
        __perf_event_account_interrupt()
          perf_event_throttle(event, false)
            cmpxchg(&hwc->throttled, 0, PERF_THROTTLED_STOP)
            event->pmu->stop(event, 0)
      event->pmu->stop(event, PERF_EF_UPDATE)
      event->pmu->start(event, ...)  <-- restarts throttled event

The event then runs with hwc->throttled non-zero. Because
perf_event_throttle() returns early when cmpxchg(&event->hw.throttled, 0, .=
..)
sees non-zero, no further overflow can throttle it for the rest of the tick,
and a later perf_event_unthrottle(event, true) hits
WARN_ON_ONCE(!(event->hw.state & PERF_HES_STOPPED)) in x86_pmu_start().
Checking if (!READ_ONCE(hwc->throttled)) before event->pmu->start() avoids
restarting it.

[ ... ]

> @@ -7741,6 +7804,41 @@ static void __perf_pending_disable(struct perf_eve=
nt *event)
>  	 * Yay, we hit home and are in the context of the event.
>  	 */
>  	if (cpu =3D=3D smp_processor_id()) {
> +		if (READ_ONCE(event->pending_throttle)) {
> +			struct pmu *pmu =3D event->group_leader->pmu_ctx->pmu;
> +			struct perf_event_context *ctx =3D event->ctx;
> +			struct hw_perf_event *hwc =3D &event->hw;
> +
> +			/*
> +			 * ctx->lock keeps the group as it is: a sibling can
> +			 * be added from another CPU.
> +			 */
> +			raw_spin_lock(&ctx->lock);
> +			/*
> +			 * Clear the request first: the event can reach the
> +			 * limit again in an NMI right here.
> +			 */
> +			WRITE_ONCE(event->pending_throttle, 0);
> +			perf_pmu_disable(pmu);
> +			/*
> +			 * Nothing to do if a tick has begun a new period or
> +			 * the event was unthrottled since the request. The
> +			 * tick may have used up the count which makes it
> +			 * unthrottle, so count again.
> +			 */
> +			if (hwc->interrupts_seq =3D=3D __this_cpu_read(perf_throttled_seq) &&
> +			    hwc->interrupts >=3D max_samples_per_tick) {
> +				__this_cpu_inc(perf_throttled_count);
> +				tick_dep_set_cpu(smp_processor_id(), TICK_DEP_BIT_PERF_EVENTS);
> +				perf_event_throttle_group(event, true);
> +			}
> +			perf_pmu_enable(pmu);
> +			raw_spin_unlock(&ctx->lock);
> +		}
> +		/*
> +		 * Throttle before the disable, as the overflow path did: the
> +		 * disable schedules the event out, which drops the request.
> +		 */
>  		if (event->pending_disable) {
>  			event->pending_disable =3D 0;
>  			perf_event_disable_local(event);

[Severity: Medium]
Can multiple hardware counters in a group reaching max_samples_per_tick bef=
ore
irq_work runs cause repeated full group walks and PMU disable/enable cycles?

Because siblings keep running until irq_work executes, each overflowing
counter queues pending_disable_irq. The first __perf_pending_disable()
throttles the group without clearing hwc->interrupts, so every later member=
's
irq_work still satisfies hwc->interrupts >=3D max_samples_per_tick, takes
ctx->lock, cycles perf_pmu_disable()/perf_pmu_enable(), and walks all sibli=
ngs
executing cmpxchg(&event->hw.throttled, 0, ...) on each active event.

In addition, perf_pmu_disable() and perf_pmu_enable() are called even on st=
ale
requests where a tick or PERF_EVENT_IOC_PERIOD already cleared the conditio=
n.
Checking the throttle condition and whether the group is already throttled
before calling perf_pmu_disable(pmu) avoids both redundant MSR cycles and
repeated sibling walks.

[Severity: Medium]
Can __perf_pending_disable() now send spurious cross-CPU IPIs via
irq_work_queue_on() after event_sched_out() has already cleared
pending_throttle?

Previously, event_sched_out() cleared pending_disable while setting
PERF_EVENT_STATE_OFF, so the event would not schedule in elsewhere. Now
event_sched_out() clears pending_throttle while leaving the event
PERF_EVENT_STATE_INACTIVE:

CPU0                                  CPU1
__perf_event_account_interrupt()
  pending_throttle =3D 1
  irq_work_queue(&pending_disable_irq)
event_sched_out()
  pending_throttle =3D 0
  state =3D PERF_EVENT_STATE_INACTIVE
                                      event_sched_in()
                                        event->oncpu =3D 1
__perf_pending_disable()
  cpu =3D READ_ONCE(event->oncpu)
  irq_work_queue_on(..., 1)           <-- spurious IPI with no work

Checking if (!READ_ONCE(event->pending_throttle) &&
!READ_ONCE(event->pending_disable)) before irq_work_queue_on() avoids these
empty remote IPIs.

[ ... ]

> @@ -10824,8 +10922,35 @@ __perf_event_account_interrupt(struct perf_event=
 *event, int throttle,
>  	if (unlikely(throttle && hwc->interrupts >=3D max_samples_per_tick)) {
>  		__this_cpu_inc(perf_throttled_count);
>  		tick_dep_set_cpu(smp_processor_id(), TICK_DEP_BIT_PERF_EVENTS);
> -		perf_event_throttle_group(event);
> -		ret =3D 1;
> +		/*
> +		 * The events of a group are stopped together, from an
> +		 * irq_work: the interrupt handler of a PMU does not expect
> +		 * other counters to be stopped under it. This event runs on
> +		 * until then. If it overflows again before the irq_work has
> +		 * run, it is stopped here: with a short period, or with
> +		 * interrupts disabled, it would keep the CPU in its handler.
> +		 *
> +		 * A software event is not throttled from the interrupt
> +		 * handler of a PMU and throttles its group here: a group can
> +		 * hold thousands of them, and each can reach the limit before
> +		 * an irq_work runs. So does every event where the irq_work
> +		 * has no interrupt: it would run from the tick, which
> +		 * unthrottles right after it.
> +		 */
> +		if (!event->group_leader->nr_siblings ||
> +		    is_software_event(event) ||
> +		    !arch_irq_work_has_interrupt()) {
> +			perf_event_throttle_group(event, false);
> +			ret =3D 1;
> +		} else {
> +			WRITE_ONCE(event->pending_throttle, 1);
> +			WRITE_ONCE(event->group_leader->group_throttled, 1);
> +			irq_work_queue(&event->pending_disable_irq);
> +			if (hwc->interrupts > max_samples_per_tick) {
> +				perf_event_throttle(event, false);
> +				ret =3D 1;
> +			}
> +		}
>  	}

[Severity: High]
Does checking is_software_event(event) allow a software member of a mixed
hardware+software group to throttle hardware group members synchronously
without perf_pmu_disable(), ctx->lock, or reload?

__do_sys_perf_event_open() allows mixed groups such as a cycles leader with=
 a
cpu-clock sibling (reachable unprivileged at perf_event_paranoid =3D 2 with
exclude_kernel =3D 1), where in_software_context(event) is false but
is_software_event(event) is still true. When the software event hits
max_samples_per_tick, it calls perf_event_throttle_group(event, false) inli=
ne,
leaving Intel fixed-purpose counters running in hardware while cleared from
cpuc->active_mask because intel_pmu_disable_fixed() only updates
cpuc->fixed_ctrl_val and relies on __intel_pmu_enable_all() to write
MSR_ARCH_PERFMON_FIXED_CTR_CTRL.

Passing reload =3D false also stops running hardware sampling members witho=
ut
PERF_EF_UPDATE, so perf_event_unthrottle() restarts them without
PERF_EF_RELOAD and can lose their period. Stopping an AMD hardware counter
with the PMU still enabled can race with a PMI and trigger WARN("New overfl=
ows
for inactive PMCs") in amd_pmu_v2_handle_irq() or
WARN_ON_ONCE(hwc->state & PERF_HES_STOPPED) in x86_pmu_stop(). Finally,
perf_event_throttle_group() walks for_each_sibling_event() without ctx->loc=
k,
racing with disabled sibling insertion in perf_install_in_context().

Checking in_software_context(event) for the inline group-throttle branch, a=
nd
for a software member of a mixed group throttling only event inline while
queuing pending_disable_irq for the group, keeps hardware members throttled
under ctx->lock and perf_pmu_disable(pmu) with reload =3D true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215064712.2176=
-1-john3@mailbox.org?part=3D2
