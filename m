Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773280;
	b=nIi2b7NHajFfjN0UHwjD/b5Q9NdZQJdGR8DTil5g8fjJWEA+N2tH/YmrlnO7+S2rgUi5
	 jwNhvjvgpV9P7wIHCP2m1q6ADsslkQJrZ6DsDyOxoAwkoYmrWXvDlo/4dH228zLzbBlZp
	 GzDR7TEm5tTyolHJOiOK2jiLWWGfX/KzXxWqv4Kx0a39WEvOCHtpPSNmPcUrnQnWcQSha
	 cUgtV/2ze/ylJlJ5A2hZVwgWrOfbmlUVysgqldL+Ld97REylW2uEXJwpgN6V9IiovJmsV
	 PYgS1pBNeM3Gsj75bcCp71ZZZvD8FMT/+9Q2ZXcEi+ijn2czwJf1HOEiwEEUuynTXEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773280;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cMLDtf6tfhjOQ5PmUMNnsIzpkx/OroW7jilVEieGPeM=;
	b=tA7dobTZlQFIyK2irBzlwJQJWbYkSwWUt3Y0aqxjBPrgpaWz8VLKj3sPRTsG+DJ+DV9u
	 PaqB7cxyjLdi6JiRUD0rDzwXzDCczccvxI10cHdK1TFP376aZDcR4sMjX0Q05Kag+QMej
	 oZizqet9Hj80Z0LWvBA31KQGNHU2DU+i5JXLzYYoUtFdTpoaeIf2+T/3pOfw2M9FsjCEv
	 yhBGEEvsrg7KQtNztP3mKEq9DUmUSVOYpa5OwyqziRF+PFeSyt2u1e6VdMhN92pQ2l/C7
	 oodvEkJIrv6ju58Ev3RftJ1g0X6oIJCKQPRbeu/8VIu6Azl3O1WK0+xSYgzqbgzgs1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lolpWHa5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E53E606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 23:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lolpWHa5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C76631F00936;
	Tue,  8 Dec 2026 23:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773279;
	bh=cMLDtf6tfhjOQ5PmUMNnsIzpkx/OroW7jilVEieGPeM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lolpWHa5l+QmkQW8JsFFDANXeoZCuul+K21FDWhCbX6ebCS5ngJ5k7fCDS2ZlKuOI
	 Nu2N2xZ2TotOjIM0LU5/Oh1nAYpllcEHIMpXAb3BW9tJcWn8pztdsucPnd/iSu3L9B
	 DpF1A9Z0vAoEzAErka6kLhW3aHAjFS8bZzSvfEymWZc+Am1aFFL3PDVvzNayX8qdFP
	 mhhZ8v/IREXwjFKDayqi1Sk9b/6kzTf0YA9r0fsMuIpie8MTIJYUIQRd91muLqQJ0q
	 sRA1vsWaYwPoSejnbXHtblcol1n0zkRUo/LaSAXidaWpsd5Bpm1tBBRtViVzdZXNYN
	 LMD0ZZKEU2+tg==
Message-ID: <sashiko-outbox-257676@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/5] perf/core: Do not stop an event ahead of its
 group at the rate limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oancea Catalin" <john3@mailbox.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208231707.58243-6-john3@mailbox.org>
References: <20261208231707.58243-1-john3@mailbox.org>
 <20261208231707.58243-6-john3@mailbox.org>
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
Date: Tue, 08 Dec 2026 23:41:19 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf/x86/amd: parking leaves non-PerfMonV2 counter disabled
  in hardware
- [Medium] perf/x86/intel: parking P6 counter 0 disables all CPU
  counters globally
- [Medium] perf/x86: x86_pmu_event_init() leaks PERF_EV_CAP_PARK on
  error return
- [Medium] perf/core: perf_adjust_freq_unthr_events() restarts
  NMI-throttled freq events
- [Medium] perf/x86: x86_pmu_set_park_cap() allows parking in PEBS
  counter groups
--

commit 624d68144f496dce0f04a4eeb35cd342d414b912
Author: Oancea Catalin <john3@mailbox.org>

perf/core: Do not stop an event ahead of its group at the rate limit

This commit introduces PERF_EV_CAP_PARK so that a grouped event which
overflows again before its throttle irq_work runs can be restarted with a
long period instead of stopping ahead of its siblings, and enables this
capability on the x86 core PMU.

> diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
> index 4e344fb1ae3ed..37aa357c4ff9a 100644
> --- a/arch/x86/events/core.c
> +++ b/arch/x86/events/core.c
> @@ -2984,6 +2984,22 @@ static int validate_group(struct perf_event *event)
>  	return ret;
>  }
> =20
> +/*
> + * An event can be parked, see perf_event_park(), unless the hardware re=
loads
> + * its counter: a PEBS event, and an event with an auto counter reload m=
ask.
> + * The count of a PEBS event is worked out from the value which is reloa=
ded.
> + */
> +static void x86_pmu_set_park_cap(struct perf_event *event)
> +{
> +	if (event->attr.precise_ip)
> +		return;
> +
> +	if (hybrid(event->pmu, acr_cause_mask64) && event->attr.config2)
> +		return;
> +
> +	event->event_caps |=3D PERF_EV_CAP_PARK;
> +}
> +

[Severity: Medium]
Can parking leave the counter disabled in hardware on AMD CPUs without
PerfMonV2?

