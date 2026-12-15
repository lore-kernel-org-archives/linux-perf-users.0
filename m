Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318650;
	b=yAANL8B12D588XzZOacDeNNkOax8JYWUmy+aPh6vyiVNH8ZlFBC/jaEihQA/7qfjruOb
	 JyF/n4uv2IDcrEArP6liZtJJZbpo9VjdaruZBrGtAnkq5K1aHDGOB680r4MdFXEoSy/pk
	 euSJMybnb93evgGwZ3k+aa+rwcRKAGTjNLNlvDBFmHnogmcDP+PRZWRfdj3QdOTtEcS2n
	 j+t/XqKcLmBODqgTomy8boiYhtoUdWRPazJ9yz8Yr40F/4HZld009v/avjWCYcfiwgaFp
	 AKSy6m6E7Qjwq7tWKd+2TUU73ejLu6fsl3G2C9FUBaLMYadv/M+eWLKDZGk0fnAYcBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4qU6G2cbZ2DQd0wCKt7qaXpmxtJYLohaPCaj1GAe8Mc=;
	b=l9Jbk/HoSDqSU2mNnZ/qh37C9D208lBwwKamGnQAFeI+2R8mF7Di6CdJ8guzpskWv+IW
	 K7iHhryz6T5Vy4XUpJrzyuW/7BdKS8tfTxjAdzZxGPROP1Iinu5M8c0GQMZ3ONZiVJwbP
	 xJrNHtXNauDTH/WM8ifEHhLHWR5Q9usMct4xg2eI4nlU0k9ErLLooNHF5mFSVOrTuPtBe
	 P9OO+VTMOo97H6u8JlGJSXzENGvBnkzoAwDYGKxNP+KjyxACfIOYz3fUVPT3S9Jk2uSRk
	 5MQK1TgBYkk6GGzuLBKg5BOz035mWnvF1SBZyIm2EKxmMRFEyJRRQXyd1jI47DBOFtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMIQrqx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC14606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 07:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMIQrqx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB30C1F01564;
	Tue, 15 Dec 2026 07:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318649;
	bh=4qU6G2cbZ2DQd0wCKt7qaXpmxtJYLohaPCaj1GAe8Mc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GMIQrqx0DXrEOi/1vkn4JiRdfdsDTq/LEZEogMuso7yPNCqI95ykIHSOLxj+bRi6+
	 rh3syrAgjhp0xVJuPUnKhuABcvL1MXyHBqzRlPN9iDK1MtaGn3KC6OFju0Pcl3YzNh
	 YfLwxyWEH/Trx2lxVszeEVXXrvIpd3ZgwaWH528wD2qou90xfp5RcZU/KeUZoS/Mmx
	 DBHv2VBvAcYXbSjs4d2SmHtQbGhm7H8P26Avyketlfm0sXxzq7iQdo54z1724+1U//
	 BKt0qa7bm6mNBiCfRZZdeofmYT/5fVZ1DGFmSoL/VqgNSLz5GgteQgY7arqnA18nYU
	 KCFJSBAMDyKtg==
Message-ID: <sashiko-outbox-270113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/4] perf/core: Do not start a throttled event from
 perf_adjust_period()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oancea Catalin" <john3@mailbox.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215064712.2176-4-john3@mailbox.org>
References: <20261215064712.2176-1-john3@mailbox.org>
 <20261215064712.2176-4-john3@mailbox.org>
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
Date: Tue, 15 Dec 2026 07:10:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf/core: __perf_event_account_interrupt() restarts
  already-throttled events
- [Medium] perf/core: perf_adjust_period() zeroes period_left without
  PERF_EF_RELOAD
--

commit de06460628374c89ef52c4848907c68df9309658
Author: Oancea Catalin <john3@mailbox.org>

perf/core: Do not start a throttled event from perf_adjust_period()

This commit passes !ret as the disable argument to perf_adjust_period() in
__perf_event_account_interrupt() so that an event throttled during the same
call is not stopped and restarted when its period is adjusted.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index ffb52184a65c4..bc8e55d23fbe3 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -10959,8 +10959,12 @@ __perf_event_account_interrupt(struct perf_event=
 *event, int throttle,
> =20
>  		hwc->freq_time_stamp =3D now;
> =20
> +		/*
> +		 * An event which was throttled above is stopped. Tell that to
> +		 * perf_adjust_period(), which would stop it and start it again.
> +		 */
>  		if (delta > 0 && delta < 2*TICK_NSEC)
> -			perf_adjust_period(event, delta, period, true);
> +			perf_adjust_period(event, delta, period, !ret);
>  	}
> =20
>  	return ret;

[Severity: Medium]
Can this still restart an event that was already throttled earlier by a
group sibling?

When a sibling calls perf_event_throttle_group(), hwc->throttled is set and
the event is stopped.  A later __perf_event_account_interrupt() on that
event still sees ret =3D=3D 0 if its interrupt count is below
max_samples_per_tick.

On s390 cf_diag grouped with a software sibling, perf_event_throttle_group()
calls cpumf_pmu_stop(event, 0) without setting PERF_HES_UPTODATE.  When
cpumf_pmu_del() then calls cpumf_pmu_stop(event, PERF_EF_UPDATE), it runs
cfdiag_push_sample() -> __perf_event_account_interrupt() with ret =3D=3D 0.

If hwc->period_left > 8 * sample_period, perf_adjust_period() calls
cpumf_pmu_start() on the throttled, being-deleted event and leaks
cpuhw->ctr_set[] refcounts.  Passing !ret && !READ_ONCE(hwc->throttled)
avoids restarting events already stopped by throttling.

[Severity: Medium]
Does passing disable =3D false leave hwc->period_left out of sync with the
hardware counter when the event is unthrottled without PERF_EF_RELOAD?

When __perf_event_account_interrupt() throttles synchronously (ret =3D=3D 1=
),
perf_event_throttle() stops the event with flags =3D 0 and sets
hwc->throttled to PERF_THROTTLED_STOP.  perf_adjust_period() still zeroes
hwc->period_left even though no PERF_EF_RELOAD is scheduled on unthrottle.

On Intel CPUs with pebs_ept, a host frequency-mode PEBS event with
exclude_host =3D 1 and exclude_guest =3D 0 alongside a KVM guest using PEBS=
 can
hit x86_pmu_handle_guest_pebs() -> perf_event_overflow() without resetting
hwc->period_left, reaching hwc->period_left > 8 * sample_period at throttle.

If perf_adjust_freq_unthr_events() then unthrottles it with delta =3D=3D 0,
hwc->throttled is PERF_THROTTLED_STOP, so x86_pmu_start(event, 0) skips
x86_pmu_set_period().  hwc->period_left stays 0 while the hardware counter
keeps its stale countdown, delaying the shortened period until a reload.

Should perf_adjust_period() skip zeroing hwc->period_left when the event
will not be reloaded, or upgrade the stop to PERF_EF_UPDATE and
PERF_THROTTLED_UPDATE?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215064712.2176=
-1-john3@mailbox.org?part=3D3
