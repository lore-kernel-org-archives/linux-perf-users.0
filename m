Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657563;
	b=gQPJHhAs1+ut2JOwvZUe5u3mcjBUVQwV4ScLyXwK/yyYcOgqqNn2HZvYtuYpxin8ZcUq
	 rtsogeTLX97mLpRoxtXrbxZQWJi8pccr0KDpxio8AY21EyzjG9ruMo9eO8W3wN4LO/ttZ
	 tQxMnl1yTsvY/zNuKIA3UmkCTfLikaOlK0G6zSxmn65MJNYFrkUuoF4LMtghol/rG13tm
	 XGGpfUV+FJt+cCaCIIvLBlDUwpEJvpTgYBooUNrCLBFGKXc22TjeEdE3iK6dUp0lm+w7w
	 I3zhCH0fRUoMBX6rx0OAwvJufx2fW32IwTCgIUkflCEUOf9/5gQmk3GNYS4+lXFNiWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CoWtkhjq4QN8mRA59plZaXKL7YaGlQOUjc8Ld63A6QQ=;
	b=b+pl/QOQ8CqC5k1NI/SQgL23mRlhq5eZAx9Xll6SmsY0kzReWFaoI0UPH3iA85M9jq1T
	 Y79lne1HdqZpjks6Ji0qHhnhDp8d0cQSzhDBPuUif0DwSAnaD53WSfMMC+NKc4U1BqHHE
	 3+ZHNZGs+gxaJ9Ifyt3bQLR4omLZKEKktKM2a3F9mxjewN30pth4uRkL0DscXKPyG+xT1
	 5umHB7kUJJbhn9cAeZYc+G926uuYo3NNZD29IZCnJfPey5rJVfREjn+ojBbaESKgECJq4
	 PgTK+CA2747Be0GLn3xgHQZfC7sZnBtLbqRZY/imHjY3yKXdJyaJMc8RKdzJqX56q4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YnUhT/Q1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770CB606A32D
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 05:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnUhT/Q1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3364B1F000D9;
	Sat, 19 Dec 2026 05:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657563;
	bh=CoWtkhjq4QN8mRA59plZaXKL7YaGlQOUjc8Ld63A6QQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YnUhT/Q1EPuIjONyZL/YJ8oRWjk+vKkorT4J5eorN2QKktvJ6U1QLvutke9V5TrAk
	 6P2ZIpWDjVUXQLsrQMrRe8bZtSC7HxKlS01E5kJFvdubNggcSfGu04Lf6R/2YIYUm3
	 p8z/iNMxWc/s2uaXb4eEHKdU35eVywDfojuKwAxOSM6W/dUwLhHKQCPgCGJo5SVAE5
	 tVKUm8BNtnv/Hl1QCwY2V6K2er9b/T8edxXX7Nodw2+Nhv9pH+phXHqzjlIjwHskM+
	 jTOlbJ98QXFIxNlmXbh/OBrQ6DHTmkMDi6/PHoiYTo9h6ak5xtgO5eeePVn13fCrzV
	 qa4s0V+6TMi3Q==
Message-ID: <sashiko-outbox-279034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Prevent swevent hrtimer cross-CPU overflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Yi Hsu" <xy@heapracer.io>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261219050608.88375-1-xy@heapracer.io>
References: <20261219050608.88375-1-xy@heapracer.io>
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
Date: Sat, 19 Dec 2026 05:19:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] perf/core: NMI self-deadlock in
  perf_swevent_cancel_hrtimer() on throttle
- [High] perf/core: recursive cpu_base->lock deadlock in
  perf_swevent_cancel_hrtimer()
- [Low] perf/core: unpaired READ_ONCE() in perf_swevent_hrtimer() for
  hw.state/oncpu
- [Low] perf/core: Fixes trailer cites eb3182ef0405 instead of
  bc4394e5e79c
--

commit bc0ffbfde14e930568d37aacb97a38fcb5972aed
Author: Xin Yi Hsu <xy@heapracer.io>

