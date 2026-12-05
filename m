Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479056;
	b=dtT1AI3p5bzRTR/co1q8PfY3VogAqMJ9WAo2LM0P9muXgwyfZHTQGNnz1XnNB6Li8Zlj
	 YH8XnFQqx0dY+zXTa2qT+DP7c8Zr3xkNgQ3qu2BVN/gQS5l4IvsBZ2xMwgJgqQfbAKHLI
	 tki6uJwIWhsM04uV9X85sCiIbHA7WJziCRl9GNJUdLmSnvZtM8yjswYwDi0nJ/8F5OdpT
	 YgRH6y8SbBhm/CWMprhPAxEzJPOMuDVKi2mXBhI+Teua5c1l1CdIDnF5WQMY5e1kRaptW
	 3jcufHmBaNVcjXdf8CXiefKEwvwrHgSYbwpT0gVVVQCp4fgLMC7hMlajj+ZiOeBVuDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479056;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TXJnQ2jt/yVfA7H2Xi6QRZg6qs5KJY1XGcf9LkaPVu0=;
	b=Dr3b7HJG/ME5jm7XSWtRr/szf0bMgfAJsGGu1JXFVkEKqBczj8JjMo4KwyCx3f66DkUH
	 ptawEqENc1uY344UeIgJg9AAPNA/KHJU31iSq2SUuK4QAk/TT86ocE79J4yhjT6+nE0M/
	 39Edpi4o+TBUmGh/B1wYQTEi9UX1TDoVfzbiQX4re55Fa+KnX93FpN15YPo7P0ilMDqhk
	 w1lgOyHlcxQc5JM08p0Ez8sua6KFqL2g0XkrX9ImqwmofwgwUBVpXWCLjdSvvenCze/AF
	 ygevy4A8i5JslmuORAGIsoqblH5NAxlEviaiCby24zuUMSfj2fWkAzGu1wKMCtDeaGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLCXIwqb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859DB606A322
	for <linux-perf-users@vger.kernel.org>; Sat,  5 Dec 2026 13:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLCXIwqb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 151081F00936;
	Sat,  5 Dec 2026 13:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796479056;
	bh=TXJnQ2jt/yVfA7H2Xi6QRZg6qs5KJY1XGcf9LkaPVu0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jLCXIwqbC0zHTtBMx943zdMdk0fDAeYoSyU+xd29+hPLfOAHQwgIvDQDSwrxWebbo
	 QPDB2FgzhWRAnMx5zq1r7ZbGWU0cqi4dYWxYnU7CNW/hBj60Zp5aCjV/KA20PkN/pf
	 +20ZEIUk6mz77NqG6+sZQOJhtSPYf+D1/XBSo9KsNm+QOKhoKYjDWCwRMxFMfE6l1S
	 CMnzJ87sr4i1mbDimK9C+m+U3AyanN+3BC4HpcLCsJMj52cYRwMClPmA0/m+7LE6EW
	 4lcEsku+7SLKN5TmJ26HRGYToCyLNJciFTNSlhs5CXXsayFnD2g/qh2M3NeECupq8i
	 ti3jeaIM3ZHPA==
Message-ID: <sashiko-outbox-251610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/8] perf/core: Keep the throttle mark out of
 hwc->interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oancea Catalin" <john3@mailbox.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261205133221.3294-7-john3@mailbox.org>
References: <20261205133221.3294-1-john3@mailbox.org>
 <20261205133221.3294-7-john3@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 13:57:35 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/core: missing READ_ONCE()/WRITE_ONCE() on NMI-shared
  hw.throttled
--

commit 670a6e0b5b041b454dc0340976a55a8311e04937
Author: Oancea Catalin <john3@mailbox.org>

perf/core: Keep the throttle mark out of hwc->interrupts

This commit moves the perf event throttle mark out of hwc->interrupts into a
dedicated hw.throttled field in struct hw_perf_event, updating
perf_event_throttle(), perf_event_unthrottle(), and all throttle checks in
kernel/events/core.c to use it.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index bfeabcd906f2e..59ea05f9594e8 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -2796,6 +2794,7 @@ static void perf_event_unthrottle(struct perf_event=
 *event, bool start)
>  		return;
> =20
>  	event->hw.interrupts =3D 0;
> +	event->hw.throttled =3D 0;
>  	if (start)
>  		event->pmu->start(event, 0);
>  	if (event =3D=3D event->group_leader)
> @@ -2807,7 +2806,7 @@ static void perf_event_throttle(struct perf_event *=
event)
>  	if (event->state !=3D PERF_EVENT_STATE_ACTIVE)
>  		return;
> =20
> -	event->hw.interrupts =3D MAX_INTERRUPTS;
> +	event->hw.throttled =3D 1;
>  	event->pmu->stop(event, 0);
>  	if (event =3D=3D event->group_leader)
>  		perf_log_throttle(event, 0);

[Severity: Low]
Should the accesses to event->hw.throttled use READ_ONCE() and WRITE_ONCE()?

hw.throttled is shared locklessly between NMI context in perf_event_throttl=
e()
and non-NMI contexts in perf_event_unthrottle() and the read sites.  When a
hardware sibling PMI throttles a mixed group during a software overflow, the
plain load racing with the NMI store triggers a KCSAN data-race report.

Unmarked accesses also allow the compiler to CSE the load across
perf_swevent_overflow() and __perf_event_account_interrupt(), or reorder
hw.interrupts =3D 0 and hw.throttled =3D 0 in perf_event_unthrottle().

Commit "perf/core: Throttle an event only once" converts perf_event_throttl=
e()
to xchg(), but perf_event_unthrottle() and the read sites remain unmarked.
Using READ_ONCE() and WRITE_ONCE() matches other NMI-shared flags in
kernel/events/core.c such as rb->aux_in_sampling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205133221.3294=
-1-john3@mailbox.org?part=3D6