In amd_pmu_handle_irq(), cpuc->enabled is cleared around
x86_pmu_handle_irq() and restored on exit without calling
__amd_pmu_enable_all().  When perf_event_park() calls stop() and start()
inside the PMI handler, amd_pmu_disable_event() clears
ARCH_PERFMON_EVENTSEL_ENABLE, and x86_pmu_enable_event() skips re-enabling
it because cpu_hw_events.enabled is zero.

The counter then stays stopped in hardware while software treats it as
running and parked, so it stops counting ahead of its siblings until the
next perf_pmu_enable().

[Severity: Medium]
Does setting PERF_EV_CAP_PARK on Intel P6 PMUs halt all counters on the CPU
when counter 0 is parked?

On P6, ARCH_PERFMON_EVENTSEL_ENABLE in MSR_P6_EVNTSEL0 is a single global
enable bit for both counters, and p6_pmu_enable_event() writes hwc->config
with that bit cleared, relying on p6_pmu_enable_all() to set it.  Because
x86_pmu_handle_irq() never calls p6_pmu_enable_all(), stopping and
restarting counter 0 from perf_event_park() leaves both counter 0 and
counter 1 disabled until the next perf_pmu_enable().

[Severity: Medium]
What happens when a non-PEBS event in a PERF_X86_EVENT_PEBS_CNTR group is
parked alongside a LARGE_PEBS sibling with PERF_SAMPLE_READ?

x86_pmu_set_park_cap() marks the non-PEBS event even in a PEBS
counter-snapshotting group (which can also be formed when a PEBS sibling is
added later).  While the event runs parked near -max_period, the LARGE_PEBS
sibling buffers snapshots of its raw PMC value without raising a PMI.

If the timer tick overtakes pending_disable_irq, perf_event_unthrottle()
unparks the event and reloads its counter and hw.prev_count to
-sample_period without draining the PEBS sibling.

When the buffered snapshot is later drained in
intel_perf_event_update_pmc(), the unsigned delta wraps by roughly
2^(cntval_bits - 1), corrupting event->count, hw.period_left, and
hw.prev_count.

[ ... ]

> @@ -3018,6 +3034,8 @@ static int x86_pmu_event_init(struct perf_event *ev=
ent)
>  	    !(event->hw.config & ARCH_PERFMON_EVENTSEL_RDPMC_USER_DISABLE))
>  		event->hw.flags |=3D PERF_EVENT_FLAG_USER_READ_CNT;
> =20
> +	x86_pmu_set_park_cap(event);
> +
>  	return err;
>  }

[Severity: Medium]
Is PERF_EV_CAP_PARK leaked when x86_pmu_event_init() fails?

When __x86_pmu_event_init() fails with -ENOENT (for example in
set_ext_hw_attr() for an unsupported cache event), execution falls through
the if (err) block and still calls x86_pmu_set_park_cap().

perf_init_event() reuses the same event without clearing event->event_caps
when probing subsequent PMUs on -ENOENT, so a non-x86 PMU or another hybrid
PMU accepting an ACR event can inherit PERF_EV_CAP_PARK.  Guarding this
call with if (!err) would avoid leaking the capability.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index d8260173a426b..3e7427303852b 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -4579,8 +4640,11 @@ static void perf_adjust_freq_unthr_events(struct l=
ist_head *event_list)
>  		 * we have stopped the event so tell that
>  		 * to perf_adjust_period() to avoid stopping it
>  		 * twice.
> +		 *
> +		 * An NMI can have parked the event after the test above. It
> +		 * keeps its long period then, as in the overflow path.
>  		 */
> -		if (delta > 0)
> +		if (delta > 0 && !READ_ONCE(hwc->parked))
>  			perf_adjust_period(event, period, delta, false);
> =20
>  		event->pmu->start(event, delta > 0 ? PERF_EF_RELOAD : 0);

[Severity: Medium]
What if an NMI in that same window throttles the event instead of parking
it, leaving event->pmu->start() to restart a throttled counter?

perf_event_task_tick() advances perf_throttled_seq before
perf_pmu_disable().  An in-flight PMI latched before disable_all() on an
ungrouped or non-parkable frequency-mode event (for example with
max_samples_per_tick =3D=3D 1) can fire before event->pmu->stop():

perf_event_task_tick()
  __this_cpu_inc(perf_throttled_seq)
  perf_adjust_freq_unthr_context()
    perf_pmu_disable()
    perf_adjust_freq_unthr_events()
      perf_event_group_throttled(event) -> false
      <NMI>
        __perf_event_account_interrupt()
          perf_event_throttle(event, false)
            hwc->throttled =3D PERF_THROTTLED_STOP
            event->pmu->stop(event, 0)
      event->pmu->stop(event, PERF_EF_UPDATE)
      if (delta > 0 && !READ_ONCE(hwc->parked))
        perf_adjust_period(...)
      event->pmu->start(event, ...)  <-- restarts throttled event

Because perf_event_throttle() returns early while hwc->throttled is
non-zero, the restarted event cannot be throttled again for the rest of the
tick, and a later perf_event_unthrottle(event, true) hits
WARN_ON_ONCE(!(event->hw.state & PERF_HES_STOPPED)) in x86_pmu_start().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208231707.5824=
3-1-john3@mailbox.org?part=3D5
