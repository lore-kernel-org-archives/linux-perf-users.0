Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932202;
	b=kLD6Thmc5pHGYCfSm9seLW6LuFxEuyYfv1Oyzz7T00MUwWOA9/Kgvv0n/76HjLkKs08y
	 cTgzWIZJTyJum4wH3F8TIsux0vPVS12ntp3m043Q42togMjw1t6MNusablq1VYgTmGTuN
	 IyKEb94FFixDBQfYvbwZtfBCdjXjKEBnH+z+8XN7l60wkU6XthMa6lWU/jL6OyAmwMS/d
	 L/pEbXAXCWEBeYmf2W1gJHiPoAhVUDUwiSD64Kn2zBeDPyyuMmPz//D+MD5QxkkzI1gcI
	 opEwNjfYkQGxu5/g3OaoO0I+Tzs+6/Nx7aaRGzWbJPhI1+rqzv575yiNgx3KjFMDQjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932202;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3XLMi9V921zRxuu7NfVaytBMvneWK3q3o/8EABFdsBY=;
	b=Mod3ZQMGP4Dsu2fBZirCs3/HocWE/kYAs6v2199EyYlGY+yKRl2UZrEQHZgoxqTSKD8O
	 MICMyJo7ZKRqqWh4PYJtwc4xY8AdNuQvo9ksIs4etmh84MIznwXTkkOlb1Was7NzK4UaV
	 Qaittj/TS93oFvcCeBRltlCsoPrJPgvcaRzSTuGVVrUt3Hs8VRL/Lq6d9YgAveJ2M0Zad
	 iS7WRT3LzLZhke4I/wVyfP5sm2ZqfQD+2lYYpN2r99DvltJB0xAXJp3977lz11cowJ7Ra
	 XUafmA9Ovrp5mGlCzgFF0o+cmhF4GUQnUkTRL6vXRZrMMvCwm6455tvA7bO3X2W4VMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKC6RNJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87907606A325
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 19:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKC6RNJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222CD1F0092B;
	Thu, 10 Dec 2026 19:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932202;
	bh=3XLMi9V921zRxuu7NfVaytBMvneWK3q3o/8EABFdsBY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kKC6RNJd8Np1lst2y1HexldDXHB09HmsrS69UWC1wER1YQqLHXwhI8j5yT3GUUMWr
	 6snb/Frw7wnZg6OXAfpXcVFg9wsmIEO6S4+3iOyALoBRwRQ9q0Lv+Z9uu+oqqui2I1
	 ABR/chiXIF5xXsWLN4RRLIe3Zho7kpso0U9fJERQsDWXsObebMtg0gZ+eL1FZBZCwC
	 ZcPHleUJBetGqRBoqcdgfuhbvBFt/SCDlUzYIGNqPLTINZx3z0058YLEngNkS+iQzm
	 712K55TwwmatqvNEMWkUuSACFKtpmBSl1z+KDnQh2KWTYvLsE6JRo3Lvz87vqgdYpQ
	 2uk4sPIn9DFoQ==
Message-ID: <sashiko-outbox-261962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: Always cancel clock event hrtimers in ->del()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210193553.31788-1-mason@kernel.org>
References: <20261210193553.31788-1-mason@kernel.org>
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
Date: Thu, 10 Dec 2026 19:50:01 +0000

> A cpu-clock or task-clock event samples an unrelated task's registers
> and stack if its group hits the sample rate limit and then changes CPUs.
>=20
> If an event overflows too often in one tick, perf throttles (stops) its
> group. But perf_swevent_cancel_hrtimer() skips a throttled event, so its
> hrtimer stays queued unless its own handler hits the limit and stops it.
>=20
> If the hrtimer expires just as the event follows its task to another
> CPU, hrtimer_start() can't move it to that CPU while its handler runs:
>=20
>     CPU 0                             CPU 1
>     =3D=3D=3D=3D=3D                             =3D=3D=3D=3D=3D
>     cpu_clock_event_del()
>       perf_swevent_cancel_hrtimer()
>         /* hrtimer stays queued */
>     hrtimer expires
>       perf_swevent_hrtimer() starts
>                                       cpu_clock_event_add()
>                                         hrtimer_start()
>                                           /* hrtimer stays on CPU 0 */
>       perf_swevent_hrtimer() returns
>     hrtimer expires again
>       perf_swevent_hrtimer()
>         /* event is active on CPU 1,
>            but samples CPU 0's task */
>=20
> The fix used here is to always cancel the hrtimer in ->del().
>=20
> Fixes: bc4394e5e79c ("perf: Fix the throttle error of some clock events")
> Signed-off-by: Chris Mason <mason@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210193553.3178=
8-1-mason@kernel.org?part=3D1
