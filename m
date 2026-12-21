Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882880;
	b=lWxpjc2T07nkt1KXNzlD3PacL00EMPYzppAEUGH0geHs1dd+7L99zyGnFnAbaZPWKhZB
	 p2D1476yquJmn06ijuymI8rdZyqUgP7FAiToh1Y6tDTji86oqnUTIU8CQNqkv1HKss5J4
	 4sYuUeMq4P3vh81KnbD+LwUBbKG5y8yqJIjvc4ZPj92rBx9JBrncWOJ9zjx2SIAE3n8L+
	 yHSTL2HeaMrq5RVFVvE5p9x2raWUoKvUlQWI4BplB/R099Bx6GEXszJMPQ9hmMACCOy+N
	 rq0e/azNYZH4XTYS9pz1WPLioeEgsMXJaSUx96wZWWqOawWUbDbqTKWPmzRrCkZefXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=54mDGkDYP7WRH9hQ+KVnJoYwGk6EJX74rwQ+1HWU4Ig=;
	b=EaayyxR7XanyrSFe1rNnXnrRULGM7nmnMzsBQEXKNcJgK+3ol9iLlP8coEXkNTxfbXnj
	 xVTCAbADh2Nvmyrlc3SfMHjnl2wtuS00m4V3UpS97dp36PKOHMO8XdwQld04B7qv5wF/X
	 C5HovLtRhWGnIgFinrPwpBLwCK/j4sdSyrTi1tQgGCAogn9QBsAxcLVjd447eojrElazp
	 TLVc6pTcIYqMyD6JM3dUR+Ts16pQ+42uve8qPYlxr75nU+NJWrG+yHP5e0RFMhpRofjwV
	 rSBohW0D/yvLT+bAmcPs0GxWF88HszpgV8XFesR4dwngwHnOiQUoANYPoFn3Vgujkwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgnieIRw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9366B606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 19:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgnieIRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 212E01F000D9;
	Mon, 21 Dec 2026 19:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882880;
	bh=54mDGkDYP7WRH9hQ+KVnJoYwGk6EJX74rwQ+1HWU4Ig=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NgnieIRwzUv1rBsCkb8tmwW1MmRZnLeQvjjpqgmk+Je+IzHMztg6tZ9pf9qYc+EZT
	 c6zdWxfcsVsVI3IxZefRK8bdT6nBAv4CY/tu1z21eRZdRM9s8Gios0cqJP0xAlrP/Y
	 JF3C/3u9LgedljxGebdDnaz5SV9710nviAoxXxHV0bbvbL3duR2OQ02ZdoBU3extr2
	 MO7D2fBk1/JDkdJxtYGywpip0g/KoAhXd10p7kr/eauvbI3gPKZC7CyBOCPTzzxuGF
	 jLmxJrWbsjqSbyk3+dd4THKvOiqsDoOCTxoYkofEWpdFeDtP5UTbn2m2auCx7RBgeR
	 RU2wQlfUtomlA==
Message-ID: <sashiko-outbox-283072@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] perf: Fix refcount_t underflow / UAF
 in detach_task_ctx_data()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1048-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1048-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:54:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] perf: missing prerequisite guard(rcu)() in
  attach_task_ctx_data() causes UAF
--

commit 9ae5f5c1d9addd1d40b65a405847448dca3ff643
Author: Peter Zijlstra <peterz@infradead.org>

perf: Fix refcount_t underflow / UAF in detach_task_ctx_data()

This commit changes detach_task_ctx_data() to skip decrementing
cd->refcount when called for an exiting current task, freeing the
perf_ctx_data unconditionally instead.

Link: https://patch.msgid.link/20261208093645.GT2668564@noisy.programming.k=
icks-ass.net

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index c4217c996f5a1..eb44854facb89 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -5557,7 +5557,17 @@ detach_task_ctx_data(struct task_struct *p)
> =20
>  	scoped_guard (rcu) {
>  		cd =3D rcu_dereference(p->perf_ctx_data);
> -		if (!cd || !refcount_dec_and_test(&cd->refcount))
> +		if (!cd)
> +			return;
> +
> +		/*
> +		 * When called from perf_event_exit_task(); the refcount is
> +		 * immaterial; simply free the cd.
> +		 */
> +		if (p =3D=3D current && p->flags & PF_EXITING)
> +			break;
> +
> +		if (!refcount_dec_and_test(&cd->refcount))
>  			return;
>  	}
> =20

[Severity: Critical]
Is this tree missing prerequisite commit 64ea0e8226ed ("perf: Fix UAF in
attach_task_ctx_data()"), leaving attach_task_ctx_data() exposed to a
use-after-free on old?

In this tree, attach_task_ctx_data() runs its retry loop without
guard(rcu)(), and callers such as attach_perf_ctx_data() invoke it outside
an RCU read-side section.  When a concurrent perf_event_open() races with
task exit, CPU0 can hold a raw pointer to old across an RCU grace period:

CPU0 (perf_event_open)            CPU1 (task exiting)
attach_perf_ctx_data()
  attach_task_ctx_data()
    try_cmpxchg(..., &old, cd)
      fails, captures old
      (no rcu_read_lock)
                                  perf_event_exit_task()
                                    detach_task_ctx_data()
                                      PF_EXITING -> skips refcount dec
                                      try_cmpxchg(..., &cd, NULL)
                                      perf_free_ctx_data_rcu(old)
                                  <RCU grace period elapses>
                                  __free_perf_ctx_data_rcu(old)
    refcount_inc_not_zero(
        &old->refcount)           <-- use-after-free

Because the new PF_EXITING path frees old without zeroing old->refcount,
refcount_inc_not_zero(&old->refcount) can succeed on the freed or
reallocated slab object and write old->global =3D true, corrupting heap
memory or crashing the kernel.

Backporting commit 64ea0e8226ed ("perf: Fix UAF in attach_task_ctx_data()")
as a prerequisite alongside this patch closes the window by protecting old
with guard(rcu)().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1048-sashal@kernel.org?part=3D1
