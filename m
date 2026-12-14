Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269845;
	b=NNvCB04+okvpCXkfFzOYgsKRUE5WAGwY6juWwR9Hx8GU8Gxvcl/Unjf6RkB739CZLHU4
	 5LteggZxbVMvJC5XGFmi9eLbE1cQneC/LYWTxgCHdjT0jPXKu0XrTk5EsuCx78sOiWoHH
	 HND5nx91/O7oJJ5tUucfZsqspsCqA3HJ1PknDw9DgT7n2Qqk1vslsmZ6X/Znboq7PDh/0
	 r1kgEyH78rjQECdwl7AOLI5wK9WnSE32dvs27jIJsQNviIMSv2QH9soMzI5ztG7IOQjHp
	 j0CDAn8Kl6uTe2fr/al0bT5+BVz8BRp9hDG7pRMKFEmNnjkH6pvCRYDCEsJeriUseCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aWlBtrFQxXc5PyIXnr66pJNqVv6+Q/mVygeDZLJRmBA=;
	b=Bzptf/j1dyCcLmQuXX4wjxVvRXZnk1bpK0rD2/giBLEL3rWHXXuskb/4uAM4+n0AVEyN
	 ZCH3egvHfRZrjpEbox62jUqskKj0UMT7D174ULUZZ+bcPFuPHdgR6m54cm8Qer1d7TEAF
	 OMqcnt1h65dWxRsmaWB1lnQrrFs2q507ZhHmkhJo5loXlA7RZ+q6eTV2WD/whjMK94Ich
	 BsdnGRxB7DIT4JNi6rtC1UiOLpwfHsjFBjUpGwKlVMUbb0KI5m0h8fuIljZY4VRW4eMCt
	 x7vZXeijtIDlOV/vTW6dzoR292h23s+rT/rhkiRlaGlhfnbB3ZYmI/+yo43zaprCTgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cYAk9/nX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C186606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 17:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYAk9/nX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F147F1F00936;
	Mon, 14 Dec 2026 17:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269845;
	bh=aWlBtrFQxXc5PyIXnr66pJNqVv6+Q/mVygeDZLJRmBA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cYAk9/nXxUA+2K7j9FvaNvFInyCkJGtNEHUum+Zz9oZNgCf5/8lWc+AxaStdxoN4k
	 Vnseldrhv2DnvE8Wjrgr9b2/TMOkYhlvhrKcvZB6A97Wj83KRD3eaKmta8VVkfwe5+
	 1WjxRwjemxUxbhu+3STp8Xspbh4oA/+UBnzaZ1wMjCawbKdFZA8wMGRiyrGf2/3Nds
	 6FCmPUbQPpW8ZoBWIeJB68xyVX/gL3owlwX/NwODgtEZkxdg0TRcJGAiOE7Re8nJJc
	 C5TL6aJWFTy2IfDnngnoHUvf4rFE1sq4kKGSmKj+pHGtP+lPAFQazfL3Q7+Mb90AXz
	 heQr+mdD2D9Ag==
Message-ID: <sashiko-outbox-269172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/16] perf env: Make lazy perf_env initialization
 thread-safe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214171845.152676-3-irogers@google.com>
References: <20261214171845.152676-1-irogers@google.com>
 <20261214171845.152676-3-irogers@google.com>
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
Date: Mon, 14 Dec 2026 17:37:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf: implicit seq_cst loads of nr_cpus_avail in
  machine__resolve()
- [Low] perf: inconsistent e_machine width check in
  perf_session__e_machine()
--

commit 5d3e0a3d8997e7d60db44afeec5987f4611a9656
Author: Ian Rogers <irogers@google.com>

perf env: Make lazy perf_env initialization thread-safe

This commit protects lazy initialization of several struct perf_env fields
with env->lock, converts double-checked fields to _Atomic with
acquire/release accesses, and initializes the cached host utsname via
DO_ONCE().

