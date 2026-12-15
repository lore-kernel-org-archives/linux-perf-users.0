Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318135;
	b=YDVIcZAn3JIkuAwle13x1jMbEGTnRegiPgtaU7+6V21Ay/6iQYoaNOJszZc/RV7qjM8J
	 mBygfdpZtd5x/krW3ibA5s6sbQcmyiYbpNa2RzABP8tTIq+8c7JecNa8r1umWVKJBjs5R
	 BI7ikuImUxII1mwYbb2RwJ4g/9+WNLlPZi8pFNRzZ7AOTVoETG7dOGzBdsNtz7x5yBQE3
	 J9xEsV60i5YMiuSr01igaJHf1mnLWOqamEaEsrZ+G3b/hbKsKvzK174XEOIgRjVV8efHE
	 DsQXk10M5GSYgthGu6ptY0Ken4ban3a/tlHDgWUww1I1xIUggmIeueOSqiQmm7WvHzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nj2BLSh78dpclZcZVt/Is/gv5LOjmNTOW58MmI8TQBk=;
	b=de/JOfeKThXMZPiwSD2L6a0k5XcPGCzHcOlCRZNMI++ySgQfGUOlhN9cwJNeYrw6/mbm
	 ifq5ZfUBcKr2uuKTAPN0LRukaWG+8A1fzRE8xuaTv2jeUEbkerpX8Z4jckxzQS5qRfjlh
	 IL9V5g3fsQ+wqOVT8goCED0VRddJqKnY/JEd1YQ//++rP2u5igob00ShDCVoQMlD1x4yk
	 seU6pIBzTnVJkMkZnG//nSnSisuOKDq+gkBPadNjQRCkjINuRROU2kLBB6h4HwtI/8iNF
	 f904GF3UlKDjXneFWC8P3Oqv2lRIMEwU8DK2mOu7zcTnQkUZxgxB1eUDyiJoQTPleIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDjt2LaL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2EA606A33A
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 07:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDjt2LaL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 865D81F00936;
	Tue, 15 Dec 2026 07:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318134;
	bh=nj2BLSh78dpclZcZVt/Is/gv5LOjmNTOW58MmI8TQBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iDjt2LaLhDxwhd4+9CYs57Tzi/57uhDOQ3EL9vHZTIrXuT86HzFZq5zGqIZ//cg1c
	 7VBhNlpWzufNhmhh1cOU4BfVX57GFdvwn9VOlWvFJ+4QfcOIhjuIEbALKpJIkyiGbT
	 Bib2nDcuuii3hOKMzg4dz21eAZmJcCQCyS/AB5ZTh+badJDurQPVS2QgkmdeL3QC+H
	 8/auuvG5iUO8PY9HJ3BNKOH0WxvKbv8888VAGWCIuGU5ko5KdH9V9TBqvCcQZPPIJ0
	 4OR2Z9bL0WfABOoKwz0LKunsDtp0kSQVR+eihOATo5WSDkv4BZ9U9MwWwVogi7fJbA
	 1mEWwTOBOf50w==
Message-ID: <sashiko-outbox-270097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/4] perf/core: Do not start a throttled event from
 __perf_event_stop()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oancea Catalin" <john3@mailbox.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215064712.2176-5-john3@mailbox.org>
References: <20261215064712.2176-1-john3@mailbox.org>
 <20261215064712.2176-5-john3@mailbox.org>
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
Date: Tue, 15 Dec 2026 07:02:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/core: NMI/exception throttle race with pmu->start() in
  __perf_event_stop()
--

commit 04572c59811147a5784e035bef3baad2d926e4b2
Author: Oancea Catalin <john3@mailbox.org>

perf/core: Do not start a throttled event from __perf_event_stop()

This commit skips calling event->pmu->start() in __perf_event_stop() when
event->hw.throttled is non-zero, leaving a throttled event stopped until
unthrottle restarts it.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index bc8e55d23fbe3..cc4505daeb299 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -3477,8 +3477,11 @@ static int __perf_event_stop(void *info)
>  	 *
>  	 * Since this is happening on an event-local CPU, no trace is lost
>  	 * while restarting.
> +	 *
> +	 * A throttled event stays stopped. The unthrottle starts it, and
> +	 * that start picks up the new filters.
>  	 */
> -	if (sd->restart)
> +	if (sd->restart && !READ_ONCE(event->hw.throttled))
>  		event->pmu->start(event, 0);
> =20
>  	return 0;

[Severity: Medium]
Can an NMI still throttle the event between the event->hw.throttled check
and event->pmu->start()?

__perf_event_stop() runs with local IRQs disabled, so NMIs remain unmasked.
An Intel PT or CoreSight ETM event in perf_sw_context can be grouped with an
NMI tracepoint such as nmi:nmi_handler, and __perf_event_account_interrupt()
throttles software events inline instead of deferring to irq_work:

__perf_event_stop()
  READ_ONCE(event->hw.throttled) =3D=3D 0
  <nmi>
    nmi_handle() -> trace_nmi_handler()
      ...
        __perf_event_account_interrupt()
          perf_event_throttle_group()
            perf_event_throttle()
              cmpxchg(&event->hw.throttled, 0, PERF_THROTTLED_STOP)
              event->pmu->stop(event, 0)
  event->pmu->start(event, 0)  <-- starts throttled event

The throttled event then runs until the next tick starts it a second time,
hitting WARN_ON(READ_ONCE(ctxt->event_data)) in etm_event_start() on
CoreSight.

If the NMI instead preempts pt_event_start() between clearing
PERF_HES_STOPPED | PERF_HES_UPTODATE and calling pt_config(),
pt_event_stop() closes the AUX handle via perf_aux_output_end() and
pt_event_start() then enables tracing onto the closed handle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215064712.2176=
-1-john3@mailbox.org?part=3D4
