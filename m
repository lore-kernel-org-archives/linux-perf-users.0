Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081210;
	b=YBIFlKMVM/rszGRJgASx3ZgXFDEhgyvZjXr6B8G207lK/sgAEnh5F+jOut73X5UgJ49n
	 hHnfmbQPpnJAw26301gHHjovZHcBV0Sucbnri8ISYFH3UthKIfjPTznBTgYntE99Nv1MG
	 69NfBEyv4+bkW6HWoEC/x1m/i1JPVyLklrsIvpN7vCIhcI+V9cPdo1vjOUIf0zXByyid1
	 hGS8u2KLBzZaPta3ANc2oNwmd1TEwgQZZ9rTKCj772XUPp1d5l6OpyExc5lhrY1AvN3bK
	 d37DigP/l7BrhlGg3BmLAdxaAwBLL5UEMIlHI6w9jcUrLk4z6NXcgmhgtBURPeG8MuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tggf8DblBXsnTZKde3c4LZti49kR3/1iMs+rwvci550=;
	b=gQvFK5LzuSLip2DS5Lh9MuGBKKBGN90jGOdlzQKgzlvl8oI42n03nTRNCAWkb1HZfROr
	 DNs+ggyDjDsmQWzXVnHsMoRJbuEAdUe1BNdvvAbYYUJ3AAZrUm2mKL+TD/6CM6rw4PB7I
	 yOECauOPFFjJ88xXSElzEQV1Gj3m+oUZlP67vN3vg8uxSFmo0EXdmBafIkio4bH0Gyq4A
	 AV2KHW8ZvB+dlaQvvh3zddTJbAdCei/utHYIx4p4gzt8J0eb56M8DIV1x4VRpNJLwm/UO
	 WCdQT0dm4ewbCYuPVExGS9Ilnw/921FDLU0gUwmQs9dTgn1xqJ7j5eJdCHg590/9eiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1eaoe3j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F47B606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 03:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1eaoe3j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 988DA1F000D9;
	Thu, 24 Dec 2026 03:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798081209;
	bh=tggf8DblBXsnTZKde3c4LZti49kR3/1iMs+rwvci550=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H1eaoe3jKRT26kFDvCmSqS3T47rL96AkjMxG8JClRXo2xEDskwTivvCB0+1fn/RMl
	 puffED05b4STWneT6ay19duN10Mn8aXGGM003ieRLh1ISwyaGC6ULReJO5xY+Rj8xv
	 qBJzFf2UDQGsJD7G3iZuavV+sWJ1UhydV35Y0ZUxUf0QM7n1mX8MJJJfx7m4h+avfm
	 +Yv49Kg0ugXcy2HGB4mNlzqpQJ3kg2jiZB0J05gSMvfvUilDfJFFzrDksFLdjDUBBL
	 4d1dV43uvH6ZOw55MI+/Sf/bhXNNtcPTSW154DHIjNKW49R4tzMn4xE7NdWI6MEMl1
	 aohrCSe1LU6xg==
Message-ID: <sashiko-outbox-286787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Cancel swevent hrtimer on throttled events
 outside NMI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taiqi Ding" <yinshibai114@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <179808049948.2176.12837112947833025041@gmail.com>
References: <179808049948.2176.12837112947833025041@gmail.com>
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
Date: Thu, 24 Dec 2026 03:00:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] perf/core: self-deadlock on hrtimer lock in
  perf_swevent_cancel_hrtimer()
- [Medium] perf/core: wasted hrtimer lock and ktime_get() in
  perf_swevent_cancel_hrtimer()
--

commit aa35b21e8e6731280a5466939941fa6c100b5705
Author: Taiqi Ding <yinshibai114@gmail.com>

perf/core: Cancel swevent hrtimer on throttled events outside NMI

This patch replaces the hwc->interrupts !=3D MAX_INTERRUPTS check in
perf_swevent_cancel_hrtimer() with !in_nmi() so throttled software clock
events cancel their hrtimers outside NMI, and only updates
hwc->period_left when hrtimer_try_to_cancel() cancels a queued timer.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 466f76ba50a3d..692e3d36e2329 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -12537,20 +12537,22 @@ static void perf_swevent_cancel_hrtimer(struct =
perf_event *event)
>  	struct hw_perf_event *hwc =3D &event->hw;
> =20
[ ... ]
> -	if (is_sampling_event(event) && (hwc->interrupts !=3D MAX_INTERRUPTS)) {
> +	if (is_sampling_event(event) && !in_nmi()) {

[Severity: High]
Can this self-deadlock on hrtimer_cpu_base::lock outside NMI?

hrtimer_try_to_cancel() invokes trace_hrtimer_cancel() in non-NMI context
while hrtimer_cpu_base::lock is held.  Because perf_tracepoint shares
perf_sw_context with perf_cpu_clock and perf_task_clock, a sampling
timer:hrtimer_cancel event can be grouped with a sampling clock sibling:

hrtimer_try_to_cancel()
  lock_hrtimer_base(timer, &flags)
  trace_hrtimer_cancel(timer)
    perf_tp_event()
      ...
        perf_event_throttle_group()
          perf_event_throttle(clock_sibling)
            perf_swevent_cancel_hrtimer()
              hrtimer_get_remaining()
                lock_hrtimer_base(...)  <-- self-deadlock

Previously, perf_event_throttle() set hwc->interrupts =3D MAX_INTERRUPTS
before pmu->stop(), skipping the hrtimer base lock during throttling.
With only !in_nmi(), __hrtimer_get_remaining() re-acquires the held
hrtimer_cpu_base::lock with IRQs disabled, causing a CPU lockup.

>  		ktime_t remaining =3D hrtimer_get_remaining(&hwc->hrtimer);
> -		local64_set(&hwc->period_left, ktime_to_ns(remaining));
> =20
> -		hrtimer_try_to_cancel(&hwc->hrtimer);
> +		if (hrtimer_try_to_cancel(&hwc->hrtimer) > 0)
> +			local64_set(&hwc->period_left, ktime_to_ns(remaining));
>  	}
>  }

[Severity: Medium]
Should hrtimer_get_remaining() be called only after
hrtimer_try_to_cancel() returns > 0?

__hrtimer_get_remaining() always acquires hrtimer_cpu_base::lock and
reads ktime_get(), defeating hrtimer_try_to_cancel()'s lockless
!hrtimer_active() fast path.  When event_sched_out() stops an already
throttled timer, it pays that lock and clocksource cost then discards it.

Since __remove_hrtimer() leaves timer->node.expires and timer->base
intact, calling hrtimer_try_to_cancel() first and only calling
hrtimer_get_remaining() when it returns > 0 avoids the extra work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179808049948.2176.1=
2837112947833025041@gmail.com?part=3D1
