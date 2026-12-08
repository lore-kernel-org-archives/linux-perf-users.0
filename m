Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773537;
	b=01AwfOsmde4f2BJspsLbooZuBh2t/+DrpQLD3WITFHjU2bOpss9LtMMC1tIJlY43Pwjv
	 1WE0JF1zXxG/cRDK1s8sKubvaOoSyU3jshOSLvqNKZjnSHohPC+55KhtInc4trZQIDUxs
	 h6gH1HM+kOIpKjVMeGwneORUdJprO2reUxs8jWmn9FMftCfO7I4WWw2D5OftmUgunEaee
	 ADgtY7xtSbaW4Hc7L+4CxlnQTAAsxtmH/dHzOPSm0mZ1lqROOa421B8AGWQWG65cnzp+w
	 5B7cViSLwcBJDWuBKrdgR339H9TAfxUnJlbVrzv2BPQQycEPndCBC3XUHdEPodSjbmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773537;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VWnnfOnpzE4aa1FZSFnjQyDudsc7NPTn/++VWKUPWgE=;
	b=MQHZeN/StwTdO06YffJ/Pvj4MLIspDPITmNk+i+24e1IHBmr7FyIJ4es5Twu9DtV5fti
	 kl90Qg46z15kDRFkfxhNJXU03eTQ4wHN1VQUkjoy0oTY/s2eEWizHKE3aJeDmoP4O6EBs
	 pR8+oH3nkH0yUxTXeELSQYzYSKzLcskPVSFJrU39NcAtqlSiXyLx6UVuqzU4SCfdzKEYt
	 pmz6+sCaikWl2btpJ+V4uq0YrgWhxj5TPqiChsLMHZ3ZbY32UhSU1FiBopfyWHaiBzQF9
	 fdkydFVlY3KeSm98Y2e08uB0fUnQbDpEUyp25BhJIxOpnOFirwJrhG/K57UBqp2sOjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGN4ald4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DD0606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 23:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGN4ald4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76DC51F0092B;
	Tue,  8 Dec 2026 23:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773536;
	bh=VWnnfOnpzE4aa1FZSFnjQyDudsc7NPTn/++VWKUPWgE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CGN4ald46wV828T1iGPlivGvXnek7/Qm3+Qb8tYA2fxg0m0rOqs8RfKLbMb8zJi8V
	 xLj7vsLWShAPnO34YqI+ZrBUpwCiIY6CvfuGDOSyLtV0smTItIDjKj2Jz46XTzgHSx
	 WcyYUr9QUqhjeaNeiW0ShuBwGFCnt1RY7zgfkH+gvfeMWOr62BDB4NT+4VbaQFwzOY
	 MfeeZoxT6i4H40GF61pyuz5PRD7ALVmUEvmrVdhj/hLj12BrYyBbCjx+VjFsRlYHHh
	 5w7wBbkBs+5MfzzHp3/I7BkghLk+WPj8PrmUS7z2mAAw5yRfB6QeU5ZwMX6h6dnr5q
	 CYJ90jhaoK0fg==
Message-ID: <sashiko-outbox-257684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/5] perf/core: Throttle a group from an irq_work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oancea Catalin" <john3@mailbox.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208231707.58243-3-john3@mailbox.org>
References: <20261208231707.58243-1-john3@mailbox.org>
 <20261208231707.58243-3-john3@mailbox.org>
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
Date: Tue, 08 Dec 2026 23:45:36 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] perf/core: grouped clock events leave hrtimer armed after
  irq_work throttle
- [Medium] perf/core: spurious cross-CPU IPIs in
  __perf_pending_disable() after migration
- [Medium] perf/core: unconditional per-tick sibling_list scan under
  ctx->lock
- [Medium] perf/core: __perf_event_period() fails to cancel
  pending_throttle irq_work
- [Medium] perf/core: perf_event_unthrottle() drops PERF_EF_RELOAD for
  freq leaders
--

commit 839d4fe46c0881721564ae8d86c640079a30dce3
Author: Oancea Catalin <john3@mailbox.org>

perf/core: Throttle a group from an irq_work

