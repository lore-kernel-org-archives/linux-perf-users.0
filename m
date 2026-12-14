Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259205;
	b=Tv57uxZ3ns9PLuyHcL2Qe7IzHxsw4O3JMtnXQOIS5+Ys0tkoeKzA0IfN0qD+vAq5VTzS
	 fWIIclGHSIdS+2E6DzWufqrpwTyVt8bEbmZ8WrsZSjf2VAwnjhaPo/LrOswTDER1Dc80/
	 EqJEvr0UHWYyaCjIqfogXcGdRJsKZS/w6xQVdUC3h6a8Ofk6a8wRkM34iMKsMsy1phgYR
	 ugmi5bnb1XLl/s62tZXj0JHcK4ikOEBj7p1yFiq4LbYwEa8e3DjGJVXr6+BT7YGWTzg1o
	 ql1imBotqqowGxQIu3kvkDCoaufiRm+RPvc2o2omxdvQX5zlGWpqMUSrgy2AsJI45dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259205;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EbdC79MeQRqi/DwR8uZLI8RydQQf4SaMSxm6aFtHtHQ=;
	b=v/Uxmu51y+eFhZi0Z1NImDIqee3F+pGeeAMtsyaqnhQp7y+6R4EYrp+veXVRxuhzSFar
	 /uxcNNSwtiwIQEdZxLRChGd44sH68dDBdbDwO2iJ0Gq5JrBiTfFJc785b4EctSE9zjjZV
	 9YJIJSF1/nnbhiPoap1ml9jS+EY8BU7wleIw5GZsPSXTCty9uMbaPFboloKXEfT0ttmzn
	 VZwJR4xYcs5NmMPAa935Esf1IO0uIXT2GMTjXiWC59JoEIRXiciTRv1/3IHZ93Krdg3vE
	 VMh7OtVFquGP2CBiEEMVY7NU7QFEC80XMO/HzOuGJSAny0tpMR2SxFF0Qf6D/b7FxDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Me541jPl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5412606A32C
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 14:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Me541jPl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E0B91F01568;
	Mon, 14 Dec 2026 14:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259205;
	bh=EbdC79MeQRqi/DwR8uZLI8RydQQf4SaMSxm6aFtHtHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Me541jPlOb/mWdykkm2Ju7ac1Xv0RHPosmbw5mwdIG92mh8SuRT63r27H5E5ua06h
	 G5jRI2eipfo+oXs372rVAeYDroiR8n2O7Fom669sTAmstZPJ31HAbwrOZKLoz2Tae/
	 TdwcwNxL55VeuUufQB4c5TJ2DHXb+afH7lXh+QEvEP5Zx/VtKiO7fOKYcm8LOXWjAN
	 MmbtoJirJ/dPDudGm7/qpQUnwMUpQCu3GeE2kqzDwuiLnWyIn+zdzJvV/nG76emyzq
	 iRSk45SUmQD/CnczZgJzEnHuM98mA1fKHpYxWrniE+HWBaeGTCXla7B4IW3dTUFU0x
	 4q1b2qsFL7UZQ==
Message-ID: <sashiko-outbox-268733@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/core: Fix stuck rotate_disable on fork()
 inheritance error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214143451.3517877-1-irogers@google.com>
References: <20261214105401.GN2668804@noisy.programming.kicks-ass.net>
 <20261214143451.3517877-1-irogers@google.com>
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
Date: Mon, 14 Dec 2026 14:40:05 +0000

> Before iterating parent_ctx->flexible_groups in
> perf_event_init_context(), parent_ctx->rotate_disable is set to 1 so
> rotate_ctx() will not modify the flexible_groups tree from interrupt
> context while sleeping allocations run in inherit_task_group().
>=20
> If inherit_task_group() returns an error while iterating
> flexible_groups, jumping directly to out_unlock skips resetting
> parent_ctx->rotate_disable to 0. Because the parent task survives the
> failed fork(), rotate_ctx() permanently returns early for parent_ctx
> until a subsequent fork() succeeds, starving overcommitted flexible
> events on the parent while perf_rotate_context() continues to trigger
> on every multiplexing tick.
>=20
> Break out of the flexible_groups loop on error instead of jumping to
> out_unlock so parent_ctx->rotate_disable is always cleared under
> parent_ctx->lock. On error, inherit_task_group() either leaves
> child->perf_event_ctxp NULL or clears inherited_all, so the child_ctx
> cloning block is still skipped.
>=20
> Fixes: e7cc4865f0f3 ("perf/core: Fix event inheritance on fork()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Rogers <irogers@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214143451.3517=
877-1-irogers@google.com?part=3D1
