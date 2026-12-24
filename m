Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123482;
	b=sKEI5BjcADVM85dOcFjEC+8UVxcQhQYk+CWRrm5yTaf85F60nDz+OalDkpAMGIslCPB+
	 wWpxDrElwQWudjUatSLIOy84wmgB3QVt/tqB87Xn38jIyB9pzhoWnfPCD+dS7r7Ykh4Vg
	 /wCd3a+gyXtHIadLxx5wpB+Y1ulaKfF0GZ1sOoaVhtigTZeimPAROKW1RHK/7BSEWeOIu
	 s4kT3Os6sCATCrnDBjix9SA1qRbuRTSZsYcQtx9gU2FovZHDN2CHLQvofeXFCgfQPangZ
	 anLVg+tlcgxw2H/S4jBgXhE6towdOErFExZ6YF5sMei+87uHBuj73ozkj8/WXpn4oUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7CjXuHi+6zrtU4LUnf14+UeP12eUIU/Ck1genflHbAI=;
	b=iJ/1g9NFdAf805h5zK9jvKc/YxIabC6q5rd44DhI6EdIROU5UPn3K6l7PyMHEvm1Pcrh
	 k1jMhSmRuMAYCtHPllRtkWzGxzSsL2sB/aZrbUPJBk1fiPHhONVcKY91z9nSMaJ1pPFOF
	 G55xA2NlyDEc6ajf/BM8T5cM5Zq1EFATGMuRMIRSSNToZGg6WX+eq3eaqbRWUOYTmq/Os
	 ltGmrZ6+VKBuzVlkm1oNTU0XB0ajh1m3JsDZI62iVIulQSbRVBPXy3aGsnmqxpsBywoHw
	 v9Qcq6bbrkyhHgV5XzuSWJc6a6JSGrmMDD45eJlIAWvD47gGJZmhyS5vh6tlXEGybIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQuPrY51;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D426606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 14:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQuPrY51
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23B21F000D9;
	Thu, 24 Dec 2026 14:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123481;
	bh=7CjXuHi+6zrtU4LUnf14+UeP12eUIU/Ck1genflHbAI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GQuPrY51OIrba7rNL/89KwS435ngSB9mC0pHZWgqeaB/XSm4uRKKLvJNta07Itg2Y
	 lRjtvFR23Ra/ZnYC4eW7dxnH/TWp3ZIZy/8t8kQqxtoGxXdqzbCJPjVehJXoaJZoIZ
	 nrpsne1T+EP1FzTQqLbZsw/S+6nm1JRlCmM2YitKRr7ovxJZWUu9MIZnTPUhnrXI7B
	 cKxf1hPNCWARvxUlHd8UA++pVcOeTL+A1ER8/OA4n8h+xszszyaJBV77gMIqEGcpc/
	 hQ1hBmbIgINXfnDw3XYgPo8XnOFwrVJO2JvaSJDY88bM8dUP1XO1+ts/vOBR/LZsEc
	 7i8Ynoy8CeCfg==
Message-ID: <sashiko-outbox-287440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] perf: Fix use-after-free of ctx->task in
 perf_install_in_context()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224142827.762700-2-tristmd@gmail.com>
References: <20261224142827.762700-1-tristmd@gmail.com>
 <20261224142827.762700-2-tristmd@gmail.com>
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
Date: Thu, 24 Dec 2026 14:44:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: unnecessary ctx->lock and task refcounting in
  perf_install_in_context()
- [Low] perf: incorrect Fixes trailer citing 0017960f38a2 for
  perf_install_in_context()
--

commit 93cfd9004ddd488bc116e07a386b9bd47261d3fb
Author: Tristan Madani <tristan@talencesecurity.com>