This commit defers group throttling to an irq_work on architectures with
arch_irq_work_has_interrupt() so PMU interrupt handlers do not have sibling
counters stopped underneath them.  Events stopped from the irq_work use
PERF_EF_UPDATE and restart with PERF_EF_RELOAD, and the tick unthrottles a
group if any member is throttled.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index ca2f3a71a063c..687bdc0154894 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -2505,6 +2505,9 @@ event_sched_out(struct perf_event *event, struct pe=
rf_event_context *ctx)
>  	event->pmu->del(event, 0);
>  	event->oncpu =3D -1;
> =20
> +	/* A throttle request is for this run of the event only. */
> +	WRITE_ONCE(event->pending_throttle, 0);
> +

[Severity: Medium]
Can clearing pending_throttle here cause __perf_pending_disable() to send
spurious cross-CPU IPIs after a task migrates?

Unlike pending_disable, which moves the event to PERF_EVENT_STATE_OFF on
sched-out, clearing pending_throttle leaves the event
PERF_EVENT_STATE_INACTIVE so it can immediately schedule in on another CPU
with event->oncpu >=3D 0 and no pending work left.  When pending_disable_irq
runs on the old CPU, __perf_pending_disable() sees cpu !=3D smp_processor_i=
d()
and unconditionally forwards the work via irq_work_queue_on().

Checking whether pending_throttle or pending_disable is non-zero before
calling irq_work_queue_on() would avoid chasing migrating tasks with empty
remote IPIs.

[ ... ]

>  static void perf_event_unthrottle(struct perf_event *event, bool start)
>  {
> +	unsigned int throttled;
> +
>  	if (event->state !=3D PERF_EVENT_STATE_ACTIVE)
>  		return;
> =20
>  	event->hw.interrupts =3D 0;
> +
> +	/*
> +	 * A group can be throttled in part: an event which overflows again
> +	 * before the irq_work has stopped its group is stopped at once.
> +	 * Start only what a throttle has stopped.
> +	 */
> +	throttled =3D READ_ONCE(event->hw.throttled);
> +	if (!throttled)
> +		return;
> +
>  	WRITE_ONCE(event->hw.throttled, 0);
>  	if (start)
> -		event->pmu->start(event, 0);
> +		event->pmu->start(event, throttled =3D=3D PERF_THROTTLED_UPDATE ?
> +					 PERF_EF_RELOAD : 0);
>  	if (event =3D=3D event->group_leader)
>  		perf_log_throttle(event, 1);
>  }

[Severity: Medium]
Does clearing hw.throttled when start is false drop the PERF_EF_RELOAD
requirement for a frequency-mode hardware sampling group leader?

On the unthrottling tick, perf_adjust_freq_unthr_events() calls
perf_event_unthrottle_group(event, true) for a frequency-mode leader, so
perf_event_unthrottle() clears PERF_THROTTLED_UPDATE without restarting the
counter.  perf_adjust_freq_unthr_events() then passes PERF_EF_RELOAD to
event->pmu->start() only when delta > 0.

However, event->count can be lowered relative to hwc->freq_count_stamp
without updating freq_count_stamp (for example via PERF_EVENT_IOC_RESET
calling _perf_event_reset()), producing delta <=3D 0.  In that case
x86_pmu_start() is called with flags =3D=3D 0, skipping x86_pmu_set_period(=
) and
re-enabling a counter that may have wrapped past a lost overflow interrupt.

Checking whether the leader had PERF_THROTTLED_UPDATE before unthrottling
and passing PERF_EF_RELOAD when delta > 0 or that flag was set would
preserve the reload.

[ ... ]

> @@ -4496,7 +4555,7 @@ static void perf_adjust_freq_unthr_events(struct li=
st_head *event_list)
> =20
>  		hwc =3D &event->hw;
> =20
> -		if (READ_ONCE(hwc->throttled))
> +		if (perf_event_group_throttled(event))
>  			perf_event_unthrottle_group(event, is_event_in_freq_mode(event));
> =20
>  		if (!is_event_in_freq_mode(event))

[Severity: Medium]
Should perf_event_group_throttled() be skipped when no events were throttled
on this CPU?

perf_adjust_freq_unthr_context() runs on every scheduler tick under
ctx->lock with IRQs and the PMU disabled whenever pmu_ctx->nr_freq > 0, even
when unthrottle is false.  Calling perf_event_group_throttled()
unconditionally turns the per-group O(1) check into a full sibling_list walk
on every tick, increasing hardirq ctx->lock hold time proportionally to the
number of active siblings.

