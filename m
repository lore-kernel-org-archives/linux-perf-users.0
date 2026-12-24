Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798152342;
	b=nfREOeIFsSiHrLtq6byujS5qufdJjj+6mRz72wvfrczrMMuuIS4guWFWwrRhtAI03zTf
	 wsWFLf89h7cQKyY7lp48iQSh5u9JBMH5rcmd+73afJZgFcHxIIazLU4lPB1zz96YB5CGu
	 xXTyOXE7mAbm/iFYq5gPWc7EeQNj247f0TVruia4nGP6VXT8AOSTshyidmyOrpu+jJbaC
	 3kz0TLjkY7oIWm7yy9fejVema04qbOjYptC6IDfP6ZQE4/3bA2Qi5sqFcsmyRmX/Fy6kz
	 7pYNXF0+6AqPpwqMJ7X4XLSBbcEBMF0nS0g5rzdo2LVBnSzMN6W46DiPANozTKH8k1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798152342;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Crqw8p9IhgG8bWiaK+jHl5ilvmU/HbB+FSmFn0Qs7y0=;
	b=CpP4YE39Ke2A9lmF1e/4lPmInuVi6NoDvzTStsGbEGezRn+5jU8Oy9aYLmMNfryoxwM0
	 7owdrW7XlIoSZI7zBAL4NooCSit0h1jM+YwNkdOs2YKCdXRGiooPnw+hTrCR0XqifTmiV
	 hYQ6vBEcn6IEGprc6WkHIslRkkpREvmUXMGYjswoCIP2rNSMsCqxiW4V/6ztBsfUHuRnS
	 DEaTyVeuJrB8aNs6mlrFUVdx0i06gJ5x+b64LNkfp5Uv5xzO31r+tYx8w8lglZ0vkp8XF
	 wTnZDdMVatN4Egake6+jBqYmIqmpM7o1DktoRueqPXLahAmGQfRLa3lNpRE+OwyVnbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6UEKDkB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49310606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 22:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6UEKDkB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71431F000DA;
	Thu, 24 Dec 2026 22:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798152341;
	bh=Crqw8p9IhgG8bWiaK+jHl5ilvmU/HbB+FSmFn0Qs7y0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z6UEKDkBlXbYoEoqcWKHCWMoGRmYWauH5YZtMtFZ9/aoiNbGTRnW5ayjqz+zUgp/u
	 AYdDB7k38XBYFxpQPH9KAQeXAYH9GoalhVvER5ph5DZAENAuM8PkSwOdTUBOkTgAMY
	 ScNSb04cINsJOIeu6FS1mlYH2IMOGnX9EkhFs6pch0/FDJ8R7TmG5X3+4o0745waHa
	 nzGKfbirDCOFHnyV5YEu7tHX5lyDlc+cWGkpevezpUkeLBGO5zaDtNyJYtMxPK2MJf
	 E5UUb0ohNHQtgvwfWW0LUu/xlLfmYb7+0+c/kCTvNUdT38CO50ZA4mnvtxeuJuBflf
	 6U87L/DoOdUGA==
Message-ID: <sashiko-outbox-287723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] perf: Fix use-after-free of ctx->task in
 perf_install_in_context()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224215738.418632-2-tristmd@gmail.com>
References: <20261224215738.418632-1-tristmd@gmail.com>
 <20261224215738.418632-2-tristmd@gmail.com>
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
Date: Thu, 24 Dec 2026 22:45:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] perf: put_task_struct() called under ctx->lock in
  perf_install_in_context()
- [Low] perf: inaccurate UAF fix claim, Fixes tag, and Cc: stable for
  unreachable race
- [Low] perf: perf_install_in_context() masks unpinned swap instead of
  asserting
--

commit c38a38376e1eeb17d807657a8756af0381d906bd
Author: Tristan Madani <tristan@talencesecurity.com>

