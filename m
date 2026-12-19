Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660220;
	b=2p+vpAx2Yf9eJaKDTm738noqXQM81u90UE8vvT/NLeB8GFfCqy27BoCvkkjAqZhZcadE
	 roovD0pKXfb+pK6Z70KtFuUycyMSb9rZUAanGnrJ2yYhyDENGhXMQCG56fuGWDO4HVWQM
	 yjVVpNxSFhGo2T0TZHOd55Gfjzi1BP6Hi3b3ipGQ0zegMuRrAQBu97MsV69Wtgb60xqV6
	 wKSvMCjH+b49GAjTDhxQaz61FbaVOP9AmUcQzt5YgyH0i8Qn5lc3HXD15stZAxK8YIl+l
	 2LaSoqU1XkDjw8AcNExS7ROqkqH/zHVgUa+yaXIKouTSiuFAgMqsJXmOdoAF0wYGmdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660220;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xgeoQ5LROk69DE/2cWehu3hBjrChmXOVsWRD/iQnziA=;
	b=C9mA/jmu6IaL7BOVN4Wtd3B+8Gxmj+Bbilu5X76oOuSYycS18bW3vOhGwmq/MxpPDzcc
	 ngp5hBZK2BrbjxEKj+5yqxImLkVoBwp2edW0FbT51V+GinAT2BpmN/2rnRDr63yBpwuBG
	 dZgpdZlG8hTTD1fp+QmX+SGJqB8Nu5qteuphHmXSzugCMeGt6LpvgToRt/DGUkHAj5ViB
	 nQcNdW+FUCdXLbyM0ZB8rPvn2hX3ffktVIqPKLJzbejgM29uBitETYgnh2VhWBXD6WfCu
	 o6DFsHfofv3iLMKUIJQTOA/JZOc4WHVWL/RicPzghdZdbc4oQtnmsMJBSrk/t/OCQxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+W9mI0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706E7606A32D
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 06:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+W9mI0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA4B81F000D9;
	Sat, 19 Dec 2026 06:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797660220;
	bh=xgeoQ5LROk69DE/2cWehu3hBjrChmXOVsWRD/iQnziA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f+W9mI0ecB2UlU6Qn+VInmgsKmSjsxQ3cTzruURJn3tuHudZ8pVvUopMD7StsEU4t
	 dsea/4isih4VIDI4bQrBO1l2I9MgZJzpRtqHxnZPkvAASyskbxPsV6wwxABh8cHM1r
	 LpwBvARCnXBuze+NAmjgtqsCFQFsd/Lp/d40zIA5mImL6SgaFvwBLviRtDE6DmnQQ1
	 n+lXbAlc3XKZp5oL2BflVwgzQ6A00y16aAu/rM4VBsr72GXl8QIViFfw8sNMr4EKC1
	 5R3s0SQh17c3dfRg6kbtY4fZbONaqJQ6nh3piRZ998Hdt29Sz1lGGEkOdYSgXBRZxv
	 KblFX8h8W/+og==
Message-ID: <sashiko-outbox-279076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/core: Prevent swevent hrtimer cross-CPU
 overflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Yi Hsu" <xy@heapracer.io>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261219055315.1446722-1-xy@heapracer.io>
References: <20261219050608.88375-1-xy@heapracer.io>
 <20261219055315.1446722-1-xy@heapracer.io>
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
Date: Sat, 19 Dec 2026 06:03:39 +0000

> Two issues in the software-event hrtimer path allow
> perf_swevent_hrtimer() to invoke perf_event_overflow() on a foreign CPU
> after a task migrates:
>=20
> 1. perf_swevent_cancel_hrtimer() skips hrtimer_try_to_cancel() whenever
>    hwc->interrupts =3D=3D MAX_INTERRUPTS. When a sibling event throttles =
the
>    perf group (perf_event_throttle() sets hwc->interrupts to
>    MAX_INTERRUPTS before calling event->pmu->stop()), the clock event's
>    pinned hrtimer is not cancelled on stop or on subsequent
>    event_sched_out() -> event->pmu->del(), leaving it armed on the old
>    CPU after the task migrates.
>=20
> 2. perf_swevent_hrtimer() checks event->state and PERF_HES_STOPPED, but
>    does not verify that the event is still scheduled on the current CPU
>    (READ_ONCE(event->oncpu) !=3D smp_processor_id()). If the embedded
> [ ... ]
>=20
> Fixes: bc4394e5e79c ("perf: Fix the throttle error of some clock events")
> Fixes: 34dc983cc162 ("perf: Fix sigtrap vs fast-switch")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xin Yi Hsu <xy@heapracer.io>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219055315.1446=
722-1-xy@heapracer.io?part=3D1