> perf: Fix use-after-free of ctx->task in perf_install_in_context()
>
> perf_install_in_context() reads ctx->task without taking a reference
> and passes the pointer to task_function_call(), which reads task_cpu()
> on every round of its retry loop.
>
> ctx::mutex, which the callers hold, does not keep that task around.
> perf_event_context_sched_out() hands a context to the next task without
> taking ctx::mutex when the two contexts are clones of each other.  The
> original task can then exit and be freed while perf_install_in_context()
> still passes the stale pointer to task_function_call().  The reload of
> ctx->task under ctx::lock has the same problem once the lock is dropped
> for the "goto again" path.
>
> Commit 6f85bca6e8f03 ("perf: Fix use-after-free read of ctx->task in
> event_function_call()") fixed the same class of issue in
> event_function_call() but did not touch perf_install_in_context().
>
> Reload ctx->task under ctx::lock and hold a reference on the task
> across each call to task_function_call().
>
> Fixes: 0017960f38a2 ("perf/core: Collapse common IPI pattern")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

[Severity: Low]
Does the Fixes tag cite the right commit?

Commit 0017960f38a2 ("perf/core: Collapse common IPI pattern") removed the
open-coded loop from perf_install_in_context() rather than introducing it.

The retry loop modified here was re-introduced in a096309bc467 ("perf: Fix
scaling vs. perf_install_in_context()") and reworked into its current form =
in
63cae12bce98 ("perf/core: Fix sys_perf_event_open() vs. hotplug").

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index d9fad65f4c40b..ab9334b2847d0 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -3264,18 +3264,33 @@ perf_install_in_context(struct perf_event_context=
 *ctx,
>  	 * store.
>  	 */
>  	smp_mb();
> +
> +	/*
> +	 * Reload ctx->task under ctx::lock and take a reference on it.
> +	 * A concurrent perf_event_context_sched_out() can swap ctx->task
> +	 * without ctx::mutex when contexts are clones, and the original
> +	 * task can exit and be freed.  See commit 6f85bca6e8f03 for the
> +	 * same fix in event_function_call().
> +	 */
> +	raw_spin_lock_irq(&ctx->lock);
> +	task =3D ctx->task;
> +	if (WARN_ON_ONCE(task =3D=3D TASK_TOMBSTONE)) {
> +		raw_spin_unlock_irq(&ctx->lock);
> +		return;
> +	}
> +	get_task_struct(task);
> +	raw_spin_unlock_irq(&ctx->lock);
> +
>  again:
> -	if (!task_function_call(task, __perf_install_in_context, event))
> +	if (!task_function_call(task, __perf_install_in_context, event)) {
> +		put_task_struct(task);
>  		return;
> +	}
> =20
>  	raw_spin_lock_irq(&ctx->lock);
> +	put_task_struct(task);
>  	task =3D ctx->task;
>  	if (WARN_ON_ONCE(task =3D=3D TASK_TOMBSTONE)) {
> -		/*
> -		 * Cannot happen because we already checked above (which also
> -		 * cannot happen), and we hold ctx->mutex, which serializes us
> -		 * against perf_event_exit_task_context().
> -		 */
>  		raw_spin_unlock_irq(&ctx->lock);
>  		return;
>  	}
> @@ -3284,6 +3299,7 @@ perf_install_in_context(struct perf_event_context *=
ctx,
>  	 * thus we can safely install the event.
>  	 */
>  	if (task_curr(task)) {
> +		get_task_struct(task);
>  		raw_spin_unlock_irq(&ctx->lock);
>  		goto again;
>  	}

[Severity: Medium]
Can ctx->task actually be swapped or freed during perf_install_in_context()?

Both per-task callers (__do_sys_perf_event_open() and
perf_event_create_kernel_counter()) get ctx via find_get_context(), which
unclones ctx and increments ctx->pin_count.  Both hold ctx->mutex and keep
ctx->pin_count non-zero until perf_unpin_context() after the install return=
s.

perf_event_context_sched_out() only swaps ctx->task when context_equiv()
returns non-zero, and context_equiv() returns 0 whenever either context has
pin_count set.  Meanwhile, perf_event_exit_task_context() takes ctx->mutex
before setting TASK_TOMBSTONE and dropping the task reference.

Unlike event_function_call(), which can run on unpinned cloned contexts,
ctx->task cannot change here.  This replaces an accurate comment about
ctx->mutex preventing TASK_TOMBSTONE with one that misstates the pinning
invariant.

It also adds unnecessary ctx->lock acquisitions and task->usage atomic
refcount updates on every per-task event install, including KVM vPMU counter
reprogramming via pmc_reprogram_counter() ->
perf_event_create_kernel_counter().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224142827.7627=
00-1-tristmd@gmail.com?part=3D1