> perf/core: Prevent swevent hrtimer cross-CPU overflow
>
> Two issues in the software-event hrtimer path allow
> perf_swevent_hrtimer() to invoke perf_event_overflow() on a foreign CPU
> after a task migrates:
>
> 1. perf_swevent_cancel_hrtimer() skips hrtimer_try_to_cancel() whenever
>    hwc->interrupts =3D=3D MAX_INTERRUPTS. When a sibling event throttles =
the
>    perf group (perf_event_throttle() sets hwc->interrupts to
>    MAX_INTERRUPTS before calling event->pmu->stop()), the leader's pinned
>    hrtimer is never cancelled on stop or sched-out and remains armed on
>    the old CPU.
>
> 2. perf_swevent_hrtimer() checks event->state and PERF_HES_STOPPED, but
>    does not verify that the event is still scheduled on the current CPU
>    (READ_ONCE(event->oncpu) !=3D smp_processor_id()). If the single
>    embedded hwc->hrtimer callback fires or is already executing on the
>    old CPU while the task migrates to another CPU and event_sched_in()
>    unthrottles the event and clears PERF_HES_STOPPED, the callback on the
>    old CPU passes the guard and calls perf_event_overflow() while
>    event->ctx->task is already running on the new CPU.
>
> Since commit 34dc983cc162 ("perf: Fix sigtrap vs fast-switch"),
> __perf_event_overflow() queues event->pending_task onto event->ctx->task
> before incrementing event->refcount and event->ctx->nr_no_switch_fast.
> That ordering relies on perf_event_overflow() running on the CPU that
> owns the context, so task_work_run() cannot execute until the current IRQ
> handler returns. When perf_swevent_hrtimer() runs on a foreign CPU,
> task_work_add(event->ctx->task, ...) wakes the CPU running the task,
> which can execute perf_pending_task() -> put_event(event) before
> __perf_event_overflow() calls atomic_long_inc_not_zero(&event->refcount).
> This drops the open file descriptor's sole reference (1 -> 0) and frees
> the live perf_event via RCU while it remains installed in ctx and
> referenced by the open fd, causing a slab-use-after-free.
>
> Fix both defects in the swevent hrtimer path:
>
> - In perf_swevent_cancel_hrtimer(), always invoke hrtimer_try_to_cancel()
>   for sampling events even when throttled (hwc->interrupts =3D=3D
>   MAX_INTERRUPTS). Commit eb3182ef0405 ("perf/core: Fix system hang
>   caused by cpu-clock usage") already replaced hrtimer_cancel() with
>   non-deadlocking hrtimer_try_to_cancel(), so skipping cancellation when
>   throttled is no longer needed to avoid self-deadlock (keep the
>   MAX_INTERRUPTS guard only around saving period_left).
>
> - In perf_swevent_hrtimer(), return HRTIMER_NORESTART if
>   READ_ONCE(event->oncpu) !=3D smp_processor_id(), and use READ_ONCE() for
>   event->state and event->hw.state. Because migration necessarily runs
>   event_sched_out() (setting oncpu =3D -1) on the old CPU before
>   event_sched_in() on the new CPU, a callback executing on the old CPU
>   always observes oncpu !=3D smp_processor_id() and aborts before calling
>   perf_event_overflow(). Once overflow is restored to same-CPU execution
>   with hardirqs disabled, __perf_event_overflow() is serialized with
>   perf_pending_task() and event teardown.
>
> This issue was discovered by an AI-assisted code review agent and
> validated on an unmodified v7.4-rc7 (c562ba94045a) KASAN kernel in QEMU
> without kernel modifications or error injection. A standalone reproducer
> is available and shared separately in private with the maintainers. The
> fix was verified against the reproducer on a rebuilt v7.4-rc7 KASAN
> kernel; kernel selftests were not run.
>
> Fixes: eb3182ef0405 ("perf/core: Fix system hang caused by cpu-clock usag=
e")
> Fixes: 34dc983cc162 ("perf: Fix sigtrap vs fast-switch")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xin Yi Hsu <xy@heapracer.io>

[Severity: Low]
Does the first Fixes: trailer cite the right commit?  Commit eb3182ef0405
("perf/core: Fix system hang caused by cpu-clock usage") only switched
hrtimer_cancel() to hrtimer_try_to_cancel() inside the existing
hwc->interrupts !=3D MAX_INTERRUPTS check.

That guard in perf_swevent_cancel_hrtimer() was introduced by commit
bc4394e5e79c ("perf: Fix the throttle error of some clock events"), so
this should cite:

  Fixes: bc4394e5e79c ("perf: Fix the throttle error of some clock events")

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index d9fad65f4c40b..76a799a2466e5 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -12530,8 +12530,9 @@ static enum hrtimer_restart perf_swevent_hrtimer(=
struct hrtimer *hrtimer)
> =20
>  	event =3D container_of(hrtimer, struct perf_event, hw.hrtimer);
> =20
> -	if (event->state !=3D PERF_EVENT_STATE_ACTIVE ||
> -	    event->hw.state & PERF_HES_STOPPED)
> +	if (READ_ONCE(event->state) !=3D PERF_EVENT_STATE_ACTIVE ||
> +	    READ_ONCE(event->hw.state) & PERF_HES_STOPPED ||
> +	    READ_ONCE(event->oncpu) !=3D smp_processor_id())
>  		return HRTIMER_NORESTART;
> =20
>  	event->pmu->read(event);

[Severity: Low]
Should the writers to event->hw.state and event->oncpu use WRITE_ONCE()
to pair with these READ_ONCE() loads?

cpu_clock_event_start(), cpu_clock_event_stop(), task_clock_event_start(),
and task_clock_event_stop() update event->hw.state with plain stores, and
event_sched_out() (as well as the error path in event_sched_in()) clears
event->oncpu =3D -1 with a plain store.  Without matching WRITE_ONCE(),
concurrent NMI throttling or cross-CPU sched-out leaves unmarked data
races under KCSAN.

> @@ -12586,10 +12587,12 @@ static void perf_swevent_cancel_hrtimer(struct =
perf_event *event)
>  	 * which guarantees that perf_swevent_hrtimer() will stop the
>  	 * hrtimer once it sees the PERF_HES_STOPPED flag.
>  	 */
> -	if (is_sampling_event(event) && (hwc->interrupts !=3D MAX_INTERRUPTS)) {
> -		ktime_t remaining =3D hrtimer_get_remaining(&hwc->hrtimer);
> -		local64_set(&hwc->period_left, ktime_to_ns(remaining));
> +	if (is_sampling_event(event)) {
> +		if (hwc->interrupts !=3D MAX_INTERRUPTS) {
> +			ktime_t remaining =3D hrtimer_get_remaining(&hwc->hrtimer);
> =20
> +			local64_set(&hwc->period_left, ktime_to_ns(remaining));
> +		}
>  		hrtimer_try_to_cancel(&hwc->hrtimer);
>  	}
>  }

[Severity: Critical]
Can calling hrtimer_try_to_cancel() here deadlock on cpu_base->lock or
base->seq when throttling runs in NMI context?

perf_event_open() lets an unprivileged user (under the default
sysctl_perf_event_paranoid =3D 2, with exclude_kernel =3D 1) group a sampli=
ng
cpu-clock or task-clock event with a hardware PMU event.  When the
hardware event overflows in NMI context and hits max_samples_per_tick,
perf_event_throttle_group() calls perf_event_throttle() on every member,
setting hw.interrupts =3D MAX_INTERRUPTS and calling event->pmu->stop(event,
0).

hrtimer_start_range_ns()
  lock_hrtimer_base()            (holds base->cpu_base->lock)
  <NMI>
    perf_event_nmi_handler()
      ...
        perf_event_throttle_group()
          perf_event_throttle()
            cpu_clock_event_stop()
              perf_swevent_cancel_hrtimer()
                hrtimer_try_to_cancel()
                  lock_hrtimer_base()  <-- deadlock

hrtimer_try_to_cancel() is not NMI-safe: lock_hrtimer_base() self-deadlocks
on base->cpu_base->lock, hrtimer_active() spins forever if the NMI
interrupted a base->seq writer on the same CPU, and remove_hrtimer() can
reprogram clockevent hardware from NMI context.  This causes a permanent
CPU hard lockup.

Only cancelling the hrtimer on teardown paths such as event_sched_out() ->
pmu->del() -> stop(event, PERF_EF_UPDATE), rather than during throttle
stop(event, 0), would keep hrtimer_try_to_cancel() out of NMI context.

[Severity: High]
Can this also recursively deadlock on base->cpu_base->lock when a
tracepoint or kprobe sibling throttles the group?

perf_tracepoint and perf_kprobe share perf_sw_context, so a sampling
tracepoint such as timer:hrtimer_start or timer:hrtimer_cancel can be
grouped with a sampling cpu-clock or task-clock event.  Those tracepoints
fire while hrtimer_start_range_ns() or hrtimer_try_to_cancel() holds
base->cpu_base->lock.

When perf_swevent_overflow() reaches overflow >=3D 2 (for example in
attr.freq =3D 1 mode or after PERF_EVENT_IOC_PERIOD resets period_left to
0), the second iteration passes throttle =3D 1 into __perf_event_overflow()
and throttles the group synchronously:

hrtimer_start_range_ns()
  lock_hrtimer_base()            (holds base->cpu_base->lock)
  trace_hrtimer_start()
    perf_tp_event()
      ...
        perf_event_throttle_group()
          perf_event_throttle()
            cpu_clock_event_stop()
              perf_swevent_cancel_hrtimer()
                hrtimer_try_to_cancel()
                  lock_hrtimer_base()  <-- deadlock

Because hrtimer_try_to_cancel() now runs even when hwc->interrupts =3D=3D
MAX_INTERRUPTS, it re-enters lock_hrtimer_base() on the same CPU and
immediately hard-locks the CPU on any architecture, even without hardware
PMUs or NMIs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219050608.8837=
5-1-xy@heapracer.io?part=3D1