Passing the unthrottle boolean from perf_adjust_freq_unthr_context() into
perf_adjust_freq_unthr_events() to gate this check would keep normal ticks
O(1) per group.

[ ... ]

> @@ -7708,6 +7767,34 @@ static void __perf_pending_disable(struct perf_eve=
nt *event)
>  	 * Yay, we hit home and are in the context of the event.
>  	 */
>  	if (cpu =3D=3D smp_processor_id()) {
> +		if (READ_ONCE(event->pending_throttle)) {
> +			struct pmu *pmu =3D event->group_leader->pmu_ctx->pmu;
> +			struct hw_perf_event *hwc =3D &event->hw;
> +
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
> +		}

[Severity: Medium]
Can a stale pending_throttle irq_work re-throttle a group right after
PERF_EVENT_IOC_PERIOD restarts it?

When a grouped event hits max_samples_per_tick, pending_throttle is set to 1
while hw.throttled remains 0 until pending_disable_irq runs.  If
__perf_event_period() runs on event->oncpu in that window, it sees
hw.throttled =3D=3D 0, skips perf_event_unthrottle_group(), and leaves
pending_throttle set with hwc->interrupts >=3D max_samples_per_tick.  When
pending_disable_irq runs next, it immediately stops the group that
PERF_EVENT_IOC_PERIOD just restarted.

Clearing event->pending_throttle and resetting hw.interrupts in
__perf_event_period() would cancel the stale request.

[ ... ]

> @@ -10791,8 +10878,34 @@ __perf_event_account_interrupt(struct perf_event=
 *event, int throttle,
>  	if (unlikely(throttle && hwc->interrupts >=3D max_samples_per_tick)) {

[ ... ]

> +		} else {
> +			bool grouped =3D event->group_leader->nr_siblings;
> +
> +			if (grouped) {
> +				WRITE_ONCE(event->pending_throttle, 1);
> +				irq_work_queue(&event->pending_disable_irq);
> +			}
> +			if (!grouped || hwc->interrupts > max_samples_per_tick) {
> +				perf_event_throttle(event, false);
> +				ret =3D 1;
> +			}
> +		}

[Severity: High]
Can returning 0 here leave a grouped cpu-clock or task-clock hrtimer armed
across throttle and sched-out, allowing it to fire on the wrong CPU after
migration?

On the first overflow at max_samples_per_tick,
__perf_event_account_interrupt() returns 0, so perf_swevent_hrtimer()
returns HRTIMER_RESTART and re-arms hw.hrtimer.  When
__perf_pending_disable() then throttles the group, perf_event_throttle()
sets hw.throttled before calling pmu->stop(), and
perf_swevent_cancel_hrtimer() skips hrtimer_try_to_cancel() whenever
hw.throttled is non-zero.  The same check also skips cancellation during
event_sched_out() -> pmu->del(), leaving the hrtimer armed on CPU0 while the
task migrates to CPU1:

CPU0                              CPU1
perf_swevent_hrtimer()
  __perf_event_account_interrupt()
    pending_throttle =3D 1
    irq_work_queue(...)
    returns 0
  returns HRTIMER_RESTART
__perf_pending_disable()
  perf_event_throttle()
    hw.throttled =3D STOP
    pmu->stop() -> skips cancel
event_sched_out()
  pmu->del() -> skips cancel
                                  event_sched_in()
                                    oncpu =3D 1, state =3D ACTIVE
                                    hw.throttled =3D 0
                                    cpu_clock_event_start()
                                      hw.state =3D 0
perf_swevent_hrtimer()
  sees ACTIVE, !STOPPED
  perf_event_overflow()  <-- samples CPU0's task, races on CPU-local state
                                      hrtimer_start() -> keeps CPU0 base

Because perf_swevent_hrtimer() does not check event->oncpu =3D=3D
smp_processor_id(), the stale callback on CPU0 runs concurrently with CPU1,
sampling another user's task IP, registers, or stack into an unprivileged
user's ring buffer (at default perf_event_paranoid=3D2) and racing on unloc=
ked
CPU-local counter and ring-buffer state.  If hrtimer_start() runs while
CPU0's callback is executing, switch_hrtimer_base() and hrtimer_keep_base()
also leave the timer stranded on CPU0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208231707.5824=
3-1-john3@mailbox.org?part=3D2
