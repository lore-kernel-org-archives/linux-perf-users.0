Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444424;
	b=LSvn/YoCfP8iJnk00BA50UigtmJiuTiIUet2vdVI8XvCrPvQNdkvUWSaruNzxL2KHKIZ
	 pE99aKBOVOKS36WfnGMvCI60jpzZuHN5Zlu+Xozio6CwMzcQFSqPpYFE60H6wgr/b1YRc
	 tzG72bmFQ/JAaAEtYU9a1pTgCShPT+Yx8uVu9HXmMs97SImV3cWnmBvmD7zP4ec0cAAXB
	 6vX71hE5+mpNoCO7sdK32CMudRz45mkoAjuho7D/6mTfeaqBg9FktC+ri6ufNcYV667s7
	 RHkdZkgVqO7Zt3ka61RYGGf1GMDsXb7y7bh2o9ZQQAOxSGZKaU75NwJ7fMEKNrlvgFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444424;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MOdTBS34gJXq0uS6t43Rm48Oeaa0r4OdwK7o8DK+NEc=;
	b=v5rJx317raeXfmeZGHYwQMJgVZ0/xjXe7qP0W2FnZV6JA+14tc0qVj8uBb25Ojfh2GvP
	 zTebUJUeqJ5jUXyKSYeQvESKDw9GKcx9hdgkBL6VF2juqLuwTiaCqJaUP9KEfnLWm298m
	 zH5RD//Lt3j+zQCcDKvX2R0g7j/9yZ4y/rExtbw35Ud2KdXlsGr5h6PpJo0Ydqj38sVmK
	 vvcy4HQwM3bHAp23mp/CH1+zxBLb29pdabJzjA5Vx9OO7Um28ZycNnlTkSJQhAoLPUG9O
	 7yKP83BxpfRNpcGzzTUoejpAyQXP04yEtWa/Fe95xrvHsErhWkI4E2KCyohPRqMliUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ldRzKdQ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DDE606A332
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 18:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ldRzKdQ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC131F00936;
	Wed, 16 Dec 2026 18:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444423;
	bh=MOdTBS34gJXq0uS6t43Rm48Oeaa0r4OdwK7o8DK+NEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ldRzKdQ8aDCLNOJQhwPMQteei6hLIN4iLWwmYcfcC9ciuxYxRT/LQ2Ucnyy3tCnkW
	 yryMvJWowLVeBbzBR7fk8cog2klqpmPEFs18V6ax7TUF7n4qumE51Ea6dghYw0H97D
	 +6QFH2+D6hSY6um3Z75L8b+PqfgBG3diqFeQ0li9b3I46NxMwxYzFBvMW0LQyiCWvW
	 2O6+DRAeVHJudt/ArH7L5Y4Yr5bUT3UindttHGF5Md246py7474MsfG0+6tVBVcY2s
	 peQzfgw1F7cswRP0vKyB69eOu2PmTMgXhVxAIAeqKIEp7IN2Pv5+Tu/JhWUK1+j3vi
	 9l7vomnqjEAjg==
Message-ID: <sashiko-outbox-273636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2 06/14] perf/x86/intel/pt: Fix throttle NMI racing
 with event start and stop
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Hunter" <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216173958.102826-7-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-7-adrian.hunter@intel.com>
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
Date: Wed, 16 Dec 2026 18:07:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf/x86/intel/pt: pt_event_start() drops ToPA PMIs on
  already-running event
- [Medium] perf/x86/intel/pt: pt_event_start() leaves
  pause/resume_allowed set across start
--

commit 801351e2887b205d038f4a00a05d0403ad85eae1
Author: Adrian Hunter <adrian.hunter@intel.com>

perf/x86/intel/pt: Fix throttle NMI racing with event start and stop

This commit clears pt->handle_nmi at the start of pt_event_start() and
makes pt_event_stop() return early on a throttle without PERF_EF_UPDATE
when pt->handle_nmi is clear, so a throttle NMI cannot race with an
in-progress start or stop.

> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
> index a2386f62fabca..9ec21b4cf2c30 100644
> --- a/arch/x86/events/intel/pt.c
> +++ b/arch/x86/events/intel/pt.c
> @@ -1670,11 +1670,21 @@ static void pt_event_start(struct perf_event *eve=
nt, int mode)
>  		return;
>  	}
> =20
> +	/*
> +	 * Starting the event is not NMI-safe, so clear handle_nmi to make a
> +	 * PMI or a throttle do nothing until pt_config_enable(). handle_nmi
> +	 * is not always clear at this point, for example if the event is
> +	 * already running.
> +	 */
> +	WRITE_ONCE(pt->handle_nmi, 0);
> +	barrier();
> +
>  	/*
>  	 * Re-start subsequent to a call to pt_event_stop() without the
>  	 * PERF_EF_UPDATE flag. Absence of PERF_HES_UPTODATE indicates that
> -	 * perf_aux_output_begin() has already been called. This path can
> -	 * come about only in snapshot/overwrite mode - see pt_event_stop().
> +	 * perf_aux_output_begin() has already been called. This path comes
> +	 * about in snapshot/overwrite mode - see pt_event_stop() - or if the
> +	 * event is running when it is unthrottled.
>  	 */
>  	if (!(hwc->state & PERF_HES_UPTODATE)) {
>  		hwc->state &=3D ~PERF_HES_STOPPED;

[Severity: Medium]
Can clearing pt->handle_nmi here permanently drop a ToPA PMI on an
already-running full-trace event?

When an earlier throttle NMI is ignored by pt_event_stop(), the event
keeps tracing in hardware with event->hw.interrupts set to MAX_INTERRUPTS.
On the next tick, perf_event_unthrottle() calls pt_event_start(event, 0)
while RTIT_CTL_TRACEEN is still enabled:

pt_event_start(event, 0)
  WRITE_ONCE(pt->handle_nmi, 0)
  <NMI: ToPA PMI>
    intel_pmu_handle_irq()
      intel_pmu_ack_status()     /* acks TRACE_TOPAPMI in OVF_CTRL */
      intel_pt_interrupt()
        if (!READ_ONCE(pt->handle_nmi))
          return;                <-- ToPA PMI lost
  pt_config_enable(event)

Because intel_pmu_ack_status() has already cleared the overflow bit and
the !(hwc->state & PERF_HES_UPTODATE) path does not call
pt_handle_status(), the PMI is never redelivered.  This drops consumer
wakeup and ToPA marker advancement, or leaves RTIT_STATUS_STOPPED set and
stalls tracing until the event is stopped or scheduled out.

[Severity: Medium]
Should pt_event_start() also clear pt->pause_allowed and
pt->resume_allowed alongside pt->handle_nmi?

pt_config_enable() defers setting pt->pause_allowed until after
pt_config_start() so a PERF_EF_PAUSE NMI cannot race with it.  When
unthrottling an already-running event (or restarting after an
intel_pt_interrupt() error path that only clears pt->resume_allowed),
pt->pause_allowed is still 1 entering pt_config_start():

pt_event_start(event, 0)         /* pause_allowed is still 1 */
  pt_config_enable(event)
    pt_config_start(event)
      if (READ_ONCE(event->hw.aux_paused))  /* false */
      <NMI: aux_pause sibling>
        __perf_event_aux_pause()
          event->hw.aux_paused =3D 1
          pt_event_stop(event, PERF_EF_PAUSE)
            pt_config_stop()     /* clears RTIT_CTL_TRACEEN */
      wrmsrq(MSR_IA32_RTIT_CTL, ctl)  <-- re-enables tracing while paused

pt_config_start() only rechecks PERF_HES_STOPPED after the wrmsrq, not
event->hw.aux_paused, so hardware tracing stays enabled indefinitely while
aux_paused is 1 and subsequent aux_pause overflows are skipped.

Leaving pt->resume_allowed set while pt->handle_nmi is 0 also lets a
PERF_EF_RESUME NMI call pt_config_start() before handle_nmi is restored.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216173958.1028=
26-1-adrian.hunter@intel.com?part=3D6
