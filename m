Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318564;
	b=Re+QZGzaqCXzfedrCvkel7RliqZ5+Rpycg+uan0tpIx+3UDCtlLWSrcgDAx2AJ2ME3OD
	 KiDbx14celXpTU7wNNZz2rozrM09GelBqt31XHyTR1E/zYEa7IjTjWo9gg+S4pKV4w0r9
	 yd7nc9vbvhL6ry7e2mcAFc+ViQg5b0G4hxtpKWH9Bp+XB8+PdHnRl6/mQn40B1welMA16
	 lpBMWJdPol4hV6PjB6zooKXMhKmZWQFW6eQMsWKWl1ntSj1f9p/9iVjCE4QU1ixb+bhKy
	 kjxkEIYr6vlrcQr6a8PKFLj89/WBLlD97CRSE1bQ9pj929AwEeSBOlLrfDVOw7sTQQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1DFDL3IGivVnil8FRNAlyrzZa2vyTOFMF9kVJgmxKpw=;
	b=0LZ4I4w6IVYHCtpgB4rPVJW2EdPh//99iBqzpWG84RjNzqbUBg95GwZb65CF3saU8F++
	 0+6b6POplqJGK4ip/OwmfLIhXHhh59b4O9PC/qIkBK3pzDYYUDzPjfRA6WFkkJ9ib34n1
	 /orzEX4P3g+k6Dd9CFZUxpyVtXpkidkWO6jFJYay8gBURndqa1bvilbvXxpC4T/wCYmEp
	 nlHYH79SCYzD+IPeRhIf8CKykPcz/oR/dF9NpmlmbAHIIGRbb7z5jsZOpcB6YAUy3hIIk
	 vh0yG4ASQzRKNyaDIUijPWDXCBgeJz3xFsWBJuaDGSB2pTXKa05YYvU89qDibELmBeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQvOF58c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4C8606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 07:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQvOF58c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592591F01564;
	Tue, 15 Dec 2026 07:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318564;
	bh=1DFDL3IGivVnil8FRNAlyrzZa2vyTOFMF9kVJgmxKpw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LQvOF58c4I1DUQHSqSfwPjAOVK9wBqhwh9mEZ8cQL9qNp7AZrDUBgozoiFovCU3ZQ
	 NW1A9aZ72F4E5mqyUn31dYSGRtgvB6t2EZSkFE6J5QRsMNw48TTCpgBoEyAxfTXCxW
	 PynKua2Fhs05amXwEPWVkYfGTGonuthZK6rRG3xxqKEZQ3FCi+2yOpa6H4B8cXX8y2
	 MI7erCwi8Ehk/lD1SO6OPo4cmP+61wt4cMJyy07uvdrRQN1f9V3UEAjMWmB6Wlm2wh
	 Ohm++xWwRJst1rRi2jYYhE93Sgni3vVvQVgarkCcOaOT7RZuPvmr+LjwWJ1bMEkEmh
	 FprHOe5SYLgBg==
Message-ID: <sashiko-outbox-270104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/4] perf/core: Keep the throttle mark out of
 hwc->interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oancea Catalin" <john3@mailbox.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215064712.2176-2-john3@mailbox.org>
References: <20261215064712.2176-1-john3@mailbox.org>
 <20261215064712.2176-2-john3@mailbox.org>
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
Date: Tue, 15 Dec 2026 07:09:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/core: NMI race in unthrottle/restart breaks xchg()
  throttling
--

commit a16fa1f21787e4733c18bac9c0f3b5c1ac851fc1
Author: Oancea Catalin <john3@mailbox.org>

perf/core: Keep the throttle mark out of hwc->interrupts

This commit moves the perf event throttle state out of
hw_perf_event::interrupts into a dedicated hw_perf_event::throttled field a=
nd
uses xchg() in perf_event_throttle() so an event is only stopped once when
throttled concurrently.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 0b015a868df67..48ca4d9b9c762 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -2821,6 +2819,7 @@ static void perf_event_unthrottle(struct perf_event=
 *event, bool start)
>  		return;
> =20
>  	event->hw.interrupts =3D 0;
> +	WRITE_ONCE(event->hw.throttled, 0);
>  	if (start)
>  		event->pmu->start(event, 0);
>  	if (event =3D=3D event->group_leader)
> @@ -2832,7 +2831,13 @@ static void perf_event_throttle(struct perf_event =
*event)
>  	if (event->state !=3D PERF_EVENT_STATE_ACTIVE)
>  		return;
> =20
> -	event->hw.interrupts =3D MAX_INTERRUPTS;
> +	/*
> +	 * An NMI can throttle the group while a throttle from another context
> +	 * is half way through it. Each event is stopped by one of them only.
> +	 */
> +	if (xchg(&event->hw.throttled, 1))
> +		return;
> +
>  	event->pmu->stop(event, 0);
>  	if (event =3D=3D event->group_leader)
>  		perf_log_throttle(event, 0);

[Severity: Medium]
Can an NMI racing with frequency adjustment or unthrottling leave a hardware
counter running with hw.throttled set, making it unthrottleable for the rest
of the tick?

For a singleton freq-mode event when max_samples_per_tick is 1, an NMI (such
as an AMD IBS NMI, since IBS has no pmu_disable callback, or a latched x86
core PMU NMI) can arrive in perf_adjust_freq_unthr_events() right before
event->pmu->stop():

perf_adjust_freq_unthr_events()
  if (READ_ONCE(hwc->throttled))       // false
  <NMI>
    __perf_event_account_interrupt()
      perf_event_throttle()
        xchg(&event->hw.throttled, 1)
        event->pmu->stop(event, 0)
  event->pmu->stop(event, PERF_EF_UPDATE)
  ...
  event->pmu->start(...)               <-- running with hw.throttled =3D=3D=
 1

Subsequent overflows in the same tick hit the xchg() early return and skip
event->pmu->stop().  Since x86 core PMU PMI handlers ignore the return value
of perf_event_overflow() and rely on perf_event_throttle() to stop the
counter, a short-period event can trigger an unbounded NMI storm.

A similar race occurs in __perf_event_period() on a software sibling of a
hardware group: perf_pmu_disable() only disables the software PMU, and
perf_event_unthrottle() clears hw.throttled before pmu->start().

If an NMI throttles the group in that window, the counter is started with
hw.throttled set and later hits WARN_ON_ONCE in x86_pmu_start().

Commit "perf/core: Throttle a group from an irq_work" later in this series
mitigates the multi-event group NMI path when arch_irq_work_has_interrupt()
is true, but the singleton path in perf_adjust_freq_unthr_events() and the
group path without irq_work interrupts remain affected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215064712.2176=
-1-john3@mailbox.org?part=3D1
