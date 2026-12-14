Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212268;
	b=FPHhXiko+quyO9Rdnsasa2xCuyqxPqGEB/V5JDdAGcEh8n+AmiaUH47ZocGztOIPSpqs
	 YCYrkaIYj82XUFZDPT6JFKGlVp/mGgViDkBSj3WQtwOtYegD8yCccjd9vaSfR+2sOWFC4
	 xmFVbeRqb6TBsY6+Q5G67HeXao5XvDvNqo5a3n1LPdbWXjdbkqXlHCFAYZmZdfa2LeBQu
	 Nh1+RQAFgZqwyEcSisu2U6LPzkRJ7AXlYtX/6wmrSwtxHcjuBJAQ5beILvIrXsGSfIvFN
	 qvUpeTMQMOU2Kxab7diaweDM+CisSyDuYKa4nM2z6WbfZPg1Ui5UwUXGpv7kwOOGeVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nS4B3LzNK8R67Kjeo1252WD67YzkQDuHmdWxcnaQaS8=;
	b=iDDFo+xFSwpNq0DScrsWmPQoFbzc8vMp3bkwdQNM+GLUpUZB+qm36ngJP5bfeFgDWa7q
	 aiUB77LvfdnSvHm1S0Gk48Y+1NX2TridFskqTT3qDUq+QzM5Npe4PYo31EJN0uXAkTf7U
	 q66zEiCcjqce/yQwdw8CWOHsQfazV5nbVZtqolkFkbHgrSyXIHuK79Fb/cylEkiPDl/kz
	 dTOdsmkB/vNhkUbwvGfSm7ENS9DIaPebCqifxcQxho4iH0oG4ayZ4d2zZA1Rzs7vf4rzw
	 0N7ZJhIpzCpuSc0QuoqLO//FkQOBmpNh0rNW3HJ6r1fhLT4+twpo4D9CtyrN8e05MJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScXm2c7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C01C606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 01:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScXm2c7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3D01F00936;
	Mon, 14 Dec 2026 01:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212268;
	bh=nS4B3LzNK8R67Kjeo1252WD67YzkQDuHmdWxcnaQaS8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ScXm2c7QwxGFRzfxWTPj9cCsNn7lq0Fl8B+eZRWUTJQYRheXcHyVsNreyC/lS+jsC
	 zVRjK6UKh8JicWjr6FkzNupq0oDzD5DsYv5wHiSIqavKyQ+TP2BJceYqKvYOnrvtnc
	 vn17NgQu/hadoN37RdPPJkIkLhRwhtaM0c/JBe14wNA2UFJs4riOytN+CdPTzr4tgD
	 5bZ/HnHwtpxMKAJCo/8szGUeycBZsFgVwiyq4+YdG7ffVPN6lKQr6iAo/P2kLg3X06
	 smP/2LwbSAHGNFRE+YjVqoxJHBt52FhnP6NbMXZOV35cguVE8cy3h9ioul+90PN7yP
	 b8meIKO2RZkTA==
Message-ID: <sashiko-outbox-267587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Fix stuck rotate_disable on fork()
 inheritance error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214012919.263101-1-irogers@google.com>
References: <20261214012919.263101-1-irogers@google.com>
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
Date: Mon, 14 Dec 2026 01:37:47 +0000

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
> parent_ctx->lock, and guard the child_ctx cloning block with !ret.
>=20
> Fixes: e7cc4865f0f3 ("perf/core: Fix event inheritance on fork()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Rogers <irogers@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214012919.2631=
01-1-irogers@google.com?part=3D1
