Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144611;
	b=Zn1CDeEYIncEbURcatvE5SwnrChGG3cYirGU3cLUJj96RDqo/VIJCywOU6TIW2oNZekH
	 l+1Q2ZDUr0Ir/n1pa3iwU7VVc/YOuVAP3QtfunFu0yWVGYdvtx44qOPQBkVJ2VGVz68Rz
	 ObsjO+Vzc59/pU4MRMTobHjv/rJahJCgnwXJCFfnUuugo+X4yvlez/Ys985bnwnPhDwIL
	 e1HkLBQxN5JITfeqoe2EX+xsXycPsYphMJxdppe1uIhaeGGI+lcUgfFBwOuLyZtG8jjT2
	 YCkgOuE5h6nnnmSyklqyxbRhMRRLapqaIc5RGMU4iHZwb6ukx1YmitP4d9bP0qhn+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144611;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MpJJn+a+/TWdVfjmyODdN6/H4J6BbqaNItRTLay+8uE=;
	b=OwwNpA+21FhX4D8X0gUpx3/Ib1u5LfvKRSpjV7TfES6BDtT39uqvABP8hFT2Ivrjdy8f
	 cOIYk+h9l8mFS0hfFX7S39urRFi86+hbsCfxyj70gogj0REOCfdWZfYWfvNrcfS7dhZDA
	 jt5bfzmGPhpLgsFAye7BHMhJ/P2VgIS2JyEZAhy5Ecq5Mwzux+BOthI4WBFg2pSUSPr03
	 tQqYBzrc0yXmM6BQrk+CUXd0OVhN8O+g/fdSlyqtpa/cX41n0ts5gunbnkbEi3olfDkJ0
	 KxSD74qh/6Wn9GqLuwGgVeuLuLmvj+q0EmEkyikhVaa+CDCipc4sx94T6MasxVMtLew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duz1s5mz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F2F606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 20:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duz1s5mz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49F001F000D9;
	Thu, 24 Dec 2026 20:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144611;
	bh=MpJJn+a+/TWdVfjmyODdN6/H4J6BbqaNItRTLay+8uE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=duz1s5mzWmXsngBfM37ntcRbfBYATcItMKm41nmwofBkNH1x6SC5P8AZnhjGcI8HH
	 qpP/fMzQo1TQtc2jbxUKuDn7kR1w9pdkk0aFmbXIl57QtwQYQxWmbi5wY9fkhPzlJS
	 4OMF5mzGj1rL4SpqrcO4Pi9h9UMFAjdw4zMOQNgl61yOFDaC7mPz36hzc85Apznp61
	 z6c0A03ogLjEZUp6h71T0cA/Wg7nDvHuIfQusKcoM8P3miRlyCYbAxQcucLvXUhRRk
	 m1ypK96QoptZ+BTgDODvEx3u7jjLyulj21CGUnX40n83XM+OoNGPpSl0DOXP4kl0qk
	 +TK1WWHcnFZ4Q==
Message-ID: <sashiko-outbox-287674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] perf: Fix use-after-free of ctx->task in
 perf_install_in_context()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224201846.3749435-2-tristmd@gmail.com>
References: <20261224201846.3749435-1-tristmd@gmail.com>
 <20261224201846.3749435-2-tristmd@gmail.com>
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
Date: Thu, 24 Dec 2026 20:36:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: unreachable ctx->task UAF premise and inverted
  pin_count claims
- [Low] perf: wrong Fixes trailer citing 0017960f38a2 for
  perf_install_in_context()
--

commit 57e775c808e10399799cce9185c9012d43ea5fcb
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
> While the pin_count mechanism may prevent context_equiv() from allowing
> the swap in some cases, the reference on the task is the correct fix
> regardless: pin_count is a performance optimization, not a lifetime
> guarantee.
>
> Reload ctx->task under ctx::lock and hold a reference on the task
> across each call to task_function_call().
>
> Fixes: 0017960f38a2 ("perf/core: Collapse common IPI pattern")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

[Severity: Low]
Did 0017960f38a2 ("perf/core: Collapse common IPI pattern") introduce the
code modified here?

That commit removed the open-coded loop from perf_install_in_context() in
favor of event_function_call().

The reload loop was re-introduced by a096309bc467 ("perf: Fix scaling vs.
perf_install_in_context()"), and 63cae12bce98 ("perf/core: Fix
sys_perf_event_open() vs. hotplug") converted it to task_function_call().

If this change is kept as a fix, the Fixes tag should point to one of
those commits, or be dropped if it is not fixing a live bug.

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
Can perf_event_context_sched_out() actually swap ctx->task during
perf_install_in_context()?

Both task-context callers, __do_sys_perf_event_open() and
perf_event_create_kernel_counter(), obtain ctx via find_get_context(),
which unclones ctx and increments ctx->pin_count, and they keep ctx pinned
with ctx->mutex held until after perf_install_in_context() returns.

Contrary to the commit message, context swapping is the optimization and
pin_count is specifically what disables it: context_equiv() returns 0
whenever either context has a non-zero pin_count, as documented on
perf_pin_task_context().

Combined with ctx->mutex blocking perf_event_exit_task_context(), ctx->task
cannot change or be freed here.  Unlike event_function_call(), which runs
on unpinned cloned contexts, perf_install_in_context() never sees an
unpinned task context.

As a result, this adds an unnecessary ctx->lock acquisition and task
refcount churn to every active task-context install, replaces an accurate
comment about TASK_TOMBSTONE with an inaccurate swap claim, and requests a
stable backport for an unreachable use-after-free.

If checking the caller contract is desired, a WARN_ON_ONCE(!ctx->pin_count)
alongside lockdep_assert_held(&ctx->mutex) would verify the real invariant
without the extra locking or refcounting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224201846.3749=
435-1-tristmd@gmail.com?part=3D1