> diff --git a/tools/perf/util/env.h b/tools/perf/util/env.h
> index 2d0a67ae306fb..9320941a1ae85 100644
> --- a/tools/perf/util/env.h
> +++ b/tools/perf/util/env.h

[ ... ]

> @@ -83,12 +84,12 @@ struct perf_env {
>  	char			*arch;
>  	char			*boot_id;
>  	/* e_machine expanded from 16 to 32-bits for alignment. */
> -	u32			e_machine;
> +	_Atomic u32		e_machine;
>  	u32			e_flags;
>  	int			nr_cpus_online;
> -	int			nr_cpus_avail;
> +	_Atomic int		nr_cpus_avail;
>  	char			*cpu_desc;
> -	char			*cpuid;
> +	_Atomic(char *)		cpuid;

[Severity: Low]
Does converting nr_cpus_avail to _Atomic int introduce unintended
memory_order_seq_cst loads in per-sample hot paths?

Unmodified bare reads of an _Atomic field default to memory_order_seq_cst,
which emits full memory fences on weakly-ordered architectures like
PowerPC and RISC-V and blocks common subexpression elimination.

In machine__resolve(), a bare read of env->nr_cpus_avail is followed by
another in the inlined perf_env__get_cpu_topology().
machines__deliver_event() also does a bare load per event, and
__perf_env__e_machine_nocache() does one on env->kernel_is_64_bit.

Using atomic_load_explicit() with memory_order_acquire (or
memory_order_relaxed under env->lock) would avoid the extra fence
overhead.

[ ... ]

> diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
> index 4d9450ef5df8e..d45846693a63e 100644
> --- a/tools/perf/util/session.c
> +++ b/tools/perf/util/session.c

[ ... ]

> @@ -4240,8 +4242,15 @@ uint16_t perf_session__e_machine(struct perf_sessi=
on *session, uint32_t *e_flags
>  	 * more accurate threads.
>  	 */
>  	env =3D perf_session__env(session);
> -	if (env && env->e_machine !=3D EM_NONE)
> -		return perf_env__e_machine(env, e_flags);
> +	if (env) {
> +		uint16_t e_machine =3D atomic_load_explicit(&env->e_machine, memory_or=
der_acquire);
> +
> +		if (e_machine !=3D EM_NONE) {
> +			if (e_flags)
> +				*e_flags =3D env->e_flags;
> +			return e_machine;
> +		}
> +	}
> =20
>  	/*
>  	 * Compute from threads, note this is more accurate than
> @@ -4254,8 +4263,14 @@ uint16_t perf_session__e_machine(struct perf_sessi=
on *session, uint32_t *e_flags
> =20
>  	if (args.e_machine !=3D EM_NONE) {
>  		if (env) {
> -			env->e_machine =3D args.e_machine;
> -			env->e_flags =3D args.e_flags;
> +			mutex_lock(&env->lock);
> +			if (atomic_load_explicit(&env->e_machine,
> +						 memory_order_relaxed) =3D=3D EM_NONE) {
> +				env->e_flags =3D args.e_flags;
> +				atomic_store_explicit(&env->e_machine, args.e_machine,
> +						      memory_order_release);
> +			}
> +			mutex_unlock(&env->lock);
>  		}
>  		if (e_flags)
>  			*e_flags =3D args.e_flags;

[Severity: Low]
Can the mismatched width checks on env->e_machine defeat caching in
perf_session__e_machine()?

The fast path narrows the 32-bit load to uint16_t before comparing against
EM_NONE, while the slow path compares the full u32 directly.
process_e_machine() stores a 32-bit value from perf.data without checking
that it fits in uint16_t.

With a malformed HEADER_E_MACHINE value such as 0x10000, the fast path
truncates it to EM_NONE and falls through to machines__for_each_thread(),
while the slow path sees a non-zero value and skips caching args.e_machine.
Every subsequent call then re-scans all threads.

Comparing consistent widths here, or validating the value in
process_e_machine(), would avoid the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214171845.1526=
76-1-irogers@google.com?part=3D2
