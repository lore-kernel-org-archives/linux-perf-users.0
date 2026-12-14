Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270869;
	b=Uk2KaxVW60WI2DwB4ODsvbMs1hm9Lep6tWmWpveGyssMvT5M1QS47nFX8oHmg0pYJ4jq
	 ZnGio9XW5OS35C2blZRaTkk5Hu0Y86EAT05YnsVozT+8/i04+RrnwZFOmo/M0SEmeJ3z4
	 OAsh4suFC4kjvG8z7VNu91vpzCloxc7Am26wQBNrvGEoTUiuFeDUMxLb14+67Hk2R49im
	 +FS1bsS4/UerA+kcmKn+eXp1lQUGrr6UN7WWw6NWFKtd3l69OJH/JIui2B6gVejm/gvbU
	 sYeB5rQVqEQlbI2ArNC0jryuaabIOLRrsqRpdMTwFYOFc361O+C6lsTaOx4ntFXMkPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2Z9M/5jeXhbJlYXvtS0Q+67PiSiPwxJzO45FSVLOz1Y=;
	b=lCfeau+np8oi1rXc9J/+PGxUzOVcmXnDNlJi6Ida5qpcnttTccn+jObjXx4MxjRNv+gC
	 ar0Kj3yvQsRBAVhCQwmVNLUQfsG6JQMzvlyv+rNLXQaC6V/iyyKLUuUwVwhT4MJ7dwzbI
	 U08SpZtCx6WSPyIw8s5VyadruDvYEduZ0iBSFfb/0kZeD7/HGJ1repVUe1DPm5mFB5zNB
	 v7Hq2Mjwm1lOHlLrfOgLcGt07Y0Ybr1q5vZBwQ5jD6Dqi92QWEZZ/fUQNDExMJm/6FtYN
	 heTRenVKLRRwh9Dkum/k/WY43sgnSXlSpwFNaYGAlpnUsY3VbvIb5tMRgB8u9ffgtkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XjzuCb/s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65018606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 17:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjzuCb/s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCD9D1F01565;
	Mon, 14 Dec 2026 17:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270869;
	bh=2Z9M/5jeXhbJlYXvtS0Q+67PiSiPwxJzO45FSVLOz1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XjzuCb/sJQfDi3ou6K8Ax+27E6RtLiIQTRnaZrx+XITJnvFvKVdagzgYZGdYhFhxr
	 fZpL9fOupi7cOlYqosEHBTVjTeE774FfXHY2ZLOKegPoEINmyvamIVpf+JT4wXTJQ1
	 ohieJSr/sU5oW7RKzr9c+1528ByhpDxdGxK/6bebNZgifnkYXp7NjuJVpNIKfI/ONK
	 yAazwy/53X8fu69oTg8bALpkwxD1RuxYX3u99qr5xhA9vLJmkYeIyT8/glnoaPaj6v
	 oa4BNX5EG4QRlfdBqt7c4BMNZJEGPcqiUYejzodfsP4/VZ5Wadl5d80krolI6IeqPt
	 tV0ru+Ncz2JnA==
Message-ID: <sashiko-outbox-269209@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: hw_breakpoint: Fix single-stepping for per-cpu
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: iymbai@163.com
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214173332.7-1-iymbai@163.com>
References: <20261214173332.7-1-iymbai@163.com>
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
Date: Mon, 14 Dec 2026 17:54:28 +0000

> From: Bai Yuanming <iymbai@163.com>
>=20
> Per-cpu kernel watchpoints (hw.target =3D=3D NULL), created via
> perf_event_create_kernel_counter() with a custom overflow handler, receive
> no single-step recovery: every hit re-executes the watched instruction,
> pinning the task in an exception storm. perf_event_alloc() sets hw.target
> only when a task is supplied, so a NULL target marks a per-cpu event.
>=20
> do_breakpoint() and watchpoint_report() only take a step for
> is_default_overflow_handler() -- the default overflow handler path, used
> by perf_event_open() and kernel counters without a custom callback.
> watchpoint_report() also steps when a kernel-mode uaccess hits an EL0
> watchpoint, since userspace cannot step that access. A custom overflow
> handler cannot perform the step itself: recovery needs private
> hw_breakpoint.c helpers, and perf core does not single-step breakpoint
> [ ... ]
> regressing BPF single-stepping.
>=20
> Fixes: 478fcb2cdb23 ("arm64: Debugging support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bai Yuanming <iymbai@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214173332.7-1-=
iymbai@163.com?part=3D1
