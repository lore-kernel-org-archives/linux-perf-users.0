Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123088;
	b=zAHdgI41QB3EEnxm0MnJ6N79Xo9JiBLlB1pppMpxXlmZhZnoinxBRzup4yDSV6vTozXc
	 KdywKYwds9EYUSZAO0+qiuzEAqH8yBtxT8r4GUOPxRylJypmgAQNwWXA2UYneLWXr+oix
	 NNtbgO2o4jJNO+gL8CltTinsgbubo+Ej7EN2ASKD/5vV09TDYUlsE4+UbXDdvhBmXJIQc
	 6qLCfVMMG6DT3hUpwUJvQrRSuQHzOkMtAUM6dHtwven93k3yeB+LCsXEeVjiKnJmZD3Lw
	 kA4ad9vMzJXzNr8qj9cys3luTv1X2L44/AP/fQy0qgxt7lCkOJnspF2rRL++iyFSHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/T+nV4aWti71kM95mowZ5X68SQG3CRNjLf2qLJAd5OY=;
	b=3IOrTS/U9U24oYwyb3zuZG+zIL3YT/Wi08gY53lUfQWPSLQKi435BFOWcm9WBhu3TX3X
	 z/vL3UDwlazlxocYulbpWtpmuSCKQQda8XBCXRa/2a2JS57Dklp5DuD/B8CVnziu/Lxda
	 eDJWTe/3l/A/FmmM247mmZedc4I8dmsqDQX0DY53VwPMFCkN621UzGV4uHtFx85peJqlR
	 tq2oc/Du3K5/OzEf51ardaQi/zpTI/st2QdgG20Ju3eBciPuwAaT62AYnd0P/iM8kdkeP
	 5WsZyiNDg6tqhEYQuJjzh3W3lQA3KgBYaE9DiPqjf0vkAm5zpbFEH5jpAhYq8tm91UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGKtCPx4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234FE606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 14:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGKtCPx4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD4681F000D9;
	Thu, 24 Dec 2026 14:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123087;
	bh=/T+nV4aWti71kM95mowZ5X68SQG3CRNjLf2qLJAd5OY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lGKtCPx4AuJer1EgUodlAaz4c7E6jPH/A3Jpxk6e4m4bMSqS/uLuU+aHRz5x7XY5T
	 tNb9GHleC0l5Pt5kFHwzbzFUwMnC5hOZTReAMNuGe96257/5uOLlTw5ithrfpOZM33
	 lGPNOAmH6m9Gw4YyZ+ZZ2wgMwRqvpKD0rtgALAGpA8SkQiHaFQDV9XmpHwR39ID2MD
	 zFZaM/jZ+yDUL9mGtFuOSf35/Jz6U16SA/Lx1Z5068pSD6Gnf1EjaaUiOMU4bhDmkE
	 KByCMraTxSsL9dtR8oHNVFalK39/pLh8+6W6O/eO1qbXvu5PIJ6M/wXz1gICuZGTyN
	 as+tw4uEeJ7QQ==
Message-ID: <sashiko-outbox-287435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] perf: Fix use-after-free of ctx->task in
 perf_event_addr_filters_apply()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224142827.762700-3-tristmd@gmail.com>
References: <20261224142827.762700-1-tristmd@gmail.com>
 <20261224142827.762700-3-tristmd@gmail.com>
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
Date: Thu, 24 Dec 2026 14:38:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] perf: NULL dereference in perf_event_addr_filters_apply() on
  CPU-wide events
--

commit 00545a0712211db13a16067be7a6ef4bfa3cb228
Author: Tristan Madani <tristan@talencesecurity.com>

perf: Fix use-after-free of ctx->task in perf_event_addr_filters_apply()

This commit reloads ctx->task under ctx->lock in
perf_event_addr_filters_apply() and holds a task reference across the
function to prevent a use-after-free when a cloned context swaps
ctx->task.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index ab9334b2847d0..deb2d2a9a7970 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -12190,18 +12190,28 @@ static void perf_addr_filter_apply(struct perf_=
addr_filter *filter,
>  static void perf_event_addr_filters_apply(struct perf_event *event)
>  {
>  	struct perf_addr_filters_head *ifh =3D perf_event_addr_filters(event);
> -	struct task_struct *task =3D READ_ONCE(event->ctx->task);
> +	struct perf_event_context *ctx =3D event->ctx;
> +	struct task_struct *task;
>  	struct perf_addr_filter *filter;
>  	struct mm_struct *mm =3D NULL;
>  	unsigned int count =3D 0;
>  	unsigned long flags;
> =20
>  	/*
> -	 * We may observe TASK_TOMBSTONE, which means that the event tear-down
> -	 * will stop on the parent's child_mutex that our caller is also holding
> +	 * Reload ctx->task under ctx::lock and take a reference.
> +	 * perf_event_context_sched_out() can swap ctx->task without
> +	 * ctx::mutex when contexts are clones, and the original task
> +	 * can exit and be freed.  get_task_mm() below would then read
> +	 * freed memory.
>  	 */
> -	if (task =3D=3D TASK_TOMBSTONE)
> +	raw_spin_lock_irq(&ctx->lock);
> +	task =3D ctx->task;
> +	if (task =3D=3D TASK_TOMBSTONE) {
> +		raw_spin_unlock_irq(&ctx->lock);
>  		return;
> +	}
> +	get_task_struct(task);
> +	raw_spin_unlock_irq(&ctx->lock);
> =20
>  	if (ifh->nr_file_filters) {
>  		mm =3D get_task_mm(task);
> @@ -12240,6 +12250,7 @@ static void perf_event_addr_filters_apply(struct =
perf_event *event)
>  	}
> =20
>  restart:
> +	put_task_struct(task);
>  	perf_event_stop(event, 1);
>  }

[Severity: High]
Can get_task_struct(task) dereference a NULL pointer on CPU-wide events?

For CPU-wide events ctx->task is NULL rather than TASK_TOMBSTONE, and
perf_event_parse_addr_filter() allows kernel address filters on them.
Calling PERF_EVENT_IOC_SET_FILTER on such an event crashes with a NULL
pointer dereference while holding ctx->lock with IRQs disabled.

put_task_struct(task) at the restart label has the same issue.  Both
calls need an if (task) guard rather than an early return, since CPU-wide
events still need to update addr_filter_ranges and restart the event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224142827.7627=
00-1-tristmd@gmail.com?part=3D2
