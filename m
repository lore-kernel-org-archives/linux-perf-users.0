Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083214;
	b=e8vdkpI4v1A4JryVcvAOdzGRrvlxfSNSoUYZvnPW1BduBzQFEyZ1fL8XOzEUHWs71RYR
	 Jg+QX7NgVGXyucpWrMQ7fnIGO0BkQrC0JKG+dj3jcuPxhZ8BtdAYu7Ps2/kPJO5yvoVFB
	 e6aNVT0GYiYGbkO9tNGHznV0e4upNj2TB7jtLm8KsX5qVyR9TboYEh6qyimu1MxtkusJR
	 JNsce6l+2aKwDzx+gFqz7ZmLhIG/dOGSM1+ExdD4eBQ2LEvpEIOJJIiOthqIiePpPtU0M
	 JZaoHULz4DkDQRMYYRKf5TeqETy5WsM/IICHSCY1LBQgnBv+n/ZkvAz+wjCmhyJWM7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083214;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0Icx5RvSdTHfZKDo8TfpY5tgcgif4vtYZbvFubuuyMA=;
	b=hXfBKqr6IsuSxu9FNidpZIY/7RCOzDoUrtuQwWgNkdToYWux0mnRikFUDC/kh0JacmRC
	 6cuk4YvYq1Sin/I+kFf9YKPRgumgTvNFOvLajSFXUKzL3qGq/zoIrCoECXYA7z3cNkUQN
	 epbwloKJb7SGy5yK/gSwHL/QG+Y1Sp5k8EvYSRCxkNV8LaQ67F/7kzTOBzch0eh0mJlpe
	 3V1xLZH0jfEbX92nEBaAM7zkGTyve1vQCmPrmnsjc3u4tslcpIZMME+OOR0TAs84CupYU
	 0YLrOvOlu35z/KlsXjVqfQYRZEjxwINuk/+0698D1IZ2KVgW3IWwMCgGL8HeCJbbyGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUIbllfd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F18606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 03:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUIbllfd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562A31F000D9;
	Thu, 24 Dec 2026 03:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083214;
	bh=0Icx5RvSdTHfZKDo8TfpY5tgcgif4vtYZbvFubuuyMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dUIbllfdzAJJnWL5yVqEANuRQ+6BogI1WdaV2XIhSARxgGwd44To6+R9BGs2Gn67u
	 LrKeCcC0zv0BUw1eq+GMUBvqe6VEKl3ltyBgt58wtiK0zRenp44dweWx6ic2tQc7pG
	 /4TQ+Mg6cd6tZA+sv/SiEIk/tZCg0Q1/og4WZk9kp7PtMhFJe2hD2/WgynDujB+d8O
	 RCKdya1udEgvFJDnNqGnqF/WCkC9OUFAcgVvqnECyFXeGb+vHEAWc9ckvlk1XZqaGK
	 h1sk0jb+Ks+Jv3gQxhjI93YhxmMnR+czU99QSAw2ZqxTJV4+67yqFyTb/LU2Sb/Tyo
	 cAObbN//mCF2Q==
Message-ID: <sashiko-outbox-286810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/core: Cancel swevent hrtimer on PERF_EF_UPDATE
 stops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taiqi Ding" <yinshibai114@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <179808222081.19732.17745762154649520677@gmail.com>
References: <179808222081.19732.17745762154649520677@gmail.com>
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
Date: Thu, 24 Dec 2026 03:33:33 +0000

> Commit bc4394e5e79c ("perf: Fix the throttle error of some clock events")
> skipped hrtimer cancellation in perf_swevent_cancel_hrtimer() whenever
> hwc->interrupts =3D=3D MAX_INTERRUPTS to avoid deadlocking on hrtimer_can=
cel()
> from the hrtimer handler.
>=20
> However, perf_event_throttle_group() sets hwc->interrupts =3D MAX_INTERRU=
PTS
> on every event in the group, including siblings whose hrtimers are still
> queued, and hwc->interrupts remains MAX_INTERRUPTS through
> event_sched_out(). Those sibling timers are never cancelled before the
> task migrates to another CPU. On the new CPU, event_sched_in() unthrottles
> the event, clears PERF_HES_STOPPED, and calls perf_swevent_start_hrtimer()
> while the stale hrtimer fires perf_swevent_hrtimer() on the old CPU.
> hrtimer_start() then re-enqueues the timer before perf_swevent_hrtimer()
> calls hrtimer_forward_now(), triggering WARN_ON(timer->is_queued) in
> hrtimer_forward().
> [ ... ]
>=20
> Fixes: bc4394e5e79c ("perf: Fix the throttle error of some clock events")
> Reported-by: syzbot+ef889e7199356cfa917c@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/all/6b287650.17e21be8.380889.01f6.GAE@goo=
gle.com/
> Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179808222081.19732.=
17745762154649520677@gmail.com?part=3D1