> perf: Fix use-after-free of ctx->task in perf_install_in_context()
>
> perf_install_in_context() reads ctx->task without holding a reference
> and passes the pointer to task_function_call(), which dereferences it
> on every round of its retry loop.
>
> Today, the callers of perf_install_in_context() obtain ctx through
> find_get_context() which pins it (ctx->pin_count > 0).  A pinned
> context prevents context_equiv() from allowing the clone-context swap,
> so ctx->task cannot change behind our back through that path.
>
> However, the reference pattern established by commit 6f85bca6e8f03
> ("perf: Fix use-after-free read of ctx->task in event_function_call()")
> is the correct safety contract: hold ctx::lock while reading ctx->task,
> then hold a task reference while using it outside the lock.
> perf_install_in_context() should follow the same pattern rather than
> relying on pin_count semantics that callers could change.
>
> Reload ctx->task under ctx::lock and hold a reference on the task
> across each call to task_function_call().
>
> Fixes: 63cae12bce98 ("perf/core: Fix sys_perf_event_open() vs. hotplug")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

[Severity: Low]
Should this commit claim a use-after-free fix or carry Fixes: and
Cc: stable@vger.kernel.org when no use-after-free is reachable?

Every task-context caller (__do_sys_perf_event_open() and
perf_event_create_kernel_counter()) obtains ctx through
find_get_context() and keeps both ctx->pin_count > 0 and ctx->mutex
held across perf_install_in_context(), so neither context_equiv()
swaps nor perf_event_exit_task_context() can change or free ctx->task.
In addition, commit 63cae12bce98 ("perf/core: Fix sys_perf_event_open()
vs. hotplug") did not introduce the lockless READ_ONCE(ctx->task) load
in perf_install_in_context().

Tagging a defensive hardening change as a use-after-free fix invites
unwarranted stable backports and false security advisories; if this
change is kept, reword the subject and drop the Fixes: and Cc: stable
trailers.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index d9fad65f4c40b..11c0991df8b1f 100644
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
> +	 * Match the safety pattern from commit 6f85bca6e8f03
> +	 * ("perf: Fix use-after-free read of ctx->task in
> +	 * event_function_call()") instead of relying on pin_count
> +	 * preventing the clone-context swap in context_equiv().
> +	 */
> +	raw_spin_lock_irq(&ctx->lock);
> +	task =3D ctx->task;
> +	if (WARN_ON_ONCE(task =3D=3D TASK_TOMBSTONE)) {
> +		raw_spin_unlock_irq(&ctx->lock);
> +		return;
> +	}
> +	get_task_struct(task);
> +	raw_spin_unlock_irq(&ctx->lock);

[Severity: Low]
Should perf_install_in_context() assert WARN_ON_ONCE(!ctx->pin_count)
instead of reloading ctx->task as if an unpinned swap were valid?

Unlike event_function_call(), perf_install_in_context() installs an
event whose hw.target, perf_ctx_data, and perf_check_permission() check
under exec_update_lock are bound to a specific target task.  If a
future caller dropped ctx->pin_count early, reloading ctx->task under
ctx->lock would silently mask the bug and install the event into the
wrong task's context.

Asserting WARN_ON_ONCE(!ctx->pin_count) for task contexts enforces the
actual invariant without the extra ctx->lock acquisition, task refcount
churn, redundant third WARN_ON_ONCE(task =3D=3D TASK_TOMBSTONE) check, or
deleting the existing comment explaining why TASK_TOMBSTONE cannot
occur while ctx->mutex is held.

>  again:
> -	if (!task_function_call(task, __perf_install_in_context, event))
> +	if (!task_function_call(task, __perf_install_in_context, event)) {
> +		put_task_struct(task);
>  		return;
> +	}
> =20
>  	raw_spin_lock_irq(&ctx->lock);
> +	put_task_struct(task);

[Severity: Low]
Can put_task_struct(task) be called once outside ctx->lock right after
task_function_call(), matching event_function_call()?

Calling put_task_struct(task) inside raw_spin_lock_irq(&ctx->lock)
duplicates the release across both branches and, if this ever dropped
the last task reference, runs call_rcu() under an interrupt-disabled
raw spinlock.  If backported to older stable kernels before commit
8671bad873eb ("sched: Do not call __put_task_struct() on rt if
pi_blocked_on is set"), put_task_struct() invokes __put_task_struct()
synchronously and acquires regular spinlocks under that raw spinlock.

Saving ret =3D task_function_call(...) and calling put_task_struct(task)
once before checking ret avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224215738.4186=
32-1-tristmd@gmail.com?part=3D1
